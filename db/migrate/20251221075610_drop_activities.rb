class DropActivities < ActiveRecord::Migration[8.0]
  def change
    drop_table :activities
  end
end
