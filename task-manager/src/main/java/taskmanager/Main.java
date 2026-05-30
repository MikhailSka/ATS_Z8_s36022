package taskmanager;

import java.util.Scanner;

/**
 * Simple console interface for the task management system.
 * The business logic is fully covered by the Cucumber tests against
 * {@link TaskManager}; this class only wires it up for interactive use.
 */
public class Main {

    public static void main(String[] args) {
        TaskManager manager = new TaskManager();
        Scanner scanner = new Scanner(System.in);

        while (true) {
            System.out.println("""

                    === Task Manager ===
                    1. Add task
                    2. Mark task as completed
                    3. Remove task
                    4. Show tasks
                    0. Exit""");
            System.out.print("Choose an option: ");
            String choice = scanner.nextLine().trim();

            switch (choice) {
                case "1" -> {
                    System.out.print("Title: ");
                    manager.addTask(scanner.nextLine().trim());
                }
                case "2" -> {
                    System.out.print("Title to complete: ");
                    safeRun(() -> manager.markCompleted(scanner.nextLine().trim()));
                }
                case "3" -> {
                    System.out.print("Title to remove: ");
                    manager.removeTask(scanner.nextLine().trim());
                }
                case "4" -> System.out.println(manager.render());
                case "0" -> {
                    System.out.println("Bye!");
                    return;
                }
                default -> System.out.println("Unknown option.");
            }
        }
    }

    private static void safeRun(Runnable action) {
        try {
            action.run();
        } catch (RuntimeException e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}
