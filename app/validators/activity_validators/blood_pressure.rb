module ActivityValidators
  class BloodPressure
    REQUIRED_KEYS = %w[systolic diastolic pulse].freeze

    def initialize(activity)
      @activity = activity
      @details = activity.details || {}
    end

    def validate
      REQUIRED_KEYS.each do |key|
        unless is_integer?(key)
          @activity.errors.add(:details, "#{key} must be an integer")
        end
      end
    end

    private

    def is_integer?(key)
      Integer(@details[key])
      true
    rescue
      false
    end
  end
end
