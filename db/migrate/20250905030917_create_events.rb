class CreateEvents < ActiveRecord::Migration[7.2]
  def change
    create_table :events do |t|
      t.references :eventable, polymorphic: true, null: false
      t.string :title
      t.text :description
      t.datetime :starts_at
      t.datetime :ends_at
      t.string :external_source
      t.string :external_id
      t.string :url

      t.timestamps
    end
  end
end
