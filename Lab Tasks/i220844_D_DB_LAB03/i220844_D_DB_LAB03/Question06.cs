using System;

namespace i220844_D_DB_LAB03
{
    class Program
    {
        static bool IsSuperString(string input)
        {
            int[] charCount = new int[26];

            foreach (char c in input)
            {
                if (char.IsLetter(c))
                {
                    int index = char.ToUpper(c) - 'A';
                    charCount[index]++;
                }
            }

            for (int i = 0; i < charCount.Length; i++)
            {
                if (charCount[i] != i + 1)
                {
                    return false;
                }
            }

            return true;
        }

        static void Main()
        {
            Console.Write("Enter a string: ");
            string input = Console.ReadLine();

            if (IsSuperString(input))
            {
                Console.WriteLine($"{input} is a SUPER STRING.");
            }
            else
            {
                Console.WriteLine($"{input} is not a SUPER STRING.");
            }
        }
    }

}
