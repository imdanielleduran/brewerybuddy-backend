# app/controllers/api/v1/breweries_controller.rb
module Api
  module V1
    class BreweriesController < ApplicationController
      before_action :authenticate_user!, only: :create

      def index
        render json: Brewery.all
      end

      def show
        render json: Brewery.find(params[:id])
      end

      def create
        brewery = Brewery.new(brewery_params.merge(owner: current_user))
        if brewery.save
          render json: brewery, status: :created
        else
          render json: { errors: brewery.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def brewery_params
        params.require(:brewery).permit(:name, :about)
      end
    end
  end
end
