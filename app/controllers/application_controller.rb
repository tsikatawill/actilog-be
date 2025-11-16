class ApplicationController < ActionController::API
  skip_before_action :verify_authenticity_token, raise: false
  include Authenticable

  def home
    render json: { message: "Actilog is live 🔥" }
  end
end
