using System;
class Example1
{
  static void Main() 
    {
        int[,] array = new int[10, 10];
    
        Random random = new Random();
        
        for (int row = 0; row < 10; row++)
        {
            for (int col = 0; col < 10; col++)
            {
                array[row, col] = random.Next(0, 10);
            }
        }
    
        for (int row = 0; row < 10; row++)
        {
            for (int col = 0; col < 10; col++)
            {
                int value = array[row, col];
                Console.Write(value + " ");
            }
            Console.Write(" \n");
        }
        
        Console.WriteLine();
        
        int sum = 0;
        for (int row = 0; row < 10; row++)
        {
            sum = 0;
            for (int col = 0; col < 10; col++)
            {
                sum += array[row, col];
            }
            Console.WriteLine($"{row + 1} row sum is {sum}");
        }
        
        sum = 0;
        for (int row = 0; row < 10; row++)
        {
            for (int col = 0; col < 10; col++)
            {
                sum += array[row, col];
            }
        }
        Console.WriteLine($"Total array sum is {sum}");

    }
}