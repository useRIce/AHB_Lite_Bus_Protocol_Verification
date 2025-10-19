
// AHB-Lite Slave Module
module ahb_lite_slave #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32
) (
    // Global signals
    input  logic HCLK,
    input  logic HRESETn,

    // Master to Slave signals
    input  logic [ADDR_WIDTH-1:0] HADDR,
    input  logic [DATA_WIDTH-1:0] HWDATA,
    input  logic [2:0] HSIZE,
    input  logic [2:0] HBURST,
    input  logic HWRITE,
    input  logic HTRANS,
    input  logic HMASTLOCK,
    input  logic [3:0] HPROT,

    // Slave to Master signals
    output logic [DATA_WIDTH-1:0] HRDATA,
    output logic HREADYOUT,
    output logic HRESP
);

    // Internal registers
    logic [DATA_WIDTH-1:0] slave_mem [255:0]; // Example: 256-word memory
    logic HREADY; // Internal HREADY signal

    // AHB-Lite state machine
    typedef enum logic [1:0] {IDLE, DECODE, ACCESS} ahb_state_e;
    ahb_state_e ahb_state;

    // Combinational logic for HREADYOUT and HRESP
    assign HREADYOUT = HREADY;
    assign HRESP = 1'b0; // Always OKAY response for this example

    always_ff @(posedge HCLK or negedge HRESETn) begin
        if (!HRESETn) begin
            ahb_state <= IDLE;
            HREADY <= 1'b1;
            HRDATA <= '0;
        end else begin
            case (ahb_state)
                IDLE: begin
                    HREADY <= 1'b1;
                    if (HTRANS == 2'b10) begin // NONSEQ or SEQ transfer
                        ahb_state <= DECODE;
                    end
                end
                DECODE: begin
                    HREADY <= 1'b1;
                    ahb_state <= ACCESS;
                end
                ACCESS: begin
                    HREADY <= 1'b1;
                    if (HWRITE) begin
                        // Write operation
                        slave_mem[HADDR[9:2]] <= HWDATA; // Assuming word-aligned access
                    end else begin
                        // Read operation
                        HRDATA <= slave_mem[HADDR[9:2]]; // Assuming word-aligned access
                    end

                    if (HTRANS == 2'b10) begin // NONSEQ or SEQ transfer
                        ahb_state <= DECODE;
                    end else begin
                        ahb_state <= IDLE;
                    end
                end
                default: begin
                    ahb_state <= IDLE;
                    HREADY <= 1'b1;
                end
            endcase
        end
    end

endmodule
