package taskmanager;

/**
 * Represents a single task.
 * A task has a title and a status (complete or incomplete).
 */
public class Task {

    private final String title;
    private boolean completed;

    public Task(String title) {
        this.title = title;
        this.completed = false;
    }

    public String getTitle() {
        return title;
    }

    public boolean isCompleted() {
        return completed;
    }

    public void markCompleted() {
        this.completed = true;
    }

    /** @return "complete" or "incomplete" — the human-readable status. */
    public String getStatus() {
        return completed ? "complete" : "incomplete";
    }

    @Override
    public String toString() {
        return (completed ? "[x] " : "[ ] ") + title;
    }
}
