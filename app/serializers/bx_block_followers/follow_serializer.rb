module BxBlockFollowers
  class FollowSerializer < BuilderBase::BaseSerializer
    include FastJsonapi::ObjectSerializer
    attributes *[
        :id,
        :current_user_id,
        :account_id,
        :created_at,
        :updated_at,
    ]

    attribute :account_first_name do |object, params|
      id = params[:type] == "following" ? "account_id" : "current_user_id"
      AccountBlock::Account.find_by(id: object.send(id.to_sym))&.full_name
    end

    attribute :account_email do |object, params| 
      id = params[:type] == "following" ? "account_id" : "current_user_id"
      AccountBlock::Account.find_by(id: object.send(id.to_sym))&.email
    end
  end
end
