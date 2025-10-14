class AuthenticationController < ApplicationController
  before_action :redirect_if_authenticated, only: [:signin, :signup]
  
  def signin
    # Render signin form
  end

  def create_session
    @user = User.find_by(email: params[:email]&.downcase)
    
    if @user&.authenticate(params[:password])
      session[:user_id] = @user.id
      redirect_to dashboard_path, notice: "Signed in successfully!"
    else
      flash.now[:alert] = "Invalid email or password"
      render :signin, status: :unprocessable_entity
    end
  end

  def signup
    @user = User.new
  end

  def create_user
    @user = User.new(user_params)
    
    if @user.save
      session[:user_id] = @user.id
      redirect_to dashboard_path, notice: "Account created successfully!"
    else
      render :signup, status: :unprocessable_entity
    end
  end

  def destroy_session
    session[:user_id] = nil
    redirect_to root_path, notice: "Signed out successfully!"
  end
  
  private
  
  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
  
  def redirect_if_authenticated
    redirect_to root_path if current_user
  end
end
