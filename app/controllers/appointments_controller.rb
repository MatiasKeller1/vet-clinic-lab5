class AppointmentsController < ApplicationController
  def index
    @appointments = Appointment.includes(:pet, :vet).order(date: :desc)
  end
  def show
    @appointment = Appointment.includes(:treatments, :vet, pet: :owner).find(params[:id])
  end
end
