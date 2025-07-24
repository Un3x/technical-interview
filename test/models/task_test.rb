require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "should not save task without title" do
    task = Task.new
    assert_not task.save, "Saved the task without a title"
  end

  test "should save task with valid title" do
    task = Task.new(title: "Test Task")
    assert task.save, "Could not save task with valid title"
  end

  test "should have default status of pending" do
    task = Task.new(title: "Test Task")
    assert_equal "pending", task.status
  end

  test "should have default priority of medium" do
    task = Task.new(title: "Test Task")
    assert_equal "medium", task.priority
  end

  test "should accept valid status values" do
    task = Task.new(title: "Test Task")

    task.status = "pending"
    assert task.valid?

    task.status = "in_progress"
    assert task.valid?

    task.status = "completed"
    assert task.valid?
  end

  test "should accept valid priority values" do
    task = Task.new(title: "Test Task")

    task.priority = "low"
    assert task.valid?

    task.priority = "medium"
    assert task.valid?

    task.priority = "high"
    assert task.valid?
  end

  test "completed? method should return true for completed tasks" do
    task = Task.new(title: "Test Task", status: "completed")
    assert task.completed?
  end

  test "completed? method should return false for non-completed tasks" do
    task = Task.new(title: "Test Task", status: "pending")
    assert_not task.completed?

    task.status = "in_progress"
    assert_not task.completed?
  end
end
