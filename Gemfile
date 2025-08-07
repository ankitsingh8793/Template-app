source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '2.6.5'

# Bundle edge Rails instead: gem 'rails', github: 'rails/rails'
# Use postgresql as the database for Active Record
gem 'pg', '>= 0.18', '< 2.0'
# Use Puma as the app server
gem 'puma', '~> 4.1'
# Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
# gem 'jbuilder', '~> 2.7'
# Use Active Model has_secure_password
# gem 'bcrypt', '~> 3.1.7'

# Use Active Storage variant
# gem 'image_processing', '~> 1.2'

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin AJAX possible

group :development, :test do
  # Call 'byebug' anywhere in the code to stop execution and get a debugger console
  gem 'byebug', platforms: [:mri, :mingw, :x64_mingw]
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw, :jruby]
gem 'bx_block_login-3d0582b5', '3.0.0', require: 'bx_block_login'
gem 'bx_block_forgot_password-4de8968b', '3.0.0', require: 'bx_block_forgot_password'
gem 'account_block', '3.0.0', require: 'account_block'
gem 'bx_block_sms', '1.1.1', require: 'bx_block_sms'
gem 'bx_block_categories-acd0763f', '3.0.0', require: 'bx_block_categories'
gem 'bx_block_catalogue-0e5da613', '3.0.0', require: 'bx_block_catalogue'
gem 'bx_block_storelocator', '3.0.0', require: 'bx_block_storelocator'
gem 'bx_block_profile', '3.0.0', require: 'bx_block_profile'
gem 'bx_block_followers-ea7cb581', '3.0.0', require: 'bx_block_followers'
gem 'bx_block_roles_permissions-c50949d0', '3.0.0', require: 'bx_block_roles_permissions'
gem 'bx_block_custom_form-63cd533b', '3.0.0', require: 'bx_block_custom_form'
gem 'bx_block_advanced_search-23b25188', '3.0.0', require: 'bx_block_advanced_search'
gem 'bx_block_content_management', '3.0.0', require: 'bx_block_content_management'
gem 'bx_block_productdescription', '3.0.0', require: 'bx_block_productdescription'
gem 'bx_block_settings-5412d427', '3.0.0', require: 'bx_block_settings'
gem 'bx_block_reviews', '3.0.0', require: 'bx_block_reviews'
gem 'bx_block_address-07f1bf4f', '3.0.0', require: 'bx_block_address'
gem 'bx_block_appointment_management-eb816fd3', '3.0.0', require: 'bx_block_appointment_management'
gem 'bx_block_location-99004202', '0.0.10', require: 'bx_block_location'
gem 'bx_block_profile_lite', '3.0.0', require: 'bx_block_profile'
gem 'bx_block_profile_bio', '3.0.0', require: 'bx_block_profile_bio'
gem 'bx_block_custom_user_subs', '0.0.9'
gem 'bx_block_admin', '3.0.0', require: 'bx_block_admin'
gem 'bx_block_inapppurchasing', '0.2.0'
gem 'bx_block_bulk_uploading', '3.0.0', require: 'bx_block_bulk_uploading'
gem 'bx_block_navmenu-1cdc25a4', '3.0.0', require: 'bx_block_navmenu'
gem 'builder_base', '1.6.1'
group :development, :test do
    gem 'rspec-sonarqube-formatter', '1.5.0'
    gem 'rspec-rails', '5.1.2'
    gem 'simplecov', '0.17.0'
    gem 'factory_bot_rails', '6.2.0'
end

group :test do
  gem 'mock_redis', '0.34.0'
end

gem 'sidekiq_alive'
gem 'sidekiq', '~> 6.1.0'

gem "yabeda-prometheus"    # Base
gem "yabeda-rails"         #API endpoint monitoring
gem "yabeda-http_requests" #External request monitoring
gem "yabeda-puma-plugin"
gem 'yabeda-sidekiq'

gem 'bx_block_cors'
# Builder analytics
gem 'bx_block_analytics'
gem 'bx_block_builder_analytics'
gem 'devise'
gem 'sassc-rails'
gem 'activeadmin'
gem 'active_admin_role'
gem 'activeadmin_json_editor'
gem 'active_admin_datetimepicker'
gem 'will_paginate'
# gem 'kaminari'
gem 'rack-cors'
gem 'activestorage-validator'
gem 'bx_block_account_groups', '3.0.0', require: 'bx_block_account_groups'
gem 'bx_block_terms_and_conditions', '3.0.0', require: 'bx_block_terms_and_conditions'
gem 'bx_block_review_and_approval', '3.0.0', require: 'bx_block_review_and_approval'
gem 'bx_block_like', '3.0.0', require: 'bx_block_like'
gem 'bx_block_posts-3dc5b993', '3.0.0', require: 'bx_block_posts'
gem 'bx_block_comments-568532a5', '3.0.0', require: 'bx_block_comments'
gem 'bx_block_push_notifications-c0f9e9b7', '3.0.0', require: 'bx_block_push_notifications'
gem 'bx_block_email_notifications', '3.0.0', require: 'bx_block_email_notifications'
gem 'bx_block_contentflag', '3.0.0', require: 'bx_block_contentflag'
gem 'dotenv-rails', groups: [:development, :test]
gem 'mini_magick'
gem "activestorage", require: "active_storage/engine"