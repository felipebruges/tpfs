class Plans::NotificationsController < ApplicationController
  before_action :get_plan

  def create
    begin
      if notification_params[:recipients].include?('client')
        SessionMailer.with(plan: @plan).notify_client.deliver_now
      end
      if notification_params[:recipients].include?('trainer')
        SessionMailer.with(plan: @plan).notify_trainer.deliver_now
      end
      message = 'Notificación enviada.'
    rescue StandardError => e
      puts "ERROR: #{e.message}"
      puts e.backtrace.join("\n")
      message = 'No se pudo enviar la notificación.'
    end
    redirect_to training_session_plan_url(@plan), notice: message
  end

  private

  def get_plan
    @plan ||= TrainingSessionPlan.find(params[:training_session_plan_id])
  end

  def notification_params
    params.require(:notification).permit(recipients: [])
  end
end
