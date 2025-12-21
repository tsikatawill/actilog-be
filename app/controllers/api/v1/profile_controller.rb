class Api::V1::ProfileController < ApplicationController
  before_action :check_login

  def index
    user = @current_user

    render json: {
      email: user.email,
      name: user.name
    },
    status: :ok
  end
end
