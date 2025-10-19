// File: ahb_lite_slave.v
// Simple AHB-Lite Slave supporting single (non-burst) READ/WRITE transfers.

module ahb_lite_slave (
    input logic hclk,
    input logic hresetn,

    // Address and Control
    input logic [31:0] haddr,
    input logic [2:0] hsize,
    input logic [2:0] hburst,
    input logic hwrite,
    input logic [1:0] htrans, // 2'b10: SEQUENTIAL, 2'b11: NONSEQUENTIAL

    // Data
    input logic [31:0] hwdata,
    input logic hsel,
    input logic hready,        // HREADY from bus master (HREADYOUT from slave)

    // Response
    output logic [31:0] hrdata,
    output logic hresp,         // 0: OKAY, 1: ERROR
    output logic hreadyout      // Indicates slave completion
);

    localparam IDLE = 2'b00;
    localparam SETUP = 2'b01;
    localparam DATA = 2'b10;

    // Internal Memory (4KB capacity for this example)
    localparam MEM_SIZE = 1024;
    reg [31:0] memory [0:MEM_SIZE-1];

    // Slave State Machine
    reg [1:0] state;
    reg hreadyout_d1; // Pipelining HREADYOUT

    // --- State Transition ---
    always @(posedge hclk or negedge hresetn) begin
        if (!hresetn) begin
            state <= IDLE;
            hreadyout <= 1'b1; // Default to ready
            hresp <= 1'b0;
            hreadyout_d1 <= 1'b1;
        end else begin
            hreadyout_d1 <= hreadyout;

            case (state)
                IDLE: begin
                    if (hsel && (htrans == 2'b11)) begin // NONSEQUENTIAL transfer detected
                        state <= DATA;
                        hreadyout <= 1'b0; // Slave will hold HREADYOUT low for 1 cycle
                    end
                end
                DATA: begin
                    if (hreadyout == 1'b0) begin
                        hreadyout <= 1'b1; // Assert HREADYOUT high after 1 cycle of latency
                    end

                    if (hsel && (hreadyout == 1'b1)) begin // Transfer completed
                        if (htrans != 2'b00) begin // Active transfer
                            state <= SETUP; // Go to SETUP for next cycle if there is one
                        end else begin
                            state <= IDLE;
                        end
                    end

                end
                SETUP: begin
                    if (hsel && htrans != 2'b00) begin
                        state <= DATA;
                        hreadyout <= 1'b0;
                    end else begin
                        state <= IDLE;
                    end
                end
                default: state <= IDLE;
            endcase
        end
    end

    // --- Data Transfer (Execution Phase) ---
    always @(posedge hclk) begin
        if (!hresetn) begin
            hrdata <= 32'h0;
        end else if (hsel && hready && hreadyout_d1) begin
            // Address must be word-aligned for 32-bit access
            reg [9:0] mem_addr = haddr[11:2];

            if (hwrite) begin
                // WRITE Operation: The actual write happens on the data phase after HREADYOUT is asserted
                if (mem_addr < MEM_SIZE) begin
                    memory[mem_addr] <= hwdata;
                    hresp <= 1'b0; // OKAY response
                end else begin
                    hresp <= 1'b1; // ERROR response (Outside address range)
                end
            end else begin
                // READ Operation: Data must be driven out.
                if (mem_addr < MEM_SIZE) begin
                    hrdata <= memory[mem_addr];
                    hresp <= 1'b0; // OKAY response
                end else begin
                    hrdata <= 32'hX;
                    hresp <= 1'b1; // ERROR response
                end
            end
        end
    end

endmodule // ahb_lite_slave