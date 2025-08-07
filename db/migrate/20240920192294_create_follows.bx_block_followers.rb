# This migration comes from bx_block_followers (originally 20230320073110)
# Protected File
class CreateFollows < ActiveRecord::Migration[6.0]
  def change
    create_table :bx_block_followers_follows do |t|
      t.belongs_to :account
      t.belongs_to :current_user
      t.string :curret_user_email
      t.string :current_user_first_name
      t.string :accout_first_name
      t.string :accout_email
      t.timestamps
      
    end
  end
end
