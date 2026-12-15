class UsersController < ApplicationController
    skip_before_action :authorize, only: [:create]
    def index
        render json: User.all
    end

    def show
        user = User.find_by(id: session[:user_id])
        if user 
            render json: {
                id: user.id,
                email: user.email,
                first_name: user.first_name,
                last_name: user.last_name,
                admin: user.admin}, status: :ok
        else
            render json: {error: "Not Authorized"},
                    status: :unathorized
        end
    end

    def create 
        user = User.new(user_params)
        if user.save
            session[:user_id] = user.id
            render json: {
                id: user.id,
                email: user.email,
                first_name: user.first_name,
                last_name: user.last_name,
                admin: user.admin}, status: :created
        else
            render json: {errors: user.errors.full_messages}, status: :uprocessable_entiry
        end
    end
    def user_params
        params.require(:user).permit(
            :first_name,
            :last_name,
            :email,
            :password,
            :password_confirmation
        )
    end
end
