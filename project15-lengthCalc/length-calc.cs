using System;
public class HelloWorld
{
    public static void Main(string[] args)
    {
        Console.Write("Enter the number of lines: "); 
        Line[] lineArray = new Line[Convert.ToInt32(Console.ReadLine())];
        int lineArrayLength = lineArray.Length;

        for (int xEN = 0; xEN < lineArrayLength; xEN++)
        {
            Console.WriteLine($"{1 + xEN}. Line");
            lineArray[xEN] = new Line();
            lineArray[xEN].Register();
            lineArray[xEN].Output();
        }
    }
}

class Point
{
    public int X;
    public int Y;
    public string Color;
    
    public void Register()
    {
        Console.Write("Enter X: ");
        X = Convert.ToInt32(Console.ReadLine());
        Console.Write("Enter Y: ");
        Y = Convert.ToInt32(Console.ReadLine());
        Console.Write("Enter Color: ");
        Color = Convert.ToString(Console.ReadLine());
    }
    public void Output()
    {
        Console.WriteLine($"X coordinate: {X}");
        Console.WriteLine($"Y coordinate: {Y}");
        Console.WriteLine($"Color: {Color}");
    }
}
class Line
    {
        public Point A = new Point();
        public Point B = new Point();
        public string LineColor;
        
        public void Register()
        {
            A.Register();
            B.Register();
            LineColor = Console.ReadLine();
        }
        public double Length()
        {
            return Math.Sqrt(Math.Pow(B.X - A.X, 2) + Math.Pow(B.Y - A.Y, 2));
        }
        public void Output()
        {
            A.Output();
            B.Output();
            Console.WriteLine($"Color: {LineColor}");
            Console.WriteLine($"Length: {Length()}");
        }
    }
