class FlightsController < ApplicationController
  def index
    @departure_airport_options = Airport.all.map { |d| [ d.airport_code.upcase, d.id ] }
    @arrival_airport_options = Airport.all.map { |a| [ a.airport_code.upcase, a.id ] }
    @ticket_options = 10.times.map { |i| [ i + 1, i ] }
    @flight_time_options = Flight.all.map { |f| [ f.flight_time.to_fs(:long), f.id ] }
    @flight = Flight.new
  end
end
