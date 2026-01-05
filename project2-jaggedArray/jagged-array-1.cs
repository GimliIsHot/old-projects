using System;
class somethingIdk
{
  static void Main() 
  {
    int[,] mas = new int[10, 10];
    Random rnd = new Random();
    int skaititajs = 0;
    
    for (int i = 0; i < 10; i++)
    {
        for (int x = 0; x < 10; x++)
        {

            if (x >= skaititajs)
            {
                mas[i, x] = rnd.Next(0,10);
            }
            else
            {
                mas[i, x] = 0;
            }

        }
        skaititajs++;
    }
    
    for (int i = 0; i < 10; i++)
    {
        for (int x = 0; x < 10; x++)
        {
            Console.Write(mas[x, i] + "          ");
        }
        Console.Write("\n");
    }
  }
}