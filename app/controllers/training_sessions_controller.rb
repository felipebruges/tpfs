class TrainingSessionsController < ApplicationController
  def update
    @session ||= TrainingSession.find(params[:id])
    if @session.update_attributes(training_session_params)
      redirect_to training_session_plan_path(@session.plan), notice: 'Sesión actualizada exitósamente.'
    else
      redirect_to training_session_plan_path(@session.plan), error: 'No se puedo actualizar la Sesión.'
    end
  end

  private

  def training_session_params
    params.require(:training_session).permit(:attendance)
  end
end
