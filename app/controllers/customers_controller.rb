require_relative "../views/customer_view"

class CustomersController
  def initialize(customer_repository)
    @customer_repository = customer_repository
    @customer_view = CustomerView.new
  end

  def list
    # get the customers from the customer repo
    customers = @customer_repository.all # array of instances of customer
    # ask the view to display the customers
    @customer_view.display_customers(customers)
  end

  def add
    # ask the user what name for the customer and store it
    name = @customer_view.ask_for("name")
    # ask the user what address for the customer and store it
    address = @customer_view.ask_for("address")
    # create a customer
    customer = Customer.new(name: name, address: address)
    # ask the repository to store the customer
    @customer_repository.create(customer)
  end
end
