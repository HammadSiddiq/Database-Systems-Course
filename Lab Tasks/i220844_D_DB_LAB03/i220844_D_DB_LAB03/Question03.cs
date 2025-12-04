using System;

namespace i220844_D_DB_LAB03
{
    class Question03
    {
        static void Main(string[] args)
        {
            Console.Write("Enter a number: ");
            int number = Convert.ToInt32(Console.ReadLine());

            int temporaryNumber = number;
            int numberLength = 0;
            while (temporaryNumber != 0)
            {
                temporaryNumber /= 10;
                numberLength++;
            }
            int[] array = new int[numberLength];
            temporaryNumber = number;

            int i = numberLength - 1;
            while (temporaryNumber != 0)
            {
                array[i] = temporaryNumber % 10;
                temporaryNumber /= 10;
                i--;
            }
            bool isPalindrome = true;
            for (int j = 0, k = numberLength - 1; j <= k; j++, k--)
            {
                if (array[j] != array[k])
                {
                    isPalindrome = false;
                    break;
                }
            }
            if (isPalindrome) 
            {
                Console.WriteLine(number + " is Palindrome.");
            }
            else
            {
                Console.WriteLine(number + " is NOT Palindrome.");
            }    
        }
    }
}