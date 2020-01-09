class ClientsController < ApplicationController
  add_breadcrumb 'Clientes', :clients_url
  before_action :get_client, only: %i[show edit update destroy]

  def index
    @clients = Client.order(:created_at).page(params[:page]).per(params[:per])
  end

  def show
    add_breadcrumb @client.full_name
    @active = params[:active].present? ? params[:active] : 'info'
    @sessions = @client.sessions.order(:date_and_time)
    @plans = @client.plans.order(:expires_on)
    @assessments = @client.assessments.order('created_at desc')
  end

  def new
    @client = Client.new
  end

  def create
    @client = Client.new(client_params)

    if @client.save
      redirect_to @client, notice: 'Cliente creado exitósamente.'
    else
      render action: 'new'
    end
  end

  def edit
    add_breadcrumb @client.full_name
    @edit_action = true
  end

  def update
    add_breadcrumb @client.full_name
    if @client.update_attributes(client_params)
      redirect_to @client, notice: 'Cliente actualizado exitósamente.'
    else
      render action: 'edit'
    end
  end

  def destroy
    @client.destroy
    redirect_to clients_url, notice: 'Cliente eliminado exitósamente.'
  end

  private

  def get_client
    @client ||= Client.find(params[:id])
  end

  def client_params
    params.require(:client).permit(
      :first_names,
      :last_names,
      :email,
      :document_id,
      :phone,
      :health_provider
    )
  end
end
