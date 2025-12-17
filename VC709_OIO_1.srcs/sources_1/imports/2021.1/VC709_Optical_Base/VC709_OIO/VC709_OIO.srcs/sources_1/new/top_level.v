`timescale 1ns / 1ps

module top_level
(
    //============ GT reference clocks (SFP side) ============//
    input  wire Q1_CLK1_GTREFCLK_PAD_N_IN,
    input  wire Q1_CLK1_GTREFCLK_PAD_P_IN,

    //============ GT reference clocks (FMC side) ============//
    input  wire Q8_CLK1_GTREFCLK_PAD_N_IN,
    input  wire Q8_CLK1_GTREFCLK_PAD_P_IN,
    
    output  wire REF_CLK_TRUE_P,
    output  wire REF_CLK_TRUE_N,

    //============ System clock (shared) ============//
    input  wire SYSCLK_IN_P,
    input  wire SYSCLK_IN_N,
    
    
    //============ System clock (shared) ============//
    input  wire PROG_USR_CLK_IN_P,
    input  wire PROG_USR_CLK_IN_N,

//    //============ Global GT resets ============//
//    input  wire GTTX_RESET_IN,
//    input  wire GTRX_RESET_IN,
//    input  wire CPLL_RESET_IN,
//    input  wire QPLL_RESET_IN,

    //============ SFP TX outputs ============//
    output wire [3:0] TXP_OUT,
    output wire [3:0] TXN_OUT,

    //============ FMC MGT TX outputs ============//
    output wire [7:0] FMC_TXP_OUT,
    output wire [7:0] FMC_TXN_OUT,

    //============ SFP control / status ============//
    output wire [3:0] TX_DISABLE,
    input  wire [3:0] SFP_LOS,

    //============ FMC optical module status ============//
    input  wire [9:0] FMC_TX_FAULT,
    input  wire [7:0] FMC_RX_LOS,
    input  wire [7:0] FMC_MODDET,


    //============ Board GPIO switches ============//
    input  wire GPIO_SW_N,
    input  wire GPIO_SW_E,
    input  wire GPIO_SW_S,
    input  wire GPIO_SW_W,

    //============ Board LEDs ============//
    output wire [7:0] GPIO_LED,

    //============ Board DIP switches ============//
    input  wire [7:0] SW_IN,

    //============ I2C interface to external microcontroller / mux ============//
    inout  wire IIC_SDA,
    inout  wire IIC_SCL,
    output wire IIC_MUX_RESET,

    //============ UART to external microcontroller ============//
    input  wire rs232_uart_rxd,
    output wire rs232_uart_txd,

    //============ Board control signals ============//
    output wire OE_OSC_F,
    output wire CLK_SEL_F,
    output wire FMC_IIC_MUX_RESET_N
);

    wire prog_usr_clk;
    
    // Differential input buffer for PROG USER clock
    IBUFDS #(
      .DIFF_TERM("TRUE"),
      .IBUF_LOW_PWR("FALSE")
    ) prog_usr_clk_ibufds_i (
      .I  (PROG_USR_CLK_IN_P),  // USER_CLOCK_P (U1 pin AK34)
      .IB (PROG_USR_CLK_IN_N),  // USER_CLOCK_N (U1 pin AL34)
      .O  (prog_usr_clk)
    );
    
        wire prog_usr_clk_bufg;
    BUFG prog_usr_clk_bufg_i (
      .I (prog_usr_clk),
      .O (prog_usr_clk_bufg)
    );
    

    wire GTTX_RESET_IN = 1'b0;
    wire GT4X_RESET_IN  = 1'b0;
    wire CPLL_RESET_IN  = 1'b0;
    wire QPLL_RESET_IN  = 1'b0;
    

    //======================================================================
    // Internal wires for TXUSR clocks & resets (to drive future data gen)
    //======================================================================
    // SFP quad
    wire GT0_TXUSRCLK_2_O;
    wire GT0_TX_SYSTEM_RESET_C_O;

    // FMC quads
    wire GT4_TXUSRCLK_2_O;
    wire GT4_TX_SYSTEM_RESET_C_O;
    wire GT8_TXUSRCLK_2_O;
    wire GT8_TX_SYSTEM_RESET_C_O;

    //======================================================================
    // Internal TXDATA buses (to be driven by a future generator module)
    //  NOTE: per your request we only declare wires here; no always blocks.
    //======================================================================
    reg [31:0] GT0_TXDATA_I;
    reg [31:0] GT1_TXDATA_I;
    reg [31:0] GT2_TXDATA_I;
    reg [31:0] GT3_TXDATA_I;

    reg [31:0] GT4_TXDATA_I;
    reg [31:0] GT5_TXDATA_I;
    reg [31:0] GT6_TXDATA_I;
    reg [31:0] GT7_TXDATA_I;
    reg [31:0] GT8_TXDATA_I;
    reg [31:0] GT9_TXDATA_I;
    reg [31:0] GT10_TXDATA_I;
    reg [31:0] GT11_TXDATA_I;

    reg [31:0] counter;
    
    wire [0:0]  mb_axi_iic_reset;
    wire [11:0] mb_cpu_wr_pulse;
    wire [31:0] mb_reg0;
    wire [31:0] mb_reg1;
    wire [31:0] mb_reg2;
    wire [31:0] mb_reg3;
    
    wire [31:0] mb_reg4;
    wire [31:0] mb_reg5;
    wire [31:0] mb_reg6;
    wire [31:0] mb_reg7;
    
       microblaze_bd_wrapper u_microblaze (
        .axi_iic_reset    (mb_axi_iic_reset),   // [0:0]
        .cpu_wr_pulse_o_0 (mb_cpu_wr_pulse),    // [11:0], currently unused

        // I2C pins - names must match XDC: IIC_SCL / IIC_SDA
        .iic_main_scl_io  (IIC_SCL),
        .iic_main_sda_io  (IIC_SDA),

        // Clocks / resets
        .mb_clk           (clk200Mhz),
        .mb_reset         (~clk_locked),        // active high reset
        .reg0_o_0         (mb_reg0),
        .reg1_o_0         (mb_reg1),
        .reg2_o_0         (mb_reg2),
        .reg3_o_0         (mb_reg3),
        .reg4_o_0         (mb_reg4),
        .reg5_o_0         (mb_reg5),
        .reg6_o_0         (mb_reg6),
        .reg7_o_0         (mb_reg7),


        .reg_file_clk     (clk200Mhz),
        .reg_file_reset   (~clk_locked),

        // All RO inputs and write-enable left unconnected for now
        .ro_in0_0         (32'd0),
        .ro_in1_0         (32'd0),
        .ro_in2_0         (32'd0),
        .ro_in3_0         (32'd0),
        .ro_we_i_0        (20'd0),

        // UART pins - names must match XDC: rs232_uart_rxd/txd
        .rs232_uart_rxd   (rs232_uart_rxd),
        .rs232_uart_txd   (rs232_uart_txd)
    );
    
    
    // MicroBlaze domain control bits
    wire [3:0] quad0_en_mb = mb_reg1[3:0];     // GT0..3
    wire [3:0] quad1_en_mb = {mb_reg1[6],mb_reg1[9],mb_reg1[4],mb_reg1[5]};     // GT4..7
    wire [3:0] quad2_en_mb = {mb_reg1[11],mb_reg1[10],mb_reg1[8],mb_reg1[7]};     // GT8..11
    
    reg [3:0] quad0_en_ff1, quad0_en_ff2;

    always @(posedge GT0_TXUSRCLK_2_O or posedge GT0_TX_SYSTEM_RESET_C_O) begin
        if (GT0_TX_SYSTEM_RESET_C_O) begin
            quad0_en_ff1 <= 4'b0;
            quad0_en_ff2 <= 4'b0;
        end else begin
            quad0_en_ff1 <= quad0_en_mb;     // async from MB domain
            quad0_en_ff2 <= quad0_en_ff1;
        end
    end
    
    wire [3:0] quad0_en = quad0_en_ff2;
        
    reg [3:0] quad1_en_ff1, quad1_en_ff2;
    
    always @(posedge GT4_TXUSRCLK_2_O or posedge GT4_TX_SYSTEM_RESET_C_O) begin
        if (GT4_TX_SYSTEM_RESET_C_O) begin
            quad1_en_ff1 <= 4'b0;
            quad1_en_ff2 <= 4'b0;
        end else begin
            quad1_en_ff1 <= quad1_en_mb;
            quad1_en_ff2 <= quad1_en_ff1;
        end
    end
    
    wire [3:0] quad1_en = quad1_en_ff2;

    reg [3:0] quad2_en_ff1, quad2_en_ff2;
    
    always @(posedge GT8_TXUSRCLK_2_O or posedge GT8_TX_SYSTEM_RESET_C_O) begin
        if (GT8_TX_SYSTEM_RESET_C_O) begin
            quad2_en_ff1 <= 4'b0;
            quad2_en_ff2 <= 4'b0;
        end else begin
            quad2_en_ff1 <= quad2_en_mb;
            quad2_en_ff2 <= quad2_en_ff1;
        end
    end
    
    wire [3:0] quad2_en = quad2_en_ff2;

    

    lane_monitor lane_monitor_1 (
        .clk((GT0_TXUSRCLK_2_O)),
        .probe0(GT0_TXDATA_I),
        .probe1(GT1_TXDATA_I),
        .probe2(GT2_TXDATA_I),
        .probe3(GT3_TXDATA_I)
        );


    //===========================================================
    // Quad 0 (SFP): GT0-GT3 use GT0_TXUSRCLK_2_O / GT0_TX_SYSTEM_RESET_C_O
    //===========================================================
    always @(posedge GT0_TXUSRCLK_2_O) begin
        if (GT0_TX_SYSTEM_RESET_C_O) begin
            GT0_TXDATA_I <= 32'h0000_0000;
            GT1_TXDATA_I <= 32'h0000_0000;
            GT2_TXDATA_I <= 32'h0000_0000;
            GT3_TXDATA_I <= 32'h0000_0000;
        end else begin
            if (mb_reg3[0] == 1'b1) begin
                GT0_TXDATA_I <= quad0_en[0] ? 32'h0000_0000 : 32'hAAAA_AAAA; //inverted
                GT1_TXDATA_I <= quad0_en[1] ? 32'h0000_0000 : 32'hAAAA_AAAA;
                GT2_TXDATA_I <= quad0_en[2] ? 32'h0000_0000 : 32'hAAAA_AAAA;
                GT3_TXDATA_I <= quad0_en[3] ? 32'h0000_0000 : 32'hAAAA_AAAA;
            end else begin
                GT0_TXDATA_I <= quad0_en[0] ? 32'hAAAA_AAAA : 32'h0000_0000; 
                GT1_TXDATA_I <= quad0_en[1] ? 32'hAAAA_AAAA : 32'h0000_0000; 
                GT2_TXDATA_I <= quad0_en[2] ? 32'hAAAA_AAAA : 32'h0000_0000; 
                GT3_TXDATA_I <= quad0_en[3] ? 32'hAAAA_AAAA : 32'h0000_0000;
            end
        end
    end

  

    single_lane_monitor single_lane_monitor_0 (
        .clk(GT4_TXUSRCLK_2_O),
        .probe0(GT4_TXDATA_I)
        );

    //===========================================================
    // Quad 1 (FMC): GT4-GT7 use GT4_TXUSRCLK_2_O / GT4_TX_SYSTEM_RESET_C_O
    //===========================================================
    always @(posedge GT4_TXUSRCLK_2_O) begin
        if (GT4_TX_SYSTEM_RESET_C_O) begin
            GT4_TXDATA_I <= 32'h0000_0000;
            GT5_TXDATA_I <= 32'h0000_0000;
            GT6_TXDATA_I <= 32'h0000_0000;
            GT7_TXDATA_I <= 32'h0000_0000;
        end else begin
            GT4_TXDATA_I <= quad1_en[0] ? 32'h0000_0000 : 32'hAAAA_AAAA;
            GT5_TXDATA_I <= quad1_en[1] ? 32'h0000_0000 : 32'hAAAA_AAAA;
            GT6_TXDATA_I <= quad1_en[2] ? 32'h0000_0000 : 32'hAAAA_AAAA;
            GT7_TXDATA_I <= quad1_en[3] ? 32'h0000_0000 : 32'hAAAA_AAAA;;
        end
    end
    
    single_lane_monitor single_lane_monitor_1 (
        .clk(GT8_TXUSRCLK_2_O),
        .probe0(GT8_TXDATA_I)
        );

    //===========================================================
    // Quad 2 (FMC): GT8-GT11 use GT8_TXUSRCLK_2_O / GT8_TX_SYSTEM_RESET_C_O
    //===========================================================
    always @(posedge GT8_TXUSRCLK_2_O) begin
        if (GT8_TX_SYSTEM_RESET_C_O) begin
            GT8_TXDATA_I  <= 32'h0000_0000;
            GT9_TXDATA_I  <= 32'h0000_0000;
            GT10_TXDATA_I <= 32'h0000_0000;
            GT11_TXDATA_I <= 32'h0000_0000;
        end else begin
            GT8_TXDATA_I  <= quad2_en[0] ? 32'h0000_0000 : 32'hAAAA_AAAA;
            GT9_TXDATA_I  <= quad2_en[1] ? 32'h0000_0000 : 32'hAAAA_AAAA;
            GT10_TXDATA_I <= quad2_en[2] ? 32'h0000_0000 : 32'hAAAA_AAAA;
            GT11_TXDATA_I <= quad2_en[3] ? 32'h0000_0000 : 32'hAAAA_AAAA;
        end
    end
        
// -------------------------------------------
    wire clk200Mhz;
    wire clk60Mhz;
    wire clk100Mhz;
    wire clk_locked;

    assign GPIO_LED[7:2] = FMC_TX_FAULT[6:1];

    reg [3:0] tx_disable_reg;
    
    always @(posedge clk200Mhz) begin
        if (~clk_locked) begin
            tx_disable_reg <= 4'b1111;
        end else begin
            tx_disable_reg <= mb_reg2[3:0];
        end     
    end

    assign TX_DISABLE = ~tx_disable_reg;

    assign IIC_MUX_RESET = mb_axi_iic_reset[0];
    assign FMC_IIC_MUX_RESET_N = 1'b1;

    assign OE_OSC_F  = 1'b1;
    assign CLK_SEL_F = 1'b0;

    
    clk_wiz_0 u_clk_wiz (
        .clk_in1_p (SYSCLK_IN_P),   // directly from pins
        .clk_in1_n (SYSCLK_IN_N),
        .clk_200Mhz  (clk200Mhz),     // 200 MHz single-ended
        .clk_60Mhz   (clk60Mhz),
        .clk_100Mhz  (clk100Mhz),
        .reset     (1'b0),
        .locked    (clk_locked)
    );
    
        
    reg [25:0] hb_counter;
    always @(posedge clk200Mhz) begin
        hb_counter <= hb_counter + 1;
    end
    
    assign GPIO_LED[0] = hb_counter[25];  // slow heartbeat on an LED
    assign GPIO_LED[1] = hb_counter[25];  // slow heartbeat on an LED
    
    
    
    // -------------------------------------------
    // Drive USER_SMA clock with the wizard output
//    // -------------------------------------------
//    OBUFDS #(
//        .IOSTANDARD("LVDS")
//    ) user_sma_clk_obufds_i (
//        .I  (clk200Mhz),       // internal 200 MHz
//        .O  (REF_CLK_TRUE_P),  // to AJ32
//        .OB (REF_CLK_TRUE_N)   // to AK32
//    );
    
        OBUFDS #(
      .IOSTANDARD("LVDS")    // match your XDC IOSTANDARD for USER_SMA_CLOCK
    ) user_sma_clk_obufds_i (
      .I  (prog_usr_clk),    // or prog_usr_clk_bufg
      .O  (REF_CLK_TRUE_P),  // USER_SMA_CLOCK_P (U1 AJ32)
      .OB (REF_CLK_TRUE_N)   // USER_SMA_CLOCK_N (U1 AK32)
    );
    


    lane_monitor lane_monitor_0 (
        .clk((clk200Mhz)),
        .probe0(mb_reg0),
        .probe1(mb_reg1),
        .probe2(mb_reg2),
        .probe3(mb_reg3)
        );

//    lane_monitor lane_monitor_1 (
//        .clk(GT4_TXUSRCLK_2_O),
//        .probe0(GT4_TXDATA_I),
//        .probe1(GT5_TXDATA_I),mb_re
//        .probe2(GT6_TXDATA_I),
//        .probe3(GT7_TXDATA_I)
//        );
        
//    lane_monitor lane_monitor_2 (
//        .clk(GT8_TXUSRCLK_2_O),
//        .probe0(GT8_TXDATA_I),
//        .probe1(GT9_TXDATA_I),
//        .probe2(GT10_TXDATA_I),
//        .probe3(GT11_TXDATA_I)
//        );
        
    //======================================================================
    // Instantiate SFP TX-only GT wizard
    //======================================================================
    gtwizard_vc709_sfp_optical_quadpll_txonly_exdes
    #(
        // Use default parameters; override here if needed
        .EXAMPLE_CONFIG_INDEPENDENT_LANES (1),
        .EXAMPLE_LANE_WITH_START_CHAR     (0),
        .EXAMPLE_WORDS_IN_BRAM            (512),
        .EXAMPLE_SIM_GTRESET_SPEEDUP      ("TRUE"),
        .EXAMPLE_USE_CHIPSCOPE            (0),
        .STABLE_CLOCK_PERIOD              (16)
    )
    u_sfp_gtwiz_tx
    (
        .Q3_CLK1_GTREFCLK_PAD_N_IN (Q1_CLK1_GTREFCLK_PAD_N_IN),
        .Q3_CLK1_GTREFCLK_PAD_P_IN (Q1_CLK1_GTREFCLK_PAD_P_IN),
        .SYSCLK_IN                 (clk60Mhz),
//        .SYSCLK_IN_P               (SYSCLK_IN_P),
//        .SYSCLK_IN_N               (SYSCLK_IN_N),

        .GTTX_RESET_IN             (GTTX_RESET_IN),
        .GTRX_RESET_IN             (GTRX_RESET_IN),
        .CPLL_RESET_IN             (CPLL_RESET_IN),
        .QPLL_RESET_IN             (QPLL_RESET_IN),

        .TXN_OUT                   (TXN_OUT),
        .TXP_OUT                   (TXP_OUT),

        .GT0_TXUSRCLK_2_O          (GT0_TXUSRCLK_2_O),
        .GT0_TX_SYSTEM_RESET_C_O   (GT0_TX_SYSTEM_RESET_C_O),

        .GT0_TXDATA_I              (GT0_TXDATA_I),
        .GT1_TXDATA_I              (GT1_TXDATA_I),
        .GT2_TXDATA_I              (GT2_TXDATA_I),
        .GT3_TXDATA_I              (GT3_TXDATA_I)
    );

    //======================================================================
    // Instantiate FMC TX-only GT wizard
    //======================================================================
    gtwizard_vc709_fmcpartial_optical_quadpll_txonly_exdes
    #(
        // Use default parameters; override here if needed
        .EXAMPLE_CONFIG_INDEPENDENT_LANES (1),
        .EXAMPLE_LANE_WITH_START_CHAR     (0),
        .EXAMPLE_WORDS_IN_BRAM            (512),
        .EXAMPLE_SIM_GTRESET_SPEEDUP      ("TRUE"),
        .EXAMPLE_USE_CHIPSCOPE            (0),
        .STABLE_CLOCK_PERIOD              (16)
    )
    u_fmc_gtwiz_tx
    (
        .Q8_CLK1_GTREFCLK_PAD_N_IN (Q8_CLK1_GTREFCLK_PAD_N_IN),
        .Q8_CLK1_GTREFCLK_PAD_P_IN (Q8_CLK1_GTREFCLK_PAD_P_IN),
        .SYSCLK_IN                 (clk60Mhz),
//        .SYSCLK_IN_P               (SYSCLK_IN_P),
//        .SYSCLK_IN_N               (SYSCLK_IN_N),

        .GTTX_RESET_IN             (GTTX_RESET_IN),
        .GTRX_RESET_IN             (GTRX_RESET_IN),
        .CPLL_RESET_IN             (CPLL_RESET_IN),
        .QPLL_RESET_IN             (QPLL_RESET_IN),

        .TXN_OUT                   (FMC_TXN_OUT),
        .TXP_OUT                   (FMC_TXP_OUT),

        .GT4_TXUSRCLK_2_O          (GT4_TXUSRCLK_2_O),
        .GT4_TX_SYSTEM_RESET_C_O   (GT4_TX_SYSTEM_RESET_C_O),
        .GT8_TXUSRCLK_2_O          (GT8_TXUSRCLK_2_O),
        .GT8_TX_SYSTEM_RESET_C_O   (GT8_TX_SYSTEM_RESET_C_O),

        .GT4_TXDATA_I              (GT4_TXDATA_I),
        .GT5_TXDATA_I              (GT5_TXDATA_I),
        .GT6_TXDATA_I              (GT6_TXDATA_I),
        .GT7_TXDATA_I              (GT7_TXDATA_I),
        .GT8_TXDATA_I              (GT8_TXDATA_I),
        .GT9_TXDATA_I              (GT9_TXDATA_I),
        .GT10_TXDATA_I             (GT10_TXDATA_I),
        .GT11_TXDATA_I             (GT11_TXDATA_I)
    );



endmodule
