# app/models/rating.rb
class Rating < ApplicationRecord
  belongs_to :user
  # Your table columns are target_type/target_id
  belongs_to :target, polymorphic: true, touch: true

  # DB column is :score (1..5)
  validates :score, inclusion: { in: 1..5 }

  scope :for_brewery, ->(brewery_id) {
    where(target_type: "Brewery", target_id: brewery_id)
  }

  # Optional compatibility helpers (NO endless methods)
  def rateable
    target
  end

  def rateable=(v)
    self.target = v
  end

  def value
    score
  end

  def value=(v)
    self.score = v
  end
end
