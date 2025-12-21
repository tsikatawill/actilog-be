class ApplicationController < ActionController::API
  include Authenticable
  include ActionController::Cookies

  skip_before_action :verify_authenticity_token, raise: false
  rescue_from ActiveRecord::RecordNotFound, with: :not_found
  rescue_from ActiveRecord::RecordInvalid, with: :unprocessable_entity
  rescue_from JWT::ExpiredSignature, with: :handle_expired_session
  rescue_from JWT::DecodeError, with: :incorrect_credentials




  def home
    render json: { message: "Actilog is live 🔥" }
  end

  private

  def handle_expired_session
    render json: { message: "Session expired" }, status: :unauthorized
  end

  def incorrect_credentials
    render json: { message: "Incorrect credentials" }, status: :unauthorized
  end

  def unprocessable_entity(errors)
    render json: { message: "Record validation failed", errors: errors },
          status: :unprocessable_entity
  end

  def not_found
    render json: { message: "Record not found" }, status: :not_found
  end
end
