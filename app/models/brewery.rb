class Brewery < ApplicationRecord
  belongs_to :owner, class_name: "User"
  has_many :beers, dependent: :destroy

  validates :name, presence: true
end
