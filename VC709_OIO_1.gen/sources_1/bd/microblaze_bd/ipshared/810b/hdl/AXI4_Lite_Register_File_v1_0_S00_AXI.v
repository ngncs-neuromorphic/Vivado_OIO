`timescale 1 ns / 1 ps

module AXI4_Lite_Register_File_v1_0_S00_AXI #
(
  // Width of S_AXI data bus
  parameter integer C_S_AXI_DATA_WIDTH = 32,
  // Width of S_AXI address bus
  parameter integer C_S_AXI_ADDR_WIDTH = 7,

  // Number of fabric-written, SW-readable registers (starting at index 12)
  parameter integer NUM_RO_REGS        = 20
)
(
  // ======================
  // User ports
  // ======================

  // First 12 register values exposed to other modules
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg0_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg1_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg2_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg3_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg4_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg5_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg6_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg7_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg8_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg9_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg10_o,
  output wire [C_S_AXI_DATA_WIDTH-1:0] reg11_o,

  // One-cycle "CPU wrote this reg" pulses (per reg0..reg11)
  output wire [11:0]                   cpu_wr_pulse_o,

  // Read-only register write-enables from user fabric (one per RO reg12..31)
  input  wire [NUM_RO_REGS-1:0]        ro_we_i,

  // Packed data bus for RO regs.
  // Mapping: ro_in_bus[(i+1)*DATA-1 : i*DATA] -> RO reg (index 12+i)
  input  wire [NUM_RO_REGS*C_S_AXI_DATA_WIDTH-1:0] ro_in_bus,

  // ======================
  // AXI4-Lite ports (do not modify)
  // ======================
  input wire                           S_AXI_ACLK,
  input wire                           S_AXI_ARESETN,
  input wire [C_S_AXI_ADDR_WIDTH-1:0]  S_AXI_AWADDR,
  input wire [2:0]                     S_AXI_AWPROT,
  input wire                           S_AXI_AWVALID,
  output wire                          S_AXI_AWREADY,
  input wire [C_S_AXI_DATA_WIDTH-1:0]  S_AXI_WDATA,
  input wire [(C_S_AXI_DATA_WIDTH/8)-1:0] S_AXI_WSTRB,
  input wire                           S_AXI_WVALID,
  output wire                          S_AXI_WREADY,
  output wire [1:0]                    S_AXI_BRESP,
  output wire                          S_AXI_BVALID,
  input wire                           S_AXI_BREADY,
  input wire [C_S_AXI_ADDR_WIDTH-1:0]  S_AXI_ARADDR,
  input wire [2:0]                     S_AXI_ARPROT,
  input wire                           S_AXI_ARVALID,
  output wire                          S_AXI_ARREADY,
  output wire [C_S_AXI_DATA_WIDTH-1:0] S_AXI_RDATA,
  output wire [1:0]                    S_AXI_RRESP,
  output wire                          S_AXI_RVALID,
  input wire                           S_AXI_RREADY
);

  // AXI4LITE signals
  reg [C_S_AXI_ADDR_WIDTH-1:0] axi_awaddr;
  reg                          axi_awready;
  reg                          axi_wready;
  reg [1:0]                    axi_bresp;
  reg                          axi_bvalid;
  reg [C_S_AXI_ADDR_WIDTH-1:0] axi_araddr;
  reg                          axi_arready;
  reg [C_S_AXI_DATA_WIDTH-1:0] axi_rdata;
  reg [1:0]                    axi_rresp;
  reg                          axi_rvalid;

  // Addressing: ADDR_LSB = 2 for 32-bit, 3 for 64-bit data bus
  localparam integer ADDR_LSB = $clog2(C_S_AXI_DATA_WIDTH/8);

  // Total registers: 12 AXI-RW + NUM_RO_REGS (20) = 32 -> need 5 index bits
  localparam integer FIRST_RO_ADDR     = 12;           // start index for RO regs
  localparam integer TOTAL_REGS        = FIRST_RO_ADDR + NUM_RO_REGS; // 32
  localparam integer OPT_MEM_ADDR_BITS = 4;            // 5-bit index slice

  //----------------------------------------------
  //-- User logic register space
  //----------------------------------------------
  // AXI-writable regs 0..11
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg0;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg1;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg2;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg3;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg4;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg5;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg6;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg7;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg8;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg9;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg10;
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg11;

  // NEW: 20 fabric-written, SW-readable regs -> indices 12..31
  reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg_ro [0:NUM_RO_REGS-1];

  wire                          slv_reg_rden;
  wire                          slv_reg_wren;
  reg  [C_S_AXI_DATA_WIDTH-1:0] reg_data_out;
  integer                       byte_index;
  reg                           aw_en;

  // One-cycle CPU write pulses for regs 0..11
  reg  [11:0]                   wr_pulse_r;

  // I/O Connections assignments
  assign S_AXI_AWREADY = axi_awready;
  assign S_AXI_WREADY  = axi_wready;
  assign S_AXI_BRESP   = axi_bresp;
  assign S_AXI_BVALID  = axi_bvalid;
  assign S_AXI_ARREADY = axi_arready;
  assign S_AXI_RDATA   = axi_rdata;
  assign S_AXI_RRESP   = axi_rresp;
  assign S_AXI_RVALID  = axi_rvalid;

  // User outputs (reg values)
  assign reg0_o  = slv_reg0;
  assign reg1_o  = slv_reg1;
  assign reg2_o  = slv_reg2;
  assign reg3_o  = slv_reg3;
  assign reg4_o  = slv_reg4;
  assign reg5_o  = slv_reg5;
  assign reg6_o  = slv_reg6;
  assign reg7_o  = slv_reg7;
  assign reg8_o  = slv_reg8;
  assign reg9_o  = slv_reg9;
  assign reg10_o = slv_reg10;
  assign reg11_o = slv_reg11;

  // CPU write pulse bus
  assign cpu_wr_pulse_o = wr_pulse_r;

  // axi_awready
  always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
      axi_awready <= 1'b0;
      aw_en       <= 1'b1;
    end else begin
      if (~axi_awready && S_AXI_AWVALID && S_AXI_WVALID && aw_en) begin
        axi_awready <= 1'b1;
        aw_en       <= 1'b0;
      end else if (S_AXI_BREADY && axi_bvalid) begin
        aw_en       <= 1'b1;
        axi_awready <= 1'b0;
      end else begin
        axi_awready <= 1'b0;
      end
    end
  end

  // axi_awaddr latch
  always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
      axi_awaddr <= {C_S_AXI_ADDR_WIDTH{1'b0}};
    end else if (~axi_awready && S_AXI_AWVALID && S_AXI_WVALID && aw_en) begin
      axi_awaddr <= S_AXI_AWADDR;
    end
  end

  // axi_wready
  always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
      axi_wready <= 1'b0;
    end else begin
      if (~axi_wready && S_AXI_WVALID && S_AXI_AWVALID && aw_en) begin
        axi_wready <= 1'b1;
      end else begin
        axi_wready <= 1'b0;
      end
    end
  end

  // Write enable
  assign slv_reg_wren = axi_wready && S_AXI_WVALID && axi_awready && S_AXI_AWVALID;

  // Register writes: AXI may write reg0..reg11; reg12..reg(11+NUM_RO_REGS) are RO to AXI
  integer i;
  always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
      slv_reg0  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg1  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg2  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg3  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg4  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg5  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg6  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg7  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg8  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg9  <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg10 <= {C_S_AXI_DATA_WIDTH{1'b0}};
      slv_reg11 <= {C_S_AXI_DATA_WIDTH{1'b0}};
      // reset RO regs
      for (i = 0; i < NUM_RO_REGS; i = i + 1)
        slv_reg_ro[i] <= {C_S_AXI_DATA_WIDTH{1'b0}};
    end else begin
      if (slv_reg_wren) begin
        case (axi_awaddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB]) // 5-bit index
          5'h00: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg0 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h01: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg1 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h02: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg2 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h03: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg3 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h04: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg4 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h05: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg5 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h06: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg6 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h07: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg7 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h08: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg8 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h09: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg9 [(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h0A: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg10[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          5'h0B: for (byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1)
                   if (S_AXI_WSTRB[byte_index]) slv_reg11[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
          default: ; // RO region: AXI writes ignored
        endcase
      end

      // RO regs updated only by user fabric write-enables (one cycle qualifies)
      for (i = 0; i < NUM_RO_REGS; i = i + 1) begin
        if (ro_we_i[i])
          slv_reg_ro[i] <= ro_in_bus[(i+1)*C_S_AXI_DATA_WIDTH-1 -: C_S_AXI_DATA_WIDTH];
      end
    end
  end

  // One-cycle CPU write pulse generator (reg0..reg11)
  always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
      wr_pulse_r <= 12'b0;
    end else begin
      wr_pulse_r <= 12'b0; // default clear each cycle
      if (slv_reg_wren) begin
        case (axi_awaddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB])
          5'h00:  wr_pulse_r[0]  <= 1'b1;
          5'h01:  wr_pulse_r[1]  <= 1'b1;
          5'h02:  wr_pulse_r[2]  <= 1'b1;
          5'h03:  wr_pulse_r[3]  <= 1'b1;
          5'h04:  wr_pulse_r[4]  <= 1'b1;
          5'h05:  wr_pulse_r[5]  <= 1'b1;
          5'h06:  wr_pulse_r[6]  <= 1'b1;
          5'h07:  wr_pulse_r[7]  <= 1'b1;
          5'h08:  wr_pulse_r[8]  <= 1'b1;
          5'h09:  wr_pulse_r[9]  <= 1'b1;
          5'h0A:  wr_pulse_r[10] <= 1'b1;
          5'h0B:  wr_pulse_r[11] <= 1'b1;
          default: ; // no pulse for RO regs
        endcase
      end
    end
  end

  // Write response
  always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
      axi_bvalid <= 1'b0;
      axi_bresp  <= 2'b0;
    end else begin
      if (axi_awready && S_AXI_AWVALID && ~axi_bvalid && axi_wready && S_AXI_WVALID) begin
        axi_bvalid <= 1'b1;
        axi_bresp  <= 2'b0; // OKAY
      end else if (S_AXI_BREADY && axi_bvalid) begin
        axi_bvalid <= 1'b0;
      end
    end
  end

  // Read address channel
  always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
      axi_arready <= 1'b0;
      axi_araddr  <= {C_S_AXI_ADDR_WIDTH{1'b0}};
    end else begin
      if (~axi_arready && S_AXI_ARVALID) begin
        axi_arready <= 1'b1;
        axi_araddr  <= S_AXI_ARADDR;
      end else begin
        axi_arready <= 1'b0;
      end
    end
  end

  // Read data channel
  always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
      axi_rvalid <= 1'b0;
      axi_rresp  <= 2'b0;
    end else begin
      if (axi_arready && S_AXI_ARVALID && ~axi_rvalid) begin
        axi_rvalid <= 1'b1;
        axi_rresp  <= 2'b0; // OKAY
      end else if (axi_rvalid && S_AXI_RREADY) begin
        axi_rvalid <= 1'b0;
      end
    end
  end

  // Read enable and mux
  assign slv_reg_rden = axi_arready & S_AXI_ARVALID & ~axi_rvalid;

  reg [ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB] rd_index; // 5-bit helper
  always @(*) begin
    rd_index = axi_araddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB];
    case (rd_index)
      5'h00: reg_data_out <= slv_reg0;
      5'h01: reg_data_out <= slv_reg1;
      5'h02: reg_data_out <= slv_reg2;
      5'h03: reg_data_out <= slv_reg3;
      5'h04: reg_data_out <= slv_reg4;
      5'h05: reg_data_out <= slv_reg5;
      5'h06: reg_data_out <= slv_reg6;
      5'h07: reg_data_out <= slv_reg7;
      5'h08: reg_data_out <= slv_reg8;
      5'h09: reg_data_out <= slv_reg9;
      5'h0A: reg_data_out <= slv_reg10;
      5'h0B: reg_data_out <= slv_reg11;
      default: begin
        if ((rd_index >= FIRST_RO_ADDR) && (rd_index < FIRST_RO_ADDR + NUM_RO_REGS))
          reg_data_out <= slv_reg_ro[rd_index - FIRST_RO_ADDR];
        else
          reg_data_out <= {C_S_AXI_DATA_WIDTH{1'b0}};
      end
    endcase
  end

  always @(posedge S_AXI_ACLK) begin
    if (!S_AXI_ARESETN) begin
      axi_rdata <= {C_S_AXI_DATA_WIDTH{1'b0}};
    end else if (slv_reg_rden) begin
      axi_rdata <= reg_data_out;
    end
  end

endmodule
