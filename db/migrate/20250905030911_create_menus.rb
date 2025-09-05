class CreateMenus < ActiveRecord::Migration[7.2]
  def change
    create_table :menus do |t|
      t.references :menuable, polymorphic: true, null: false
      t.string :name

      t.timestamps
    end
  end
end
