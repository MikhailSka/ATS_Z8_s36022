Feature: Manage tasks
  As a user
  I want to manage my tasks in a console application
  So that I can track what is done and what is still left to do

  Background:
    Given the task list is empty

  Scenario: Add a new task
    When I add a task with the title "Write BDD test"
    Then the task list should contain 1 task
    And the task title should be "Write BDD test"
    And the task should be marked as "not completed"

  Scenario: Add multiple tasks
    When I add a task with the title "Buy groceries"
    And I add a task with the title "Walk the dog"
    And I add a task with the title "Workout"
    Then the task list should contain 3 tasks

  Scenario: Mark a task as completed
    Given a task with the title "Write report" exists
    When I mark the task "Write report" as completed
    Then the task "Write report" should be marked as "completed"

  Scenario: Remove a task from the list
    Given a task with the title "Old task" exists
    And a task with the title "Keep task" exists
    When I remove the task "Old task"
    Then the task list should contain 1 task
    And the task list should not contain "Old task"
    And the task list should contain "Keep task"

  Scenario: Display tasks split into complete and incomplete
    Given a task with the title "Done 1" exists
    And a task with the title "Done 2" exists
    And a task with the title "Todo 1" exists
    When I mark the task "Done 1" as completed
    And I mark the task "Done 2" as completed
    Then the completed list should contain 2 tasks
    And the incomplete list should contain 1 task
