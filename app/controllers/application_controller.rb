class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  rescue_from ActiveRecord::RecordNotFound, with: :resource_not_found
  rescue_from ActiveRecord::InvalidForeignKey, with: :resource_not_deletable

  private

  def resource_not_found
    flash[:alert] = 'El recurso buscado no pudo ser encontrado.'
    redirect_to controller: params[:controller], action: :index
  end

  def resource_not_deletable
    flash[:alert] = 'El recurso no pudo ser eliminado porque está asociado con otro recurso existente.'
    redirect_to controller: params[:controller], action: :index
  end
end
