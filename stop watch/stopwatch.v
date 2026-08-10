`timescale 1ns/1ps

module stopwatch #(
    parameter integer CLK_FREQ_HZ = 50_000_000
)(
    input  wire clk,
    input  wire reset,
    input  wire start_stop,

    output reg [3:0] minute_tens,
    output reg [3:0] minute_ones,
    output reg [3:0] second_tens,
    output reg [3:0] second_ones,
    output reg [3:0] centisecond_tens,
    output reg [3:0] centisecond_ones
);

    // One centisecond = 10 ms
    localparam integer TICK_COUNT = CLK_FREQ_HZ / 100;

    reg [31:0] clk_counter;

    // Stopwatch running state
    reg running;

    // Previous value of start_stop for edge detection
    reg start_stop_prev;

    // Start/Stop control
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            running        <= 1'b0;
            start_stop_prev <= 1'b0;
        end
        else begin
            start_stop_prev <= start_stop;

            // Detect rising edge of start_stop
            if (start_stop && !start_stop_prev)
                running <= ~running;
        end
    end

    // Stopwatch counting logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            clk_counter      <= 32'd0;

            minute_tens      <= 4'd0;
            minute_ones      <= 4'd0;

            second_tens      <= 4'd0;
            second_ones      <= 4'd0;

            centisecond_tens <= 4'd0;
            centisecond_ones <= 4'd0;
        end
        else if (running) begin

            if (clk_counter == TICK_COUNT - 1) begin

                clk_counter <= 32'd0;

                // Centiseconds
                if (centisecond_ones == 4'd9) begin
                    centisecond_ones <= 4'd0;

                    if (centisecond_tens == 4'd9) begin
                        centisecond_tens <= 4'd0;

                        // Seconds
                        if (second_ones == 4'd9) begin
                            second_ones <= 4'd0;

                            if (second_tens == 4'd5) begin
                                second_tens <= 4'd0;

                                // Minutes
                                if (minute_ones == 4'd9) begin
                                    minute_ones <= 4'd0;

                                    if (minute_tens == 4'd5)
                                        minute_tens <= 4'd0;
                                    else
                                        minute_tens <= minute_tens + 1'b1;
                                end
                                else begin
                                    minute_ones <= minute_ones + 1'b1;
                                end
                            end
                            else begin
                                second_tens <= second_tens + 1'b1;
                            end
                        end
                        else begin
                            second_ones <= second_ones + 1'b1;
                        end
                    end
                    else begin
                        centisecond_tens <= centisecond_tens + 1'b1;
                    end
                end
                else begin
                    centisecond_ones <= centisecond_ones + 1'b1;
                end
            end
            else begin
                clk_counter <= clk_counter + 1'b1;
            end
        end
    end

endmodule