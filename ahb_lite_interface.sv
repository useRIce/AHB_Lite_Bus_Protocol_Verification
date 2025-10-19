// File: ahb_lite_interface.sv
interface ahb_if (input logic hclk, input logic hresetn);

    // Master Signals
    logic [31:0] haddr;
    logic [2:0]  hsize;
    logic [2:0]  hburst;
    logic        hwrite;
    logic [1:0]  htrans;
    logic [31:0] hwdata;
    logic        hsel;
    logic        hready; // Master's view of HREADYOUT

    // Slave Signals
    logic [31:0] hrdata;
    logic        hresp;
    logic        hreadyout;

    // Default values
    initial begin
        haddr = 32'h0;
        hsize = 3'h2;
        hburst = 3'h0;
        hwrite = 1'b0;
        htrans = 2'b00;
        hwdata = 32'h0;
        hsel = 1'b0;
        hready = 1'b1;
    end

endinterface