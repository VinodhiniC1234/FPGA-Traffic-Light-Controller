// Clock Divider Module
// Converts fast FPGA clock into slow enable pulse

module clock_divider(
    input clk,
    input reset,
    output reg slow_clk
);

parameter COUNT_MAX = 25000000;

reg [24:0] count;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        count <= 0;
        slow_clk <= 0;
    end

    else
    begin
        if(count == COUNT_MAX-1)
        begin
            count <= 0;
            slow_clk <= ~slow_clk;
        end

        else
        begin
            count <= count + 1;
        end
    end
end

endmodule