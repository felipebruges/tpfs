class AssessmentsController < ApplicationController
  add_breadcrumb 'Valoraciones', :assessments_url
  before_action :get_assessment, only: %i[show edit update destroy]

  def index
    @assessments = Assessment.order(:created_at).page(params[:page]).per(params[:per])
  end

  # def show
  #   add_breadcrumb @assessment.full_name
  # end

  # def new
  #   @assessment = Assessment.new
  # end

  def create
    @assessment = Assessment.new(assessment_params)

    if @assessment.save
      redirect_to @assessment, notice: 'Valoración creada exitósamente.'
    else
      render action: 'new'
    end

    # if @session.save
    #   redirect_to(
    #     training_session_plan_path(assessment.session.plan),
    #     notice: 'Valoración creada exitósamente.'
    #   )
    # else
    #   redirect_to(
    #     training_session_plan_path(assessment.session.plan),
    #     error: 'No se puedo crear la Valoración.'
    #   )
    # end
  end

  def edit
    add_breadcrumb @assessment.title
    @edit_action = true
  end

  def update
    add_breadcrumb @assessment.title
    if @assessment.update_attributes(assessment_params)
      redirect_to @assessment, notice: 'Valoración actualizada exitósamente.'
    else
      render action: 'edit'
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
      :trainer_id,
      :training_session_id,
      :title,
      :description
    )
  end
end
