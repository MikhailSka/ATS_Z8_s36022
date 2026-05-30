package taskmanager;

import java.util.ArrayList;
import java.util.List;

/**
 * Stores the list of tasks and exposes operations to add, complete,
 * remove and list them (split into complete / incomplete).
 */
public class TaskManager {

    private final List<Task> tasks = new ArrayList<>();

    public void addTask(String title) {
        tasks.add(new Task(title));
    }

    public void markCompleted(String title) {
        findByTitle(title).markCompleted();
    }

    public void removeTask(String title) {
        tasks.removeIf(task -> task.getTitle().equals(title));
    }

    public int count() {
        return tasks.size();
    }

    /** @return an unmodifiable snapshot of all tasks. */
    public List<Task> getTasks() {
        return List.copyOf(tasks);
    }

    public List<Task> getCompletedTasks() {
        return tasks.stream().filter(Task::isCompleted).toList();
    }

    public List<Task> getIncompleteTasks() {
        return tasks.stream().filter(task -> !task.isCompleted()).toList();
    }

    public boolean contains(String title) {
        return tasks.stream().anyMatch(task -> task.getTitle().equals(title));
    }

    /** Renders the task list split into incomplete and complete sections. */
    public String render() {
        StringBuilder sb = new StringBuilder();
        sb.append("Incomplete:\n");
        for (Task task : getIncompleteTasks()) {
            sb.append("  ").append(task).append("\n");
        }
        sb.append("Complete:\n");
        for (Task task : getCompletedTasks()) {
            sb.append("  ").append(task).append("\n");
        }
        return sb.toString();
    }

    private Task findByTitle(String title) {
        return tasks.stream()
                .filter(task -> task.getTitle().equals(title))
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("Task not found: " + title));
    }
}
