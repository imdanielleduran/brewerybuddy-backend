class CreateBeers < ActiveRecord::Migration[7.2]
  def change
    create_table :beers do |t|
      t.references :brewery, null: false, foreign_key: true

      t.string  :name,  null: false
      t.integer :style, null: false, default: 0

      t.decimal :abv, precision: 4, scale: 2   # 0.00–99.99
      t.decimal :ibu, precision: 6, scale: 2   # up to 9999.99 if needed

      t.text    :description
      t.string  :icon

      t.integer :likes_count,     null: false, default: 0
      t.integer :favorites_count, null: false, default: 0
      t.integer :ratings_count,   null: false, default: 0
      t.integer :comments_count,  null: false, default: 0

      t.timestamps
    end

    # Helpful indexes
    add_index :beers, :style
    add_index :beers, [:brewery_id, :name]

    # Data integrity constraints
    add_check_constraint :beers, "abv IS NULL OR (abv >= 0 AND abv <= 100)", name: "beers_abv_range"
    add_check_constraint :beers, "ibu IS NULL OR ibu >= 0",                  name: "beers_ibu_nonneg"
  end
end
