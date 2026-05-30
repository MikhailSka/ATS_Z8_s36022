Feature: Calculator
  As a user
  I want to perform basic arithmetic operations
  So that I can get correct results

  Scenario Outline: Addition of two numbers
    Given the first number is <a>
    And the second number is <b>
    When I add the numbers
    Then the result should be <result>

    Examples:
      | a    | b   | result |
      | 2    | 3   | 5      |
      | -1   | 1   | 0      |
      | 0    | 0   | 0      |
      | 100  | 250 | 350    |
      | -5   | -7  | -12    |

  Scenario Outline: Subtraction of two numbers
    Given the first number is <a>
    And the second number is <b>
    When I subtract the numbers
    Then the result should be <result>

    Examples:
      | a   | b   | result |
      | 5   | 3   | 2      |
      | 0   | 4   | -4     |
      | -2  | -2  | 0      |
      | 250 | 100 | 150    |

  Scenario Outline: Multiplication of two numbers
    Given the first number is <a>
    And the second number is <b>
    When I multiply the numbers
    Then the result should be <result>

    Examples:
      | a   | b  | result |
      | 2   | 3  | 6      |
      | -4  | 5  | -20    |
      | 0   | 99 | 0      |
      | -3  | -3 | 9      |

  Scenario Outline: Division of two numbers
    Given the first number is <a>
    And the second number is <b>
    When I divide the numbers
    Then the result should be <result>

    Examples:
      | a  | b  | result |
      | 6  | 3  | 2      |
      | 7  | 2  | 3.5    |
      | -8 | 4  | -2     |
      | 9  | -3 | -3     |

  Scenario: Division by zero is not allowed
    Given the first number is 10
    And the second number is 0
    When I divide the numbers
    Then an arithmetic error should be raised
