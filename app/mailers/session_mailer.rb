class SessionMailer < ApplicationMailer
  def notify_client
    @plan = params[:plan]
    @site_url = 'https://trilogycolombia.com'
    attachments[ics_file_name] = { mime_type: 'application/ics', content: @plan.create_ics }
    mail to: @plan.client.email, subject: 'Invitación: Plan de entrenamiento'
  end

  def notify_trainer
    @plan = params[:plan]
    production_url = ENV['default_url_options_host'] || 'trilogycolombia.herokuapp.com'
    @site_url = "https://#{production_url}/plans/#{@plan.id}"
    attachments[ics_file_name] = { mime_type: 'application/ics', content: @plan.create_ics }
    mail to: @plan.trainer.email, subject: 'Invitación: Plan de entrenamiento'
  end

  private

  def ics_file_name
    'trilogy_' + @plan.reference.parameterize.underscore + '.ics'
  end
end
