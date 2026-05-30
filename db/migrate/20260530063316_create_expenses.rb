class CreateExpenses < ActiveRecord::Migration[8.1]
  def change
    create_table :expenses do |t|
      t.date :date, null: false
      t.integer :amount, null: false
      t.integer :category, null: false, default: 0
      t.boolean :dining_out, null: false, default: false
      t.string :memo

      t.timestamps
    end
  end
end
