module traffic_fsm(
    input clk,
    input rst_n,
    input sensor,
    output reg red,
    output reg yellow,
    output reg green
);

// State Declaration
parameter RED    = 2'b00,
          GREEN  = 2'b01,
          YELLOW = 2'b10;

reg [1:0] state, next_state;

// Present State Logic
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        state <= RED;
    else
        state <= next_state;
end

// Next State Logic
always @(*) // Fixed sensitivity list
begin
    next_state = RED; // Default state

    case(state)
        RED :
        begin
            if(sensor)
                next_state = GREEN;
            else
                next_state = RED;
        end

        GREEN :
        begin
            if(sensor)        // Fixed logic flaw: stay green if sensor active
                next_state = GREEN;
            else
                next_state = YELLOW;
        end

        YELLOW :
        begin
            next_state = RED;
        end

        default :
            next_state = RED;
    endcase
end

// Output Logic
always @(*) // Fixed sensitivity list
begin
    red    = 0;
    yellow = 0;
    green  = 0;

    case(state)
        RED    : red = 1;
        GREEN  : green = 1;
        YELLOW : yellow = 1;
    endcase
end

endmodule