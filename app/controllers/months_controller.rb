class MonthsController < ApplicationController
  def index
    @months = MonthlyBudget.order(year_month: :desc).pluck(:year_month)
    existing = Expense.pluck(:date).map { |d| d.strftime("%Y-%m") }.uniq
    @months = (@months + existing).uniq.sort.reverse
  end

  def show
    @year_month = params[:year_month]
    @budget = MonthlyBudget.for_month(@year_month)
    expenses = Expense.for_month(@year_month)
    @expenses = expenses.order(date: :desc)
    @allowance_spent = expenses.allowance.sum(:amount)
    @food_spent = expenses.food.sum(:amount)
    @dining_out_count = expenses.where(dining_out: true).count
    result = calculate_score(@year_month)
    @score = result[:score]
    @score_details = result[:details]
    @score_label = score_label(@score)
    @setting = result[:setting]
  end
end
