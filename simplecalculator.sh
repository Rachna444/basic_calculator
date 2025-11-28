#!/bin/bash
echo "==========================="
echo "  Simple Bash Calculator  "
echo "==========================="

read -p "Enter first number: " num1
read -p "Enter second number: " num2

echo "Choose operations: "
echo "1. Addition(+)"
echo "2. Subtraction(-)"
echo "3. Multiplication(*)"
echo "4. Division(/)"
read -p "Enter choice [1-4]: " choice

case $choice in
1)
result=$(echo "$num1 + $num2" | bc -l)
echo "Result : $num1 + $num2 = $result"
;;
2)
result=$(echo "$num1 - $num2" | bc -l)
echo "Result : $num1 - $num2 = $result"
;;
3)
result=$(echo "$num1 * $num2" | bc -l)
echo "Result : $num1 * $num2 = $result"
;;
4)
if [[ $(echo "$num2 == 0" | bc -l) -eq 1 ]]; then
echo"Division by zero? Seriously? Try again.."
else
result=$(echo "scale = 2; $num1 / $num2" | bc -l)
echo "Result : $num1 / $num2 = $result"
fi
;;
*)
echo "Invalid choice!"
;;
esac
echo "========================"
echo "  Calculator complete!  "
echo "========================"
