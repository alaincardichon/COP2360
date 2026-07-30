using System;

namespace ContractorProject
{
    // Base class representing a general Contractor.
    // Holds the contractor's name, number, and start date, with accessor (get)
    // and mutator (set) functions implemented as C# properties.
    public class Contractor
    {
        // Backing fields
        private string name;
        private int contractorNumber;
        private DateTime startDate;

        // Property (accessor/mutator) for the contractor's name
        public string Name
        {
            get { return name; }
            set { name = value; }
        }

        // Property (accessor/mutator) for the contractor's number
        public int ContractorNumber
        {
            get { return contractorNumber; }
            set { contractorNumber = value; }
        }

        // Property (accessor/mutator) for the contractor's start date
        public DateTime StartDate
        {
            get { return startDate; }
            set { startDate = value; }
        }

        // Default constructor
        public Contractor()
        {
            name = "Unknown";
            contractorNumber = 0;
            startDate = DateTime.Now;
        }

        // Parameterized constructor
        public Contractor(string name, int contractorNumber, DateTime startDate)
        {
            this.name = name;
            this.contractorNumber = contractorNumber;
            this.startDate = startDate;
        }

        // Returns a readable summary of the contractor's basic information
        public override string ToString()
        {
            return $"Name: {Name}, Number: {ContractorNumber}, Start Date: {StartDate.ToShortDateString()}";
        }
    }
}
