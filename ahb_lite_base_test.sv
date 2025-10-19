
// ahb_lite_base_test.sv
class ahb_lite_base_test extends uvm_test;

    `uvm_component_utils(ahb_lite_base_test)

    ahb_lite_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = ahb_lite_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        // This is the base test, no sequences are started here.
        // Derived tests will start sequences.
    endtask

endclass : ahb_lite_base_test
