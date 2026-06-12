class BookingsController < ApplicationController
  def new
    @flight = Flight.find_by(params[:flight_id])
    @booking = Booking.new(flight: @flight)

    params[:number_of_passengers].to_i.times do
      @booking.passengers.build
    end
  end

  def create
    @booking = Booking.new(booking_params)
    @flight = @booking.flight

    if @booking.save
      redirect_to :booking_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @booking = Booking.find_by(params[:id])
  end

  private
  def booking_params
    params.expect(booking: [ :flight_id, passengers_attributes: [ :name, :email ] ])
  end
end
