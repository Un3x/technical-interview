# Technical Interview Exercises

This document contains practical exercises for technical interviews using the Task Manager base project.

## Setup Instructions for Interviewers

1. Fork/clone the base repository
2. Ensure the candidate has the project running locally
3. Run `bin/rails db:seed` to populate sample data
4. Share the specific exercise(s) based on the role and level
5. Provide the time limit for each exercise

## Core Exercises

### Exercise 1: Add Task Description (20 minutes)
**Difficulty: Easy**

Add a description field to tasks:
1. Create a migration to add `description` (text field) to tasks
2. Update the form to include a description textarea
3. Display the description in the task list
4. Update the strong parameters in the controller
5. Add a test for the new field

---

### Exercise 2: Refactor the Reports Controller (30 minutes)
**Difficulty: Medium**

The `ReportsController` at `/reports` has serious performance and code quality issues:

**Instructions for candidate:**
"Navigate to `/reports` in the browser. This page works but has serious issues. Review `app/controllers/reports_controller.rb` and refactor it to be more efficient and maintainable. The functionality should remain the same."

---

### Exercise 3: Fix Failing Tests (25 minutes)
**Difficulty: Medium**

Several tests in `test/controllers/tasks_controller_test.rb` are failing:

1. **"should update task status"** - Has a subtle bug
2. **"should not create task without title"** - Multiple issues
3. **"should handle concurrent task updates"** - Logic problem

**Instructions for candidate:**
"Run `bin/rails test test/controllers/tasks_controller_test.rb`. Three tests are failing. Fix them without changing the controller code (unless there's a bug). The tests have issues - your job is to make them pass correctly."

---

## Bonus Exercises (if time permits)

### Exercise 4: Add Task Filtering (15 minutes)
**Quick addition to the main page**

Add status filtering:
- Add filter links (All, Pending, In Progress, Completed)
- Update controller to handle filter parameter
- Maintain filter state in the UI

### Exercise 5: Performance Analysis (10 minutes)
**Discussion-based**

Look at the original reports controller together:
- What are the performance implications?
- How would this scale with 10,000 tasks?
- What caching strategies could help?
- What database indexes would you add?
