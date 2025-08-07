module BxBlockNotifications
  class Notification < ApplicationRecord
    self.table_name = :notifications
# Protected Area Start
    belongs_to :account , class_name: 'AccountBlock::Account'

# Protected Area End
    validates :headings, :contents, :account_id, presence: true, allow_blank: false
  end
end
