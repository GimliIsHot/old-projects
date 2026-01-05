using System; 
namespace lesson
{
    public class Dog
    {
        static void Main() 
        {
            DogInfo Car1 = new DogInfo();
            Car1.age = 54;
            Car1.breed = " Mercedes ";
            Car1.name = " Bobiks ";
            Car1.Bark();
        }
    }
    public class DogInfo
    {
          public int age;
          public string breed;
          public string name;
         
         public void Bark()
          {
            Console.WriteLine("Woof, woof! My name is " + name + " and I am a " + breed + " dog");
          }
    }
}
