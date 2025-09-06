class AddSourceToBreweries < ActiveRecord::Migration[7.2]
  def change
    add_column :breweries, :external_source, :string, null: false, default: "open_brewery_db"
    add_column :breweries, :external_id,     :string
    add_column :breweries, :phone,           :string
    add_column :breweries, :website_url,     :string
    add_column :breweries, :brewery_type,    :string

    add_column :breweries, :street,      :string
    add_column :breweries, :city,        :string
    add_column :breweries, :region,      :string
    add_column :breweries, :postal_code, :string
    add_column :breweries, :country,     :string

    add_column :breweries, :lat, :decimal, precision: 10, scale: 6
    add_column :breweries, :lng, :decimal, precision: 10, scale: 6

    add_index :breweries, [:external_source, :external_id], unique: true, name: "idx_breweries_source_id"
  end
end
