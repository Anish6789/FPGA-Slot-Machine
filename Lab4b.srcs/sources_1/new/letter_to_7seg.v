`timescale 1ns / 1ps
module letter_to_7seg(
    input wire [4:0] x,
    output reg [6:0] r
);
    always @(*) begin
        case (x)
            5'b00000: r = 7'b0000001; // 0 (active-low)
            5'b00001: r = 7'b1001111;
            5'b00010: r = 7'b0010010;
            5'b00011: r = 7'b0000110;
            5'b00100: r = 7'b1001100;
            5'b00101: r = 7'b0100100;
            5'b00110: r = 7'b0100000;
            5'b00111: r = 7'b0001111;
            5'b01000: r = 7'b0000000;
            5'b01001: r = 7'b0000100;
            5'b01010: r = 7'b0001000;
            5'b01011: r = 7'b1100000;
            5'b01100: r = 7'b0110001;
            5'b01101: r = 7'b1000010;
            5'b01110: r = 7'b0110000;
            5'b01111: r = 7'b0111000;
            default: r = 7'b1111111; // all segments off (active-low)
        endcase
    end
endmodule