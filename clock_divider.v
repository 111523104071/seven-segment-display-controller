// =============================================================================
// Module      : seven_seg_controller
// Description : Top-level controller. Contains a BCD counter (0-9) that
//               increments on every "tick" from the clock divider, and feeds
//               the current digit into the bcd_to_7seg decoder to drive a
//               single common-cathode 7-segment display.
//
//               This models a real display controller: a slow internal
//               clock event updates the digit being shown, and the decoder
//               (lookup table) continuously converts that digit into the
//               correct segment pattern.
//
// Parameters  : SIM_MODE - when 1, uses a tiny clock-divider count so the
//               design can be simulated quickly in GTKWave. Set to 0 for
//               real hardware / FPGA synthesis.
// Author      : <Your Name>
// =============================================================================
module seven_seg_controller #(
    parameter SIM_MODE = 1
) (
    input  wire       clk,     // system clock
    input  wire        rst,    // synchronous/async active-high reset
    output wire [6:0]  seg,    // 7-segment output {g,f,e,d,c,b,a}
    output reg  [3:0]  digit   // current BCD digit being displayed (debug/observability)
);

    wire tick;

    // Clock divider: small count in simulation, real 1 Hz divider on hardware
    clock_divider #(
        .COUNT_MAX (SIM_MODE ? 4 : 25_000_000)
    ) u_clock_divider (
        .clk  (clk),
        .rst  (rst),
        .tick (tick)
    );

    // BCD digit counter: cycles 0 -> 9 -> 0 ...
    always @(posedge clk or posedge rst) begin
        if (rst)
            digit <= 4'd0;
        else if (tick) begin
            if (digit == 4'd9)
                digit <= 4'd0;
            else
                digit <= digit + 1'b1;
        end
    end

    // Combinational lookup-table decoder
    bcd_to_7seg u_bcd_to_7seg (
        .bcd (digit),
        .seg (seg)
    );

endmodule
