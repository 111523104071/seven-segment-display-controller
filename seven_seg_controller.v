// =============================================================================
// Module      : bcd_to_7seg
// Description : Combinational BCD (0-9) to 7-segment display decoder.
//               Implemented as a lookup table (case statement) that maps each
//               4-bit BCD digit to the corresponding 7-segment pattern.
// Convention  : Common-Cathode display, ACTIVE-HIGH segments.
//               Segment bit order : seg = {g,f,e,d,c,b,a}
//
//                    --- a ---
//                   |         |
//                   f         b
//                   |         |
//                    --- g ---
//                   |         |
//                   e         c
//                   |         |
//                    --- d ---
//
// Author      : <Your Name>
// =============================================================================
module bcd_to_7seg (
    input  wire [3:0] bcd,       // BCD input digit (0-9)
    output reg  [6:0] seg        // 7-segment output {g,f,e,d,c,b,a}
);

    always @(*) begin
        case (bcd)
            4'd0: seg = 7'b0111111; // 0
            4'd1: seg = 7'b0000110; // 1
            4'd2: seg = 7'b1011011; // 2
            4'd3: seg = 7'b1001111; // 3
            4'd4: seg = 7'b1100110; // 4
            4'd5: seg = 7'b1101101; // 5
            4'd6: seg = 7'b1111101; // 6
            4'd7: seg = 7'b0000111; // 7
            4'd8: seg = 7'b1111111; // 8
            4'd9: seg = 7'b1101111; // 9
            default: seg = 7'b0000000; // blank for invalid BCD (10-15)
        endcase
    end

endmodule
