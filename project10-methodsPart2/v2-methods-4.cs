using System; 
namespace lesson
{
    public class Book
    {
        static void Main() 
        {
            Book1 Book = new Book1();
            Book.page_count = 423;
            Book.title = " Lord of the Rings: The Fellowship of The Ring ";
            Book.author = " J.R.R. Tolkein ";
            Book.Read();
        }
    }
    public class Book1
    {
          public int page_count;
          public string title;
          public string author;
         
         public void Read()
          {
            Console.WriteLine("You are currently reading " +title+ ", the book's author is " +author+ " ,the book has " +page_count+ " pages");
          }
    }
}
