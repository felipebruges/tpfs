class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  rescue_from ActiveRecord::RecordNotFound, with: :resource_not_found

  private

  def resource_not_found
    flash[:alert] = 'The requested resource was not found.'
    redirect_to controller: params[:controller], action: :index
  end
end
