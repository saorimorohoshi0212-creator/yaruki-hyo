class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :name, null: false
      t.integer :points, null: false, default: 10
      t.string :emoji, default: "✅"
      t.boolean :active, null: false, default: true

      t.timestamps
    end
  end
end
