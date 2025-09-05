class CreateMenuItems < ActiveRecord::Migration[7.2]
  def change
    create_table :menu_items do |t|
      t.references :menu, null: false, foreign_key: true
      t.references :beer, null: false, foreign_key: true
      t.string  :name,      null: false
      t.text :description
      t.integer :price_cents
      t.string  :currency,  default: "USD"
      t.integer :size_ml
      t.integer :size_oz
      t.boolean :available, default: true, null: false

      t.timestamps
    end
  end
end
