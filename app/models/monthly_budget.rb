class MonthlyBudget < ApplicationRecord
  validates :year_month, presence: true, uniqueness: true, format: { with: /\A\d{4}-\d{2}\z/ }
  validates :allowance_budget, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :food_budget, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  def self.for_month(year_month)
    find_or_initialize_by(year_month: year_month)
  end
end
