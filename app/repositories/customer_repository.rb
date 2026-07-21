require "csv"
require_relative "../models/customer"

class CustomerRepository
  def initialize(csv_filepath)
    @csv_filepath = csv_filepath
    @customers = []
    @next_id = 1
    load_csv if File.exist?(@csv_filepath)
  end

  def all
    @customers
  end

  def create(customer)
    # assign an id to the customer
    customer.id = @next_id
    @customers << customer
    @next_id += 1
    save_csv
  end

  def find(id)
    @customers.find do |customer|
      customer.id == id
    end
  end

  private

  def load_csv
    CSV.foreach(@csv_filepath, headers: :first_row, header_converters: :symbol) do |row|
      # change the data from the csv file from string to actual data type
      # p row
      row[:id] = row[:id].to_i # hash crud update
      # p row
      # create an instance of Customer
      customer = Customer.new(row)
      # p customer
      # Add the customer to the @customers array
      @customers << customer
    end
    @next_id = @customers.last.id + 1 unless @customers.empty?
  end

  def save_csv
    CSV.open(@csv_filepath, 'wb') do |csv|
      csv << ["id", "name", "address"]
      @customers.each do |customer|
        csv << [customer.id, customer.name, customer.address]
      end
    end
  end
end
