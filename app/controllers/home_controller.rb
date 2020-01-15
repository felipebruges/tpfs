class HomeController < ApplicationController
  add_breadcrumb 'Sesiones agendadas', :root_url

  def index
    @sessions = TrainingSession.order(:date_and_time)
  end
end
