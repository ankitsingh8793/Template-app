module BxBlockStorelocator
  class StoreLocatorsSerializer < BuilderBase::BaseSerializer
    attributes :id, :title, :area, :is_open, :full_address, :created_at, :updated_at
    attributes :latitude do |object|
        object.latitude.to_f
    end

    attributes :longitude do |object|
        object.longitude.to_f
    end
  end
end
