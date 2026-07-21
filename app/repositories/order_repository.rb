require 'csv'
require_relative '../models/order'

class OrderRepository
  def initialize(csv_filepath, meal_repository, customer_repository, employee_repository)
    @csv_filepath = csv_filepath
    @meal_repository = meal_repository
    @customer_repository = customer_repository
    @employee_repository = employee_repository
    @orders = []
    @next_id = 1
    load_csv if File.exist?(@csv_filepath)
  end

  def undelivered_orders
    # return a new array of orders that havent been delivered
    @orders.reject do |order|
      order.delivered?
    end
  end

  def my_undelivered_orders(employee)
    undelivered_orders.select do |order|
      order.employee == employee
    end
  end

  def mark_as_delivered(order)
    order.deliver!
    save_csv
  end

  def create(order)
    order.id = @next_id
    @next_id += 1
    @orders << order
    save_csv
  end

  private

  def save_csv
    CSV.open(@csv_filepath, 'wb') do |csv|
      csv << ['id', 'delivered', 'meal_id', 'customer_id', 'employee_id']
      @orders.each do |order|
        csv << [order.id, order.delivered?, order.meal.id, order.customer.id, order.employee.id]
      end
    end
  end

  def load_csv
    CSV.foreach(@csv_filepath, headers: :first_row, header_converters: :symbol) do |row|
      row[:meal_id] = row[:meal_id].to_i
      row[:customer_id] = row[:customer_id].to_i
      row[:employee_id] = row[:employee_id].to_i
      # meal_id:"2" customer_id:"2" employee_id:"3" -> turn them into instances
      order = Order.new(
        id: row[:id].to_i,
        delivered: row[:delivered] == 'true',
        meal: @meal_repository.find(row[:meal_id]),
        customer: @customer_repository.find(row[:customer_id]),
        employee: @employee_repository.find(row[:employee_id])
      )
      @orders << order
      @next_id = order.id + 1
    end
  end

  # @id = attributes[:id] # integer
#   @delivered = attributes[:delivered] || false # boolean
#   @meal = attributes[:meal] # instance of a meal
#   @customer = attributes[:customer] # instance of a customer
#   @employee = attributes[:employee] # instance of an employee (rider)
end
