class Task < ApplicationRecord
  validates :title, presence: true

  enum :status, { pending: 0, in_progress: 1, completed: 2 }
  enum :priority, { low: 0, medium: 1, high: 2 }
end
