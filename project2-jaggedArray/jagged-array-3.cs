
using System;
class ae3
{
  static void Main() 
  {
    int[,] mas = new int[10, 10];
    Random rnd = new Random();
    
    
    for (int i = 0; i < 10; i++)
    {
        for (int x = 0; x < 10; x++)
        {
            mas[i, x] = rnd.Next(0, 10);
        }
    }
    
    for (int i = 0; i < 10; i++)
    {
        for (int x = 0; x < 10; x++)
        {
            Console.Write(mas[x, i] + "  ");
        }
        Console.Write("\n");
    }
  }
}
