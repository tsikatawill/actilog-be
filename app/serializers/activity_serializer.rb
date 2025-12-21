class ActivitySerializer
  include Rails.application.routes.url_helpers

  def initialize(activity)
    @activity = activity
  end

  def as_json(*)
    {
      id: @activity.id,
      activity_type: @activity.activity_type,
      occured_at: @activity.occured_at,
      details: @activity.details,
      notes: @activity.notes,
      images: @activity.images.map do |img|
        {
          id: img.id,
          url: url_for(img)
         }
      end
    }
  end
end
