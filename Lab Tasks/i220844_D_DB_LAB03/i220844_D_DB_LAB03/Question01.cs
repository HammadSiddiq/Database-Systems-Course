using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace i220844_D_DB_LAB03
{
    class Question01
    {

        static double CalculateSquareRoot(double number)
        {
            if (number < 0)
            {
                throw new ArgumentException("Cannot calculate the square root of a negative number.");
            }

            double guess = number / 2; // Initial guess

            for (int i = 0; i < 100; i++) // You can adjust the number of iterations for better accuracy
            {
                guess = 0.5 * (guess + number / guess);
            }

            return guess;
        }

        public int Factorial(int n)
        {
            if (n == 1)
            {
                return 1;
            }
            else
            {
                return n * Factorial(n - 1);
            }
        }

        public double Calculator()
        {
            int choice;
            int number;
            int number1;
            int number2;
            int number3;
            double result = 0;
            int firstMod;
            int secondMod;
            int loopNum;
            bool isPrime = true;
            int factorialSize;
            double squareroot = 0;

            Console.WriteLine("----------QUESTION 01----------");
            Console.WriteLine("Welcome to the Calculator");
            Console.WriteLine("Select the operation you want to perform:");
            Console.WriteLine("1. Addition");
            Console.WriteLine("2. Subtraction");
            Console.WriteLine("3. Division");
            Console.WriteLine("4. Modular Division");
            Console.WriteLine("5. Multiplication");
            Console.WriteLine("6. Prime Number");
            Console.WriteLine("7. Factorial using Recursion");
            Console.WriteLine("8. Square Root of a Number");
            Console.WriteLine("0. Exit Program");

            choice = int.Parse(Console.ReadLine());

            if (choice == 1)
            {
                Console.WriteLine("Enter first number: ");
                number1 = int.Parse(Console.ReadLine());

                Console.WriteLine("Enter second number: ");
                number2 = int.Parse(Console.ReadLine());

                result = number1 + number2;

                Console.WriteLine("The answer is: " + result);
            }
            else if (choice == 2)
            {
                Console.WriteLine("Enter first number: ");
                number1 = int.Parse(Console.ReadLine());

                Console.WriteLine("Enter second number: ");
                number2 = int.Parse(Console.ReadLine());

                result = number1 - number2;

                Console.WriteLine("The answer is: " + result);
            }
            else if (choice == 3)
            {
                Console.WriteLine("Enter first number: ");
                number1 = int.Parse(Console.ReadLine());

                Console.WriteLine("Enter second number: ");
                number2 = int.Parse(Console.ReadLine());

                result = number1 / number2;

                Console.WriteLine("The answer is: " + result);
            }
            else if (choice == 4)
            {
                Console.WriteLine("Enter first number: ");
                number1 = int.Parse(Console.ReadLine());

                Console.WriteLine("Enter second number: ");
                number2 = int.Parse(Console.ReadLine());

                Console.WriteLine("Enter third number: ");
                number3 = int.Parse(Console.ReadLine());

                firstMod = number1 % number3;
                secondMod = number2 % number3;

                if (firstMod == secondMod)
                {
                    result = 1;
                }

                for (int i = 1; i <= 20; i++)
                {
                    loopNum = number1 * i;
                    secondMod = number2 % number3;

                    if (secondMod == firstMod)
                    {
                        result = i;
                        break;
                    }
                }

                Console.WriteLine("The number to be multiplied is: " + result);
            }
            else if (choice == 5)
            {
                Console.WriteLine("Enter first number: ");
                number1 = int.Parse(Console.ReadLine());

                Console.WriteLine("Enter second number: ");
                number2 = int.Parse(Console.ReadLine());

                result = number1 * number2;

                Console.WriteLine("The answer is: " + result);
            }
            else if (choice == 6)
            {
                Console.WriteLine("Enter the number: ");
                number = int.Parse(Console.ReadLine());

                for (int i = 2; i <= 100; i++)
                {
                    if (number != i)
                    {
                        if (number % i == 0)
                        {
                            isPrime = false;
                            break;
                        }
                    }
                }

                if (isPrime)
                {
                    Console.WriteLine("The number is prime");
                }
                else
                {
                    Console.WriteLine("The number is not prime");
                }

                result = -1;
            }
            else if (choice == 7)
            {
                Console.WriteLine("Enter the number to find factorial: ");
                factorialSize = int.Parse(Console.ReadLine());

                result = Factorial(factorialSize);

                Console.WriteLine("The answer is: " + result);
            }
            else if (choice == 8)
            {
                Console.Write("Enter a number: ");
                double squareRootNumber = double.Parse(Console.ReadLine());

                double output = CalculateSquareRoot(squareRootNumber);

                Console.WriteLine($"Square root of {squareRootNumber} is {output}");
            }

            return result;
        }

        static void Main(string[] args)
        {
            Question01 Q1 = new Question01();
            Q1.Calculator();
        }
    }
}
