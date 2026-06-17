`timescale 1ns/1ps

module traffic_controller_tb;


// Inputs

reg clk;
reg reset;


// Outputs

wire NS_RED;
wire NS_YELLOW;
wire NS_GREEN;

wire EW_RED;
wire EW_YELLOW;
wire EW_GREEN;



// Connect DUT

traffic_controller DUT
(
    .clk(clk),
    .reset(reset),

    .NS_RED(NS_RED),
    .NS_YELLOW(NS_YELLOW),
    .NS_GREEN(NS_GREEN),

    .EW_RED(EW_RED),
    .EW_YELLOW(EW_YELLOW),
    .EW_GREEN(EW_GREEN)
);



// Clock generation

always
begin
    #5 clk = ~clk;
end



// Test

initial
begin

    // waveform file

    $dumpfile("traffic_controller.vcd");
    $dumpvars(0,traffic_controller_tb);


    // initial values

    clk = 0;
    reset = 1;


    // reset

    #20;
    reset = 0;


    // run

    #250;


    $finish;

end



// Display results

initial
begin

$monitor(
"Time=%0t | NS R=%b Y=%b G=%b | EW R=%b Y=%b G=%b",
$time,
NS_RED,
NS_YELLOW,
NS_GREEN,
EW_RED,
EW_YELLOW,
EW_GREEN
);

end


endmodule