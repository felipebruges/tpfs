class TrainingSessionPlansController < ApplicationController
  add_breadcrumb 'Planes', :training_session_plans_url
  before_action :get_training_session_plan, only: %i[show edit update destroy]

  def index
    @plans = TrainingSessionPlan.order(:created_at).page(params[:page]).per(params[:per])
  end

  def show
    add_breadcrumb @plan.reference
  end

  def new
    @plan = TrainingSessionPlan.new(
      reference: "Plan ##{TrainingSessionPlan.count + 1}",
      expires_on: 1.month.from_now + 1.day
    )
  end

  def create
    @plan = TrainingSessionPlan.new(training_session_plan_params)

    if @plan.save
      redirect_to edit_training_session_plan_url(@plan),
        notice: 'Plan creado exitósamente. Ahora se pueden agregar Sesiones.'
    else
      render action: 'new'
    end
  end

  def edit
    add_breadcrumb @plan.reference
    @edit_action = true
  end

  def update
    add_breadcrumb @plan.reference
    if @plan.update_attributes(training_session_plan_params)
      redirect_to @plan, notice: 'Plan actualizado exitósamente.'
    else
      @edit_action = true
      render action: 'edit'
    end
  end

  def destroy
    @plan.destroy
    redirect_to training_session_plans_url, notice: 'Plan eliminado exitósamente.'
  end

  private

  def get_training_session_plan
    @plan ||= TrainingSessionPlan.find(params[:id])
  end

  def training_session_plan_params
    params.require(:training_session_plan).permit(
      :reference,
      :client_id,
      :trainer_id,
      :expires_on,
      :training_sessions_limit,
      :training_sessions_time,
      training_sessions_repeat_on: [],
      training_sessions_attributes: [
        :id,
        :training_session_plan_id,
        :date_and_time,
        :attendance
      ]
    )
  end
end
