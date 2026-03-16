# app/controllers/clients_controller.rb
class ClientsController < ApplicationController
  # before_action :authenticate_user!
  before_action :set_client, only: %i[show edit update destroy]
  before_action :set_engagement, only: %i[show]

  def index
    # @clients = Client.order(:name).page(params[:page])
      @clients = Client.order(:name)
      @engagement_counts = Engagement.group(:client_id).count
  end

  def show; end

  def new
    @client = Client.new
  end

  def edit; end

  def create
    @client = Client.new(client_params)

    if @client.save
      redirect_to clients_path, notice: "Client was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @client.update(client_params)
      redirect_to clients_path, notice: "Client was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @client.destroy
    redirect_to clients_url, notice: "Client was successfully destroyed.", status: :see_other
  end

  private
  def set_engagement
    @engagements = @client.engagements.all
  end

  def set_client
    @client = Client.find(params[:id])
  end

  def client_params
    params.require(:client).permit(
      :name,
      :address,
      :contact_email,
      :contact_person,
      :phone,
      :tin,
      :vrn
    )
  end
end
