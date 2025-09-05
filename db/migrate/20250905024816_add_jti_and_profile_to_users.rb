# db/migrate/XXXX_add_jti_and_profile_to_users.rb
class AddJtiAndProfileToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :jti, :string, null: false, default: ""
    add_index  :users, :jti, unique: true

    add_column :users, :name, :string
    add_column :users, :role, :integer, null: false, default: 0
  end
end