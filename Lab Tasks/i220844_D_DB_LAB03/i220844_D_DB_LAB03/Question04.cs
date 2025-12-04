using System;

namespace i220844_D_DB_LAB03
{
    class Question04
    {
        static void Main(string[] args)
        {
            Console.Write("Enter a sentence to reverse: ");
            string sentence = Console.ReadLine();

            int lengthofText = sentence.Length;
            char[] reversedSentence = new char[lengthofText];
            int k = lengthofText - 1;

            for (int i = 0; i < lengthofText; i++)
            {
                int index = i;

                while (index < lengthofText && sentence[index] != ' ')
                {
                    index++;
                }
                index--;
                int end = index;
                //simply storing the word in a new arrayay
                while (index >= i)
                {
                    reversedSentence[k] = sentence[index];
                    k--;
                    index--;
                }

                if (k >= 0)
                {
                    reversedSentence[k] = ' ';
                    k--;
                }
                i = end;

                while (i < lengthofText && sentence[i] != ' ')
                {
                    i++;
                }
            }
            Console.WriteLine(reversedSentence);
        }
    }
}