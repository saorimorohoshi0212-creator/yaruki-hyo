class CreateMonthlyBudgets < ActiveRecord::Migration[8.1]
  def change
    create_table :monthly_budgets do |t|
      t.string :year_month
      t.integer :allowance_budget
      t.integer :food_budget

      t.timestamps
    end
  end
end
