
// ahb_lite_scoreboard.sv
class ahb_lite_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(ahb_lite_scoreboard)

    uvm_tlm_analysis_fifo #(ahb_lite_transaction) monitor_fifo;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        monitor_fifo = new("monitor_fifo", this);
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
            ahb_lite_transaction tr;
            monitor_fifo.get(tr);
            `uvm_info(get_full_name(), $sformatf("Scoreboard received transaction: %s", tr.sprint()), UVM_LOW)
            // In a real scoreboard, you would compare 'tr' with expected data
        end
    endtask

endclass : ahb_lite_scoreboard
