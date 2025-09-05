class ChangeBeersStyleDefaultToOther < ActiveRecord::Migration[7.2]
  def up
    change_column_default :beers, :style, from: 0, to: 116  # 116 = :other in your mapping
  end

  def down
    change_column_default :beers, :style, from: 116, to: 0
  end
end
