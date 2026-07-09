SIM_DIR = sim
VCD     = seven_seg_controller.vcd
OUT     = $(SIM_DIR)/seven_seg.out

RTL = rtl/bcd_to_7seg.v rtl/clock_divider.v rtl/seven_seg_controller.v
TB  = tb/tb_seven_seg_controller.v

sim: $(OUT)
	vvp $(OUT)

$(OUT): $(RTL) $(TB)
	mkdir -p $(SIM_DIR)
	iverilog -o $(OUT) $(RTL) $(TB)

wave: sim
	gtkwave $(VCD) &

clean:
	rm -rf $(SIM_DIR) $(VCD)

.PHONY: sim wave clean
