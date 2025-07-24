# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear existing tasks
Task.destroy_all

# Create sample tasks for interview exercises
tasks_data = [
  { title: "Complete project documentation", status: "completed", priority: "high" },
  { title: "Review pull requests", status: "in_progress", priority: "high" },
  { title: "Update dependencies", status: "pending", priority: "medium" },
  { title: "Fix login bug", status: "completed", priority: "high" },
  { title: "Implement search feature", status: "pending", priority: "medium" },
  { title: "Write unit tests", status: "in_progress", priority: "medium" },
  { title: "Optimize database queries", status: "pending", priority: "low" },
  { title: "Design new landing page", status: "pending", priority: "low" },
  { title: "Deploy to staging", status: "completed", priority: "high" },
  { title: "Code review", status: "in_progress", priority: "medium" },
  { title: "Update README", status: "completed", priority: "low" },
  { title: "Fix responsive issues", status: "pending", priority: "medium" },
  { title: "Add error handling", status: "pending", priority: "high" },
  { title: "Refactor authentication", status: "pending", priority: "medium" },
  { title: "Setup CI/CD pipeline", status: "completed", priority: "high" }
]

# Create tasks with varied creation dates
tasks_data.each_with_index do |task_data, index|
  Task.create!(
    title: task_data[:title],
    status: task_data[:status],
    priority: task_data[:priority],
    created_at: (15 - index).days.ago,
    updated_at: (15 - index).days.ago
  )
end

puts "Created #{Task.count} sample tasks"
