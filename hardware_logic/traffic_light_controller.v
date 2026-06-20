`timescale 1ns / 1ps

module traffic_light_controller #(
    parameter DIV_MAX = 10 // Kept low so the simulation runs fast
)(
    input wire clk,      // System clock
    input wire rst_n,    // Active-low asynchronous reset
    output reg [2:0] light_ns, // North-South {Red, Yellow, Green}
    output reg [2:0] light_ew  // East-West {Red, Yellow, Green}
);

    // FSM State Encoding
    localparam S0_NS_G_EW_R = 2'b00;
    localparam S1_NS_Y_EW_R = 2'b01;
    localparam S2_NS_R_EW_G = 2'b10;
    localparam S3_NS_R_EW_Y = 2'b11;

    // Traffic Light Color Encoding (R, Y, G)
    localparam RED    = 3'b100;
    localparam YELLOW = 3'b010;
    localparam GREEN  = 3'b001;

    reg [1:0] state, next_state;
    reg [3:0] timer;
    
    // Clock Divider Logic (Generate a simulation tick)
    reg [31:0] clk_counter;
    reg tick;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            clk_counter <= 0;
            tick <= 0;
        end else begin
            if (clk_counter == (DIV_MAX - 1)) begin
                clk_counter <= 0;
                tick <= 1; // Pulse high for one clock cycle
            end else begin
                clk_counter <= clk_counter + 1;
                tick <= 0;
            end
        end
    end

    // FSM Timer and State Register
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S0_NS_G_EW_R;
            timer <= 0;
        end else if (tick) begin // Only transition on the divided clock tick
            if ((state == S0_NS_G_EW_R && timer == 5) ||
                (state == S1_NS_Y_EW_R && timer == 2) ||
                (state == S2_NS_R_EW_G && timer == 5) ||
                (state == S3_NS_R_EW_Y && timer == 2)) begin
                
                state <= next_state;
                timer <= 0; // Reset timer on state transition
            end else begin
                timer <= timer + 1; // Increment timer
            end
        end
    end

    // Next State Combinational Logic
    always @(*) begin
        case (state)
            S0_NS_G_EW_R: next_state = S1_NS_Y_EW_R;
            S1_NS_Y_EW_R: next_state = S2_NS_R_EW_G;
            S2_NS_R_EW_G: next_state = S3_NS_R_EW_Y;
            S3_NS_R_EW_Y: next_state = S0_NS_G_EW_R;
            default:      next_state = S0_NS_G_EW_R;
        endcase
    end

    // Output Combinational Logic
    always @(*) begin
        case (state)
            S0_NS_G_EW_R: begin
                light_ns = GREEN;
                light_ew = RED;
            end
            S1_NS_Y_EW_R: begin
                light_ns = YELLOW;
                light_ew = RED;
            end
            S2_NS_R_EW_G: begin
                light_ns = RED;
                light_ew = GREEN;
            end
            S3_NS_R_EW_Y: begin
                light_ns = RED;
                light_ew = YELLOW;
            end
            default: begin
                light_ns = RED;
                light_ew = RED;
            end
        endcase
    end

endmodule