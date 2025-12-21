class Api::V1::Auth::SessionsController < ApplicationController
  def create
    @user = User.find_by(email: user_params[:email])

    if @user&.authenticate(user_params[:password])

      render json: { id: @user.id, token: JsonWebToken.encode(user_id: @user.id), email: @user.email }, status: :created
    else
      render json: { message: "Incorrect credentials" }, status: :unauthorized
    end
  end

  def destroy
    destroy_user_session
    render json: { message: "User succcessfully logged out" }, status: :ok
  end

  private

  def user_params
    params.permit(:email, :password)
  end
end
