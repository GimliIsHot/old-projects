using System; 
namespace lesson
{
    public class Mine
    {
        static void Main() 
        {
            Car Car1 = new Car();
            Car1.year = 2021;
            Car1.color = " Black ";
            Car1.brand = " BMW ";
            Car1.Drive();
        }
    }
    public class Car
    {
          public int year;
          public string color;
          public string brand;
         
         public void Drive()
          {
            Console.WriteLine(color + year + " year "+ brand + " drives"); 
          }
    }
}
