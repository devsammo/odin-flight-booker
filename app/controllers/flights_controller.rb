class FlightsController < ApplicationController
  def index
    @departure_airport_options = Airport.all.map { |d| [ d.airport_code, d.id ] }
    @arrival_airport_options = Airport.all.map { |a| [ a.airport_code, a.id ] }
    @ticket_options = 10.times.map { |i| [ i + 1, i ] }
    @flight_time_options = Flight.all.map { |f| [ f.flight_time, f.flight_time ] }

    if search_params_present?
      @number_of_passengers = params[:number_of_passengers]

      @flights = Flight.search(
        params[:departure_airport_id],
        params[:arrival_airport_id],
        params[:flight_time]
      )
    else
      @flights = []
    end
  end

  private
  def search_params_present?
    params[:departure_airport_id].present? &&
    params[:arrival_airport_id].present? &&
    params[:flight_time].present?
  end
end
