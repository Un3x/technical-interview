class TasksController < ApplicationController
  def index
    @tasks = Task.all.order(created_at: :desc)
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)

    if @task.save
      redirect_to tasks_path, notice: "Task created successfully"
    else
      @tasks = Task.all.order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  def update
    @task = Task.find(params[:id])

    if @task.update(task_params)
      redirect_to tasks_path, notice: "Task updated successfully"
    else
      redirect_to tasks_path, alert: "Failed to update task"
    end
  end

  def destroy
    @task = Task.find(params[:id])
    @task.destroy
    redirect_to tasks_path, notice: "Task deleted successfully"
  end

  private

  def task_params
    params.require(:task).permit(:title, :status, :priority)
  end
end
