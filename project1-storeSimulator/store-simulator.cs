using System;
using System.Threading;
public class Mainbruh
{
    static void Main(string[] args)
    {
        Person user = new Person();
        user.Bank();
        user.Purchases();
    }
}
public class Product
{
    public string name;
    public double price;
  
    public void NewProduct()
    {
        Console.WriteLine("\n");
        Console.Write("Enter product name: ");
        name = Convert.ToString(Console.ReadLine());
        Console.Write("\n");
        Console.Write("Enter product price: ");
        price = Convert.ToInt32(Console.ReadLine());
        Console.Write(" \n");
        Thread.Sleep(800);
    }
    public void PrintProduct()
    {
        Console.WriteLine("--New product added to the receipt--");
        Thread.Sleep(200);
        Console.WriteLine("_______________________________\n");
        Thread.Sleep(200);
        Console.WriteLine($"Product name: {name}");
        Thread.Sleep(200);
        Console.WriteLine($"Product price: {price}");
        Thread.Sleep(200);
        Console.WriteLine("_______________________________");
    }
}
public class Cart
{
    public double totalSum;
    public Product[] myProducts = {new Product(), new Product(), new Product(), new Product()};
    public int count=0;
   // Person personData = new Person();
    
    public void Register()
    {
      //  for (int g = 0; g < myProducts.Length; g++)
       // {
        //   myProducts[count].NewProduct();
        //   count++;
      //  }
       // count = myProducts.Length;
    //}
   // public void Tests()
   // {
        for (int x = 0; x < myProducts.Length; x++)
        {
            myProducts[x].NewProduct();
            myProducts[x].PrintProduct();
            count++;
        }
    }
}
public class Person
{
    public string name;
    public string password;
    public Cart MyCart = new Cart();
    public double funds = 0;
    public void Bank()
    {
        Console.Write($"NAME:");
        name = Convert.ToString(Console.ReadLine());
        Console.WriteLine();
        Console.Write($"PASSWORD: ");
        password = Convert.ToString(Console.ReadLine());
        Console.WriteLine();
        Console.Write("Funds: ");
        funds = Convert.ToDouble(Console.ReadLine());
        Console.Write("\n");
        Thread.Sleep(500);
        Console.WriteLine("___________________________\n");
        Console.WriteLine("Bank Account Information: \n");
        Thread.Sleep(500);
        Console.WriteLine($"NAME: {name} \n");
        Thread.Sleep(500);
        Console.WriteLine($"PASSWORD: {password} \n");
        Thread.Sleep(500);
        Console.WriteLine($"FUNDS: {funds}\n");
        Thread.Sleep(500);
        Console.WriteLine("___________________________\n");
        Thread.Sleep(500);
        Console.WriteLine("Welcome to TOP store!");
        MyCart.Register();
    }
    public void Purchases()
    {
        MyCart.totalSum = 0;
        for(int e = 0; e < MyCart.myProducts.Length; e++)
        {
            MyCart.totalSum += MyCart.myProducts[e].price;
        }
        Console.WriteLine($"You have {funds} funds available.\n");
        Console.WriteLine("RECEIPT: ");
        Console.WriteLine("__________________");
        Console.Write("\n");
        for(int h = 0; h < MyCart.myProducts.Length; h++)
        {
            Console.WriteLine($"Product name: {MyCart.myProducts[h].name}");
        }
        Console.WriteLine($"\nTotal price: {MyCart.totalSum}\n");
        Console.WriteLine("__________________");
        if(funds > MyCart.totalSum) 
        {
            Console.WriteLine("\n");
            Console.WriteLine("Purchase was completed successfully.\n");
            funds -= MyCart.totalSum;
            Console.WriteLine($"You have {funds} funds remaining");
        }
        else if (funds == MyCart.totalSum)
        {
            Console.WriteLine("\n");
            Console.WriteLine("Purchase was completed successfully.\n");
            funds -= MyCart.totalSum;
            Console.WriteLine($"You have {funds} funds remaining");
            Console.WriteLine("lol broke");
        }
        else if (funds < MyCart.totalSum)
        {
            Console.WriteLine("\n");
            Console.WriteLine("Purchase was not completed.\n");
        }
    }
}
