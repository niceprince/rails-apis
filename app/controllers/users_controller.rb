class UsersController < ApplicationController
  def index
    user = User.all
    render json: user, status: :ok
  end

  def create
    @user = User.new(user_params)

    if @user.save
      render json: @user, status: :ok
    else
      render json: @user.errors, status: :unproccessable_entity
    end

  end

  def update
    user = User.find(params[:id])

    updated_user = user.update(user_params)

    if(updated_user)
      render json: user, status: :ok
    else
      render json: updated_user, status: :unproccessable_entity
    end
  end

  def destroy
    user = User.find(params[:id])

    if(user.destroy)
      render json: { message: "User has been deleted successfully!", deleted_user: user }, status: :ok
    else
      render json: { message: "Something went wrong", errors: user.errors }, status: :unproccessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:first_name, :last_name, :age, :email, :contact)
  end
end
