using System; 
namespace lesson
{
    public class Circle
    {
        static void Main() 
        {
            CircleInfo CoolCircle = new CircleInfo();
            CoolCircle.radius = 15;
            CoolCircle.circumference();
            CoolCircle.area();

        }
    }
    public class CircleInfo
    {
         public int radius;
          
         public void circumference()
          {
            Console.WriteLine("The circle circumference is " + 2*Math.PI*radius);
          }
         public void area()
         {
            Console.WriteLine("The circle area is " +Math.PI*(radius*radius));
         }
    }
}
