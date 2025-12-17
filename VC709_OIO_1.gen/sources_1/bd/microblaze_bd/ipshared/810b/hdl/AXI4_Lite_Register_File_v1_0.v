`timescale 1 ns / 1 ps

module AXI4_Lite_Register_File_v1_0 #
(
  parameter integer C_S00_AXI_DATA_WIDTH = 32,
  parameter integer C_S00_AXI_ADDR_WIDTH = 7,

  // Number of fabric-written, SW-readable registers (indices 12..31)
  parameter integer NUM_RO_REGS          = 20
)
(
  // ============ User ports ============
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg0_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg1_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg2_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg3_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg4_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg5_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg6_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg7_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg8_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg9_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg10_o,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] reg11_o,

  // One-cycle CPU write pulses per reg0..reg11
  output wire [11:0]                     cpu_wr_pulse_o,

  // ===== Fabric-written SW-readable regs (indices 12..31) =====
  input  wire [NUM_RO_REGS-1:0]          ro_we_i,   // one-cycle write enables

  // 20 separate 32-bit inputs from your fabric; each feeds RO[i]
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in0,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in1,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in2,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in3,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in4,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in5,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in6,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in7,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in8,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in9,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in10,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in11,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in12,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in13,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in14,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in15,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in16,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in17,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in18,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] ro_in19,

  // ============ AXI4-Lite Slave S00_AXI ============
  input  wire                            s00_axi_aclk,
  input  wire                            s00_axi_aresetn,
  input  wire [C_S00_AXI_ADDR_WIDTH-1:0] s00_axi_awaddr,
  input  wire [2:0]                      s00_axi_awprot,
  input  wire                            s00_axi_awvalid,
  output wire                            s00_axi_awready,
  input  wire [C_S00_AXI_DATA_WIDTH-1:0] s00_axi_wdata,
  input  wire [(C_S00_AXI_DATA_WIDTH/8)-1:0] s00_axi_wstrb,
  input  wire                            s00_axi_wvalid,
  output wire                            s00_axi_wready,
  output wire [1:0]                      s00_axi_bresp,
  output wire                            s00_axi_bvalid,
  input  wire                            s00_axi_bready,
  input  wire [C_S00_AXI_ADDR_WIDTH-1:0] s00_axi_araddr,
  input  wire [2:0]                      s00_axi_arprot,
  input  wire                            s00_axi_arvalid,
  output wire                            s00_axi_arready,
  output wire [C_S00_AXI_DATA_WIDTH-1:0] s00_axi_rdata,
  output wire [1:0]                      s00_axi_rresp,
  output wire                            s00_axi_rvalid,
  input  wire                            s00_axi_rready
);

  // --------------------------------------------------------------------------
  // Pack the 20 fabric inputs into a single bus expected by the AXI submodule.
  // Convention: {RO[19], ..., RO[0]} left-to-right.
  // Inside the submodule: RO[i] <= ro_in_bus[(i+1)*DATA-1 -: DATA]
  // Address map (32-bit): 0x30 + 4*i returns RO[i] for i=0..19.
  // --------------------------------------------------------------------------
  wire [NUM_RO_REGS*C_S00_AXI_DATA_WIDTH-1:0] ro_in_bus;

  assign ro_in_bus =
    { ro_in19, ro_in18, ro_in17, ro_in16, ro_in15, ro_in14, ro_in13, ro_in12,
      ro_in11, ro_in10, ro_in9,  ro_in8,  ro_in7,  ro_in6,  ro_in5,  ro_in4,
      ro_in3,  ro_in2,  ro_in1,  ro_in0 };

  // Instantiate AXI4-Lite slave
  AXI4_Lite_Register_File_v1_0_S00_AXI #(
    .C_S_AXI_DATA_WIDTH(C_S00_AXI_DATA_WIDTH),
    .C_S_AXI_ADDR_WIDTH(C_S00_AXI_ADDR_WIDTH),
    .NUM_RO_REGS       (NUM_RO_REGS)
  ) AXI4_Lite_Register_File_v1_0_S00_AXI_inst (
    // AXI
    .S_AXI_ACLK    (s00_axi_aclk),
    .S_AXI_ARESETN (s00_axi_aresetn),
    .S_AXI_AWADDR  (s00_axi_awaddr),
    .S_AXI_AWPROT  (s00_axi_awprot),
    .S_AXI_AWVALID (s00_axi_awvalid),
    .S_AXI_AWREADY (s00_axi_awready),
    .S_AXI_WDATA   (s00_axi_wdata),
    .S_AXI_WSTRB   (s00_axi_wstrb),
    .S_AXI_WVALID  (s00_axi_wvalid),
    .S_AXI_WREADY  (s00_axi_wready),
    .S_AXI_BRESP   (s00_axi_bresp),
    .S_AXI_BVALID  (s00_axi_bvalid),
    .S_AXI_BREADY  (s00_axi_bready),
    .S_AXI_ARADDR  (s00_axi_araddr),
    .S_AXI_ARPROT  (s00_axi_arprot),
    .S_AXI_ARVALID (s00_axi_arvalid),
    .S_AXI_ARREADY (s00_axi_arready),
    .S_AXI_RDATA   (s00_axi_rdata),
    .S_AXI_RRESP   (s00_axi_rresp),
    .S_AXI_RVALID  (s00_axi_rvalid),
    .S_AXI_RREADY  (s00_axi_rready),

    // User ports (AXI-writable 0..11)
    .reg0_o         (reg0_o),
    .reg1_o         (reg1_o),
    .reg2_o         (reg2_o),
    .reg3_o         (reg3_o),
    .reg4_o         (reg4_o),
    .reg5_o         (reg5_o),
    .reg6_o         (reg6_o),
    .reg7_o         (reg7_o),
    .reg8_o         (reg8_o),
    .reg9_o         (reg9_o),
    .reg10_o        (reg10_o),
    .reg11_o        (reg11_o),
    .cpu_wr_pulse_o (cpu_wr_pulse_o),

    // Fabric-written SW-readable (12..31)
    .ro_we_i        (ro_we_i),
    .ro_in_bus      (ro_in_bus)
  );

endmodule
