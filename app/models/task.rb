class Task < ApplicationRecord
  has_many :task_completions, dependent: :destroy

  validates :name, presence: true
  validates :points, presence: true, numericality: { greater_than: 0 }

  scope :active, -> { where(active: true) }

  def completed_today?
    task_completions.exists?(completed_on: Date.today)
  end

  def completed_on?(date)
    task_completions.exists?(completed_on: date)
  end
end
