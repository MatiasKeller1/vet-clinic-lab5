class OwnersController < ApplicationController
  def index
    @owners = Owner.includes(:pets).order(:last_name, :first_name)
  end
  def show
    @owner = Owner.includes(:pets).find(params[:id])
  end
end
