class Expense < ApplicationRecord
  enum :category, { allowance: 0, food: 1 }

  validates :date, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :category, presence: true

  scope :for_month, ->(year_month) {
    start_date = Date.parse("#{year_month}-01")
    where(date: start_date.beginning_of_month..start_date.end_of_month)
  }
end
