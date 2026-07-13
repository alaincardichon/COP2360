using System;

class Program
{
    static void Main(string[] args)
    {
        if (args.Length < 2)
        {
            Console.WriteLine("Usage: dotnet run -- <firstNumber> <secondNumber>");
            Console.WriteLine("Example: dotnet run -- 10 2");
            return;
        }

        try
        {
            int number1 = Convert.ToInt32(args[0]);
            int number2 = Convert.ToInt32(args[1]);

            int result = Divide(number1, number2);
            Console.WriteLine($"The result of {number1} divided by {number2} is: {result}");
        }
        catch (FormatException ex)
        {
            Console.WriteLine("Error: One or both of the arguments are not valid integers.");
            Console.WriteLine($"Detailed error message: {ex.Message}");
        }
        catch (DivideByZeroException ex)
        {
            Console.WriteLine("Error: Division by zero is not allowed.");
            Console.WriteLine($"Detailed error message: {ex.Message}");
        }
        catch (OverflowException ex)
        {
            Console.WriteLine("Error: One or both numbers are too large or too small to be converted to an integer.");
            Console.WriteLine($"Detailed error message: {ex.Message}");
        }
        catch (Exception ex)
        {
            Console.WriteLine("An unexpected error occurred.");
            Console.WriteLine($"Detailed error message: {ex.Message}");
        }
    }

    static int Divide(int a, int b)
    {
        return a / b;
    }
}