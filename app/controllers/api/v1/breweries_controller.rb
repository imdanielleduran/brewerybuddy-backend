# app/controllers/api/v1/breweries_controller.rb
module Api
  module V1
    class BreweriesController < ApplicationController
      before_action :authenticate_user!, only: [:create, :update, :favorite]
      before_action :set_brewery, only: [:show, :update, :beers, :ratings, :comments, :favorite]

      # -------- Collection --------
      def index
        breweries = Brewery.order(:name)
        render json: breweries.as_json(
          only: [:id, :name, :brewery_type, :city, :region, :country, :lat, :lng]
        )
      end

      # -------- Member --------
      def show
        beers = @brewery.beers.order(name: :asc).limit(params.fetch(:beers_limit, 12))
        rating_stats = @brewery.ratings_summary

        favorited =
          if current_user
            Favorite.where(
              user_id: current_user.id,
              target_type: "Brewery",
              target_id: @brewery.id
            ).exists?
          else
            false
          end

        render json: {
          brewery: brewery_json(@brewery),
          beers: beers.map { |b| beer_json(b) },
          meta: { ratings: rating_stats, favorited: favorited }
        }
      end

      def beers
        page = params.fetch(:page, 1).to_i
        per  = params.fetch(:per, 24).to_i.clamp(1, 100)

        scope = @brewery.beers.order(name: :asc)
        total = scope.count
        items = scope.offset((page - 1) * per).limit(per)

        render json: {
          beers: items.map { |b| beer_json(b) },
          pagination: {
            page:, per:, total:,
            total_pages: (total / per.to_f).ceil
          }
        }
      end

      def ratings
        page = params.fetch(:page, 1).to_i
        per  = params.fetch(:per, 10).to_i.clamp(1, 100)

        scope = @brewery.ratings.includes(:user).order(created_at: :desc)
        total = scope.count
        items = scope.offset((page - 1) * per).limit(per)

        render json: {
          ratings: items.map { |r| rating_json(r) },
          pagination: {
            page:, per:, total:,
            total_pages: (total / per.to_f).ceil
          }
        }
      end

      def comments
        page = params.fetch(:page, 1).to_i
        per  = params.fetch(:per, 10).to_i.clamp(1, 100)

        scope = @brewery.comments.includes(:user).order(created_at: :desc)
        total = scope.count
        items = scope.offset((page - 1) * per).limit(per)

        render json: {
          comments: items.map { |c| comment_json(c) },
          pagination: {
            page:, per:, total:,
            total_pages: (total / per.to_f).ceil
          }
        }
      end

      # POST /api/v1/breweries/:id/favorite
      # DELETE /api/v1/breweries/:id/favorite
      def favorite
        if request.delete?
          Favorite.where(
            user_id: current_user.id,
            target_type: "Brewery",
            target_id: @brewery.id
          ).delete_all
          render json: { favorited: false }
        else
          Favorite.find_or_create_by!(
            user_id: current_user.id,
            target_type: "Brewery",
            target_id: @brewery.id
          )
          render json: { favorited: true }
        end
      end

      # -------- Mutations --------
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

      # ---- JSON helpers ----
      def brewery_json(b)
        {
          id: b.id,
          name: b.name,
          brewery_type: b.try(:brewery_type),
          phone: b.try(:phone),
          website_url: b.try(:website_url),
          street: b.try(:street),
          city: b.try(:city),
          region: b.try(:region),
          postal_code: b.try(:postal_code),
          country: b.try(:country),
          lat: b.try(:lat),
          lng: b.try(:lng),
          external_source: b.try(:external_source),
          external_id: b.try(:external_id),
          address: (b.respond_to?(:address_one_line) ? b.address_one_line : [b.try(:street), b.try(:city), b.try(:region), b.try(:postal_code)].compact.join(", ")),
          created_at: b.created_at,
          updated_at: b.updated_at
        }.compact
      end

      def beer_json(beer)
        {
          id: beer.id,
          name: beer.name,
          style: beer.try(:style),
          abv: beer.try(:abv)&.to_f,
          ibu: beer.try(:ibu),
          description: beer.try(:description)
        }.compact
      end

      def rating_json(r)
        {
          id: r.id,
          value: r.score, # map DB column :score to API key :value
          user: {
            id: r.user_id,
            name: (r.user.respond_to?(:display_name) ? r.user.display_name : r.user.email)
          },
          created_at: r.created_at
        }
      end

      def comment_json(c)
        {
          id: c.id,
          body: c.body,
          user: {
            id: c.user_id,
            name: (c.user.respond_to?(:display_name) ? c.user.display_name : c.user.email)
          },
          created_at: c.created_at
        }
      end
    end
  end
end
