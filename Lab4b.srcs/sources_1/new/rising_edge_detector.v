`timescale 1ns / 1ps
module rising_edge_detector(
    input wire clk,
    input wire signal,
    input wire reset,
    output reg outedge
);
    localparam  S0 = 2'd0,
                S1 = 2'd1,
                S2 = 2'd2,
                S3 = 2'd3;
                
    wire slow_clk;
    reg [1:0] state, next_state;
    
    clkdiv c1(.clk(clk), .reset(reset), .clk_out(slow_clk));
    
    // Combinational logic: next state + output.
    always @(*) begin
    // Sequential logic on the slow clock with asynchronous reset.
        next_state = state;
        case (state)
            S0: begin
                if (signal) next_state = S1;
            end
            S1: begin
                if (signal) next_state = S2;
                if (~signal) next_state = S0;
            end
            S2: begin
                if (~signal) next_state = S0;
            end
            S3: begin
                next_state = S0;
            end
        endcase
        
        outedge = 0;
        if (state == S1) outedge = 1;        
    end
    
    always @(posedge slow_clk or posedge reset) begin
    // Hint: don't forget about the reset signal, which can be handled with an if-statement.
        if (reset) state <= S0;
        else state <= next_state;
    end
endmodule