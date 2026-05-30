class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  private

  def calculate_score(year_month)
    setting = ScoreSetting.current
    budget = MonthlyBudget.for_month(year_month)
    expenses = Expense.for_month(year_month)

    score = 0
    details = {}

    # お小遣いスコア
    if budget.allowance_budget.present? && budget.allowance_budget > 0
      allowance_spent = expenses.allowance.sum(:amount)
      if allowance_spent <= budget.allowance_budget
        score += setting.allowance_points
        details[:allowance] = { earned: setting.allowance_points, max: setting.allowance_points, passed: true }
      else
        details[:allowance] = { earned: 0, max: setting.allowance_points, passed: false }
      end
    end

    # 食費スコア
    if budget.food_budget.present? && budget.food_budget > 0
      food_spent = expenses.food.sum(:amount)
      if food_spent <= budget.food_budget
        score += setting.food_points
        details[:food] = { earned: setting.food_points, max: setting.food_points, passed: true }
      else
        details[:food] = { earned: 0, max: setting.food_points, passed: false }
      end
    end

    # 外食スコア
    dining_out_count = expenses.where(dining_out: true).count
    if dining_out_count <= setting.dining_out_limit
      score += setting.dining_out_points
      details[:dining_out] = { earned: setting.dining_out_points, max: setting.dining_out_points, passed: true, count: dining_out_count }
    else
      details[:dining_out] = { earned: 0, max: setting.dining_out_points, passed: false, count: dining_out_count }
    end

    # タスクスコア（当月の達成ポイント合計）
    if setting.task_points > 0
      start_date = Date.parse("#{year_month}-01")
      end_date = start_date.end_of_month
      task_earned = TaskCompletion.where(completed_on: start_date..end_date)
                                  .joins(:task)
                                  .sum("tasks.points")
      capped = [task_earned, setting.task_points].min
      score += capped
      details[:tasks] = { earned: capped, max: setting.task_points }
    end

    { score: score, details: details, setting: setting }
  end

  def score_label(score)
    case score
    when 90..100 then { label: "最高！", color: "text-yellow-500", emoji: "🏆" }
    when 70..89  then { label: "よくできました！", color: "text-green-500", emoji: "⭐" }
    when 50..69  then { label: "まあまあ", color: "text-blue-500", emoji: "👍" }
    when 30..49  then { label: "もう少し", color: "text-orange-500", emoji: "💪" }
    else              { label: "がんばろう！", color: "text-red-500", emoji: "🔥" }
    end
  end
end
