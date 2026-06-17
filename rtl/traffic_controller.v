module traffic_controller(

input clk,
input reset,


output reg NS_RED,
output reg NS_YELLOW,
output reg NS_GREEN,


output reg EW_RED,
output reg EW_YELLOW,
output reg EW_GREEN

);


// FSM states

parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;


reg [1:0] state;
reg [1:0] next_state;


// timer

reg [3:0] count;



// State memory

always @(posedge clk or posedge reset)

begin

if(reset)

begin
state <= S0;
count <= 0;
end


else

begin

if(count == 5)

begin
state <= next_state;
count <= 0;
end


else

begin
count <= count + 1;
end


end

end




// Next state logic

always @(*)

begin

case(state)


S0:
next_state = S1;


S1:
next_state = S2;


S2:
next_state = S3;


S3:
next_state = S0;


default:
next_state = S0;


endcase


end





// Output logic

always @(*)

begin


// default

NS_RED=0;
NS_YELLOW=0;
NS_GREEN=0;

EW_RED=0;
EW_YELLOW=0;
EW_GREEN=0;



case(state)



S0:

begin
NS_GREEN = 1;
EW_RED = 1;
end



S1:

begin
NS_YELLOW = 1;
EW_RED = 1;
end



S2:

begin
NS_RED = 1;
EW_GREEN = 1;
end



S3:

begin
NS_RED = 1;
EW_YELLOW = 1;
end



endcase


end


endmodule