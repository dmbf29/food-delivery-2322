require_relative '../views/order_view'
require_relative '../views/employee_view'

class OrdersController
  def initialize(meal_repository, customer_repository, employee_repository, order_repository)
    @meal_repository = meal_repository
    @customer_repository = customer_repository
    @employee_repository = employee_repository
    @order_repository = order_repository
    @order_view = OrderView.new
    @meal_view = MealView.new
    @customer_view = CustomerView.new
    @employee_view = EmployeeView.new
  end

  def list_undelivered_orders
    # get undelivered orders from the order repository
    orders = @order_repository.undelivered_orders
    # give those orders to the order view
    @order_view.display_orders(orders)
  end

  def add
    # get all the meals from the meal repository
    # give the meals to the meal view to display
    # ask the user for the index of the meal
    # i need to get the meal using the index on the meals array
    meals = @meal_repository.all
    @meal_view.display_meals(meals)
    index = @meal_view.ask_for('number').to_i - 1
    meal = meals[index]

    # get all the customers from the customer repository
    # give the customers to the customer view to display
    # ask the user for the index of the customer
    # i need to get the customer using the index on the customers array
    customers = @customer_repository.all
    @customer_view.display_customers(customers)
    index = @customer_view.ask_for('number').to_i - 1
    customer = customers[index]

    # get all the riders from the employee repository
    # give the employees to the employee view to display
    # ask the user for the index of the employee
    # i need to get the employee using the index on the employees array
    employees = @employee_repository.all_riders
    @employee_view.display_employees(employees)
    index = @employee_view.ask_for('number').to_i - 1
    employee = employees[index]

    # create an instance of an order -> meal, customer, employee
    order = Order.new(
      meal: meal,
      customer: customer,
      employee: employee
    )
    # give the order to the order repository
    @order_repository.create(order)
  end

  def list_my_undelivered(employee)
    # get stuff from repo
    orders = @order_repository.my_undelivered_orders(employee)
    # give stuff to view
    @order_view.display_orders(orders)
  end

  def mark_as_delivered(employee)
    # get my orders
    orders = @order_repository.my_undelivered_orders(employee)
    # display my orders
    @order_view.display_orders(orders)
    # ask user for the index of order
    index = @order_view.ask_for('number').to_i - 1
    # give the index to the repository (to mark it and save_csv)
    order = orders[index]
    @order_repository.mark_as_delivered(order)
  end
end
