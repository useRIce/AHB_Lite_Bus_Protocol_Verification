// File: ahb_lite_sequence.sv
class ahb_lite_single_seq extends uvm_sequence #(ahb_lite_transaction);
    `uvm_object_utils(ahb_lite_single_seq)

    function new(string name = "ahb_lite_single_seq");
        super.new(name);
    endfunction

    virtual task body();
        ahb_lite_transaction tr;

        repeat (5) begin // Generate 5 random transactions
            `uvm_do_with(tr, { // Write followed by a Read to the same address
                tr.write == 1; // 1st: WRITE
            })
            `uvm_info("SEQ", $sformatf("Driving WRITE: Addr=%h, Data=%h", tr.addr, tr.wdata), UVM_LOW)

            `uvm_do_with(tr, {
                tr.write == 0; // 2nd: READ
                tr.addr == tr.addr; // Read from the same address written above
            })
            `uvm_info("SEQ", $sformatf("Driving READ: Addr=%h", tr.addr), UVM_LOW)
        end
    endtask
endclass