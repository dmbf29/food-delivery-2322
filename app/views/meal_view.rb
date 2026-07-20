class MealView
  def display_meals(meals)
    if meals.empty?
      puts "No meals yet."
    else
      meals.each_with_index do |meal, index|
        puts "#{index + 1} - #{meal.name} - ¥#{meal.price}"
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
