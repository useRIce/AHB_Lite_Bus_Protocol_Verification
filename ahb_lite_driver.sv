
// ahb_lite_driver.sv
class ahb_lite_driver extends uvm_driver # (ahb_lite_transaction);

    `uvm_component_utils(ahb_lite_driver)

    virtual ahb_lite_if vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual ahb_lite_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal(get_full_name(), "Virtual interface not set for ahb_lite_driver");
        end
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
            ahb_lite_transaction tr;
            seq_item_port.get_next_item(tr);
            drive_transfer(tr);
            seq_item_port.item_done();
        end
    endtask

    task drive_transfer(ahb_lite_transaction tr);
        // Drive AHB-Lite signals based on transaction 'tr'
        // This is a simplified example, actual driving logic would be more complex
        `uvm_info(get_full_name(), $sformatf("Driving transaction: %s", tr.sprint()), UVM_LOW)

        @(posedge vif.HCLK);
        vif.HADDR <= tr.haddr;
        vif.HWDATA <= tr.hwdata;
        vif.HSIZE <= tr.hsize;
        vif.HBURST <= tr.hburst;
        vif.HWRITE <= tr.hwrite;
        vif.HTRANS <= tr.htrans;
        vif.HMASTLOCK <= tr.hmastlock;
        vif.HPROT <= tr.hprot;

        wait(vif.HREADYOUT == 1);

        tr.hrdata = vif.HRDATA;
        tr.hreadyout = vif.HREADYOUT;
        tr.hresp = vif.HRESP;

    endtask

endclass : ahb_lite_driver
