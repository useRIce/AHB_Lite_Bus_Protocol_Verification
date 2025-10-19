
// ahb_lite_random_test.sv
class ahb_lite_random_test extends ahb_lite_base_test;

    `uvm_component_utils(ahb_lite_random_test)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    task run_phase(uvm_phase phase);
        ahb_lite_random_sequence seq;
        phase.raise_objection(this);
        seq = ahb_lite_random_sequence::type_id::create("seq");
        seq.start(env.agent.sequencer);
        #1000ns; // Run for some time
        phase.drop_objection(this);
    endtask

endclass : ahb_lite_random_test
