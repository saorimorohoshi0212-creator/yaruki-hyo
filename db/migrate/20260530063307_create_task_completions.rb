class CreateTaskCompletions < ActiveRecord::Migration[8.1]
  def change
    create_table :task_completions do |t|
      t.references :task, null: false, foreign_key: true
      t.date :completed_on

      t.timestamps
    end
  end
end
