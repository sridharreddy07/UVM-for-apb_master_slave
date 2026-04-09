// apb_test.sv
`include "uvm_macros.svh"
import uvm_pkg::*;

class apb_test extends uvm_test;

  `uvm_component_utils(apb_test)

  // Environment handle
  apb_env env;

  // Virtual interface
  virtual apb_if vif;

  // Constructor
  function new(string name = "apb_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  // Build Phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Create environment
    env = apb_env::type_id::create("env", this);

    // Get virtual interface from config DB
    if (!uvm_config_db#(virtual apb_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "APB interface not found in config DB")
    end
  endfunction

  // Run Phase
  task run_phase(uvm_phase phase);

    apb_sequence seq;

    phase.raise_objection(this);

    // Create sequence
    seq = apb_sequence::type_id::create("seq");

    // IMPORTANT FIX: Access sequencer through agent
    seq.start(env.agent.sqr);
    #200ns;

    phase.drop_objection(this);

  endtask

endclass