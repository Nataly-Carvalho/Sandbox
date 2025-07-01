class UserController < ApplicationController
  def index
   authorize User
    @users = policy_scope(User).order(created_at: :desc)
    render json: @users.map { |user| UserSerializer.call(user) }
  end

  def show
    authorize user
    render json: UserSerializer.call(@user)
  end

  def create
    authorize User
    @user = User.create!(user_params)
    render json: UserSerializer.call(@user), status: :created
  end

  def update
    authorize user
    user.update!(user_params)
    render json: UserSerializer.call(user), status: :ok
  end

  def destroy
    authorize user
    @user.destroy!
    head :no_content
  end

  private

  def user
    @user ||= User.find(params[:id])
    authorize @user
  end

  def user_params
    params.require(:user).permit(
      :email,
      :password,
      :password_confirmation,
      :first_name,
      :last_name,
      :is_admin,
      :username,
      :phone_number
)
  end
end
