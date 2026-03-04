import java.util.ArrayList;
import java.util.List;

public class ThreadManager {
    private final List<SequenceCalculator> calculators;
    private final int sequenceStep;
    private final int[] threadDurations;

    public ThreadManager(int sequenceStep, int[] threadDurations) {
        this.sequenceStep = sequenceStep;
        this.threadDurations = threadDurations;
        this.calculators = new ArrayList<>();
    }

    public void startProcessing() {
        System.out.println("\n[System] Threads have been started. Waiting for results...\n");

        for (int i = 0; i < threadDurations.length; i++) {
            SequenceCalculator calculator = new SequenceCalculator(i + 1, sequenceStep, threadDurations[i]);
            calculators.add(calculator);

            Thread workerThread = new Thread(calculator::calculate);
            workerThread.start();
        }

        Thread managerThread = new Thread(this::manageThreadLifecycles);
        managerThread.start();

        try {
            managerThread.join();
        } catch (InterruptedException e) {
            System.out.println("[Error] Main thread was interrupted.");
        }
    }

    private void manageThreadLifecycles() {
        long startTimeNano = System.nanoTime();
        int stoppedThreadsCount = 0;
        int totalThreads = calculators.size();

        while (stoppedThreadsCount < totalThreads) {
            double elapsedSeconds = (System.nanoTime() - startTimeNano) / 1_000_000_000.0;

            for (SequenceCalculator calculator : calculators) {
                if (!calculator.isStopped() && elapsedSeconds >= calculator.getTargetDurationSeconds()) {
                    calculator.requestStop();
                    stoppedThreadsCount++;
                }
            }

            try {
                Thread.sleep(50); 
            } catch (InterruptedException e) {
                System.out.println("[Error] Manager timer interrupted.");
            }
        }
    }
}