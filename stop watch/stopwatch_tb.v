`timescale 1ns/1ps

module stopwatch_tb;

    reg clk;
    reg reset;
    reg start_stop;

    wire [3:0] minute_tens;
    wire [3:0] minute_ones;
    wire [3:0] second_tens;
    wire [3:0] second_ones;
    wire [3:0] centisecond_tens;
    wire [3:0] centisecond_ones;

    // Instantiate DUT
    stopwatch #(
        .CLK_FREQ_HZ(1000)
    ) uut (
        .clk(clk),
        .reset(reset),
        .start_stop(start_stop),

        .minute_tens(minute_tens),
        .minute_ones(minute_ones),
        .second_tens(second_tens),
        .second_ones(second_ones),
        .centisecond_tens(centisecond_tens),
        .centisecond_ones(centisecond_ones)
    );

    // 1000 Hz clock
    // Period = 1 ms
    initial begin
        clk = 1'b0;
        forever #500 clk = ~clk;
    end

    // Display simulation values
    initial begin
        $monitor(
            "Time = %0d%0d:%0d%0d:%0d%0d | Running = %b",
            minute_tens,
            minute_ones,
            second_tens,
            second_ones,
            centisecond_tens,
            centisecond_ones,
            uut.running
        );
    end

    // Test sequence
    initial begin

        // Initial values
        reset = 1'b1;
        start_stop = 1'b0;

        #2000;

        // Release reset
        reset = 1'b0;

        #2000;

        // Start stopwatch
        start_stop = 1'b1;
        #1000;
        start_stop = 1'b0;

        // Run for approximately 3 seconds
        #3_000_000;

        // Stop stopwatch
        start_stop = 1'b1;
        #1000;
        start_stop = 1'b0;

        // Wait while stopped
        #1_000_000;

        // Start again
        start_stop = 1'b1;
        #1000;
        start_stop = 1'b0;

        // Run again
        #1_000_000;

        // Reset
        reset = 1'b1;
        #2000;
        reset = 1'b0;

        #5000;

        $finish;
    end

endmodule