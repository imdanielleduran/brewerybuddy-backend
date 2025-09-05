class CreateLocations < ActiveRecord::Migration[7.2]
  def change
    create_table :locations do |t|
      t.references :locatable, polymorphic: true, null: false
      t.string :street
      t.string :city
      t.string :region
      t.string :postal_code
      t.decimal :lat, precision: 10, scale: 6
      t.decimal :lng, precision: 10, scale: 6
      t.datetime :starts_at
      t.datetime :ends_at

      t.timestamps
    end
  end
end
