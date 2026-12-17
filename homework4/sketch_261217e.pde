
import java.util.ArrayList;

// Operator priority
int getPriority(String op) {
  if (op.equals("+") || op.equals("-")) return 1;
  if (op.equals("*") || op.equals("/")) return 2;
  if (op.equals("u+") || op.equals("u-")) return 3;
  if (op.equals("^")) return 4;
  return 0;
}

// Check right associativity
boolean isRightAssociative(String op) {
  return op.equals("^") ||
         op.equals("u+") ||
         op.equals("u-");
}

// Check number
boolean isNumber(String token) {
  try {
    Double.parseDouble(token);
    return true;
  }
  catch (Exception e) {
    return false;
  }
}

// Split expression into tokens
ArrayList<String> tokenize(String expression) {

  ArrayList<String> tokens = new ArrayList<String>();
  int i = 0;

  while (i < expression.length()) {

    char c = expression.charAt(i);

    if (Character.isWhitespace(c)) {
      i++;
    }

    else if (Character.isDigit(c) || c == '.') {

      String number = "";
      boolean hasDot = false;

      while (i < expression.length()) {

        c = expression.charAt(i);

        if (Character.isDigit(c)) {
          number += c;
          i++;
        }
        else if (c == '.' && !hasDot) {
          number += c;
          hasDot = true;
          i++;
        }
        else {
          break;
        }
      }

      if (number.equals(".")) {
        throw new RuntimeException("Invalid number.");
      }

      tokens.add(number);
    }

    else if ("+-*/^()".indexOf(c) >= 0) {
      tokens.add(str(c));
      i++;
    }

    else {
      throw new RuntimeException("Invalid character: " + c);
    }
  }

  return tokens;
}

// Convert Infix to Postfix
ArrayList<String> infixToPostfix(String expression) {

  ArrayList<String> tokens = tokenize(expression);
  ArrayList<String> output = new ArrayList<String>();
  ArrayList<String> stack = new ArrayList<String>();

  boolean expectOperand = true;

  for (String token : tokens) {

    // If token is a number
    if (isNumber(token)) {

      if (!expectOperand) {
        throw new RuntimeException("Invalid expression.");
      }

      output.add(token);
      expectOperand = false;
    }

    // Opening parenthesis
    else if (token.equals("(")) {

      if (!expectOperand) {
        throw new RuntimeException("Invalid expression.");
      }

      stack.add(token);
      expectOperand = true;
    }

    // Closing parenthesis
    else if (token.equals(")")) {

      if (expectOperand) {
        throw new RuntimeException("Invalid expression.");
      }

      while (!stack.isEmpty() &&
             !stack.get(stack.size()-1).equals("(")) {

        output.add(stack.remove(stack.size()-1));
      }

      if (stack.isEmpty()) {
        throw new RuntimeException("Mismatched parentheses.");
      }

      stack.remove(stack.size()-1);
      expectOperand = false;
    }

    // Operator
    else {

      if (expectOperand) {

        if (token.equals("+") || token.equals("-")) {
          token = "u" + token;
        }
        else {
          throw new RuntimeException("Invalid expression.");
        }

        // Unary operators are pushed directly.
        stack.add(token);
      }

      else {

        while (!stack.isEmpty()) {

          String top = stack.get(stack.size()-1);

          if (top.equals("(")) {
            break;
          }

          if (getPriority(top) > getPriority(token) ||
              (getPriority(top) == getPriority(token) &&
               !isRightAssociative(token))) {

            output.add(stack.remove(stack.size()-1));
          }
          else {
            break;
          }
        }

        stack.add(token);
      }

      expectOperand = true;
    }
  }

  if (expectOperand) {
    throw new RuntimeException("Invalid expression.");
  }

  // Pop remaining operators
  while (!stack.isEmpty()) {

    String top = stack.remove(stack.size()-1);

    if (top.equals("(")) {
      throw new RuntimeException("Mismatched parentheses.");
    }

    output.add(top);
  }

  return output;
}

