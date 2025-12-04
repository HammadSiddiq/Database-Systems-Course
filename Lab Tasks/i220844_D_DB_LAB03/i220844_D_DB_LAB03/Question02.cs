using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace i220844_D_DB_LAB03
{
    class Question02
    {
        static void Main()
        {
            Console.Write("Enter a sentence: ");
            string sentence = Console.ReadLine();

            string longestWord = FindLongestWord(sentence);

            Console.WriteLine($"Longest word in the sentence: {longestWord}");
        }

        static string FindLongestWord(string sentence)
        {
            string[] words = sentence.Split(' ', StringSplitOptions.RemoveEmptyEntries);

            if (words.Length == 0)
            {
                return "No words in the sentence";
            }

            string longestWord = words[0];

            foreach (string word in words)
            {
                if (word.Length > longestWord.Length)
                {
                    longestWord = word;
                }
            }

            return longestWord;
        }
    }
}
