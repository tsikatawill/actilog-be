module ActivityValidators
  def self.for(activity_type)
    case activity_type
    when "food"
      ActivityValidators::Food
    when "blood_pressure"
      ActivityValidators::BloodPressure
    else
      nil
    end
  end
end
