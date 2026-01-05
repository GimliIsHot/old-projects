using System;
using System.Threading;

class HelloWorld
{
    static void Main()
    {
        Console.WriteLine("Welcome to the menu.");
        int loop = 1;
        string search;
        listitems[] itemarray = new listitems[0]; 
        int Choice;

        do
        {
            Console.WriteLine("===MENU===");
            Console.WriteLine("1. Add new elements to the TO-DO list.");
            Console.WriteLine("2. Find a TO-DO list element.");
            Console.WriteLine("3. Change values of a TO-DO list element.");
            Console.WriteLine("==========");
            Choice = Convert.ToInt32(Console.ReadLine());

            switch (Choice)
            {
                case 1:
                    Console.WriteLine("How many elements would you like to add: ");
                    int a = Convert.ToInt32(Console.ReadLine());
                    int oldLength = itemarray.Length;
                    a = a + oldLength;
                    Array.Resize(ref itemarray, a);
                    for (int b = oldLength; b < a; b++) 
                    {
                        itemarray[b] = new listitems(); 
                        itemarray[b].Register(); 
                    }
                    break;

                case 2:
                    Console.Write("Enter the name or Filter of the element: ");
                    search = Convert.ToString(Console.ReadLine());
                    for (int x = 0; x < itemarray.Length; x++)
                    {
                        bool same = search.Equals(itemarray[x].Name, StringComparison.OrdinalIgnoreCase) ||
                                    search.Equals(itemarray[x].Filter, StringComparison.OrdinalIgnoreCase);
                        if (same == true)
                        {
                            Console.WriteLine("Element found!");
                            Console.WriteLine("Loading the details..");
                            Console.WriteLine("_________________");
                            itemarray[x].Outpot();
                            Console.WriteLine("_________________");
                        }
                        else
                        {
                            Console.WriteLine("Invalid element, returning to the menu.");
                        }
                    }
                    break;

                case 3:
                    Console.Write("Enter the name or Filter of the element that you want to edit: ");
                    search = Convert.ToString(Console.ReadLine());
                    for (int v = 0; v < itemarray.Length; v++)
                    {
                        bool same = search.Equals(itemarray[v].Name, StringComparison.OrdinalIgnoreCase) ||
                                    search.Equals(itemarray[v].Filter, StringComparison.OrdinalIgnoreCase);
                        if (same == true)
                        {
                            Console.WriteLine("Element found!");
                            itemarray[v].Change();
                        }
                        else
                        {
                            Console.WriteLine("Invalid element, returning to the menu.");
                        }
                    }
                    break;

                default:
                    Console.WriteLine("Invalid option.");
                    break;
            }
            Thread.Sleep(5);
            for (int c = 0; c < itemarray.Length; c++)
            {
                itemarray[c].Update();
            }
        }
        while (loop == 1);
    }

    public class listitems
    {
        public string Finished = "-";
        public string Name = "-";
        public string Description = "-";
        public string Filter = "-";
        TimeSpan timeRemaining;
        DateTime alarmDateTime;
        

        public void Register()
        {
            Console.Write("Enter the name of the Element: ");
            Name = Convert.ToString(Console.ReadLine());
            Console.Write("Enter the description of the Element: ");
            Description = Convert.ToString(Console.ReadLine());
            int hA = 0;
            do
            {
                Console.WriteLine("Do you want to add a filter to the Element?");
                Console.WriteLine("1. Yes");
                Console.WriteLine("2. No");
                Console.Write("Answer: ");
                hA = Convert.ToInt32(Console.ReadLine()); // Corrected the conversion to int
                switch (hA)
                {
                    case 1:
                        Console.Write("Enter the Filter: ");
                        Filter = Convert.ToString(Console.ReadLine());
                        hA = 1;
                        break;

                    case 2:
                        hA = 1;
                        break;

                    default:
                        Console.WriteLine("Invalid Option.");
                        break;
                }
            } while (hA == 0);

            Console.WriteLine("Enter the time (in this format - 13:45):");
            string alarmTimeInput = Convert.ToString(Console.ReadLine());
            Console.WriteLine("Enter the day (1-31):");
            int alarmDay = Convert.ToInt32(Console.ReadLine());
            Console.WriteLine("Enter the month (1-12):");
            int alarmMonth = Convert.ToInt32(Console.ReadLine());
            int currentYear = DateTime.Now.Year;
            string alarmDateTimeString = $"{currentYear}-{alarmMonth}-{alarmDay} {alarmTimeInput}";
            alarmDateTime = DateTime.ParseExact(alarmDateTimeString, "yyyy-M-d H:mm", null);
            timeRemaining = alarmDateTime - DateTime.Now;
            if (timeRemaining.TotalMilliseconds > 0)
            {
                Console.WriteLine($"Time until finish {alarmDateTime}.");
            }
        }

        public void Change()
        {
            Console.Write("Enter the new status of the TO-DO list element ( X/-/V ):  ");
            Finished = Convert.ToString(Console.ReadLine());
            if (Finished == "V")
            {
                Console.WriteLine("You've successfully completed a task.");
            }
        }

        public void Outpot()
        {
            Console.WriteLine($"Name of the element: {Name}");
            Console.WriteLine($"Description of the element: {Description}");
            Console.WriteLine($"Filter of the element: {Filter}");
            Console.WriteLine($"Status of the element: {Finished}");
        }
        
        public void Update()
        {
            timeRemaining = alarmDateTime - DateTime.Now;
            Console.WriteLine("Time remaining: " + timeRemaining.TotalMilliseconds);
            if (timeRemaining.TotalMilliseconds <= 0 && Finished != "V")
            {
                Console.WriteLine("Time's up, you have failed to finish this task in time!");
                Finished = "X";
                Console.WriteLine($"Status of the element: {Finished}");
            }
        }
    }
}
