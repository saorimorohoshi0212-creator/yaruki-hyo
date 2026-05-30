class CreateScoreSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :score_settings do |t|
      t.integer :allowance_points, null: false, default: 40
      t.integer :food_points, null: false, default: 40
      t.integer :dining_out_limit, null: false, default: 4
      t.integer :dining_out_points, null: false, default: 20
      t.integer :task_points, null: false, default: 0

      t.timestamps
    end
  end
end
