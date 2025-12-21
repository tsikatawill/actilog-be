class CreateCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :categories do |t|
      t.string :title
      t.string :description
      t.boolean :is_active

      t.timestamps
    end
  end
end
