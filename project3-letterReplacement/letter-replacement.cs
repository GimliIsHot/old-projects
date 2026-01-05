using System;

public class HelloWorld
{
    public static void Main(string[] args)
    {
        Console.WriteLine("enter your name: ");
        string a = Convert.ToString(Console.ReadLine());
        Console.WriteLine($"\n end result: {task(a)}");
    }
    
    static string task(string something)
    {
        string abb = something;
        char[] letters = {'a', 'e', 'i', 'u', 'o'};
        for (int i = 0; i < letters.Length; i++)
        {
            abb = abb.Replace(letters[i], ' ');
        }
        Console.WriteLine(abb);
        string[] wordarr = abb.Split(' ');
        abb = string.Join("", wordarr);
        return abb;
    }
}