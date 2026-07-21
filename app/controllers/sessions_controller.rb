require_relative '../views/session_view'

class SessionsController
  def initialize(employee_repository)
    @employee_repository = employee_repository
    @session_view = SessionView.new
  end

  def login
    # tell the session view to ask for username
    username = @session_view.ask_for('username')
    # tell the session view to ask for password
    password = @session_view.ask_for('password')
    # ask the employee repo for an employee with the username
    employee = @employee_repository.find_by_username(username)
    # if the password given matches the password of the employee
    if employee && employee.password == password
      #  tell view to display a welcome message
      @session_view.welcome(employee)
      return employee
    else
      # tell view to display wrong credentials
      @session_view.wrong_credentials
      login # start the login process again
    end
  end
end
