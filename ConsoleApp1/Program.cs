using System;
using System.Collections.Generic;
using System.Linq;

// Module 07: Dictionary Project
// This program manages a dictionary of Students (key) and their enrolled Courses (value, as a list of strings).
// A switch statement drives a menu that lets the user populate, display, modify, and sort the dictionary.

class Program
{
    // The main dictionary: key = student name, value = list of enrolled course names
    static Dictionary<string, List<string>> studentCourses = new Dictionary<string, List<string>>();

    static void Main(string[] args)
    {
        bool running = true;

        while (running)
        {
            PrintMenu();
            string? choice = Console.ReadLine();
            if (string.IsNullOrEmpty(choice))
            {
                Console.WriteLine("No input received. Please enter a menu option.\n");
                continue;
            }

            switch (choice)
            {
                case "1":
                    PopulateDictionary();
                    break;
                case "2":
                    DisplayDictionaryContents();
                    break;
                case "3":
                    RemoveKey();
                    break;
                case "4":
                    AddNewKeyAndValue();
                    break;
                case "5":
                    AddValueToExistingKey();
                    break;
                case "6":
                    SortKeys();
                    break;
                case "0":
                    running = false;
                    Console.WriteLine("Exiting program. Goodbye!");
                    break;
                default:
                    Console.WriteLine("Invalid option. Please choose a number from the menu.\n");
                    break;
            }
        }
    }

    static void PrintMenu()
    {
        Console.WriteLine("=========================================");
        Console.WriteLine(" Student Course Dictionary - Main Menu");
        Console.WriteLine("=========================================");
        Console.WriteLine("1. Populate the Dictionary");
        Console.WriteLine("2. Display Dictionary Contents");
        Console.WriteLine("3. Remove a Key");
        Console.WriteLine("4. Add a New Key and Value");
        Console.WriteLine("5. Add a Value to an Existing Key");
        Console.WriteLine("6. Sort the Keys");
        Console.WriteLine("0. Exit");
        Console.Write("Enter your choice: ");
    }

    static void PopulateDictionary()
    {
        studentCourses["Amina"] = new List<string> { "Math 101", "History 201" };
        studentCourses["Brian"] = new List<string> { "Computer Science 150" };
        studentCourses["Cynthia"] = new List<string> { "Biology 110", "Chemistry 120", "Physics 130" };
        studentCourses["David"] = new List<string> { "Economics 210" };

        Console.WriteLine("\nDictionary populated with sample students and courses.\n");
    }

    static void DisplayDictionaryContents()
    {
        if (studentCourses.Count == 0)
        {
            Console.WriteLine("\nThe dictionary is empty. Populate it first.\n");
            return;
        }

        Console.WriteLine("\n--- Method 1: Enumerating with foreach over KeyValuePair ---");
        foreach (KeyValuePair<string, List<string>> entry in studentCourses)
        {
            Console.WriteLine($"{entry.Key}: {string.Join(", ", entry.Value)}");
        }

        Console.WriteLine("\n--- Method 2: Enumerating over the Keys collection ---");
        foreach (string key in studentCourses.Keys)
        {
            Console.WriteLine($"Student: {key}");
        }

        Console.WriteLine("\n--- Method 3: Enumerating over the Values collection ---");
        foreach (List<string> courseList in studentCourses.Values)
        {
            Console.WriteLine($"Courses: {string.Join(", ", courseList)}");
        }

        Console.WriteLine();
    }

    static void RemoveKey()
    {
        Console.Write("\nEnter the student name (key) to remove: ");
        string? key = Console.ReadLine();

        if (string.IsNullOrEmpty(key))
        {
            Console.WriteLine("No student name entered.\n");
            return;
        }

        if (studentCourses.Remove(key))
        {
            Console.WriteLine($"'{key}' was successfully removed.\n");
        }
        else
        {
            Console.WriteLine($"'{key}' was not found in the dictionary.\n");
        }
    }

    static void AddNewKeyAndValue()
    {
        Console.Write("\nEnter the new student name (key): ");
        string? key = Console.ReadLine();

        if (string.IsNullOrEmpty(key))
        {
            Console.WriteLine("No student name entered.\n");
            return;
        }

        if (studentCourses.ContainsKey(key))
        {
            Console.WriteLine($"'{key}' already exists. Use option 5 to add a value to an existing key.\n");
            return;
        }

        Console.Write("Enter the course to assign to this student: ");
        string? course = Console.ReadLine();

        if (string.IsNullOrEmpty(course))
        {
            Console.WriteLine("No course entered.\n");
            return;
        }

        studentCourses.Add(key, new List<string> { course });
        Console.WriteLine($"Added '{key}' with course '{course}'.\n");
    }

    static void AddValueToExistingKey()
    {
        Console.Write("\nEnter the student name (key) to update: ");
        string? key = Console.ReadLine();

        if (string.IsNullOrEmpty(key))
        {
            Console.WriteLine("No student name entered.\n");
            return;
        }

        if (!studentCourses.ContainsKey(key))
        {
            Console.WriteLine($"'{key}' was not found. Use option 4 to add a new key.\n");
            return;
        }

        Console.Write("Enter the additional course to add: ");
        string? course = Console.ReadLine();

        if (string.IsNullOrEmpty(course))
        {
            Console.WriteLine("No course entered.\n");
            return;
        }

        studentCourses[key].Add(course);
        Console.WriteLine($"Added course '{course}' to '{key}'.\n");
    }

    static void SortKeys()
    {
        if (studentCourses.Count == 0)
        {
            Console.WriteLine("\nThe dictionary is empty. Populate it first.\n");
            return;
        }

        List<string> sortedKeys = studentCourses.Keys.ToList();
        sortedKeys.Sort();

        Console.WriteLine("\n--- Keys sorted alphabetically ---");
        foreach (string key in sortedKeys)
        {
            Console.WriteLine(key);
        }
        Console.WriteLine();
    }
}
