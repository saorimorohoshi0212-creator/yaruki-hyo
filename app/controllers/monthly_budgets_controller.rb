class MonthlyBudgetsController < ApplicationController
  def edit
    @year_month = params[:id]
    @budget = MonthlyBudget.for_month(@year_month)
    @budget.year_month = @year_month
  end

  def update
    @year_month = params[:id]
    @budget = MonthlyBudget.for_month(@year_month)
    @budget.year_month = @year_month
    if @budget.update(budget_params)
      redirect_to root_path, notice: "予算を設定しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def budget_params
    params.require(:monthly_budget).permit(:allowance_budget, :food_budget)
  end
end
