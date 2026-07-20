require_relative "../views/meal_view"

class MealsController
  def initialize(meal_repository)
    @meal_repository = meal_repository
    @meal_view = MealView.new
  end

  def list
    # get the meals from the meal repo
    meals = @meal_repository.all # array of instances of meal
    # ask the view to display the meals
    @meal_view.display_meals(meals)
  end

  def add
    # ask the user what name for the meal and store it
    name = @meal_view.ask_for("name")
    # ask the user what price for the meal and store it
    price = @meal_view.ask_for("price")
    # create a meal
    meal = Meal.new(name: name, price: price)
    # ask the repository to store the meal
    @meal_repository.create(meal)
  end
end
