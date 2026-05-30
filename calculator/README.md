# Zadanie 1 — Kalkulator (Cucumber BDD)

ATS Lab 8, Part 1. A calculator (add, subtract, multiply, divide) specified with
Gherkin scenarios and implemented in Java using Cucumber, following the BDD-first
workflow: scenarios → failing tests → implementation.

## Structure

```
calculator/
├── pom.xml
└── src/
    ├── main/java/calculator/Calculator.java          # arithmetic logic
    └── test/
        ├── java/calculator/RunCucumberTest.java       # JUnit Platform suite runner
        ├── java/calculator/CalculatorStepDefinitions.java
        └── resources/calculator/calculator.feature    # Gherkin scenarios
```

## Run the tests

With the bundled Maven wrapper (no global Maven needed):

```bash
./mvnw test        # Linux/macOS
mvnw.cmd test      # Windows
```

Or in IntelliJ IDEA: install the *Cucumber for Java* plugin, then run
`RunCucumberTest` or right-click `calculator.feature` → Run.

## Coverage

- Addition, subtraction, multiplication, division — each as a `Scenario Outline`
  with an `Examples` table (positive, negative, and zero operands).
- Division by zero — verifies an `ArithmeticException` is raised.
