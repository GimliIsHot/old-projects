using System;

namespace Passwordgen
{
    class HelloWorld 
    {
        static void Main(string[] args)
        {
            Console.WriteLine("Welcome! Choose one of the options:");
            Console.WriteLine("1. Generate a password");
            Console.WriteLine("2. Exit");
            Console.Write("\nYour choice: ");
            string option = Console.ReadLine();

            if (option == "1")
            {
                Console.WriteLine("\nPassword generator");
                Console.WriteLine("-------------------");
                Console.Write("\nHow many passwords do you want to create? ");
                Console.Write("Write the answer using digits without commas.");
                Console.Write("\nPassword count: ");
                int passwordCount = Convert.ToInt32(Console.ReadLine());
                for (int i = 0; i < passwordCount; i++)
                {

                    Console.Write("Enter password length: ");
                    int passwordLength = Convert.ToInt32(Console.ReadLine());

                    Console.Write("Do you want to use letters? (yes/no): ");
                    string userInput = Console.ReadLine().ToLower();
                    bool useLetters = userInput == "yes" || userInput == "y" || userInput == "YES" || userInput == "Y";
                    
                    Console.Write("Do you want to use symbols? (yes/no): ");
                    userInput = Console.ReadLine().ToLower();
                    bool useSymbols = userInput == "yes" || userInput == "y" || userInput == "YES" || userInput == "Y";
                    
                    Console.Write("Do you want to use numbers? (yes/no): ");
                    userInput = Console.ReadLine().ToLower();
                    bool useNumbers = userInput == "yes" || userInput == "y" || userInput == "YES" || userInput == "Y";

                    string password = GeneratePassword(passwordLength, useLetters, useSymbols, useNumbers);
                    Console.WriteLine($"\nCreated password: {password}");
                }
            }
            else if (option == "2")
            {
                Console.WriteLine("Exiting...");
            }
            else
            {
                Console.WriteLine("Option does not exist. Exiting...");
            }
        }

        static string GeneratePassword(int passwordLength, bool useLetters, bool useSymbols, bool useNumbers)
        {
            string letterChars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
            string symbolChars = "!@#$%^&*()_+-=[]{}|;':\"<>,.?/";
            string numberChars = "0123456789";
            string allowedChars = "";
        
            if (useLetters)
                allowedChars += letterChars;
            if (useSymbols)
                allowedChars += symbolChars;
            if (useNumbers)
                allowedChars += numberChars;

            if (passwordLength <= 0 || allowedChars.Length == 0)
                return "";
        
            Random rng = new Random();
            char[] password = new char[passwordLength];
            for (int i = 0; i < passwordLength; i++)
            {
                password[i] = allowedChars[rng.Next(allowedChars.Length)];
            }
        
            return new string(password);
        }
    }
}
