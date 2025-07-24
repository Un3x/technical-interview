module ApplicationHelper
  def status_color_class(status)
    case status
    when "pending"
      "bg-yellow-100 text-yellow-800"
    when "in_progress"
      "bg-blue-100 text-blue-800"
    when "completed"
      "bg-green-100 text-green-800"
    else
      "bg-gray-100 text-gray-800"
    end
  end

  def priority_color_class(priority)
    case priority
    when "high"
      "bg-red-100 text-red-800"
    when "medium"
      "bg-orange-100 text-orange-800"
    when "low"
      "bg-gray-100 text-gray-800"
    else
      "bg-gray-100 text-gray-800"
    end
  end

  def next_status(current_status)
    case current_status
    when "pending"
      "in_progress"
    when "in_progress"
      "completed"
    else
      current_status
    end
  end

  def next_status_label(current_status)
    case current_status
    when "pending"
      "Start"
    when "in_progress"
      "Complete"
    else
      current_status.humanize
    end
  end
end
