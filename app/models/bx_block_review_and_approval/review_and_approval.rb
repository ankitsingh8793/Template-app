module BxBlockReviewAndApproval
  class ReviewAndApproval < ApplicationRecord
    enum approval_status: {"pending" => 0, "approved" => 1, "rejected" => 2}
# Protected Area Start
    belongs_to :account, class_name: "AccountBlock::Account"
    belongs_to :reviewable, polymorphic: true, optional: true

# Protected Area End
    ROLE_ADMIN = "admin"
    ROLE_BASIC = "basic"
  end
end
