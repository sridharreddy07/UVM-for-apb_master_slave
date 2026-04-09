interface apb_if (input logic PCLK);

  // Reset
  logic PRESETn;

  // APB control signals
  logic        PSEL;
  logic        PENABLE;
  logic        PWRITE;

  // Address & data
  logic [7:0]  PADDR;
  logic [7:0]  PWDATA;
  logic [7:0]  PRDATA;

  // Ready
  logic        PREADY;

endinterface