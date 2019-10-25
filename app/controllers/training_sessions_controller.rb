class TrainingSessionsController < ApplicationController
  before_action :get_session

  def update
    if @session.update_attributes(training_session_params)
      redirect_to from_path, notice: 'Sesión actualizada exitósamente.'
    else
      redirect_to from_path, notice: 'No se pudo actualizar la Sesión.'
    end
  end

  private

  def get_session
    @session ||= TrainingSession.find(params[:id])
  end

  def training_session_params
    params.require(:training_session).permit(:attendance)
  end

  def from_path
    if request.referer.include?('plan')
      training_session_plan_url(@session.plan)
    elsif request.referer.include?('client')
      client_url(@session.plan.client)
    end
  end
end
