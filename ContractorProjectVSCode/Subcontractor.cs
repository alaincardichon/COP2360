using System;

namespace ContractorProject
{
    // Subcontractor is derived from Contractor (inheritance), adding shift
    // and hourly pay rate information. Shift 1 = day shift, Shift 2 = night shift.
    public class Subcontractor : Contractor
    {
        // Backing fields
        private int shift;
        private double hourlyPayRate;

        // Night shift employees receive a 3% pay differential
        private const double NightShiftDifferential = 0.03;

        // Property (accessor/mutator) for shift.
        // Validates that only 1 (day) or 2 (night) are accepted.
        public int Shift
        {
            get { return shift; }
            set
            {
                if (value == 1 || value == 2)
                    shift = value;
                else
                    throw new ArgumentException("Shift must be 1 (day) or 2 (night).");
            }
        }

        // Property (accessor/mutator) for hourly pay rate
        public double HourlyPayRate
        {
            get { return hourlyPayRate; }
            set { hourlyPayRate = value; }
        }

        // Default constructor
        public Subcontractor() : base()
        {
            shift = 1;
            hourlyPayRate = 0.0;
        }

        // Constructor that sets subcontractor-specific fields only
        public Subcontractor(int shift, double hourlyPayRate) : base()
        {
            Shift = shift;
            HourlyPayRate = hourlyPayRate;
        }

        // Full constructor that also initializes the inherited Contractor fields
        public Subcontractor(string name, int contractorNumber, DateTime startDate,
                              int shift, double hourlyPayRate)
            : base(name, contractorNumber, startDate)
        {
            Shift = shift;
            HourlyPayRate = hourlyPayRate;
        }

        // Calculates and returns pay for a given number of hours worked.
        // Night shift (shift == 2) employees get a 3% pay differential applied
        // to their hourly rate before the calculation.
        public float CalculatePay(double hoursWorked)
        {
            double effectiveRate = HourlyPayRate;

            if (Shift == 2)
            {
                effectiveRate = HourlyPayRate + (HourlyPayRate * NightShiftDifferential);
            }

            double totalPay = effectiveRate * hoursWorked;
            return (float)totalPay;
        }

        // Overrides ToString to include subcontractor-specific details
        public override string ToString()
        {
            string shiftLabel = Shift == 1 ? "Day" : "Night";
            return $"{base.ToString()}, Shift: {shiftLabel}, Hourly Rate: {HourlyPayRate:C}";
        }
    }
}
