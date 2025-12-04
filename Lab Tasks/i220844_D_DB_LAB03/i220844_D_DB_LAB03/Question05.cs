using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace i220844_D_DB_LAB03
{
    class Question05
    {
        static void Main()
        {
            Console.Write("Enter a string: ");
            string originalString = Console.ReadLine();

            string reversedString = ReverseString(originalString);

            Console.WriteLine($"Reversed string: {reversedString}");
        }

        static string ReverseString(string stringToReverse)
        {
            char[] charArray = stringToReverse.ToCharArray();
            int left = 0;
            int right = charArray.Length - 1;

            while (left < right)
            {
                char temporary = charArray[left];
                charArray[left] = charArray[right];
                charArray[right] = temporary;

                left++;
                right--;
            }

            return new string(charArray);
        }
    }
}
