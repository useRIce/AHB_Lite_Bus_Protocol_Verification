
// top_tb.sv
`timescale 1ns / 1ps

module top_tb;

    // Clock and Reset generation
    logic HCLK;
    logic HRESETn;

    initial begin
        HCLK = 0;
        forever #5 HCLK = ~HCLK; // 10ns period, 100MHz
    end

    initial begin
        HRESETn = 0;
        #50; // Keep reset active for 50ns
        HRESETn = 1;
    end

    // Instantiate AHB-Lite Interface
    ahb_lite_if ahb_if(.HCLK(HCLK), .HRESETn(HRESETn));

    // Instantiate AHB-Lite Slave Module
    ahb_lite_slave dut (
        .HCLK(HCLK),
        .HRESETn(HRESETn),
        .HADDR(ahb_if.HADDR),
        .HWDATA(ahb_if.HWDATA),
        .HSIZE(ahb_if.HSIZE),
        .HBURST(ahb_if.HBURST),
        .HWRITE(ahb_if.HWRITE),
        .HTRANS(ahb_if.HTRANS),
        .HMASTLOCK(ahb_if.HMASTLOCK),
        .HPROT(ahb_if.HPROT),
        .HRDATA(ahb_if.HRDATA),
        .HREADYOUT(ahb_if.HREADYOUT),
        .HRESP(ahb_if.HRESP)
    );

    // UVM Test Environment
    import uvm_pkg::*;
    import ahb_lite_pkg::*;

    initial begin
        // Set virtual interface for the driver and monitor
        uvm_config_db#(virtual ahb_lite_if)::set(null, "uvm_test_top.env.agent.driver", "vif", ahb_if.master);
        uvm_config_db#(virtual ahb_lite_if)::set(null, "uvm_test_top.env.agent.monitor", "vif", ahb_if.slave);

        // Run the test
        run_test("ahb_lite_random_test");
    end

endmodule : top_tb
