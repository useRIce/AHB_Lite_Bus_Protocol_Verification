
// ahb_lite_random_sequence.sv
class ahb_lite_random_sequence extends uvm_sequence # (ahb_lite_transaction);

    `uvm_object_utils(ahb_lite_random_sequence)

    function new(string name = "ahb_lite_random_sequence");
        super.new(name);
    endfunction

    task body();
        repeat (10) begin
            ahb_lite_transaction tr;
            tr = ahb_lite_transaction::type_id::create("tr");
            start_item(tr);
            assert(tr.randomize());
            finish_item(tr);
        end
    endtask

endclass : ahb_lite_random_sequence
