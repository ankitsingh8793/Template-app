Rails.application.routes.draw do
  get "/healthcheck", to: proc { [200, {}, ["Ok"]] }
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  namespace :account_block do
    resources :accounts, only: [:create, :index] do
        collection do
        get :show_profile      
        post :update_profile     
      end
    end
  end
  
  namespace :bx_block_login do
    resources :logins, only: [:create]
  end

  namespace :bx_block_forgot_password do
    resources :otps, only: [:create]
  end

  post "/forgot_password/passwords", to: "bx_block_forgot_password/passwords#create"
   post "/bx_block_forgot_password/otp_confirmations", to: "bx_block_forgot_password/otp_confirmations#create"
end
