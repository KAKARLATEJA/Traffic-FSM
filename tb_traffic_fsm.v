// Added the missing backtick here
`timescale 1ns/1ps

module tb_traffic_fsm;

reg clk;
reg rst_n;
reg sensor;

wire red;
wire yellow;
wire green;

traffic_fsm dut(
    .clk(clk),
    .rst_n(rst_n),
    .sensor(sensor),
    .red(red),
    .yellow(yellow),
    .green(green)
);

// Clock Generation (10ns period: edges at 5, 15, 25, 35...)
always #5 clk = ~clk;

initial
begin
    $dumpfile("dump.vcd");
    $dumpvars;
    
    clk    = 0;
    rst_n  = 0;
    sensor = 0;

    // Reset released at 12ns (safely away from the 15ns clock edge)
    #12 rst_n = 1;

    // Trigger sensor at 22ns
    #10 sensor = 1;

    // Hold sensor high for 20ns to observe stable GREEN state
    #20; 

    // Release sensor at 52ns
    sensor = 0;

    // Let it cycle through YELLOW and back to RED
    #40 $finish;
end

initial
begin
    $monitor("Time = %0t | sensor = %b | RED = %b | YELLOW = %b | GREEN = %b",
              $time, sensor, red, yellow, green);
end

endmodule