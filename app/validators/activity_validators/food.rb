module ActivityValidators
  class Food
    REQUIRED_KEYS = %w[food_name].freeze

    def initialize(activity)
      @activity = activity
      @details = activity.details || {}
    end

    def validate
      REQUIRED_KEYS.each do |key|
        @activity.errors.add(:details, "#{key} is required") if is_blank?(key)
      end
    end

    private

    def is_blank?(key)
      value = @details[key]
      value.nil? || value.to_s.strip.empty?
    end
  end
end
