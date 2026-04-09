// apb_sequence.sv
`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_sequence extends uvm_sequence #(apb_txn);
  `uvm_object_utils(apb_sequence)

  function new(string name="apb_sequence");
    super.new(name);
  endfunction

  task body();
    apb_txn tr;

    // -------------------------
    // WRITE: addr=0x08, data=0xA5
    // -------------------------
    tr = apb_txn::type_id::create("wr");
    tr.write = 1;
    tr.addr  = 8'h08;
    tr.data  = 8'hA5;

    start_item(tr);
    finish_item(tr);

    // -------------------------
    // READ: addr=0x08
    // -------------------------
    tr = apb_txn::type_id::create("rd");
    tr.write = 0;
    tr.addr  = 8'h08;

    start_item(tr);
    finish_item(tr);

    `uvm_info("APB_SEQ", $sformatf("READ DATA = 0x%0h", tr.rdata), UVM_LOW)
  endtask

endclass