class AuthenticationController < ApplicationController
  def signin
    # Render signin form
  end

  def create_session
    # Handle signin form submission
    # For now, just redirect to home with a success message
    redirect_to root_path, notice: "Signed in successfully!"
  end

  def signup
    # Render signup form
  end

  def create_user
    # Handle signup form submission
    # For now, just redirect to home with a success message
    redirect_to root_path, notice: "Account created successfully!"
  end

  def destroy_session
    # Handle signout
    redirect_to root_path, notice: "Signed out successfully!"
  end
end