// Evaluate Postfix expression
double evaluatePostfix(ArrayList<String> postfix) {

  ArrayList<Double> stack = new ArrayList<Double>();

  for (String token : postfix) {

    // Number
    if (isNumber(token)) {
      stack.add(Double.parseDouble(token));
    }

    // Unary operator
    else if (token.equals("u+") || token.equals("u-")) {

      if (stack.isEmpty()) {
        throw new RuntimeException("Invalid postfix expression.");
      }

      double a = stack.remove(stack.size()-1);

      if (token.equals("u-")) {
        stack.add(-a);
      }
      else {
        stack.add(a);
      }
    }

    // Binary operator
    else {

      if (stack.size() < 2) {
        throw new RuntimeException("Invalid postfix expression.");
      }

      double b = stack.remove(stack.size()-1);
      double a = stack.remove(stack.size()-1);

      double result = 0;

      if (token.equals("+")) {
        result = a + b;
      }
      else if (token.equals("-")) {
        result = a - b;
      }
      else if (token.equals("*")) {
        result = a * b;
      }
      else if (token.equals("/")) {

        if (b == 0) {
          throw new RuntimeException("Cannot divide by zero.");
        }

        result = a / b;
      }
      else if (token.equals("^")) {
        result = Math.pow(a, b);
      }
      else {
        throw new RuntimeException("Unknown operator.");
      }

      if (Double.isNaN(result) ||
          Double.isInfinite(result)) {
        throw new RuntimeException("Invalid calculation.");
      }

      stack.add(result);
    }
  }

  if (stack.size() != 1) {
    throw new RuntimeException("Invalid postfix expression.");
  }

  return stack.get(0);
}

// Format calculation result
String formatResult(double result) {

  if (result == Math.rint(result)) {
    return String.format("%.0f", result);
  }

  return String.format("%.4f", result)
    .replaceAll("0+$", "")
    .replaceAll("\\.$", "");
}

// Input expression
String input = "";

// Output information
String postfixResult = "";
String answer = "";
String errorMessage = "";

// Initialize program
void setup() {

  size(750, 500);

  textSize(18);

  println("==============================");
  println("Infix to Postfix Calculator");
  println("==============================");
  println("Enter an expression.");
  println("Press ENTER to calculate.");
  println("Press BACKSPACE to delete.");
  println("Press C to clear.");
}

// Draw screen
void draw() {

  background(245);

  // Title
  fill(30);
  textAlign(CENTER, CENTER);
  textSize(27);

  text("Infix to Postfix Calculator", width/2, 45);

  // Input area
  fill(60);
  textSize(17);
  text("Enter Infix Expression", width/2, 110);

  fill(255);
  stroke(180);
  rect(75, 135, 600, 55, 8);

  fill(30);
  textSize(21);
  textAlign(LEFT, CENTER);

  text(input + "_", 95, 162);

  // Postfix output
  textAlign(LEFT, CENTER);
  textSize(17);
  fill(60);

  text("Postfix Expression:", 80, 235);

  fill(30);
  textSize(18);

  text(postfixResult, 80, 270);

  // Calculation result
  fill(60);
  textSize(17);

  text("Calculation Result:", 80, 325);

  fill(30);
  textSize(23);

  text(answer, 80, 360);

  // Error message
  if (errorMessage.length() > 0) {

    fill(200, 50, 50);
    textSize(15);

    text(errorMessage, 80, 405);
  }

  // Instructions
  fill(100);
  textSize(13);

  textAlign(CENTER, CENTER);

  text("ENTER: Calculate    BACKSPACE: Delete    C: Clear",
       width/2, 465);
}

// Keyboard input
void keyPressed() {

  // Calculate
  if (key == ENTER || key == RETURN) {

    calculateExpression();
  }

  // Delete
  else if (key == BACKSPACE) {

    if (input.length() > 0) {
      input = input.substring(0, input.length()-1);
    }
  }

  // Clear
  else if (key == 'c' || key == 'C') {

    input = "";
    postfixResult = "";
    answer = "";
    errorMessage = "";
  }

  // Add expression characters
  else if (key != CODED && key != ESC) {

    if (Character.isDigit(key) ||
        "+-*/^(). ".indexOf(key) >= 0) {

      input += key;
    }
  }
}

// Execute calculator
void calculateExpression() {

  if (input.trim().length() == 0) {
    errorMessage = "Please enter an expression.";
    return;
  }

  try {

    // Convert Infix to Postfix
    ArrayList<String> postfix =
      infixToPostfix(input);

    // Evaluate Postfix
    double result =
      evaluatePostfix(postfix);

    // Display results
    postfixResult = join(
      postfix.toArray(new String[0]), " ");

    answer = formatResult(result);

    errorMessage = "";

    // Console output
    println("Infix: " + input);
    println("Postfix: " + postfixResult);
    println("Result: " + answer);
    println("------------------------------");

  }

  catch (Exception e) {

    postfixResult = "";
    answer = "";
    errorMessage = "Error: " + e.getMessage();

    println(errorMessage);
  }
}
