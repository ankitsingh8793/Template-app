module BxBlockStorelocator
  class StoreLocatorsController < ApplicationController
   	before_action :load_store_locator, only: [:update, :show, :destroy]
  	def index
      store_locators = BxBlockStorelocator::StoreLocator.all
      if store_locators.present?
        serializer = BxBlockStorelocator::StoreLocatorsSerializer.new(store_locators, meta: { message: "store locators found successfully" })
        render json: serializer.serializable_hash, status: :ok
      else
        render json: {errors: [
                  {message: "No store locators exists"},
                ]}, status: :unprocessable_entity and return
      end
  	end

  	def create
  		store_locator = BxBlockStorelocator::StoreLocator.new(store_locator_params)
  		if store_locator.save
        serializer = BxBlockStorelocator::StoreLocatorsSerializer.new(store_locator, meta: { message: "store locator created successfully"})
        render json: serializer.serializable_hash,
            status: :ok
  		else
  			render json: {errors: [
                  {message: "store locator doesn't created"},
                ]}, status: :unprocessable_entity and return
  		end
    end

    def update
      if @store_locator.update(store_locator_params)
        serializer = BxBlockStorelocator::StoreLocatorsSerializer.new(@store_locator, meta: { message: "store locator updated successfully" })
        render json: serializer.serializable_hash,
            status: :ok
      else
        render json: {errors: [
                  {message: "store locator doesn't updated"},
                ]}, status: :unprocessable_entity and return
      end
    end

    def show
      serializer = BxBlockStorelocator::StoreLocatorsSerializer.new(@store_locator, meta: { message: "store locator found successfully"})
      render json: serializer.serializable_hash,
             status: :ok
    end

    def destroy
      if @store_locator.destroy
        render json: {success: [
                  {message: "store locator deleted"},
                ]}, status: :ok and return
      else
        render json: {errors: [
                  {message: "store locator doesn't deleted"},
                ]}, status: :unprocessable_entity and return
      end
    end

    def search
      store_locator =  BxBlockStorelocator::StoreLocator.where("area LIKE :search OR title LIKE :search OR full_address LIKE :search", search: "%#{params[:search]}%")
      if store_locator.present?
        render json: BxBlockStorelocator::StoreLocatorsSerializer.new(store_locator).serializable_hash, status: :ok
      else
        render json: {message: "store_locator not found"}
      end
    end

    private

    def store_locator_params
      params.require(:store_locator).permit(
        :title, :area, :longitude, :latitude, :is_open, :full_address)
    end

    def load_store_locator
    	@store_locator = StoreLocator.find_by_id(params[:id])
    	unless @store_locator.present?
    		render json: {errors: [
                {message: "store locator with id #{params[:id]} doesn't exists"},
              ]}, status: :unprocessable_entity and return
    	end
    end
  end
end

