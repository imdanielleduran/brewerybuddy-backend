# app/services/importers/open_brewery_db.rb
# frozen_string_literal: true
require "json"
require "http"
require "bigdecimal"

module Importers
  class OpenBreweryDb
    API_BASE = "https://api.openbrewerydb.org/v1/breweries"

    # Usage: Importers::OpenBreweryDb.import(page: 1, per_page: 50)
    def self.import(page: 1, per_page: 50)
      response = HTTP.get(API_BASE, params: { page:, per_page: })
      raise "Failed to fetch breweries: #{response.status}" unless response.status.success?

      breweries = JSON.parse(response.to_s)
      upserted = 0

      breweries.each do |data|
        begin
          ext_id    = data["id"]
          ext_src   = "open_brewery_db"
          latitude  = parse_decimal(data["latitude"])
          longitude = parse_decimal(data["longitude"])

          Brewery.find_or_initialize_by(
            external_source: ext_src,
            external_id:     ext_id
          ).tap do |b|
            b.name         = data["name"]
            b.brewery_type = data["brewery_type"]
            b.phone        = data["phone"]
            b.website_url  = data["website_url"]
            b.street       = data["street"]
            b.city         = data["city"]
            # fallback to `state` if `state_province` is absent
            b.region       = data["state_province"] || data["state"]
            b.postal_code  = data["postal_code"]
            b.country      = data["country"]
            b.lat          = latitude
            b.lng          = longitude
            upserted += 1 if b.save!
          end
        rescue => e
          Rails.logger.warn("[OpenBreweryDb] Skipping record #{data['id'].inspect}: #{e.class} - #{e.message}")
          next
        end
      end

      upserted
    end

    def self.parse_decimal(value)
      return nil if value.nil? || value == ""
      BigDecimal(value.to_s)
    rescue ArgumentError
      nil
    end
  end
end
