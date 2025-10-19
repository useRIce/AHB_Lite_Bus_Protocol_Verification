
// ahb_lite_env.sv
class ahb_lite_env extends uvm_env;

    `uvm_component_utils(ahb_lite_env)

    ahb_lite_agent      agent;
    ahb_lite_scoreboard scoreboard;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent      = ahb_lite_agent::type_id::create("agent", this);
        scoreboard = ahb_lite_scoreboard::type_id::create("scoreboard", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agent.ap.connect(scoreboard.monitor_fifo.analysis_export);
    endfunction

endclass : ahb_lite_env
