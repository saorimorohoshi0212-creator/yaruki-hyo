class ScoreSettingsController < ApplicationController
  def edit
    @setting = ScoreSetting.current
  end

  def update
    @setting = ScoreSetting.current
    if @setting.update(setting_params)
      redirect_to root_path, notice: "スコアルールを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def setting_params
    params.require(:score_setting).permit(:allowance_points, :food_points, :dining_out_limit, :dining_out_points, :task_points)
  end
end
