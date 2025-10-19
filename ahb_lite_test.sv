// File: ahb_lite_test.sv
class ahb_lite_base_test extends uvm_test;
    `uvm_component_utils(ahb_lite_base_test)

    // Components (Agent, Env, etc., would be instantiated here in a full UVM setup)
    // For this minimal example, we only need the test and sequence.

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        // In a full setup, an AHB agent would be configured here.
    endfunction

    virtual task run_phase(uvm_phase phase);
        ahb_lite_single_seq seq;
        phase.raise_objection(this);

        seq = ahb_lite_single_seq::type_id::create("seq");

        // The sequence executes on the Driver's Sequencer
        seq.start(null); // 'null' assumes the test is executing on a default sequencer

        #100ns; // Run simulation for a fixed time after sequence
        phase.drop_objection(this);
    endtask
endclass