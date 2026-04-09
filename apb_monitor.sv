// apb_monitor.sv original 
`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_monitor extends uvm_monitor;
  `uvm_component_utils(apb_monitor)

  virtual apb_if vif;

  // Analysis port → scoreboard (later)
  uvm_analysis_port #(apb_txn) mon_ap;

  function new(string name="apb_monitor", uvm_component parent=null);
    super.new(name, parent);
    mon_ap = new("mon_ap", this);
  endfunction

  function void build_phase(uvm_phase phase);
    if (!uvm_config_db#(virtual apb_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "APB interface not found in monitor")
  endfunction

  task run_phase(uvm_phase phase);
    apb_txn tr;

    forever begin
      @(posedge vif.PCLK);

      // Valid APB transfer = SETUP + ACCESS
      if (vif.PSEL && vif.PENABLE) begin
        tr = apb_txn::type_id::create("tr");

        tr.write = vif.PWRITE;
        tr.addr  = vif.PADDR;
        tr.data  = vif.PWDATA;

        if (!vif.PWRITE)
          tr.rdata = vif.PRDATA;

        mon_ap.write(tr);

        `uvm_info("APB_MON",
                  $sformatf("MONITOR: %s addr=0x%0h data=0x%0h rdata=0x%0h",
                            tr.write ? "WRITE" : "READ",
                            tr.addr, tr.data, tr.rdata),
                  UVM_LOW)
      end
    end
  endtask

endclass