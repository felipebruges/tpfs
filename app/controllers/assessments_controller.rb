class AssessmentsController < ApplicationController
  add_breadcrumb 'Valoraciones', :assessments_url
  before_action :get_assessment, only: %i[show edit update destroy]
  before_action :only_author_updates, only: %i[update destroy]

  def index
    @assessments = Assessment.order('created_at desc')
    @active = params[:active].present? ? params[:active] : 'index'
    @assessments = current_user.assessments.order('created_at desc') if @active == 'by_me'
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
end
