module BxBlockFollowers
  class Follow < BxBlockFollowers::ApplicationRecord
    self.table_name = :bx_block_followers_follows
    validates :account_id, presence: true #, allow_blank: false
    validates :current_user_id, presence: true

    def self.policy_class
      FollowerPolicy
    end
  end
end
