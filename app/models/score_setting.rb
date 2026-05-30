class ScoreSetting < ApplicationRecord
  def self.current
    first_or_create!(
      allowance_points: 40,
      food_points: 40,
      dining_out_limit: 4,
      dining_out_points: 20,
      task_points: 0
    )
  end
end
