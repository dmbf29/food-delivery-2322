require "csv"
require_relative "../models/meal"

class MealRepository
  def initialize(csv_filepath)
    @csv_filepath = csv_filepath
    @meals = []
    @next_id = 1
    load_csv if File.exist?(@csv_filepath)
  end

  def all
    @meals
  end

  def create(meal)
    # assign an id to the meal
    meal.id = @next_id
    @meals << meal
    @next_id += 1
    save_csv
  end

  def find(id)
    @meals.find do |meal|
      meal.id == id
    end
  end

  private

  def load_csv
    CSV.foreach(@csv_filepath, headers: :first_row, header_converters: :symbol) do |row|
      # change the data from the csv file from string to actual data type
      # p row
      row[:id] = row[:id].to_i # hash crud update
      row[:price] = row[:price].to_i # hash crud update
      # p row
      # create an instance of Meal
      meal = Meal.new(row)
      # p meal
      # Add the meal to the @meals array
      @meals << meal
    end
    @next_id = @meals.last.id + 1 unless @meals.empty?
  end

  def save_csv
    CSV.open(@csv_filepath, 'wb') do |csv|
      csv << ["id", "name", "price"]
      @meals.each do |meal|
        csv << [meal.id, meal.name, meal.price]
      end
    end
  end
end
