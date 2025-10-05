class Calculator {
    function int add(int a, int b) {
        return a + b;
    }

    function int subtract(int a, int b) {
        return a - b;
    }

    function int multiply(int a, int b) {
        return a * b;
    }

    function int divide(int a, int b) {
        if (b = 0) {
            do Output.printString("Error: Division by zero!");
            return 0;
        }
        return a / b;
    }
}

class Main {
    function void main() {
        var Calculator calc;
        var int num1, num2, result;
        var char op;

        do Output.printString("Enter first number: ");
        let num1 = Keyboard.readInt();

        do Output.printString("Enter operator (+, -, *, /): ");
        let op = Keyboard.readChar();

        do Output.printString("Enter second number: ");
        let num2 = Keyboard.readInt();

        if (op = '+') {
            let result = calc.add(num1, num2);
            do Output.printInt(result);
        }
        else if (op = '-') {
            let result = calc.subtract(num1, num2);
            do Output.printInt(result);
        }
        else if (op = '*') {
            let result = calc.multiply(num1, num2);
            do Output.printInt(result);
        }
        else if (op = '/') {
            let result = calc.divide(num1, num2);
            do Output.printInt(result);
        }
        else {
            do Output.printString("Invalid operator");
        }
    }
}