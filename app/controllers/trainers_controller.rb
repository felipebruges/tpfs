class TrainersController < ApplicationController
  add_breadcrumb 'Entrenadores', :trainers_url
  before_action :get_trainer, only: %i[show edit update destroy]
  before_action :restrict_trainers, only: %i[new create destroy]

  def index
    @trainers = User.trainer.order(:created_at).page(params[:page]).per(params[:per])
  end

  def show
    add_breadcrumb @trainer.full_name
  end

  def new
    @trainer = User.trainer.new
  end

  def create
    @trainer = User.trainer.new(trainer_params)

    if @trainer.save
      redirect_to trainer_url(@trainer), notice: 'Entrenador creado exitósamente.'
    else
      render action: 'new'
    end
  end

  def edit
    trainer_can_self_edit
    add_breadcrumb @trainer.full_name
    @edit_action = true
  end

  def update
    trainer_can_self_edit
    add_breadcrumb @trainer.full_name
    if @trainer.update_attributes(trainer_params)
      redirect_to trainer_url(@trainer), notice: 'Entrenador actualizado exitósamente.'
    else
      @edit_action = true
      render action: 'edit'
    end
  end

  def destroy
    @trainer.destroy
    redirect_to trainers_url, notice: 'Entrenador eliminado exitósamente.'
  end

  private

  def get_trainer
    @trainer ||= User.trainer.find(params[:id])
  end

  def trainer_params
    params.require(:user).permit(
      :first_names,
      :last_names,
      :email,
      :document_id,
      :phone,
      :password,
      :password_confirmation,
      trainer_references_attributes: [
        :id,
        :first_names,
        :last_names,
        :phone,
        :kind,
        :_destroy
      ]
    )
  end

  def restrict_trainers
    if current_user.trainer?
      permission_bounce
    end
  end

  def trainer_can_self_edit
    unless helpers.current_user_can_update_trainer?(@trainer)
      permission_bounce
    end
  end

  def permission_bounce
    redirect_to trainers_url, notice: 'Acceso no autorizado'
  end
end
