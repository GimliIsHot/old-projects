using System.Threading;
using System;

public class HelloWorld
{
    public static void Main(string[] args)
    {
        int[] array1 = new int[8];
        Random rand = new Random();
        int arrayLength = array1.Length;
        for (int a = 0; a < arrayLength; a++)
        {
            array1[a] = rand.Next(0,10);
        }
        Thread.Sleep(1500);
        Console.Write("VALUES:");
        for (int b = 0; b < arrayLength; b++)
        {
            Thread.Sleep(200);
            Console.Write($"\t {array1[b]}");
        }
        Console.WriteLine("\n");
        Thread.Sleep(1500);
        Console.Write($"SECOND LARGEST VALUE: ");
        Thread.Sleep(500);
        Console.WriteLine($"{SecondLargest(array1)}");
        Thread.Sleep(500);
        Console.WriteLine("Das it");
        
    }
    static int SecondLargest(int[] array2)
    {
        Array.Sort(array2);
        return array2[array2.Length - 2];
    }

}
