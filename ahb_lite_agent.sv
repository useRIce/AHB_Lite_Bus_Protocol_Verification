
// ahb_lite_agent.sv
class ahb_lite_agent extends uvm_agent;

    `uvm_component_utils(ahb_lite_agent)

    ahb_lite_sequencer sequencer;
    ahb_lite_driver    driver;
    ahb_lite_monitor   monitor;

    uvm_analysis_port #(ahb_lite_transaction) ap;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        sequencer = ahb_lite_sequencer::type_id::create("sequencer", this);
        driver    = ahb_lite_driver::type_id::create("driver", this);
        monitor   = ahb_lite_monitor::type_id::create("monitor", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        driver.seq_item_port.connect(sequencer.seq_item_port);
        monitor.ap.connect(ap);
    endfunction

endclass : ahb_lite_agent
