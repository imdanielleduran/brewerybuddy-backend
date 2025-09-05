# app/controllers/api/v1/beers_controller.rb
module Api
  module V1
    class BeersController < ApplicationController
      # public reads
      skip_before_action :authenticate_user!, only: [:index, :show]
      # JWT required for create
      before_action :authenticate_user!, only: [:create]

      def index
        beers = Beer.includes(:brewery).order(created_at: :desc)
        render json: serialize(beers)
      end

      def show
        render json: serialize(Beer.includes(:brewery).find(params[:id]))
      end

      def create
        # Ensure the current user owns the brewery they’re adding to
        brewery = Brewery.find(beer_params[:brewery_id])
        unless brewery.owner_id == current_user.id
          return render json: { error: "forbidden" }, status: :forbidden
        end

        beer = brewery.beers.new(beer_params)  # style string works with Rails enums

        if beer.save
          render json: serialize(beer), status: :created
        else
          render json: { errors: beer.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      # keep the JSON shape consistent for index/show/create
      def serialize(record_or_relation)
        if record_or_relation.is_a?(ActiveRecord::Relation) || record_or_relation.is_a?(Array)
          record_or_relation.as_json(
            only: [:id, :name, :abv, :ibu, :description, :icon, :likes_count, :favorites_count, :ratings_count, :comments_count, :created_at],
            methods: [:style],
            include: { brewery: { only: [:id, :name] } }
          )
        else
          record_or_relation.as_json(
            only: [:id, :name, :abv, :ibu, :description, :icon, :likes_count, :favorites_count, :ratings_count, :comments_count, :created_at],
            methods: [:style],
            include: { brewery: { only: [:id, :name] } }
          )
        end
      end

      def beer_params
        params.require(:beer).permit(:brewery_id, :name, :style, :abv, :ibu, :description, :icon)
      end
    end
  end
end
