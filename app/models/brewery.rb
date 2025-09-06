class Brewery < ApplicationRecord
  # An owner is optional (you already migrated this)
  belongs_to :owner, class_name: "User", optional: true

  has_many :beers, dependent: :nullify
  has_many :menus, dependent: :destroy # if/when you add Menu

  # Basic validations
  validates :name, presence: true
  validates :external_source, presence: true
  # external_id can be nil for “local” breweries, but if present with source, it must be unique (index enforces too)
  validates :external_id, uniqueness: { scope: :external_source }, allow_nil: true

  # Convenience scopes
  scope :local_only,    -> { where(external_id: nil) }
  scope :imported_only, -> { where.not(external_id: nil) }

  def imported?
    external_id.present?
  end
end
