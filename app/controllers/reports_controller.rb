# INTERVIEW EXERCISE: This controller needs refactoring!
# DO NOT USE THIS CODE IN PRODUCTION
class ReportsController < ApplicationController
  def index
    @tasks = Task.all
    @report_data = []

    @tasks.each do |task|
      task_data = {}
      task_data[:id] = task.id
      task_data[:title] = task.title
      task_data[:status] = task.status
      task_data[:priority] = task.priority
      task_data[:created_at] = task.created_at

      # Count related tasks with same priority
      same_priority_count = 0
      Task.all.each do |t|
        if t.priority == task.priority && t.id != task.id
          same_priority_count = same_priority_count + 1
        end
      end
      task_data[:same_priority_count] = same_priority_count

      # Calculate days since creation
      days_old = 0
      if task.created_at != nil
        days_old = ((Time.now - task.created_at) / 86400).to_i
      end
      task_data[:days_old] = days_old

      # Get status statistics
      pending_count = 0
      in_progress_count = 0
      completed_count = 0

      Task.all.each do |t|
        if t.status == "pending"
          pending_count = pending_count + 1
        elsif t.status == "in_progress"
          in_progress_count = in_progress_count + 1
        elsif t.status == "completed"
          completed_count = completed_count + 1
        end
      end

      task_data[:total_pending] = pending_count
      task_data[:total_in_progress] = in_progress_count
      task_data[:total_completed] = completed_count

      # Check if overdue (hardcoded 7 days)
      if days_old > 7 && task.status != "completed"
        task_data[:is_overdue] = true
      else
        task_data[:is_overdue] = false
      end

      @report_data.push(task_data)
    end

    # Sort by priority (manual implementation)
    sorted_data = []
    high_priority = []
    medium_priority = []
    low_priority = []

    @report_data.each do |data|
      if data[:priority] == "high"
        high_priority.push(data)
      elsif data[:priority] == "medium"
        medium_priority.push(data)
      elsif data[:priority] == "low"
        low_priority.push(data)
      end
    end

    sorted_data = high_priority + medium_priority + low_priority
    @report_data = sorted_data
  end
end
