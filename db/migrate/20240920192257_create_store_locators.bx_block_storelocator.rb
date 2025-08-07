# This migration comes from bx_block_storelocator (originally 20230320075007)
class CreateStoreLocators < ActiveRecord::Migration[6.0]
    def change
		create_table :bx_block_storelocator_store_locators do |t|
			t.string :title
		    t.string :area
		    t.string :longitude
		    t.string :latitude
		    t.boolean :is_open, default: true
		    t.string :full_address
		    t.timestamps
		end
    end
end