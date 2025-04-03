# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'faker'

City.destroy_all
Dog.destroy_all
DogSitter.destroy_all
Stroll.destroy_all

cities = 10.times.map { City.create!(name: Faker::Address.city) }

dogs = 10.times.map do
  Dog.create!(
    name: Faker::Creature::Dog.name,
    race: Faker::Creature::Dog.breed,
    city_id: cities.sample
  )
end

dog_sitters = 10.times.map do
  DogSitter.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    city_id: cities.sample
  )
end

10.times do
  Stroll.create!(
    dog: dogs.sample,
    dog_sitter: dog_sitters.sample,
    city_id: cities.sample,
    date: Faker::Date.forward(days: 30) 
  )
end
