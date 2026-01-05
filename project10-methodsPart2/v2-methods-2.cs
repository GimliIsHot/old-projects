using System; 
namespace lesson{
    public class Mine
    {
        static void Main() 
        {
            Person Aaa = new Person();
            Aaa.age = 11;
            Aaa.name = "Gilberts";
            Aaa.address = "Ušakova iela-69";
            Aaa.MyMethod();
        }
    }
    public class Person
    {
          public string name;
          public int age;
          public string address;
         
         public void MyMethod()
          {
            Console.WriteLine("My name is " + name + " I am " + age + " and I live at " + address); 
          }
    }
}
