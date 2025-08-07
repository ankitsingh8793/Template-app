module BxBlockStorelocator
  class StoreLocator < ApplicationRecord
    self.table_name = :bx_block_storelocator_store_locators
    validates :title, presence: true
    validates :area, presence: true
    validates :longitude, presence: true
    validates :latitude, presence: true
    validates :full_address, presence: true
  end
end
