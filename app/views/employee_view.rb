class EmployeeView
  def display_employees(employees)
    if employees.empty?
      puts "No employees yet."
    else
      employees.each_with_index do |employee, index|
        puts "#{index + 1} - #{employee.username}"
      end
    end
  end

  def ask_for(thing)
    puts "What's the #{thing}?"
    gets.chomp
  end

  #   def ask_for_price
  #   puts "What's the price?"
  #   gets.chomp
  # end
end
