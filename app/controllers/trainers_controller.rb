class TrainersController < ApplicationController
  add_breadcrumb 'Entrenadores', :trainers_url
  before_action :get_trainer, only: %i[show edit update destroy]

  def index
    @trainers = Trainer.order(:created_at).page(params[:page]).per(params[:per])
  end

  def show
    add_breadcrumb @trainer.full_name
  end

  def new
    @trainer = Trainer.new
  end

  def create
    @trainer = Trainer.new(trainer_params)

    if @trainer.save
      redirect_to @trainer, notice: 'Entrenador creado exitósamente.'
    else
      render action: 'new'
    end
  end

  def edit
    add_breadcrumb @trainer.full_name
    @edit_action = true
  end

  def update
    add_breadcrumb @trainer.full_name
    if @trainer.update_attributes(trainer_params)
      redirect_to @trainer, notice: 'Entrenador actualizado exitósamente.'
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
    @trainer ||= Trainer.find(params[:id])
  end

  def trainer_params
    params.require(:trainer).permit(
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
end
