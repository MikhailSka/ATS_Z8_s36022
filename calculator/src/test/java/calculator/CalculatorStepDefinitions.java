package calculator;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class CalculatorStepDefinitions {

    private final Calculator calculator = new Calculator();
    private double firstNumber;
    private double secondNumber;
    private double result;
    private RuntimeException thrownException;

    @Given("the first number is {double}")
    public void the_first_number_is(double value) {
        firstNumber = value;
    }

    @Given("the second number is {double}")
    public void the_second_number_is(double value) {
        secondNumber = value;
    }

    @When("I add the numbers")
    public void i_add_the_numbers() {
        result = calculator.add(firstNumber, secondNumber);
    }

    @When("I subtract the numbers")
    public void i_subtract_the_numbers() {
        result = calculator.subtract(firstNumber, secondNumber);
    }

    @When("I multiply the numbers")
    public void i_multiply_the_numbers() {
        result = calculator.multiply(firstNumber, secondNumber);
    }

    @When("I divide the numbers")
    public void i_divide_the_numbers() {
        try {
            result = calculator.divide(firstNumber, secondNumber);
        } catch (RuntimeException e) {
            thrownException = e;
        }
    }

    @Then("the result should be {double}")
    public void the_result_should_be(double expected) {
        assertEquals(expected, result, 1e-9);
    }

    @Then("an arithmetic error should be raised")
    public void an_arithmetic_error_should_be_raised() {
        assertNotNull(thrownException, "Expected an exception but none was thrown");
        assertInstanceOf(ArithmeticException.class, thrownException);
    }
}
