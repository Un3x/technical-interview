require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @task = tasks(:one)
  end

  test "should get index" do
    get tasks_url
    assert_response :success
  end

  test "should create task" do
    assert_difference("Task.count") do
      post tasks_url, params: { task: { title: "New Task" } }
    end

    assert_redirected_to tasks_url
  end

  # INTERVIEW EXERCISE: Fix this failing test
  test "should update task status" do
    # This test is failing! Find and fix the issue
    patch task_url(@task), params: { task: { status: "completed" } }

    assert_redirected_to tasks_url
    @task.reload
    assert_equal "complete", @task.status  # Hint: There's something wrong here
  end

  test "should destroy task" do
    assert_difference("Task.count", -1) do
      delete task_url(@task)
    end

    assert_redirected_to tasks_url
  end

  # INTERVIEW EXERCISE: This test has multiple issues
  test "should not create task without title" do
    assert_no_difference("Task.count") do
      post tasks_url, params: { task: { title: "", priority: "high" } }
    end

    # Why is this assertion failing?
    assert_response :unprocessable_entity
    assert_template :index
  end

  # INTERVIEW EXERCISE: Make this test pass
  test "should handle concurrent task updates" do
    task1 = Task.create!(title: "Task 1", status: "pending")
    task2 = Task.create!(title: "Task 2", status: "pending")

    # Simulate concurrent updates
    patch task_url(task1), params: { task: { status: "in_progress" } }
    patch task_url(task2), params: { task: { status: "in_progress" } }

    # This assertion is failing - why?
    assert_equal 2, Task.where(status: "in_progress").count
    assert_equal 0, Task.where(status: "pending").count
  end
end
