
// ahb_lite_monitor.sv
class ahb_lite_monitor extends uvm_monitor;

    `uvm_component_utils(ahb_lite_monitor)

    virtual ahb_lite_if vif;
    uvm_analysis_port #(ahb_lite_transaction) ap;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual ahb_lite_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal(get_full_name(), "Virtual interface not set for ahb_lite_monitor");
        end
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
            ahb_lite_transaction tr = ahb_lite_transaction::type_id::create("tr");
            collect_transfer(tr);
            ap.write(tr);
        end
    endtask

    task collect_transfer(ahb_lite_transaction tr);
        // Collect AHB-Lite signals into transaction 'tr'
        // This is a simplified example, actual collection logic would be more complex
        wait(vif.HREADYOUT == 1);
        @(posedge vif.HCLK);

        tr.haddr = vif.HADDR;
        tr.hwdata = vif.HWDATA;
        tr.hsize = vif.HSIZE;
        tr.hburst = vif.HBURST;
        tr.hwrite = vif.HWRITE;
        tr.htrans = vif.HTRANS;
        tr.hmastlock = vif.HMASTLOCK;
        tr.hprot = vif.HPROT;
        tr.hrdata = vif.HRDATA;
        tr.hreadyout = vif.HREADYOUT;
        tr.hresp = vif.HRESP;

        `uvm_info(get_full_name(), $sformatf("Monitored transaction: %s", tr.sprint()), UVM_LOW)
    endtask

endclass : ahb_lite_monitor
