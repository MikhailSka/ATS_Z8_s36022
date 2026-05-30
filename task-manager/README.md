# Zadanie 2 — System Zarządzania Zadaniami (Cucumber BDD)

ATS Lab 8, Part 2. A console task-management system specified with Gherkin and
implemented in Java with Cucumber, following the BDD-first workflow.

## Functionality

1. Add new tasks to the list
2. Mark tasks as completed
3. Remove tasks from the list
4. Display the task list split into **complete** / **incomplete**

## Domain classes

- `Task` — a task with a **title** (`String`) and a **status** (complete / incomplete)
- `TaskManager` — holds the task list and provides add / mark-completed / remove / list operations
- `Main` — a small console interface that wires `TaskManager` up for interactive use

## Structure

```
task-manager/
├── pom.xml
└── src/
    ├── main/java/taskmanager/{Task,TaskManager,Main}.java
    └── test/
        ├── java/taskmanager/RunCucumberTest.java
        ├── java/taskmanager/TaskManagerStepDefinitions.java
        └── resources/taskmanager/manage_tasks.feature
```

## Run the tests

```bash
./mvnw test        # Linux/macOS
mvnw.cmd test      # Windows
```

Or run the console app (run `Main` from your IDE, or from the terminal):

```bash
./mvnw -q compile
java -cp target/classes taskmanager.Main
```
