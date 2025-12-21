class Category < ApplicationRecord
  has_many :activities, dependent: :nullify

  validates :title, presence: true, uniqueness: true

  scope :active, -> { where(active: true) }
end
