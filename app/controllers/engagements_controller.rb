# app/controllers/engagements_controller.rb
class EngagementsController < ApplicationController
  # before_action :authenticate_user!
  before_action :set_engagement, only: %i[show edit update destroy]
  before_action :set_client_options, only: %i[new edit create update]
  before_action :set_client, only: %i[new edit create update]

  def index
    @engagements = Engagement.includes(:client).order(code: :desc).page(params[:page])
  end

  def show; end

  def new
    # @engagement = Engagement.new
    # # Optional: pre-select client from URL param (e.g. /engagements/new?client_id=5)
    # @engagement.client_id = params[:client_id] if params[:client_id].present?
    # # app/controllers/engagements_controller.rb
    @engagement = @client.engagements.build(start_year: Date.today.year, status: "pending")
    @clients    = Client.order(:name)   # if you still need the dropdown
  end

  def edit; end

  def create
    @engagement = Engagement.new(engagement_params)

    if @engagement.save
      redirect_to @client, notice: "Engagement was successfully created. Code: #{@engagement.code}"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @engagement.update(engagement_params)
      redirect_to @client, notice: "Engagement was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @engagement.destroy
    redirect_to engagements_url, notice: "Engagement was successfully destroyed.", status: :see_other
  end

  private
  def set_client
    @client = Client.find(params[:client_id])
  end

  def set_engagement
    @engagement = Engagement.find(params[:id])
  end

  def set_client_options
    @clients = Client.order(:name)
  end

  def engagement_params
    params.require(:engagement).permit(
      :client_id,
      :engagement_type,
      :fees_charged,
      :reimbursement_billed,
      :description,
      :status
      # IMPORTANT: Do NOT permit :code, :sequence_number, :start_year
      #            → these are auto-generated in the model
    )
  end
end
