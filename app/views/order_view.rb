class OrderView
  def display_orders(orders)
    if orders.empty?
      puts "No orders yet."
    else
      orders.each_with_index do |order, index|
        puts "#{index + 1}.) Meal: #{order.meal.name} ¥#{order.meal.price}"
        puts "Customer: #{order.customer.name} #{order.customer.address}"
        puts "Rider: #{order.employee.username}"
        puts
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
