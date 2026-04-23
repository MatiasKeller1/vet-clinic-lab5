class VetsController < ApplicationController
  def index
    @vets = Vet.order(:last_name, :first_name)
  end
  def show
    @vet = Vet.includes(appointments: { pet: :owner }).find(params[:id])
  end
end
