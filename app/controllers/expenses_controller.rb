class ExpensesController < ApplicationController
  before_action :set_expense, only: [:edit, :update, :destroy]

  def index
    @year_month = params[:year_month] || Date.today.strftime("%Y-%m")
    @expenses = Expense.for_month(@year_month).order(date: :desc)
    @budget = MonthlyBudget.for_month(@year_month)
    @allowance_spent = @expenses.allowance.sum(:amount)
    @food_spent = @expenses.food.sum(:amount)
    @dining_out_count = @expenses.where(dining_out: true).count
  end

  def new
    @expense = Expense.new(date: Date.today, category: :allowance)
  end

  def create
    @expense = Expense.new(expense_params)
    if @expense.save
      redirect_to expenses_path, notice: "記録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @expense.update(expense_params)
      redirect_to expenses_path, notice: "更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @expense.destroy
    redirect_to expenses_path, notice: "削除しました"
  end

  private

  def set_expense
    @expense = Expense.find(params[:id])
  end

  def expense_params
    params.require(:expense).permit(:date, :amount, :category, :dining_out, :memo)
  end
end
