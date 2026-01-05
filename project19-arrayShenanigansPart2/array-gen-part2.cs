using System;

public class HelloWorld
{
    public static void Main(string[] args)
    {
        int[] array1 = new int[10];
        Random random = new Random();
        Console.Write("Numbers: ");
        for (int a = 0; a < 10; a++)
        {
            array1[a] = random.Next(0,10);
        }
        
        for (int b = 0; b < 10; b++)
        {
            Console.Write($"\t {array1[b]}");
        }
        Console.WriteLine($"\nFunction Result: {operation(array1)}"); // input == array1
        //int[] test = {1, 5, 6, 6, 6};
        //Console.WriteLine(operation(test));
        
    }
    static int operation(int[] input)
    {
        int sum = 0;
        int inputLength = input.Length;
        for (int d = 0; d < inputLength; d++)
        {
            sum = sum + input[d];
            // sum += input[d];
        }
        return sum;
    }
}
