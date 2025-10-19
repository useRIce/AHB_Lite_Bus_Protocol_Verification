
// ahb_lite_transaction.sv
class ahb_lite_transaction extends uvm_sequence_item;

    `uvm_object_utils_begin(ahb_lite_transaction)
        `uvm_field_int(haddr, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(hwdata, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(hsize, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(hburst, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(hwrite, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(htrans, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(hmastlock, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(hprot, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(hrdata, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(hreadyout, UVM_ALL_ATTRIBUTES)
        `uvm_field_int(hresp, UVM_ALL_ATTRIBUTES)
    `uvm_object_utils_end

    rand logic [31:0] haddr;
    rand logic [31:0] hwdata;
    rand logic [2:0]  hsize;
    rand logic [2:0]  hburst;
    rand logic        hwrite;
    rand logic [1:0]  htrans;
    rand logic        hmastlock;
    rand logic [3:0]  hprot;

    logic [31:0] hrdata;
    logic        hreadyout;
    logic        hresp;

    constraint c_haddr { haddr >= 'h0000_0000; haddr <= 'h0000_00FF; }; // Example address range
    constraint c_hsize { hsize == 3'b010; }; // Word transfer
    constraint c_hburst { hburst inside {3'b000, 3'b001}; }; // SINGLE or INCR
    constraint c_htrans { htrans inside {2'b01, 2'b10}; }; // IDLE, NONSEQ, SEQ

    function new(string name = "ahb_lite_transaction");
        super.new(name);
    endfunction

endclass : ahb_lite_transaction
