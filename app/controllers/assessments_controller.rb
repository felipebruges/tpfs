class AssessmentsController < ApplicationController
  add_breadcrumb 'Valoraciones', :assessments_url
  before_action :get_assessment, only: %i[show edit update destroy]
  before_action :only_author_updates, only: %i[update destroy]

  def index
    @assessments = Assessment.order('created_at desc')
    load_possible_from
    load_possible_for
    apply_filters if params[:filter].present?
    @assessments = @assessments.page(params[:page]).per(params[:per])
  end

  def show
    add_breadcrumb @assessment.full_name
  end

  def create
    @assessment = Assessment.new(assessment_params)

    if @assessment.save
      redirect_to from_path, notice: 'Valoración creada exitósamente.'
    else
      redirect_to from_path, notice: 'No se pudo crear la Valoración.'
    end
  end

  def update
    if @assessment.update_attributes(assessment_params)
      redirect_to assessments_url, notice: 'Valoración actualizada exitósamente.'
    else
      redirect_to assessments_url, notice: 'No se pudo actualizar la Valoración.'
    end
  end

  def destroy
    @assessment.destroy
    redirect_to assessments_url, notice: 'Valoración eliminada exitósamente.'
  end

  private

  def get_assessment
    @assessment ||= Assessment.find(params[:id])
  end

  def assessment_params
    params.require(:assessment).permit(
      :client_id,
      :user_id,
      :training_session_id,
      :title,
      :description
    )
  end

  def from_path
    if request.referer.include?('plan')
      training_session_plan_url(@assessment.assessed.plan)
    elsif request.referer.include?('client')
      return clients_url if params[:assessment][:from_index] == true
      return client_url(@assessment.client, active: 'assessments') if @assessment.client_id.present?
      client_url(@assessment.assessed.plan.client, active: 'assessments')
    else
      root_url
    end
  end

  def only_author_updates
    if @assessment.author.id != current_user.id
      redirect_to assessments_url, notice: 'Acceso no autorizado'
    end
  end

  def load_possible_from
    @possible_from = @assessments.map(&:author).uniq.map do |author|
      OpenStruct.new(
        id: author.id,
        full_name: author.full_name,
        icon: author.trainer? ? 'user-ninja' : 'user-circle',
        path: assessments_path(filter: 'from', user: author.id)
      )
    end
  end

  def load_possible_for
    @possible_for = @assessments.map(&:assessed).uniq.map do |assessed|
      filter_params = assessed.class.to_s == 'Client' ?
                        { filter: 'for', client: assessed.id } :
                        { filter: 'for', session: assessed.id }
      OpenStruct.new(
        id: assessed.id,
        type: assessed.class.to_s,
        reference: assessed.reference,
        icon: assessed.class.to_s == 'Client' ? 'user' : 'calendar-day',
        path: assessments_path(filter_params)
      )
    end
  end

  def apply_filters
    case params[:filter]
    when 'from'
      if params[:user]
        @author = User.find_by(id: params[:user])
        filter_params = { user_id: params[:user] }
      end
    when 'for'
      if params[:client]
        @assessed = Client.find_by(id: params[:client])
        filter_params = { client_id: params[:client] }
      end
      if params[:session]
        @assessed = TrainingSession.find_by(id: params[:session])
        filter_params = { training_session_id: params[:session] }
      end
    end
    @assessments = @assessments.where(filter_params)
  end
end
