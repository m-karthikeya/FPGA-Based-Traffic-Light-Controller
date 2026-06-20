`timescale 1ns / 1ps

module tb_traffic_light_controller();

    // Inputs
    reg clk;
    reg rst_n;

    // Outputs
    wire [2:0] light_ns;
    wire [2:0] light_ew;

    // Instantiate the Unit Under Test (UUT)
    traffic_light_controller #(
        .DIV_MAX(2) // Extremely fast divider for quick simulation
    ) uut (
        .clk(clk), 
        .rst_n(rst_n), 
        .light_ns(light_ns), 
        .light_ew(light_ew)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        // ----------------------------------------------------
        // REQUIRED FOR ICARUS VERILOG / GTKWAVE
        // Configured to dump into the waveforms/ folder
        // ----------------------------------------------------
        $dumpfile("waveforms/waveform.vcd"); 
        $dumpvars(0, tb_traffic_light_controller);

        // Initialize Inputs
        clk = 0;
        rst_n = 0;

        // Apply Reset
        #20;
        rst_n = 1;

        // Run simulation long enough to observe at least one full cycle
        #500;
        
        $display("========================================");
        $display("Simulation Complete.");
        $display("========================================");
        $finish;
    end
    
    // Human-readable console output for portfolio proof
    always @(light_ns or light_ew) begin
        $display("========================================");
        $display("Time: %0t ns", $time);
        $display("[North-South Signal] ---> %s", 
                 (light_ns == 3'b001) ? "🟢 GREEN " : 
                 (light_ns == 3'b010) ? "🟡 YELLOW" : "🔴 RED   ");
        $display("[East-West Signal]   ---> %s", 
                 (light_ew == 3'b001) ? "🟢 GREEN " : 
                 (light_ew == 3'b010) ? "🟡 YELLOW" : "🔴 RED   ");
    end

endmodule