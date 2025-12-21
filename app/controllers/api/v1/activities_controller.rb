class Api::V1::ActivitiesController < ApplicationController
  before_action :check_login
  before_action :set_activity, only: %i[ show update ]

  def create
    activity = @current_user.activities.new(activity_params)

    if activity.save
      render json: {
        message: "Activity created successfully",
        data: ActivitySerializer.new(activity).as_json
      },
      status: :created
    else
      render json: {
        message: "Failed to create activity",
        errors: activity.errors.full_messages
       },
       status: :unprocessable_entity
    end
  end

  def index
    activities = @current_user.activities.order(occured_at: :desc).map { |a|
        ActivitySerializer.new(a).as_json
    }

    render json: activities
  end

  def show
    render json: { activity: ActivitySerializer.new(@activity).as_json }
  end

  def update
      new_images = params[:activity][:images] if params[:activity][:images].present?
      update_params = activity_params.except(:images)

    if @activity.update(update_params)
      @activity.images.attach(new_images) if new_images.present?

      render json: {
        message: "Activity updated successfully",
        data: ActivitySerializer.new(@activity).as_json
      }, status: :ok
    else
      render json: {
        message: "Failed to update activity",
        errors: @activity.errors.full_messages
      }
    end
  end

  def destroy
    activity = @current_user.activities.find_by(id: params[:id])
    activity&.destroy

    render status: :no_content
  end

  def destroy_image
    activity = @current_user.activities.find(params[:id])
    image = activity.images.find_by(id: params[:image_id])

    if image.present?
      image.purge
      render json: { message: "Image deleted successfully" }, status: :ok
    else
      render json: { message: "Image not found" }, status: :not_found
    end

  rescue ActiveRecord::RecordNotFound
    render json: { message: "Image not found" }, status: :not_found
  end

  def destroy_all_images
    images = @activity.images
    images.purge_all
    render json: { message: "All images deleted successfully" }, status: :ok
  end

  private

  def set_activity
    @activity = @current_user.activities.find(params[:id])
  end

  def activity_params
    params.require(:activity).permit(
      :activity_type,
      :occured_at,
      :notes,
      details: {},
      images: [],
      )
  end
end
