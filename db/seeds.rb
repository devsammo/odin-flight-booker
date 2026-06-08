# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Airport.create(airport_code: "LCY")
Airport.create(airport_code: "LHR")
Airport.create(airport_code: "BER")
Airport.create(airport_code: "YGO")
Airport.create(airport_code: "RMI")

Flight.create(departure_airport_id: 1, arrival_airport_id: 3, flight_time: DateTime.new(2026, 6, 7, 10, 00, 00), flight_duration: DateTime.new(2026, 6, 7, 2, 00, 00))
Flight.create(departure_airport_id: 1, arrival_airport_id: 5, flight_time: DateTime.new(2026, 6, 7, 9, 00, 00), flight_duration: DateTime.new(2026, 6, 7, 4, 00, 00))
Flight.create(departure_airport_id: 2, arrival_airport_id: 4, flight_time: DateTime.new(2026, 6, 7, 06, 00, 00), flight_duration: DateTime.new(2026, 6, 7, 2, 00, 00))
