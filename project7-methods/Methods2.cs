using System;
using System.Threading;
class HelloWorld 
{
  static void Main() 
  {
    int[,] array1 = new int[10, 10];
    Random rand = new Random();
    Console.Write("Values: \n \n");
    for (int b = 0; b < array1.GetLength(0); b++)
        {
            for (int c = 0; c < array1.GetLength(1); c++)
            {
                array1[b, c] = rand.Next(1, 10);
            }
        }
    for (int d = 0; d < array1.GetLength(0); d++)
        {
            for (int e = 0; e < array1.GetLength(1); e++)
            {
                Console.Write($" {array1[d ,e]}");
            }
        Console.Write("\n");
        }
        Console.WriteLine($"\nFinal coordinates: {findCoords(array1, 1)}");
            
    }
    static string findCoords(int[,] array2, int number2)
    {
        string t = "";
        for (int f = 0; f < array2.GetLength(0); f++)
        {
            for (int g = 0; g < array2.GetLength(1); g++)
            {
            if (array2[f, g] == number2)
                {
                    t = ""+(f+1)+","+(g+1);
                    Console.WriteLine($"{f}");
                    Console.WriteLine($"{g}");
                    Console.WriteLine($"{t}");
                    f = 10;
                    break;
                }
            }
        }
      return t;
    }
}
