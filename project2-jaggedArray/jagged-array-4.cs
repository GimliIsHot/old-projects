using System;

public class HelloWorld
{
    public static void Main(string[] args)
    {
        int evenCount = 0;
        Console.Write("enter the number of rows: ");
        int rows = Convert.ToInt32(Console.ReadLine());
        Console.WriteLine("");
        Console.Write("enter the number of columns: ");
        int columns = Convert.ToInt32(Console.ReadLine());
        int[,] array = new int[rows, columns];
        Random random = new Random();
        for (int row = 0; row < rows; row++)
        {
            for (int col = 0; col < columns; col++)
            {
                array[row, col] = random.Next(0, 100);
                if (array[row, col] % 2 == 0)
                {
                evenCount++;
                }
            }
            
        }
        for (int row = 0; row < rows; row++)
        {
            for (int col = 0; col < columns; col++)
            {
                Console.Write(array[row, col] + " ");
            }
            Console.Write(" \n");
        }
        Console.WriteLine("");
        Console.WriteLine(evenCount);
        int percent = 0; 
        percent = evenCount*100;
        percent = percent / (rows*columns);
        Console.WriteLine(percent + "%");
        Console.WriteLine("");
        
        for (int row = 0; row < rows; row++)
        {
            for (int col = 0; col < columns; col++)
            {
                 if (array[row, col] % 2 == 0)
                 {
                  array[row, col]++;
                 }
                Console.Write(array[row, col] + " ");
            }
            Console.Write(" \n");
        }
    }
}
