class Activity < ApplicationRecord
  belongs_to :user

  has_many_attached :images

  ACTIVITY_TYPES = %w[ food blood_pressure ].freeze

  validates :activity_type, presence: true, inclusion: { in: ACTIVITY_TYPES }
  validates :occured_at, presence: true
  validates :details, presence: true

  validate :validate_activity_details

  private

  def validate_activity_details
    validator_class = ActivityValidators.for(activity_type)
    return if validator_class.nil?

    validator = validator_class.new(self)
    validator.validate
  end
end
