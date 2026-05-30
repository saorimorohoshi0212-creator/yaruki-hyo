class TaskCompletionsController < ApplicationController
  before_action :set_task

  def create
    date = params[:completed_on] || Date.today.to_s
    completion = @task.task_completions.find_or_initialize_by(completed_on: date)
    completion.save
    redirect_to root_path
  end

  def destroy
    date = params[:completed_on] || Date.today.to_s
    @task.task_completions.where(completed_on: date).destroy_all
    redirect_to root_path
  end

  private

  def set_task
    @task = Task.find(params[:task_id])
  end
end
