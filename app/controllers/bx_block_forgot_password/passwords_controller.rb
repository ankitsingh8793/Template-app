module BxBlockForgotPassword
  class PasswordsController < ApplicationController
    def create
      if create_params[:token].present? && create_params[:new_password].present? && create_params[:email].present?
        begin
          token = BuilderJsonWebToken::JsonWebToken.decode(create_params[:token])
          puts "SECRET_KEY_BASE from controller: #{ENV['SECRET_KEY_BASE']}"
        rescue JWT::DecodeError
          return render json: {
            errors: [{ token: 'Invalid token' }],
          }, status: :bad_request
        end

        password_validation = AccountBlock::PasswordValidation.new(create_params[:new_password])
        unless password_validation.valid?
          return render json: {
            errors: [{ password: password_validation.errors.full_messages.first }],
          }, status: :unprocessable_entity
        end

        begin
          account = AccountBlock::Account.find_by!(email: create_params[:email])
        rescue ActiveRecord::RecordNotFound
          return render json: {
            errors: [{ account: 'Account not found with this email' }],
          }, status: :not_found
        end

        if account.update(password: create_params[:new_password])
          render json: { message: 'Password updated successfully' }, status: :ok
        else
          render json: {
            errors: [{ password: 'Password change failed' }],
          }, status: :unprocessable_entity
        end
      else
        render json: {
          errors: [{ base: 'Token, email, and new password are required' }],
        }, status: :unprocessable_entity
      end
    end

    private

    def create_params
      params.require(:data).permit(:email, :token, :new_password)
    end
  end
end
