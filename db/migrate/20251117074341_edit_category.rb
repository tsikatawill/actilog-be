class EditCategory < ActiveRecord::Migration[8.0]
  def change
    change_column_default :categories, :is_active, to: true
    Category.update_all(is_active: true)
  end
end
