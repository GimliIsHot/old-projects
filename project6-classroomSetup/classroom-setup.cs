using System;
using System.Globalization;

public class HelloWorld
{
    
     public static SchoolClass[] allClasses = new SchoolClass[1];
     static void Main()
    {
        // for (int i = 0; i < allClasses.Length; i++)
        //{
        //    if (allClasses[i] == null)
        //    {
        //         allClasses[i] = new SchoolClass();
        //        allClasses[i].Register();
        //    }
        //}

        // SchoolClass[] allClasses = new SchoolClass[ClassCountInput];
        // for (int a = 1; a<Ammount; a++)
        // { 
        // allClasses[a] = new SchoolClass();
        // allClasses[a].SchoolClass();
        // }
       
        int loop = 1;
        do
        {
            Console.WriteLine("======School Menu======");
            Console.WriteLine("Choose an action: ");
            Console.WriteLine("_________________");
            Console.WriteLine("1. Create new class/es.");
            Console.WriteLine("2. Print class information.");
            Console.WriteLine("_________________");
            int action;
            action = Convert.ToInt32(Console.ReadLine());
            switch (action)
            {
                case 1:
                    Console.WriteLine("Enter class count: ");
                    int classCount;
                    classCount = Convert.ToInt32(Console.ReadLine());
                    Array.Resize(ref allClasses, classCount);
                    // SchoolClass[] allClasses = new SchoolClass[classCount];
                    for (int a = 0; a < allClasses.Length; a++)
                    {
                        allClasses[a] = new SchoolClass();
                        allClasses[a].Register();
                    }

                    break;
                case 2:
                    Console.WriteLine("===Class Information===\n");
                    for (int b = 0; b < allClasses.Length; b++)
                    {
                        if (allClasses[b] != null)
                        {
                            allClasses[b].Output();
                        }
                        else
                        {
                            Console.WriteLine("Class is not created yet.");
                        }
                    }
                    break;

                default:
                    Console.WriteLine("Option does not exist.");
                    break;
            }
        }
        while (loop == 1);
    }
    public class Student
    {
        public string FirstName;
        public string LastName;
        public string PersonalCode;
        public int Age;

        public void AddStudent()
        {
            Console.WriteLine("========================================================");
            Console.Write("Enter student's first name: ");
            FirstName = Convert.ToString(Console.ReadLine());
            Console.Write("Enter student's last name: ");
            LastName = Convert.ToString(Console.ReadLine());
            do
            {
                Console.WriteLine("Enter student's personal code: ");
                PersonalCode = Convert.ToString(Console.ReadLine());
                if (PersonalCode.Length != 12)
                {
                    Console.WriteLine("Such a personal code does not exist.");
                }
            }
            while (PersonalCode.Length != 12);
            Age=CalculateAge();
            Console.WriteLine("Student age: " + Age);
            Console.WriteLine("========================================================");
           
        }
        public int CalculateAge()
        {
            if (PersonalCode.Length == 12)
            {
                PersonalCode = PersonalCode.Substring(0, PersonalCode.Length - 6);
            }
            DateTime today = DateTime.Today;
            DateTime birthDate;
            if (DateTime.TryParseExact(PersonalCode, "ddMMyy", CultureInfo.InvariantCulture, DateTimeStyles.None, out birthDate)) // checks if it can convert to date, if yes then it does
            {
                int age = today.Year - birthDate.Year; // 17 
                if (birthDate > today.AddYears(-age)) age--; // compares converted date with (today - calculated years)
                return age; // if birth date is larger than today-calculated years, then subtract one year from age
            }
            else
            {
                Console.WriteLine("Invalid personal code.");
                return -1;
            }
        }
    }
    public class Teacher
    {
        public string FirstName;
        public string LastName;
        public int Salary;
        public int SalaryAfterTaxes;
        public int Age;

        public void CreateTeacher()
        {
            Console.WriteLine("========================================================");
            Console.WriteLine("Enter teacher first name: ");
            FirstName = Convert.ToString(Console.ReadLine());
            Console.WriteLine("Enter teacher last name: ");
            LastName = Convert.ToString(Console.ReadLine());
            Console.WriteLine("Enter teacher salary: ");
            Salary = Convert.ToInt32(Console.ReadLine());
            SalaryAfterTaxes = Salary - ((Salary / 100) * 21);
            Console.WriteLine("Teacher salary after taxes: " + SalaryAfterTaxes);
            Console.WriteLine("Enter teacher age: ");
            Age = Convert.ToInt32(Console.ReadLine());
            Console.WriteLine("========================================================");

        }
        public void Output()
        {
            Console.WriteLine("Class teacher first name: " + FirstName);
            Console.WriteLine("Class teacher last name: " + LastName);
            Console.WriteLine("Class teacher salary: " + Salary);
            Console.WriteLine("Class teacher salary after taxes: " + SalaryAfterTaxes);
            Console.WriteLine("Class teacher age: " + Age);
        }

    }
    public class SchoolClass
    {
        public Student[] allStudents = new Student[1];
        //Student[] allStudents;
        public string ClassName;
        public string ClassInfo;
        public int StudentCount;
        public int Oldest;
        Teacher ClassTeacher = new Teacher();

        public void Register()
        {
            Console.Write("Enter class name: ");
            ClassName = Convert.ToString(Console.ReadLine());
            Console.Write("Enter class info: ");
            ClassInfo = Convert.ToString(Console.ReadLine());
            int enteredStudentCount;
            Console.WriteLine("Enter student count in the class: ");
            enteredStudentCount = Convert.ToInt32(Console.ReadLine());
            StudentCount = enteredStudentCount;
            Array.Resize(ref allStudents, enteredStudentCount);
            //allStudents = new Student[enteredStudentCount];
            for (int i = 0; i < allStudents.Length; i++)
            {
                allStudents[i] = new Student();
                allStudents[i].AddStudent();
                allStudents[i].CalculateAge();
            }
            ClassTeacher.CreateTeacher();
            Console.WriteLine("CLASS SUCCESSFULLY CREATED!");
        }

        public void Output()
        {
            Oldest = 0;
            Console.WriteLine("========================OUTPUT==========================");
            Console.WriteLine("Class name: " + ClassName);
            Console.WriteLine("Information about class: " + ClassInfo);
            Console.WriteLine("Student count in class: " + StudentCount);
            Console.WriteLine("Class teacher info: ");
            ClassTeacher.Output();
            for (int b = 0; b < allStudents.Length; b++)
            {
                if (Oldest <= allStudents[b].Age)
                {
                    Oldest = allStudents[b].Age;
                }
            }
            Console.WriteLine("Oldest age in class: " +Oldest+ " years.");
            Console.WriteLine("========================================================");
        }
        
    }
}
