using System;
using System.Collections.Generic;

namespace ContractorProject
{
    // This program demonstrates the Contractor and Subcontractor classes.
    // It allows the user to create Subcontractor instances and view their
    // calculated pay, including the 3% night shift differential.
    class Program
    {
        static List<Subcontractor> subcontractors = new List<Subcontractor>();

        static void Main(string[] args)
        {
            bool running = true;

            // Pre-load a couple of sample subcontractors so the program has
            // data to demonstrate immediately
            subcontractors.Add(new Subcontractor("Peter Kamau", 101, new DateTime(2023, 3, 15), 1, 25.00));
            subcontractors.Add(new Subcontractor("Grace Wanjiru", 102, new DateTime(2022, 11, 1), 2, 22.50));

            while (running)
            {
                Console.WriteLine("\n===== Contractor / Subcontractor Demo =====");
                Console.WriteLine("1. Add a new Subcontractor");
                Console.WriteLine("2. Display all Subcontractors");
                Console.WriteLine("3. Calculate pay for a Subcontractor");
                Console.WriteLine("0. Exit");
                Console.Write("Choose an option: ");

                string? choice = Console.ReadLine();

                switch (choice)
                {
                    case "1":
                        AddSubcontractor();
                        break;
                    case "2":
                        DisplaySubcontractors();
                        break;
                    case "3":
                        CalculatePayForSubcontractor();
                        break;
                    case "0":
                        running = false;
                        Console.WriteLine("Exiting program.");
                        break;
                    default:
                        Console.WriteLine("Invalid choice, try again.");
                        break;
                }
            }
        }

        // Prompts the user for details and creates a new Subcontractor instance
        static void AddSubcontractor()
        {
            Console.Write("\nEnter contractor name: ");
            string name = Console.ReadLine() ?? "";

            Console.Write("Enter contractor number: ");
            int number = int.Parse(Console.ReadLine() ?? "0");

            Console.Write("Enter start date (MM/DD/YYYY): ");
            DateTime startDate = DateTime.Parse(Console.ReadLine() ?? DateTime.Now.ToShortDateString());

            Console.Write("Enter shift (1 = Day, 2 = Night): ");
            int shift = int.Parse(Console.ReadLine() ?? "1");

            Console.Write("Enter hourly pay rate: ");
            double rate = double.Parse(Console.ReadLine() ?? "0");

            try
            {
                Subcontractor sub = new Subcontractor(name, number, startDate, shift, rate);
                subcontractors.Add(sub);
                Console.WriteLine("Subcontractor added successfully.");
            }
            catch (ArgumentException ex)
            {
                Console.WriteLine($"Error: {ex.Message}");
            }
        }

        // Displays all subcontractors currently stored
        static void DisplaySubcontractors()
        {
            if (subcontractors.Count == 0)
            {
                Console.WriteLine("\nNo subcontractors to display.");
                return;
            }

            Console.WriteLine("\n--- Subcontractor List ---");
            for (int i = 0; i < subcontractors.Count; i++)
            {
                Console.WriteLine($"{i + 1}. {subcontractors[i]}");
            }
        }

        // Prompts the user to choose a subcontractor and hours worked,
        // then calculates and displays the pay (with night shift differential applied)
        static void CalculatePayForSubcontractor()
        {
            DisplaySubcontractors();

            if (subcontractors.Count == 0)
                return;

            Console.Write("\nEnter the number of the subcontractor to calculate pay for: ");
            int index = int.Parse(Console.ReadLine() ?? "0") - 1;

            if (index < 0 || index >= subcontractors.Count)
            {
                Console.WriteLine("Invalid selection.");
                return;
            }

            Console.Write("Enter hours worked: ");
            double hours = double.Parse(Console.ReadLine() ?? "0");

            float pay = subcontractors[index].CalculatePay(hours);
            Console.WriteLine($"Total pay: {pay:C}");
        }
    }
}
