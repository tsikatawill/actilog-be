class ChangeColumnDefault < ActiveRecord::Migration[8.0]
  def change
    change_column_default :activities, :status, "draft"
  end
end
