class CreateActivities < ActiveRecord::Migration[8.0]
  def change
    create_table :activities do |t|
      t.references :user, null: false, foreign_key: true
      t.string :activity_type, null: false
      t.datetime :occured_at, null: false
      t.jsonb :details, null: false, default: {}
      t.text :notes

      t.timestamps
    end

    add_index :activities, :activity_type
    add_index :activities, [ :user_id, :occured_at ]
    add_index :activities, [ :user_id, :activity_type ]
    add_index :activities, :details, using: :gin
  end
end
