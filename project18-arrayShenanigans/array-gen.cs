using System;
class ae2
{
  static void Main() 
    {
        int[,] matrix = new int[10, 10];
    
        Random random = new Random();
        
        for (int row = 0; row < 10; row++)
        {
            for (int col = 0; col < 10; col++)
            {
                matrix[row, col] = random.Next(0, 10);
            }
        }
    
        for (int row = 0; row < 10; row++)
        {
            for (int col = 0; col < 10; col++)
            {
                int value = matrix[row, col];
                Console.Write(value + " ");
            }
            Console.Write("\n");
        }
        
        Console.WriteLine();
        
        int maxValue = 0;
        int minValue = 0;
        for (int row = 0; row < 10; row++)
        {
            maxValue = matrix[row, 0];
            minValue = matrix[row, 0];
            for (int col = 0; col < 10; col++)
            {
                if (matrix[row, col] > maxValue)
                {
                    maxValue = matrix[row, col];
                }
                if (matrix[row, col] < minValue)
                {
                    minValue = matrix[row, col];
                }
            }
            Console.WriteLine($"{row + 1} row min value is {minValue} and max value is {maxValue}");
        }
        
        maxValue = matrix[0, 0];
        minValue = matrix[0, 0];
        for (int row = 0; row < 10; row++)
        {
            for (int col = 0; col < 10; col++)
            {
                if (matrix[row, col] > maxValue)
                {
                    maxValue = matrix[row, col];
                }
                if (matrix[row, col] < minValue)
                {
                    minValue = matrix[row, col];
                }
            }
        }
        Console.WriteLine($"Array maximum value is {maxValue} and minimum value is {minValue}");

    }
}
