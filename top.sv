// File: top.sv
`include "uvm_pkg.sv"
`include "ahb_lite_interface.sv"
`include "ahb_lite_transaction.sv"
// ... (Include other UVM components: driver, sequence, test) ...

module top;
    // Clock and Reset
    logic hclk;
    logic hresetn;

    // Clock Generation
    initial begin
        hclk = 0;
        forever #5 hclk = ~hclk; // 10ns clock period (100MHz)
    end

    // Reset Generation
    initial begin
        hresetn = 0;
        #100 hresetn = 1; // Assert reset for 10 clock cycles
    end

    // Interface Instantiation
    ahb_if ahb_vif(.hclk(hclk), .hresetn(hresetn));

    // DUT Instantiation
    ahb_lite_slave DUT (
        .hclk(hclk),
        .hresetn(hresetn),
        // Master Interface (Inputs to DUT)
        .haddr(ahb_vif.haddr),
        .hsize(ahb_vif.hsize),
        .hburst(ahb_vif.hwrite),
        .hwrite(ahb_vif.hwrite),
        .htrans(ahb_vif.htrans),
        .hwdata(ahb_vif.hwdata),
        .hsel(ahb_vif.hsel),
        .hready(ahb_vif.hready),
        // Slave Interface (Outputs from DUT)
        .hrdata(ahb_vif.hrdata),
        .hresp(ahb_vif.hresp),
        .hreadyout(ahb_vif.hreadyout)
    );

    // Connect HREADY signals
    assign ahb_vif.hready = ahb_vif.hreadyout; // Master accepts slave's HREADYOUT

    // Configuration and Test Execution
    initial begin
        // Pass the VIF to the UVM environment
        uvm_config_db#(virtual ahb_if)::set(null, "uvm_test_top", "vif", ahb_vif);

        // Run the test
        run_test("ahb_lite_base_test");
    end

endmodule