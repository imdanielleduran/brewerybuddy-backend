class CreateFoodTrucks < ActiveRecord::Migration[7.2]
  def change
    create_table :food_trucks do |t|
      t.references :owner, null: false, foreign_key: { to_table: :users }
      t.string  :name, null: false
      t.text    :about
      t.integer :likes_count,     default: 0, null: false
      t.integer :favorites_count, default: 0, null: false
      t.integer :ratings_count,   default: 0, null: false
      t.integer :comments_count,  default: 0, null: false
      t.timestamps
    end
  end
end
