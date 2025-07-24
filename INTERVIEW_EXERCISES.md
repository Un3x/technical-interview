# Technical Interview Exercises

This document contains exercises for technical interviews using the Task Manager base project. Exercises are organized by difficulty level and estimated time.

## Setup Instructions for Interviewers

1. Fork/clone the base repository
2. Ensure the candidate has the project running locally
3. Share the specific exercise(s) based on the role and level
4. Provide the time limit for each exercise

## Beginner Level Exercises (15-30 minutes each)

### Exercise 1: Add Task Description
**Time: 20 minutes**

Add a description field to tasks:
- Add a `description` text field to the Task model
- Update the form to include a description textarea
- Display the description in the task list (truncated to 100 characters)
- Add appropriate tests

**Evaluation Points:**
- Database migration creation
- Form handling
- Basic Rails knowledge
- Test writing

### Exercise 2: Task Filtering by Status
**Time: 25 minutes**

Add status filtering to the task list:
- Add filter buttons/links above the task list (All, Pending, In Progress, Completed)
- Implement filtering logic in the controller
- Maintain the selected filter state visually
- The filter should work without page reload (bonus)

**Evaluation Points:**
- Query optimization
- Controller logic
- UI/UX consideration
- Optional: Turbo/AJAX knowledge

### Exercise 3: Task Counter
**Time: 15 minutes**

Display task statistics:
- Show total number of tasks
- Show count by status (e.g., "5 pending, 3 in progress, 10 completed")
- Update counts dynamically when tasks are added/removed/updated

**Evaluation Points:**
- ActiveRecord queries
- View helpers
- Real-time updates (bonus)

## Intermediate Level Exercises (30-45 minutes each)

### Exercise 4: Due Date Feature
**Time: 40 minutes**

Implement due dates for tasks:
- Add a `due_date` field to tasks
- Add a date picker to the form
- Display due dates in the task list
- Highlight overdue tasks in red
- Add a scope for overdue tasks
- Write model and system tests

**Evaluation Points:**
- Date handling in Rails
- Scopes and model methods
- CSS/styling skills
- Comprehensive testing

### Exercise 5: Task Search
**Time: 35 minutes**

Implement search functionality:
- Add a search bar above the task list
- Search should work on task titles and descriptions (if implemented)
- Search should be case-insensitive
- Implement using a scope in the model
- Add debouncing to search input (bonus)
- Write appropriate tests

**Evaluation Points:**
- ActiveRecord queries (LIKE, ILIKE)
- Scope implementation
- Form handling
- JavaScript knowledge (bonus)
- Test coverage

### Exercise 6: Bulk Operations
**Time: 45 minutes**

Add bulk task operations:
- Add checkboxes to select multiple tasks
- Add "Select All" checkbox
- Implement bulk delete with confirmation
- Implement bulk status update
- Show count of selected items
- Use Turbo for updates (bonus)

**Evaluation Points:**
- Complex form handling
- JavaScript integration
- Rails strong parameters
- UX considerations
- Modern Rails features (bonus)

## Advanced Level Exercises (45-60 minutes each)

### Exercise 7: Task Categories with Nested Routes
**Time: 60 minutes**

Implement task categories:
- Create a Category model (name, color)
- Set up has_many/belongs_to associations
- Implement nested routes (/categories/:id/tasks)
- Add category selection to task form
- Display tasks grouped by category
- Add category filter
- Implement category CRUD
- Write comprehensive tests

**Evaluation Points:**
- Database design
- Association handling
- Nested routes
- Complex UI implementation
- Full feature implementation

### Exercise 8: Drag and Drop Priority Ordering
**Time: 50 minutes**

Implement drag-and-drop task ordering:
- Add a `position` field to tasks
- Implement drag and drop using Stimulus
- Update positions via AJAX
- Maintain order in the database
- Add acts_as_list gem or implement manually
- Ensure it works with filters

**Evaluation Points:**
- JavaScript/Stimulus knowledge
- AJAX implementation
- Database optimization
- Gem usage vs custom implementation
- Edge case handling

### Exercise 9: Real-time Collaboration
**Time: 60 minutes**

Add real-time updates using ActionCable:
- When a user creates/updates/deletes a task, update all connected browsers
- Show a notification when another user modifies a task
- Add "user is typing" indicator in the form
- Handle connection failures gracefully
- Write channel tests

**Evaluation Points:**
- ActionCable/WebSocket knowledge
- Real-time architecture understanding
- Error handling
- Testing async features
- Performance considerations

## Code Review Exercise

### Exercise 10: Performance Optimization
**Time: 30 minutes**

Given a modified version of the codebase with performance issues:
- Identify N+1 queries
- Find missing database indexes
- Optimize view rendering
- Suggest caching strategies
- Implement at least 2 optimizations

**Evaluation Points:**
- Performance analysis skills
- Database optimization knowledge
- Rails best practices
- Problem-solving approach

## Evaluation Criteria

### Code Quality
- Clean, readable code
- Follows Rails conventions
- Proper error handling
- Meaningful variable/method names

### Testing
- Test coverage for new features
- Tests are meaningful and comprehensive
- Follows testing best practices

### Problem Solving
- Understands requirements
- Asks clarifying questions
- Makes reasonable assumptions
- Handles edge cases

### Rails Knowledge
- Proper use of Rails features
- Understanding of MVC pattern
- Database design skills
- Security considerations

### Communication
- Explains approach clearly
- Discusses trade-offs
- Receptive to feedback
- Time management

## Interview Tips

### For Interviewers:
- Start with easier exercises to build confidence
- Allow candidates to use documentation
- Encourage thinking out loud
- Ask about alternative approaches
- Discuss trade-offs in their solution

### For Candidates:
- Read requirements carefully
- Ask questions if something is unclear
- Start with a working solution, then optimize
- Write tests as you go
- Communicate your thought process

## Customization Options

Based on the role, you can:
- Combine multiple exercises
- Add specific requirements (e.g., "must use Stimulus")
- Adjust time limits
- Focus on specific areas (frontend, backend, testing)
- Add pair programming elements