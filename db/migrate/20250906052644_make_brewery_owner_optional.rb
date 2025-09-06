class MakeBreweryOwnerOptional < ActiveRecord::Migration[7.2]
  def change
    change_column_null :breweries, :owner_id, true
  end
end