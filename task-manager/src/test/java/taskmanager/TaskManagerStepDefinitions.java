package taskmanager;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class TaskManagerStepDefinitions {

    private TaskManager taskManager = new TaskManager();

    @Given("the task list is empty")
    public void the_task_list_is_empty() {
        taskManager = new TaskManager();
    }

    @Given("a task with the title {string} exists")
    public void a_task_with_the_title_exists(String title) {
        taskManager.addTask(title);
    }

    @When("I add a task with the title {string}")
    public void i_add_a_task_with_the_title(String title) {
        taskManager.addTask(title);
    }

    @When("I mark the task {string} as completed")
    public void i_mark_the_task_as_completed(String title) {
        taskManager.markCompleted(title);
    }

    @When("I remove the task {string}")
    public void i_remove_the_task(String title) {
        taskManager.removeTask(title);
    }

    @Then("the task list should contain {int} task(s)")
    public void the_task_list_should_contain_tasks(int expected) {
        assertEquals(expected, taskManager.count());
    }

    @Then("the task title should be {string}")
    public void the_task_title_should_be(String expectedTitle) {
        assertEquals(expectedTitle, taskManager.getTasks().get(0).getTitle());
    }

    @Then("the task should be marked as {string}")
    public void the_task_should_be_marked_as(String status) {
        assertEquals(isCompleted(status), taskManager.getTasks().get(0).isCompleted());
    }

    @Then("the task {string} should be marked as {string}")
    public void the_named_task_should_be_marked_as(String title, String status) {
        Task task = taskManager.getTasks().stream()
                .filter(t -> t.getTitle().equals(title))
                .findFirst()
                .orElseThrow();
        assertEquals(isCompleted(status), task.isCompleted());
    }

    @Then("the task list should not contain {string}")
    public void the_task_list_should_not_contain(String title) {
        assertFalse(taskManager.contains(title));
    }

    @Then("the task list should contain {string}")
    public void the_task_list_should_contain(String title) {
        assertTrue(taskManager.contains(title));
    }

    @Then("the completed list should contain {int} task(s)")
    public void the_completed_list_should_contain(int expected) {
        assertEquals(expected, taskManager.getCompletedTasks().size());
    }

    @Then("the incomplete list should contain {int} task(s)")
    public void the_incomplete_list_should_contain(int expected) {
        assertEquals(expected, taskManager.getIncompleteTasks().size());
    }

    /** Maps the human-readable status words used in scenarios to a boolean. */
    private boolean isCompleted(String status) {
        return switch (status.trim().toLowerCase()) {
            case "completed", "complete", "done" -> true;
            case "not completed", "incomplete", "uncompleted" -> false;
            default -> throw new IllegalArgumentException("Unknown status: " + status);
        };
    }
}
