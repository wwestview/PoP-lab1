using System;

namespace ThreadSharp
{
    class Entry
    {
        static void Main()
        {
            Console.Write("Enter the lifetime of each thread in seconds, separated by spaces: ");
            string input = Console.ReadLine();

            string[] timeStrings = input.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            int[] threadDurations = new int[timeStrings.Length];

            for (int i = 0; i < timeStrings.Length; i++)
            {
                if (!int.TryParse(timeStrings[i], out threadDurations[i]))
                {
                    Console.WriteLine($"[Warning] Invalid input detected: '{timeStrings[i]}'. Defaulting to 1 second.");
                    threadDurations[i] = 1;
                }
            }

            Console.Write("Enter the step for the numerical sequence: ");
            int sequenceStep;

            if (!int.TryParse(Console.ReadLine(), out sequenceStep))
            {
                Console.WriteLine("[Warning] Invalid step input. Defaulting to 1.");
                sequenceStep = 1;
            }

            ThreadManager manager = new ThreadManager(sequenceStep, threadDurations);
            manager.StartProcessing();

            Console.WriteLine("\n[System] All threads have completed their tasks. Press any key to exit.");
            Console.ReadKey();
        }
    }
}