 # app/controllers/api/v1/breweries_controller.rb
module Api
  module V1
    class BreweriesController < ApplicationController
      # Devise (incl. devise-jwt) provides this:
      before_action :authenticate_user!, only: [:create, :update]
      before_action :set_brewery, only: [:show, :update]

      def index
        breweries = Brewery.order(:name)
        render json: breweries.as_json(
          only: [:id, :name, :brewery_type, :city, :region, :country, :lat, :lng]
        )
      end

      def show
        render json: @brewery.as_json(
          only: [:id, :name, :brewery_type, :phone, :website_url, :street, :city, :region, :postal_code, :country, :lat, :lng, :external_source, :external_id]
        )
      end

      def create
        brewery = Brewery.new(brewery_params)
        brewery.owner_id ||= current_user&.id

        if brewery.save
          render json: brewery, status: :created
        else
          render json: { errors: brewery.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        head :forbidden and return if @brewery.owner_id.present? && @brewery.owner_id != current_user&.id

        if @brewery.update(brewery_params)
          render json: @brewery
        else
          render json: { errors: @brewery.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def set_brewery
        @brewery = Brewery.find(params[:id])
      end

      def brewery_params
        params.require(:brewery).permit(
          :name, :brewery_type, :phone, :website_url,
          :street, :city, :region, :postal_code, :country,
          :lat, :lng, :external_source, :external_id, :owner_id
        )
      end
    end
  end
end
