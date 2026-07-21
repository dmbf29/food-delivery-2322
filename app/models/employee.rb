class Employee
  attr_accessor :id
  attr_reader :username, :password

  def initialize(attributes = {})
    @id = attributes[:id] # integer
    @username = attributes[:username] # string
    @password = attributes[:password] # string
    @role = attributes[:role] # string
  end

  def manager?
    @role == 'manager'
  end

  def rider?
    !manager?
  end
end
# When i load my employee, i need to change any non-string values back to its original format
# p Employee.new(username: 'yusuke', role: 'driver')
