class CreateRatings < ActiveRecord::Migration[7.2]
  def change
    create_table :ratings do |t|
      t.references :user, null: false, foreign_key: true
      t.references :target, polymorphic: true, null: false
      t.integer :score
      t.text :body

      t.timestamps
    end
  end
end
