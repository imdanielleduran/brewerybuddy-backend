# frozen_string_literal: true
namespace :import do
  desc "Import breweries from OpenBreweryDB"
  task breweries: :environment do
    puts "Importing breweries..."
    count = Importers::OpenBreweryDb.import(page: 1, per_page: 50)
    puts "Imported/updated #{count} breweries."
  end
end