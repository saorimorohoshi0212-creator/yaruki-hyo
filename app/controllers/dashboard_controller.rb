class DashboardController < ApplicationController
  def index
    @today = Date.today
    @year_month = @today.strftime("%Y-%m")
    @tasks = Task.active.order(:name)
    @budget = MonthlyBudget.for_month(@year_month)
    expenses = Expense.for_month(@year_month)
    @allowance_spent = expenses.allowance.sum(:amount)
    @food_spent = expenses.food.sum(:amount)
    @dining_out_count = expenses.where(dining_out: true).count
    @setting = ScoreSetting.current
    result = calculate_score(@year_month)
    @score = result[:score]
    @score_details = result[:details]
    @score_label = score_label(@score)
  end
end
