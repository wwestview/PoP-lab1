import java.util.Scanner;

public class Main {
    public static void main() {
        Scanner scanner = new Scanner(System.in);

        System.out.print("Enter the lifetime of each thread in seconds, separated by spaces: ");
        String input = scanner.nextLine();

        String[] timeStrings = input.trim().split("\\s+");
        int[] threadDurations = new int[timeStrings.length];

        for (int i = 0; i < timeStrings.length; i++) {
            try {
                threadDurations[i] = Integer.parseInt(timeStrings[i]);
            } catch (NumberFormatException e) {
                System.out.printf("[Warning] Invalid input detected: '%s'. Defaulting to 1 second.%n", timeStrings[i]);
                threadDurations[i] = 1;
            }
        }

        System.out.print("Enter the step for the numerical sequence: ");
        int sequenceStep;
        
        try {
            sequenceStep = Integer.parseInt(scanner.nextLine());
        } catch (NumberFormatException e) {
            System.out.println("[Warning] Invalid step input. Defaulting to 1.");
            sequenceStep = 1;
        }

        ThreadManager manager = new ThreadManager(sequenceStep, threadDurations);
        manager.startProcessing();

        System.out.println("\n[System] All threads have completed their tasks.");
        scanner.close();
    }
}