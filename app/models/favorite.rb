# app/models/favorite.rb
class Favorite < ApplicationRecord
  belongs_to :user
  belongs_to :target, polymorphic: true, touch: true

  # Compatibility helpers (no endless methods)
  def favoritable
    target
  end

  def favoritable=(v)
    self.target = v
  end
end
