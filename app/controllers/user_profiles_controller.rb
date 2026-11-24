class UserProfilesController < ApplicationController
  before_action :set_user_profile, only: %i[ show edit update ]

  # GET /user_profile
  def show
  end

  # GET /user_profile/edit
  def edit
  end

  # PATCH/PUT /user_profile
  def update
    if @user_profile.update(user_profile_params)
      redirect_to user_profile_path, notice: "Profile was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  private
    def set_user_profile
      @user_profile = current_user.user_profile || current_user.build_user_profile
    end

    def user_profile_params
      params.require(:user_profile).permit(:profile_picture, :first_name, :last_name, :description)
    end
end
