
// ahb_lite_if.sv
interface ahb_lite_if #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32
) (
    input logic HCLK,
    input logic HRESETn
);

    // Master to Slave signals
    logic [ADDR_WIDTH-1:0] HADDR;
    logic [DATA_WIDTH-1:0] HWDATA;
    logic [2:0] HSIZE;
    logic [2:0] HBURST;
    logic HWRITE;
    logic [1:0] HTRANS;
    logic HMASTLOCK;
    logic [3:0] HPROT;

    // Slave to Master signals
    logic [DATA_WIDTH-1:0] HRDATA;
    logic HREADYOUT;
    logic HRESP;

    modport master (
        output HADDR,
        output HWDATA,
        output HSIZE,
        output HBURST,
        output HWRITE,
        output HTRANS,
        output HMASTLOCK,
        output HPROT,
        input  HRDATA,
        input  HREADYOUT,
        input  HRESP
    );

    modport slave (
        input  HADDR,
        input  HWDATA,
        input  HSIZE,
        input  HBURST,
        input  HWRITE,
        input  HTRANS,
        input  HMASTLOCK,
        input  HPROT,
        output HRDATA,
        output HREADYOUT,
        output HRESP
    );

endinterface : ahb_lite_if
