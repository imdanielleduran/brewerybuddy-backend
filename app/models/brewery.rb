# app/models/brewery.rb
class Brewery < ApplicationRecord
  has_many :beers, dependent: :destroy

  has_many :ratings,   as: :target,      dependent: :destroy
  has_many :favorites, as: :favoritable, dependent: :destroy  
  has_many :favorites, as: :target,      dependent: :destroy   
  has_many :likes,     as: :likeable,    dependent: :destroy
  has_many :comments,  as: :commentable, dependent: :destroy

  def ratings_summary
    stat = ratings.select("COUNT(*) AS c, AVG(score)::float AS avg").take
    { count: (stat&.c || 0).to_i, average: ((stat&.avg || 0.0).round(2)) }
  end

  def address_one_line
    [street, city, region, postal_code].compact.join(", ")
  end
end
