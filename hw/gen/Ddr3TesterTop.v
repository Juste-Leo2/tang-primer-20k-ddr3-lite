// Generator : SpinalHDL v1.15.0    git head : 05a01af3d3345aa0afcaad8e0186dde13a359db2
// Component : Ddr3TesterTop
// Git hash  : d3b5f17c52d6500777d3345f253c463b20597fc9
// Date      : 16/12/2026, 00:26:08

`timescale 1ns/1ps

module Ddr3TesterTop (
  input  wire          sys_clk,
  input  wire          sys_resetn,
  output reg  [7:0]    led,
  output wire [7:0]    led2,
  output wire          uart_txp,
  inout  wire [15:0]   DDR3_DQ,
  inout  wire [1:0]    DDR3_DQS,
  output wire [1:0]    DDR3_DM,
  output wire [13:0]   DDR3_A,
  output wire [2:0]    DDR3_BA,
  output wire          DDR3_nRAS,
  output wire          DDR3_nCAS,
  output wire          DDR3_nWE,
  output wire          DDR3_nCS,
  output wire          DDR3_CK,
  output wire          DDR3_CKE,
  output wire          DDR3_nRESET,
  output wire          DDR3_ODT
);

  wire                ddr3_io_clk_out;
  wire                ddr3_io_rstn_out;
  wire                ddr3_io_pll_lock;
  wire                ddr3_io_init_done;
  wire                ddr3_io_busy;
  wire                ddr3_io_status_init_done;
  wire                ddr3_io_status_write_level_done;
  wire                ddr3_io_status_read_calib_done;
  wire       [7:0]    ddr3_io_status_wstep;
  wire       [1:0]    ddr3_io_status_rclkpos;
  wire       [2:0]    ddr3_io_status_rclksel;
  wire       [2:0]    ddr3_io_status_best_rot;
  wire       [3:0]    ddr3_io_status_best_score;
  wire       [3:0]    ddr3_io_status_dbg_state;
  wire       [31:0]   ddr3_io_status_dbg_cal;
  wire       [159:0]  ddr3_io_status_dbg_wsweep;
  wire                ddr3_io_bus_cmd_ready;
  wire                ddr3_io_bus_wdata_ready;
  wire                ddr3_io_bus_rdata_valid;
  wire       [127:0]  ddr3_io_bus_rdata_payload;
  wire       [1:0]    ddr3_io_pad_DDR3_DM;
  wire       [13:0]   ddr3_io_pad_DDR3_A;
  wire       [2:0]    ddr3_io_pad_DDR3_BA;
  wire                ddr3_io_pad_DDR3_nRAS;
  wire                ddr3_io_pad_DDR3_nCAS;
  wire                ddr3_io_pad_DDR3_nWE;
  wire                ddr3_io_pad_DDR3_nCS;
  wire                ddr3_io_pad_DDR3_CK;
  wire                ddr3_io_pad_DDR3_CKE;
  wire                ddr3_io_pad_DDR3_nRESET;
  wire                ddr3_io_pad_DDR3_ODT;
  wire                ddr3_io_clkoutd;
  wire                ddr3__zz_2;
  wire                hostArea_engine_io_bus_cmd_valid;
  wire                hostArea_engine_io_bus_cmd_payload_write;
  wire       [26:0]   hostArea_engine_io_bus_cmd_payload_addr;
  wire       [15:0]   hostArea_engine_io_bus_cmd_payload_count;
  wire                hostArea_engine_io_bus_wdata_valid;
  wire       [127:0]  hostArea_engine_io_bus_wdata_payload;
  wire                hostArea_engine_io_bus_rdata_ready;
  wire                hostArea_engine_io_uart_tx;
  wire                hostArea_engine_io_test_busy;
  wire                hostArea_engine_io_test_pass;
  wire                hostArea_engine_io_test_error;
  wire                hostArea_engine_io_heartbeat;

  TangPrimer20kDdr3 ddr3 (
    .io_sys_clk                 (sys_clk                                       ), //i
    .io_sys_resetn              (sys_resetn                                    ), //i
    .io_clk_out                 (ddr3_io_clk_out                               ), //o
    .io_rstn_out                (ddr3_io_rstn_out                              ), //o
    .io_pll_lock                (ddr3_io_pll_lock                              ), //o
    .io_init_done               (ddr3_io_init_done                             ), //o
    .io_busy                    (ddr3_io_busy                                  ), //o
    .io_status_init_done        (ddr3_io_status_init_done                      ), //o
    .io_status_write_level_done (ddr3_io_status_write_level_done               ), //o
    .io_status_read_calib_done  (ddr3_io_status_read_calib_done                ), //o
    .io_status_wstep            (ddr3_io_status_wstep[7:0]                     ), //o
    .io_status_rclkpos          (ddr3_io_status_rclkpos[1:0]                   ), //o
    .io_status_rclksel          (ddr3_io_status_rclksel[2:0]                   ), //o
    .io_status_best_rot         (ddr3_io_status_best_rot[2:0]                  ), //o
    .io_status_best_score       (ddr3_io_status_best_score[3:0]                ), //o
    .io_status_dbg_state        (ddr3_io_status_dbg_state[3:0]                 ), //o
    .io_status_dbg_cal          (ddr3_io_status_dbg_cal[31:0]                  ), //o
    .io_status_dbg_wsweep       (ddr3_io_status_dbg_wsweep[159:0]              ), //o
    .io_bus_cmd_valid           (hostArea_engine_io_bus_cmd_valid              ), //i
    .io_bus_cmd_ready           (ddr3_io_bus_cmd_ready                         ), //o
    .io_bus_cmd_payload_write   (hostArea_engine_io_bus_cmd_payload_write      ), //i
    .io_bus_cmd_payload_addr    (hostArea_engine_io_bus_cmd_payload_addr[26:0] ), //i
    .io_bus_cmd_payload_count   (hostArea_engine_io_bus_cmd_payload_count[15:0]), //i
    .io_bus_wdata_valid         (hostArea_engine_io_bus_wdata_valid            ), //i
    .io_bus_wdata_ready         (ddr3_io_bus_wdata_ready                       ), //o
    .io_bus_wdata_payload       (hostArea_engine_io_bus_wdata_payload[127:0]   ), //i
    .io_bus_rdata_valid         (ddr3_io_bus_rdata_valid                       ), //o
    .io_bus_rdata_ready         (hostArea_engine_io_bus_rdata_ready            ), //i
    .io_bus_rdata_payload       (ddr3_io_bus_rdata_payload[127:0]              ), //o
    .io_pad_DDR3_DQ             (DDR3_DQ                                       ), //~
    .io_pad_DDR3_DQS            (DDR3_DQS                                      ), //~
    .io_pad_DDR3_DM             (ddr3_io_pad_DDR3_DM[1:0]                      ), //o
    .io_pad_DDR3_A              (ddr3_io_pad_DDR3_A[13:0]                      ), //o
    .io_pad_DDR3_BA             (ddr3_io_pad_DDR3_BA[2:0]                      ), //o
    .io_pad_DDR3_nRAS           (ddr3_io_pad_DDR3_nRAS                         ), //o
    .io_pad_DDR3_nCAS           (ddr3_io_pad_DDR3_nCAS                         ), //o
    .io_pad_DDR3_nWE            (ddr3_io_pad_DDR3_nWE                          ), //o
    .io_pad_DDR3_nCS            (ddr3_io_pad_DDR3_nCS                          ), //o
    .io_pad_DDR3_CK             (ddr3_io_pad_DDR3_CK                           ), //o
    .io_pad_DDR3_CKE            (ddr3_io_pad_DDR3_CKE                          ), //o
    .io_pad_DDR3_nRESET         (ddr3_io_pad_DDR3_nRESET                       ), //o
    .io_pad_DDR3_ODT            (ddr3_io_pad_DDR3_ODT                          ), //o
    .io_clkoutd                 (ddr3_io_clkoutd                               ), //o
    ._zz_2                      (ddr3__zz_2                                    )  //o
  );
  Ddr3MemtestEngine hostArea_engine (
    .io_bus_cmd_valid         (hostArea_engine_io_bus_cmd_valid              ), //o
    .io_bus_cmd_ready         (ddr3_io_bus_cmd_ready                         ), //i
    .io_bus_cmd_payload_write (hostArea_engine_io_bus_cmd_payload_write      ), //o
    .io_bus_cmd_payload_addr  (hostArea_engine_io_bus_cmd_payload_addr[26:0] ), //o
    .io_bus_cmd_payload_count (hostArea_engine_io_bus_cmd_payload_count[15:0]), //o
    .io_bus_wdata_valid       (hostArea_engine_io_bus_wdata_valid            ), //o
    .io_bus_wdata_ready       (ddr3_io_bus_wdata_ready                       ), //i
    .io_bus_wdata_payload     (hostArea_engine_io_bus_wdata_payload[127:0]   ), //o
    .io_bus_rdata_valid       (ddr3_io_bus_rdata_valid                       ), //i
    .io_bus_rdata_ready       (hostArea_engine_io_bus_rdata_ready            ), //o
    .io_bus_rdata_payload     (ddr3_io_bus_rdata_payload[127:0]              ), //i
    .io_pll_lock              (ddr3_io_pll_lock                              ), //i
    .io_init_done             (ddr3_io_status_init_done                      ), //i
    .io_write_level_done      (ddr3_io_status_write_level_done               ), //i
    .io_read_calib_done       (ddr3_io_status_read_calib_done                ), //i
    .io_wstep                 (ddr3_io_status_wstep[7:0]                     ), //i
    .io_rclkpos               (ddr3_io_status_rclkpos[1:0]                   ), //i
    .io_rclksel               (ddr3_io_status_rclksel[2:0]                   ), //i
    .io_best_rot              (ddr3_io_status_best_rot[2:0]                  ), //i
    .io_best_score            (ddr3_io_status_best_score[3:0]                ), //i
    .io_dbg_state             (ddr3_io_status_dbg_state[3:0]                 ), //i
    .io_dbg_cal               (ddr3_io_status_dbg_cal[31:0]                  ), //i
    .io_dbg_wsweep            (ddr3_io_status_dbg_wsweep[159:0]              ), //i
    .io_uart_tx               (hostArea_engine_io_uart_tx                    ), //o
    .io_test_busy             (hostArea_engine_io_test_busy                  ), //o
    .io_test_pass             (hostArea_engine_io_test_pass                  ), //o
    .io_test_error            (hostArea_engine_io_test_error                 ), //o
    .io_heartbeat             (hostArea_engine_io_heartbeat                  ), //o
    .io_clkoutd               (ddr3_io_clkoutd                               ), //i
    ._zz_1                    (ddr3__zz_2                                    )  //i
  );
  assign DDR3_DM = ddr3_io_pad_DDR3_DM;
  assign DDR3_A = ddr3_io_pad_DDR3_A;
  assign DDR3_BA = ddr3_io_pad_DDR3_BA;
  assign DDR3_nRAS = ddr3_io_pad_DDR3_nRAS;
  assign DDR3_nCAS = ddr3_io_pad_DDR3_nCAS;
  assign DDR3_nWE = ddr3_io_pad_DDR3_nWE;
  assign DDR3_nCS = ddr3_io_pad_DDR3_nCS;
  assign DDR3_CK = ddr3_io_pad_DDR3_CK;
  assign DDR3_CKE = ddr3_io_pad_DDR3_CKE;
  assign DDR3_nRESET = ddr3_io_pad_DDR3_nRESET;
  assign DDR3_ODT = ddr3_io_pad_DDR3_ODT;
  assign uart_txp = hostArea_engine_io_uart_tx;
  always @(*) begin
    led[0] = (! ddr3_io_pll_lock);
    led[1] = (! ddr3_io_status_init_done);
    led[2] = (! ddr3_io_status_write_level_done);
    led[3] = (! ddr3_io_status_read_calib_done);
    led[4] = (! hostArea_engine_io_test_busy);
    led[5] = (! hostArea_engine_io_test_pass);
    led[6] = (! hostArea_engine_io_test_error);
    led[7] = (! hostArea_engine_io_heartbeat);
  end

  assign led2 = (~ ddr3_io_status_wstep);

endmodule

module Ddr3MemtestEngine (
  output reg           io_bus_cmd_valid,
  input  wire          io_bus_cmd_ready,
  output reg           io_bus_cmd_payload_write,
  output reg  [26:0]   io_bus_cmd_payload_addr,
  output reg  [15:0]   io_bus_cmd_payload_count,
  output reg           io_bus_wdata_valid,
  input  wire          io_bus_wdata_ready,
  output reg  [127:0]  io_bus_wdata_payload,
  input  wire          io_bus_rdata_valid,
  output reg           io_bus_rdata_ready,
  input  wire [127:0]  io_bus_rdata_payload,
  input  wire          io_pll_lock,
  input  wire          io_init_done,
  input  wire          io_write_level_done,
  input  wire          io_read_calib_done,
  input  wire [7:0]    io_wstep,
  input  wire [1:0]    io_rclkpos,
  input  wire [2:0]    io_rclksel,
  input  wire [2:0]    io_best_rot,
  input  wire [3:0]    io_best_score,
  input  wire [3:0]    io_dbg_state,
  input  wire [31:0]   io_dbg_cal,
  input  wire [159:0]  io_dbg_wsweep,
  output wire          io_uart_tx,
  output wire          io_test_busy,
  output wire          io_test_pass,
  output wire          io_test_error,
  output wire          io_heartbeat,
  input  wire          io_clkoutd,
  input  wire          _zz_1
);
  localparam fsm_BOOT = 5'd0;
  localparam fsm_sBootBanner = 5'd1;
  localparam fsm_sWaitCalib = 5'd2;
  localparam fsm_sPrintCalib = 5'd3;
  localparam fsm_sPrintBanner = 5'd4;
  localparam fsm_sPrintSweep = 5'd5;
  localparam fsm_sSingleWriteCmd = 5'd6;
  localparam fsm_sSingleWriteDat = 5'd7;
  localparam fsm_sSingleReadCmd = 5'd8;
  localparam fsm_sSingleReadDat = 5'd9;
  localparam fsm_sBulkWriteCmd = 5'd10;
  localparam fsm_sBulkWriteDat = 5'd11;
  localparam fsm_sBulkReadCmd = 5'd12;
  localparam fsm_sBulkReadDat = 5'd13;
  localparam fsm_sReportPass = 5'd14;
  localparam fsm_sReportFail = 5'd15;
  localparam fsm_sLoopDelay = 5'd16;

  wire                uart_io_write_ready;
  wire                uart_io_txd;
  wire                uart_io_busy;
  reg        [7:0]    _zz_printChar;
  wire       [3:0]    _zz_printChar_1;
  reg        [7:0]    _zz_nextPrintChar_2;
  wire       [3:0]    _zz_nextPrintChar_3;
  reg        [7:0]    _zz_nextPrintChar_4;
  wire       [3:0]    _zz_nextPrintChar_5;
  reg        [7:0]    _zz_nextPrintChar_6;
  wire       [3:0]    _zz_nextPrintChar_7;
  reg        [7:0]    _zz_nextPrintChar_8;
  wire       [3:0]    _zz_nextPrintChar_9;
  reg        [7:0]    _zz_nextPrintChar_10;
  wire       [3:0]    _zz_nextPrintChar_11;
  reg        [7:0]    _zz_nextPrintChar_12;
  wire       [3:0]    _zz_nextPrintChar_13;
  wire       [3:0]    _zz_nextPrintChar_14;
  reg        [7:0]    _zz_nextPrintChar_15;
  wire       [3:0]    _zz_nextPrintChar_16;
  wire       [3:0]    _zz_nextPrintChar_17;
  reg        [7:0]    _zz_nextPrintChar_18;
  wire       [3:0]    _zz_nextPrintChar_19;
  wire       [3:0]    _zz_nextPrintChar_20;
  wire       [2:0]    _zz_nextPrintChar_21;
  reg        [7:0]    _zz_nextPrintChar_22;
  wire       [3:0]    _zz_nextPrintChar_23;
  reg        [7:0]    _zz_nextPrintChar_24;
  wire       [3:0]    _zz_nextPrintChar_25;
  reg        [7:0]    _zz_nextPrintChar_26;
  wire       [3:0]    _zz_nextPrintChar_27;
  reg        [7:0]    _zz_nextPrintChar_28;
  wire       [3:0]    _zz_nextPrintChar_29;
  reg        [7:0]    _zz_nextPrintChar_30;
  wire       [3:0]    _zz_nextPrintChar_31;
  reg        [7:0]    _zz_nextPrintChar_32;
  wire       [3:0]    _zz_nextPrintChar_33;
  reg        [7:0]    _zz_nextPrintChar_34;
  wire       [3:0]    _zz_nextPrintChar_35;
  reg        [7:0]    _zz_nextPrintChar_36;
  wire       [3:0]    _zz_nextPrintChar_37;
  reg        [7:0]    _zz_nextPrintChar_38;
  wire       [3:0]    _zz_nextPrintChar_39;
  reg        [7:0]    _zz_nextPrintChar_40;
  wire       [3:0]    _zz_nextPrintChar_41;
  reg        [3:0]    _zz_nextPrintChar_42;
  wire       [5:0]    _zz_nextPrintChar_43;
  wire       [6:0]    _zz_nextPrintChar_44;
  wire       [127:0]  _zz_io_bus_wdata_payload;
  wire       [31:0]   _zz_io_bus_wdata_payload_1;
  wire       [31:0]   _zz_io_bus_wdata_payload_2;
  wire       [31:0]   _zz_io_bus_wdata_payload_3;
  wire       [31:0]   _zz_io_bus_wdata_payload_4;
  wire       [31:0]   _zz_io_bus_wdata_payload_5;
  wire       [31:0]   _zz_io_bus_wdata_payload_6;
  wire       [127:0]  _zz__zz_errExpected;
  wire       [31:0]   _zz__zz_errExpected_1;
  wire       [31:0]   _zz__zz_errExpected_2;
  wire       [31:0]   _zz__zz_errExpected_3;
  wire       [31:0]   _zz__zz_errExpected_4;
  wire       [31:0]   _zz__zz_errExpected_5;
  wire       [31:0]   _zz__zz_errExpected_6;
  reg        [7:0]    _zz_nextPrintChar_45;
  reg        [3:0]    _zz_nextPrintNib;
  reg                 _zz_nextUseNib;
  reg        [7:0]    _zz_nextPrintChar_46;
  reg        [3:0]    _zz_nextPrintNib_1;
  reg                 _zz_nextUseNib_1;
  wire                txStream_valid;
  wire                txStream_ready;
  wire       [7:0]    txStream_payload;
  wire       [7:0]    hexAsciiRom_0;
  wire       [7:0]    hexAsciiRom_1;
  wire       [7:0]    hexAsciiRom_2;
  wire       [7:0]    hexAsciiRom_3;
  wire       [7:0]    hexAsciiRom_4;
  wire       [7:0]    hexAsciiRom_5;
  wire       [7:0]    hexAsciiRom_6;
  wire       [7:0]    hexAsciiRom_7;
  wire       [7:0]    hexAsciiRom_8;
  wire       [7:0]    hexAsciiRom_9;
  wire       [7:0]    hexAsciiRom_10;
  wire       [7:0]    hexAsciiRom_11;
  wire       [7:0]    hexAsciiRom_12;
  wire       [7:0]    hexAsciiRom_13;
  wire       [7:0]    hexAsciiRom_14;
  wire       [7:0]    hexAsciiRom_15;
  reg                 nextPrintValid;
  reg        [7:0]    nextPrintChar;
  reg                 nextUseNib;
  reg        [3:0]    nextPrintNib;
  reg                 stageValid;
  reg        [7:0]    stageChar;
  reg                 stageUseNib;
  reg        [3:0]    stageNib;
  reg                 printValid;
  reg        [7:0]    printChar;
  wire                txStream_fire;
  wire                canPrint;
  reg        [15:0]   passCount;
  reg                 errorReg;
  reg                 passReg;
  reg        [31:0]   errAddr;
  reg        [63:0]   errExpected;
  reg        [63:0]   errActual;
  reg        [63:0]   errActual1;
  reg        [24:0]   hbCounter;
  reg                 hbReg;
  wire                when_Ddr3MemtestEngine_l98;
  reg        [10:0]   wordIdx;
  reg        [31:0]   wrCycleCnt;
  reg        [31:0]   rdCycleCnt;
  wire       [127:0]  singlePat;
  wire       [7:0]    passPrefix_0;
  wire       [7:0]    passPrefix_1;
  wire       [7:0]    passPrefix_2;
  wire       [7:0]    passPrefix_3;
  wire       [7:0]    passPrefix_4;
  wire       [7:0]    passPrefix_5;
  wire       [7:0]    passPrefix_6;
  wire       [7:0]    failPrefix_0;
  wire       [7:0]    failPrefix_1;
  wire       [7:0]    failPrefix_2;
  wire       [7:0]    failPrefix_3;
  wire       [7:0]    failPrefix_4;
  wire       [7:0]    failPrefix_5;
  wire       [7:0]    failPrefix_6;
  wire       [7:0]    failPrefix_7;
  wire       [7:0]    failPrefix_8;
  wire                fsm_wantExit;
  reg                 fsm_wantStart;
  wire                fsm_wantKill;
  reg        [6:0]    fsm_msgIndex;
  reg        [27:0]   fsm_delayCounter;
  wire       [3:0]    fsm_wsweepNibbles_0;
  wire       [3:0]    fsm_wsweepNibbles_1;
  wire       [3:0]    fsm_wsweepNibbles_2;
  wire       [3:0]    fsm_wsweepNibbles_3;
  wire       [3:0]    fsm_wsweepNibbles_4;
  wire       [3:0]    fsm_wsweepNibbles_5;
  wire       [3:0]    fsm_wsweepNibbles_6;
  wire       [3:0]    fsm_wsweepNibbles_7;
  wire       [3:0]    fsm_wsweepNibbles_8;
  wire       [3:0]    fsm_wsweepNibbles_9;
  wire       [3:0]    fsm_wsweepNibbles_10;
  wire       [3:0]    fsm_wsweepNibbles_11;
  wire       [3:0]    fsm_wsweepNibbles_12;
  wire       [3:0]    fsm_wsweepNibbles_13;
  wire       [3:0]    fsm_wsweepNibbles_14;
  wire       [3:0]    fsm_wsweepNibbles_15;
  wire       [3:0]    fsm_wsweepNibbles_16;
  wire       [3:0]    fsm_wsweepNibbles_17;
  wire       [3:0]    fsm_wsweepNibbles_18;
  wire       [3:0]    fsm_wsweepNibbles_19;
  wire       [3:0]    fsm_wsweepNibbles_20;
  wire       [3:0]    fsm_wsweepNibbles_21;
  wire       [3:0]    fsm_wsweepNibbles_22;
  wire       [3:0]    fsm_wsweepNibbles_23;
  wire       [3:0]    fsm_wsweepNibbles_24;
  wire       [3:0]    fsm_wsweepNibbles_25;
  wire       [3:0]    fsm_wsweepNibbles_26;
  wire       [3:0]    fsm_wsweepNibbles_27;
  wire       [3:0]    fsm_wsweepNibbles_28;
  wire       [3:0]    fsm_wsweepNibbles_29;
  wire       [3:0]    fsm_wsweepNibbles_30;
  wire       [3:0]    fsm_wsweepNibbles_31;
  wire       [3:0]    fsm_wsweepNibbles_32;
  wire       [3:0]    fsm_wsweepNibbles_33;
  wire       [3:0]    fsm_wsweepNibbles_34;
  wire       [3:0]    fsm_wsweepNibbles_35;
  wire       [3:0]    fsm_wsweepNibbles_36;
  wire       [3:0]    fsm_wsweepNibbles_37;
  wire       [3:0]    fsm_wsweepNibbles_38;
  wire       [3:0]    fsm_wsweepNibbles_39;
  reg        [4:0]    fsm_stateReg;
  reg        [4:0]    fsm_stateNext;
  wire                when_Ddr3MemtestEngine_l201;
  wire                when_Ddr3MemtestEngine_l206;
  wire                when_Ddr3MemtestEngine_l303;
  wire                when_Ddr3MemtestEngine_l315;
  wire                when_Ddr3MemtestEngine_l319;
  wire                when_Ddr3MemtestEngine_l321;
  wire                when_Ddr3MemtestEngine_l362;
  wire                when_Ddr3MemtestEngine_l399;
  wire       [127:0]  _zz_errExpected;
  wire                when_Ddr3MemtestEngine_l424;
  wire                when_Ddr3MemtestEngine_l435;
  wire       [5:0]    _zz_nextPrintChar;
  wire                when_Ddr3MemtestEngine_l471;
  wire       [6:0]    _zz_nextPrintChar_1;
  wire                when_Ddr3MemtestEngine_l515;
  wire                when_Ddr3MemtestEngine_l527;
  `ifndef SYNTHESIS
  reg [119:0] fsm_stateReg_string;
  reg [119:0] fsm_stateNext_string;
  `endif


  assign _zz_nextPrintChar_14 = {2'd0, io_rclkpos};
  assign _zz_nextPrintChar_17 = {1'd0, io_rclksel};
  assign _zz_nextPrintChar_21 = io_best_rot;
  assign _zz_nextPrintChar_20 = {1'd0, _zz_nextPrintChar_21};
  assign _zz_nextPrintChar_44 = (fsm_msgIndex - 7'h09);
  assign _zz_nextPrintChar_43 = _zz_nextPrintChar_44[5:0];
  assign _zz_io_bus_wdata_payload = {{(_zz_io_bus_wdata_payload_1 ^ 32'h12345678),_zz_io_bus_wdata_payload_2},{(_zz_io_bus_wdata_payload_4 ^ 32'h5aa55aa5),_zz_io_bus_wdata_payload_5}};
  assign _zz_io_bus_wdata_payload_1 = {21'd0, wordIdx};
  assign _zz_io_bus_wdata_payload_2 = (_zz_io_bus_wdata_payload_3 + 32'h00000002);
  assign _zz_io_bus_wdata_payload_3 = {21'd0, wordIdx};
  assign _zz_io_bus_wdata_payload_4 = {21'd0, wordIdx};
  assign _zz_io_bus_wdata_payload_5 = (_zz_io_bus_wdata_payload_6 + 32'h00000001);
  assign _zz_io_bus_wdata_payload_6 = {21'd0, wordIdx};
  assign _zz__zz_errExpected = {{(_zz__zz_errExpected_1 ^ 32'h12345678),_zz__zz_errExpected_2},{(_zz__zz_errExpected_4 ^ 32'h5aa55aa5),_zz__zz_errExpected_5}};
  assign _zz__zz_errExpected_1 = {21'd0, wordIdx};
  assign _zz__zz_errExpected_2 = (_zz__zz_errExpected_3 + 32'h00000002);
  assign _zz__zz_errExpected_3 = {21'd0, wordIdx};
  assign _zz__zz_errExpected_4 = {21'd0, wordIdx};
  assign _zz__zz_errExpected_5 = (_zz__zz_errExpected_6 + 32'h00000001);
  assign _zz__zz_errExpected_6 = {21'd0, wordIdx};
  assign _zz_printChar_1 = stageNib;
  assign _zz_nextPrintChar_3 = io_dbg_state;
  assign _zz_nextPrintChar_5 = io_wstep[7 : 4];
  assign _zz_nextPrintChar_7 = io_wstep[3 : 0];
  assign _zz_nextPrintChar_9 = io_wstep[7 : 4];
  assign _zz_nextPrintChar_11 = io_wstep[3 : 0];
  assign _zz_nextPrintChar_13 = _zz_nextPrintChar_14;
  assign _zz_nextPrintChar_16 = _zz_nextPrintChar_17;
  assign _zz_nextPrintChar_19 = _zz_nextPrintChar_20;
  assign _zz_nextPrintChar_23 = io_best_score;
  assign _zz_nextPrintChar_25 = io_dbg_cal[31 : 28];
  assign _zz_nextPrintChar_27 = io_dbg_cal[27 : 24];
  assign _zz_nextPrintChar_29 = io_dbg_cal[23 : 20];
  assign _zz_nextPrintChar_31 = io_dbg_cal[19 : 16];
  assign _zz_nextPrintChar_33 = io_dbg_cal[15 : 12];
  assign _zz_nextPrintChar_35 = io_dbg_cal[11 : 8];
  assign _zz_nextPrintChar_37 = io_dbg_cal[7 : 4];
  assign _zz_nextPrintChar_39 = io_dbg_cal[3 : 0];
  assign _zz_nextPrintChar_41 = _zz_nextPrintChar_42;
  UartTx uart (
    .io_write_valid   (txStream_valid       ), //i
    .io_write_ready   (uart_io_write_ready  ), //o
    .io_write_payload (txStream_payload[7:0]), //i
    .io_txd           (uart_io_txd          ), //o
    .io_busy          (uart_io_busy         ), //o
    .io_clkoutd       (io_clkoutd           ), //i
    ._zz_1            (_zz_1                )  //i
  );
  always @(*) begin
    case(_zz_printChar_1)
      4'b0000 : _zz_printChar = hexAsciiRom_0;
      4'b0001 : _zz_printChar = hexAsciiRom_1;
      4'b0010 : _zz_printChar = hexAsciiRom_2;
      4'b0011 : _zz_printChar = hexAsciiRom_3;
      4'b0100 : _zz_printChar = hexAsciiRom_4;
      4'b0101 : _zz_printChar = hexAsciiRom_5;
      4'b0110 : _zz_printChar = hexAsciiRom_6;
      4'b0111 : _zz_printChar = hexAsciiRom_7;
      4'b1000 : _zz_printChar = hexAsciiRom_8;
      4'b1001 : _zz_printChar = hexAsciiRom_9;
      4'b1010 : _zz_printChar = hexAsciiRom_10;
      4'b1011 : _zz_printChar = hexAsciiRom_11;
      4'b1100 : _zz_printChar = hexAsciiRom_12;
      4'b1101 : _zz_printChar = hexAsciiRom_13;
      4'b1110 : _zz_printChar = hexAsciiRom_14;
      default : _zz_printChar = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_3)
      4'b0000 : _zz_nextPrintChar_2 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_2 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_2 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_2 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_2 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_2 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_2 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_2 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_2 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_2 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_2 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_2 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_2 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_2 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_2 = hexAsciiRom_14;
      default : _zz_nextPrintChar_2 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_5)
      4'b0000 : _zz_nextPrintChar_4 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_4 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_4 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_4 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_4 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_4 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_4 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_4 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_4 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_4 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_4 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_4 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_4 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_4 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_4 = hexAsciiRom_14;
      default : _zz_nextPrintChar_4 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_7)
      4'b0000 : _zz_nextPrintChar_6 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_6 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_6 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_6 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_6 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_6 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_6 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_6 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_6 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_6 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_6 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_6 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_6 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_6 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_6 = hexAsciiRom_14;
      default : _zz_nextPrintChar_6 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_9)
      4'b0000 : _zz_nextPrintChar_8 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_8 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_8 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_8 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_8 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_8 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_8 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_8 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_8 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_8 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_8 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_8 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_8 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_8 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_8 = hexAsciiRom_14;
      default : _zz_nextPrintChar_8 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_11)
      4'b0000 : _zz_nextPrintChar_10 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_10 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_10 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_10 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_10 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_10 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_10 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_10 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_10 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_10 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_10 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_10 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_10 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_10 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_10 = hexAsciiRom_14;
      default : _zz_nextPrintChar_10 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_13)
      4'b0000 : _zz_nextPrintChar_12 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_12 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_12 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_12 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_12 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_12 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_12 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_12 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_12 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_12 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_12 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_12 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_12 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_12 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_12 = hexAsciiRom_14;
      default : _zz_nextPrintChar_12 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_16)
      4'b0000 : _zz_nextPrintChar_15 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_15 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_15 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_15 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_15 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_15 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_15 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_15 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_15 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_15 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_15 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_15 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_15 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_15 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_15 = hexAsciiRom_14;
      default : _zz_nextPrintChar_15 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_19)
      4'b0000 : _zz_nextPrintChar_18 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_18 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_18 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_18 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_18 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_18 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_18 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_18 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_18 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_18 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_18 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_18 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_18 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_18 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_18 = hexAsciiRom_14;
      default : _zz_nextPrintChar_18 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_23)
      4'b0000 : _zz_nextPrintChar_22 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_22 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_22 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_22 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_22 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_22 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_22 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_22 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_22 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_22 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_22 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_22 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_22 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_22 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_22 = hexAsciiRom_14;
      default : _zz_nextPrintChar_22 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_25)
      4'b0000 : _zz_nextPrintChar_24 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_24 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_24 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_24 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_24 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_24 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_24 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_24 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_24 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_24 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_24 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_24 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_24 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_24 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_24 = hexAsciiRom_14;
      default : _zz_nextPrintChar_24 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_27)
      4'b0000 : _zz_nextPrintChar_26 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_26 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_26 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_26 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_26 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_26 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_26 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_26 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_26 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_26 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_26 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_26 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_26 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_26 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_26 = hexAsciiRom_14;
      default : _zz_nextPrintChar_26 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_29)
      4'b0000 : _zz_nextPrintChar_28 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_28 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_28 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_28 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_28 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_28 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_28 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_28 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_28 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_28 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_28 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_28 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_28 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_28 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_28 = hexAsciiRom_14;
      default : _zz_nextPrintChar_28 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_31)
      4'b0000 : _zz_nextPrintChar_30 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_30 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_30 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_30 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_30 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_30 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_30 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_30 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_30 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_30 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_30 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_30 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_30 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_30 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_30 = hexAsciiRom_14;
      default : _zz_nextPrintChar_30 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_33)
      4'b0000 : _zz_nextPrintChar_32 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_32 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_32 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_32 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_32 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_32 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_32 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_32 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_32 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_32 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_32 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_32 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_32 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_32 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_32 = hexAsciiRom_14;
      default : _zz_nextPrintChar_32 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_35)
      4'b0000 : _zz_nextPrintChar_34 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_34 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_34 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_34 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_34 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_34 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_34 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_34 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_34 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_34 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_34 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_34 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_34 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_34 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_34 = hexAsciiRom_14;
      default : _zz_nextPrintChar_34 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_37)
      4'b0000 : _zz_nextPrintChar_36 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_36 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_36 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_36 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_36 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_36 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_36 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_36 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_36 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_36 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_36 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_36 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_36 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_36 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_36 = hexAsciiRom_14;
      default : _zz_nextPrintChar_36 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_39)
      4'b0000 : _zz_nextPrintChar_38 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_38 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_38 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_38 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_38 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_38 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_38 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_38 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_38 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_38 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_38 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_38 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_38 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_38 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_38 = hexAsciiRom_14;
      default : _zz_nextPrintChar_38 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_41)
      4'b0000 : _zz_nextPrintChar_40 = hexAsciiRom_0;
      4'b0001 : _zz_nextPrintChar_40 = hexAsciiRom_1;
      4'b0010 : _zz_nextPrintChar_40 = hexAsciiRom_2;
      4'b0011 : _zz_nextPrintChar_40 = hexAsciiRom_3;
      4'b0100 : _zz_nextPrintChar_40 = hexAsciiRom_4;
      4'b0101 : _zz_nextPrintChar_40 = hexAsciiRom_5;
      4'b0110 : _zz_nextPrintChar_40 = hexAsciiRom_6;
      4'b0111 : _zz_nextPrintChar_40 = hexAsciiRom_7;
      4'b1000 : _zz_nextPrintChar_40 = hexAsciiRom_8;
      4'b1001 : _zz_nextPrintChar_40 = hexAsciiRom_9;
      4'b1010 : _zz_nextPrintChar_40 = hexAsciiRom_10;
      4'b1011 : _zz_nextPrintChar_40 = hexAsciiRom_11;
      4'b1100 : _zz_nextPrintChar_40 = hexAsciiRom_12;
      4'b1101 : _zz_nextPrintChar_40 = hexAsciiRom_13;
      4'b1110 : _zz_nextPrintChar_40 = hexAsciiRom_14;
      default : _zz_nextPrintChar_40 = hexAsciiRom_15;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_43)
      6'b000000 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_0;
      6'b000001 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_1;
      6'b000010 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_2;
      6'b000011 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_3;
      6'b000100 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_4;
      6'b000101 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_5;
      6'b000110 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_6;
      6'b000111 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_7;
      6'b001000 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_8;
      6'b001001 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_9;
      6'b001010 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_10;
      6'b001011 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_11;
      6'b001100 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_12;
      6'b001101 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_13;
      6'b001110 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_14;
      6'b001111 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_15;
      6'b010000 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_16;
      6'b010001 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_17;
      6'b010010 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_18;
      6'b010011 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_19;
      6'b010100 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_20;
      6'b010101 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_21;
      6'b010110 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_22;
      6'b010111 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_23;
      6'b011000 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_24;
      6'b011001 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_25;
      6'b011010 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_26;
      6'b011011 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_27;
      6'b011100 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_28;
      6'b011101 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_29;
      6'b011110 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_30;
      6'b011111 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_31;
      6'b100000 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_32;
      6'b100001 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_33;
      6'b100010 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_34;
      6'b100011 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_35;
      6'b100100 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_36;
      6'b100101 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_37;
      6'b100110 : _zz_nextPrintChar_42 = fsm_wsweepNibbles_38;
      default : _zz_nextPrintChar_42 = fsm_wsweepNibbles_39;
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar)
      6'b000000 : begin
        _zz_nextPrintChar_45 = passPrefix_0;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b000001 : begin
        _zz_nextPrintChar_45 = passPrefix_1;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b000010 : begin
        _zz_nextPrintChar_45 = passPrefix_2;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b000011 : begin
        _zz_nextPrintChar_45 = passPrefix_3;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b000100 : begin
        _zz_nextPrintChar_45 = passPrefix_4;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b000101 : begin
        _zz_nextPrintChar_45 = passPrefix_5;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b000110 : begin
        _zz_nextPrintChar_45 = passPrefix_6;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b000111 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = passCount[15 : 12];
        _zz_nextUseNib = 1'b1;
      end
      6'b001000 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = passCount[11 : 8];
        _zz_nextUseNib = 1'b1;
      end
      6'b001001 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = passCount[7 : 4];
        _zz_nextUseNib = 1'b1;
      end
      6'b001010 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = passCount[3 : 0];
        _zz_nextUseNib = 1'b1;
      end
      6'b001011 : begin
        _zz_nextPrintChar_45 = 8'h20;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b001100 : begin
        _zz_nextPrintChar_45 = 8'h57;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b001101 : begin
        _zz_nextPrintChar_45 = 8'h3d;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b001110 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = wrCycleCnt[31 : 28];
        _zz_nextUseNib = 1'b1;
      end
      6'b001111 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = wrCycleCnt[27 : 24];
        _zz_nextUseNib = 1'b1;
      end
      6'b010000 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = wrCycleCnt[23 : 20];
        _zz_nextUseNib = 1'b1;
      end
      6'b010001 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = wrCycleCnt[19 : 16];
        _zz_nextUseNib = 1'b1;
      end
      6'b010010 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = wrCycleCnt[15 : 12];
        _zz_nextUseNib = 1'b1;
      end
      6'b010011 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = wrCycleCnt[11 : 8];
        _zz_nextUseNib = 1'b1;
      end
      6'b010100 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = wrCycleCnt[7 : 4];
        _zz_nextUseNib = 1'b1;
      end
      6'b010101 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = wrCycleCnt[3 : 0];
        _zz_nextUseNib = 1'b1;
      end
      6'b010110 : begin
        _zz_nextPrintChar_45 = 8'h20;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b010111 : begin
        _zz_nextPrintChar_45 = 8'h52;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b011000 : begin
        _zz_nextPrintChar_45 = 8'h3d;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      6'b011001 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = rdCycleCnt[31 : 28];
        _zz_nextUseNib = 1'b1;
      end
      6'b011010 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = rdCycleCnt[27 : 24];
        _zz_nextUseNib = 1'b1;
      end
      6'b011011 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = rdCycleCnt[23 : 20];
        _zz_nextUseNib = 1'b1;
      end
      6'b011100 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = rdCycleCnt[19 : 16];
        _zz_nextUseNib = 1'b1;
      end
      6'b011101 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = rdCycleCnt[15 : 12];
        _zz_nextUseNib = 1'b1;
      end
      6'b011110 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = rdCycleCnt[11 : 8];
        _zz_nextUseNib = 1'b1;
      end
      6'b011111 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = rdCycleCnt[7 : 4];
        _zz_nextUseNib = 1'b1;
      end
      6'b100000 : begin
        _zz_nextPrintChar_45 = 8'h0;
        _zz_nextPrintNib = rdCycleCnt[3 : 0];
        _zz_nextUseNib = 1'b1;
      end
      6'b100001 : begin
        _zz_nextPrintChar_45 = 8'h0d;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
      default : begin
        _zz_nextPrintChar_45 = 8'h0a;
        _zz_nextPrintNib = 4'b0000;
        _zz_nextUseNib = 1'b0;
      end
    endcase
  end

  always @(*) begin
    case(_zz_nextPrintChar_1)
      7'b0000000 : begin
        _zz_nextPrintChar_46 = failPrefix_0;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0000001 : begin
        _zz_nextPrintChar_46 = failPrefix_1;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0000010 : begin
        _zz_nextPrintChar_46 = failPrefix_2;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0000011 : begin
        _zz_nextPrintChar_46 = failPrefix_3;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0000100 : begin
        _zz_nextPrintChar_46 = failPrefix_4;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0000101 : begin
        _zz_nextPrintChar_46 = failPrefix_5;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0000110 : begin
        _zz_nextPrintChar_46 = failPrefix_6;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0000111 : begin
        _zz_nextPrintChar_46 = failPrefix_7;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0001000 : begin
        _zz_nextPrintChar_46 = failPrefix_8;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0001001 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errAddr[31 : 28];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0001010 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errAddr[27 : 24];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0001011 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errAddr[23 : 20];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0001100 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errAddr[19 : 16];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0001101 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errAddr[15 : 12];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0001110 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errAddr[11 : 8];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0001111 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errAddr[7 : 4];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0010000 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errAddr[3 : 0];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0010001 : begin
        _zz_nextPrintChar_46 = 8'h20;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0010010 : begin
        _zz_nextPrintChar_46 = 8'h45;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0010011 : begin
        _zz_nextPrintChar_46 = 8'h3d;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0010100 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[63 : 60];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0010101 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[59 : 56];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0010110 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[55 : 52];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0010111 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[51 : 48];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0011000 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[47 : 44];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0011001 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[43 : 40];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0011010 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[39 : 36];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0011011 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[35 : 32];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0011100 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[31 : 28];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0011101 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[27 : 24];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0011110 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[23 : 20];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0011111 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[19 : 16];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0100000 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[15 : 12];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0100001 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[11 : 8];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0100010 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[7 : 4];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0100011 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errExpected[3 : 0];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0100100 : begin
        _zz_nextPrintChar_46 = 8'h20;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0100101 : begin
        _zz_nextPrintChar_46 = 8'h47;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0100110 : begin
        _zz_nextPrintChar_46 = 8'h3d;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0100111 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[63 : 60];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0101000 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[59 : 56];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0101001 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[55 : 52];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0101010 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[51 : 48];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0101011 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[47 : 44];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0101100 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[43 : 40];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0101101 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[39 : 36];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0101110 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[35 : 32];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0101111 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[31 : 28];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0110000 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[27 : 24];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0110001 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[23 : 20];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0110010 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[19 : 16];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0110011 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[15 : 12];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0110100 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[11 : 8];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0110101 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[7 : 4];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0110110 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual[3 : 0];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0110111 : begin
        _zz_nextPrintChar_46 = 8'h20;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0111000 : begin
        _zz_nextPrintChar_46 = 8'h48;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0111001 : begin
        _zz_nextPrintChar_46 = 8'h3d;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      7'b0111010 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[63 : 60];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0111011 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[59 : 56];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0111100 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[55 : 52];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0111101 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[51 : 48];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0111110 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[47 : 44];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b0111111 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[43 : 40];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1000000 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[39 : 36];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1000001 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[35 : 32];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1000010 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[31 : 28];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1000011 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[27 : 24];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1000100 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[23 : 20];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1000101 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[19 : 16];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1000110 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[15 : 12];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1000111 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[11 : 8];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1001000 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[7 : 4];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1001001 : begin
        _zz_nextPrintChar_46 = 8'h0;
        _zz_nextPrintNib_1 = errActual1[3 : 0];
        _zz_nextUseNib_1 = 1'b1;
      end
      7'b1001010 : begin
        _zz_nextPrintChar_46 = 8'h0d;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
      default : begin
        _zz_nextPrintChar_46 = 8'h0a;
        _zz_nextPrintNib_1 = 4'b0000;
        _zz_nextUseNib_1 = 1'b0;
      end
    endcase
  end

  `ifndef SYNTHESIS
  always @(*) begin
    case(fsm_stateReg)
      fsm_BOOT : fsm_stateReg_string = "BOOT           ";
      fsm_sBootBanner : fsm_stateReg_string = "sBootBanner    ";
      fsm_sWaitCalib : fsm_stateReg_string = "sWaitCalib     ";
      fsm_sPrintCalib : fsm_stateReg_string = "sPrintCalib    ";
      fsm_sPrintBanner : fsm_stateReg_string = "sPrintBanner   ";
      fsm_sPrintSweep : fsm_stateReg_string = "sPrintSweep    ";
      fsm_sSingleWriteCmd : fsm_stateReg_string = "sSingleWriteCmd";
      fsm_sSingleWriteDat : fsm_stateReg_string = "sSingleWriteDat";
      fsm_sSingleReadCmd : fsm_stateReg_string = "sSingleReadCmd ";
      fsm_sSingleReadDat : fsm_stateReg_string = "sSingleReadDat ";
      fsm_sBulkWriteCmd : fsm_stateReg_string = "sBulkWriteCmd  ";
      fsm_sBulkWriteDat : fsm_stateReg_string = "sBulkWriteDat  ";
      fsm_sBulkReadCmd : fsm_stateReg_string = "sBulkReadCmd   ";
      fsm_sBulkReadDat : fsm_stateReg_string = "sBulkReadDat   ";
      fsm_sReportPass : fsm_stateReg_string = "sReportPass    ";
      fsm_sReportFail : fsm_stateReg_string = "sReportFail    ";
      fsm_sLoopDelay : fsm_stateReg_string = "sLoopDelay     ";
      default : fsm_stateReg_string = "???????????????";
    endcase
  end
  always @(*) begin
    case(fsm_stateNext)
      fsm_BOOT : fsm_stateNext_string = "BOOT           ";
      fsm_sBootBanner : fsm_stateNext_string = "sBootBanner    ";
      fsm_sWaitCalib : fsm_stateNext_string = "sWaitCalib     ";
      fsm_sPrintCalib : fsm_stateNext_string = "sPrintCalib    ";
      fsm_sPrintBanner : fsm_stateNext_string = "sPrintBanner   ";
      fsm_sPrintSweep : fsm_stateNext_string = "sPrintSweep    ";
      fsm_sSingleWriteCmd : fsm_stateNext_string = "sSingleWriteCmd";
      fsm_sSingleWriteDat : fsm_stateNext_string = "sSingleWriteDat";
      fsm_sSingleReadCmd : fsm_stateNext_string = "sSingleReadCmd ";
      fsm_sSingleReadDat : fsm_stateNext_string = "sSingleReadDat ";
      fsm_sBulkWriteCmd : fsm_stateNext_string = "sBulkWriteCmd  ";
      fsm_sBulkWriteDat : fsm_stateNext_string = "sBulkWriteDat  ";
      fsm_sBulkReadCmd : fsm_stateNext_string = "sBulkReadCmd   ";
      fsm_sBulkReadDat : fsm_stateNext_string = "sBulkReadDat   ";
      fsm_sReportPass : fsm_stateNext_string = "sReportPass    ";
      fsm_sReportFail : fsm_stateNext_string = "sReportFail    ";
      fsm_sLoopDelay : fsm_stateNext_string = "sLoopDelay     ";
      default : fsm_stateNext_string = "???????????????";
    endcase
  end
  `endif

  assign io_uart_tx = uart_io_txd;
  assign txStream_ready = uart_io_write_ready;
  assign hexAsciiRom_0 = 8'h30;
  assign hexAsciiRom_1 = 8'h31;
  assign hexAsciiRom_2 = 8'h32;
  assign hexAsciiRom_3 = 8'h33;
  assign hexAsciiRom_4 = 8'h34;
  assign hexAsciiRom_5 = 8'h35;
  assign hexAsciiRom_6 = 8'h36;
  assign hexAsciiRom_7 = 8'h37;
  assign hexAsciiRom_8 = 8'h38;
  assign hexAsciiRom_9 = 8'h39;
  assign hexAsciiRom_10 = 8'h41;
  assign hexAsciiRom_11 = 8'h42;
  assign hexAsciiRom_12 = 8'h43;
  assign hexAsciiRom_13 = 8'h44;
  assign hexAsciiRom_14 = 8'h45;
  assign hexAsciiRom_15 = 8'h46;
  always @(*) begin
    nextPrintValid = 1'b0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
        if(canPrint) begin
          case(fsm_msgIndex)
            7'h0 : begin
              nextPrintValid = 1'b1;
            end
            7'h01 : begin
              nextPrintValid = 1'b1;
            end
            7'h02 : begin
              nextPrintValid = 1'b1;
            end
            7'h03 : begin
              nextPrintValid = 1'b1;
            end
            7'h04 : begin
              nextPrintValid = 1'b1;
            end
            7'h05 : begin
              nextPrintValid = 1'b1;
            end
            7'h06 : begin
              nextPrintValid = 1'b1;
            end
            7'h07 : begin
              nextPrintValid = 1'b1;
            end
            7'h08 : begin
              nextPrintValid = 1'b1;
            end
            7'h09 : begin
              nextPrintValid = 1'b1;
            end
            7'h0a : begin
              nextPrintValid = 1'b1;
            end
            7'h0b : begin
              nextPrintValid = 1'b1;
            end
            7'h0c : begin
              nextPrintValid = 1'b1;
            end
            7'h0d : begin
              nextPrintValid = 1'b1;
            end
            7'h0e : begin
              nextPrintValid = 1'b1;
            end
            7'h0f : begin
              nextPrintValid = 1'b1;
            end
            7'h10 : begin
              nextPrintValid = 1'b1;
            end
            7'h11 : begin
              nextPrintValid = 1'b1;
            end
            7'h12 : begin
              nextPrintValid = 1'b1;
            end
            7'h13 : begin
              nextPrintValid = 1'b1;
            end
            default : begin
            end
          endcase
        end
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
        if(canPrint) begin
          case(fsm_msgIndex)
            7'h0 : begin
              nextPrintValid = 1'b1;
            end
            7'h01 : begin
              nextPrintValid = 1'b1;
            end
            7'h02 : begin
              nextPrintValid = 1'b1;
            end
            7'h03 : begin
              nextPrintValid = 1'b1;
            end
            7'h04 : begin
              nextPrintValid = 1'b1;
            end
            7'h05 : begin
              nextPrintValid = 1'b1;
            end
            7'h06 : begin
              nextPrintValid = 1'b1;
            end
            7'h07 : begin
              nextPrintValid = 1'b1;
            end
            7'h08 : begin
              nextPrintValid = 1'b1;
            end
            7'h09 : begin
              nextPrintValid = 1'b1;
            end
            7'h0a : begin
              nextPrintValid = 1'b1;
            end
            7'h0b : begin
              nextPrintValid = 1'b1;
            end
            7'h0c : begin
              nextPrintValid = 1'b1;
            end
            7'h0d : begin
              nextPrintValid = 1'b1;
            end
            7'h0e : begin
              nextPrintValid = 1'b1;
            end
            default : begin
            end
          endcase
        end
      end
      fsm_sPrintBanner : begin
        if(canPrint) begin
          case(fsm_msgIndex)
            7'h0 : begin
              nextPrintValid = 1'b1;
            end
            7'h01 : begin
              nextPrintValid = 1'b1;
            end
            7'h02 : begin
              nextPrintValid = 1'b1;
            end
            7'h03 : begin
              nextPrintValid = 1'b1;
            end
            7'h04 : begin
              nextPrintValid = 1'b1;
            end
            7'h05 : begin
              nextPrintValid = 1'b1;
            end
            7'h06 : begin
              nextPrintValid = 1'b1;
            end
            7'h07 : begin
              nextPrintValid = 1'b1;
            end
            7'h08 : begin
              nextPrintValid = 1'b1;
            end
            7'h09 : begin
              nextPrintValid = 1'b1;
            end
            7'h0a : begin
              nextPrintValid = 1'b1;
            end
            7'h0b : begin
              nextPrintValid = 1'b1;
            end
            7'h0c : begin
              nextPrintValid = 1'b1;
            end
            7'h0d : begin
              nextPrintValid = 1'b1;
            end
            7'h0e : begin
              nextPrintValid = 1'b1;
            end
            7'h0f : begin
              nextPrintValid = 1'b1;
            end
            7'h10 : begin
              nextPrintValid = 1'b1;
            end
            7'h11 : begin
              nextPrintValid = 1'b1;
            end
            7'h12 : begin
              nextPrintValid = 1'b1;
            end
            7'h13 : begin
              nextPrintValid = 1'b1;
            end
            7'h14 : begin
              nextPrintValid = 1'b1;
            end
            7'h15 : begin
              nextPrintValid = 1'b1;
            end
            7'h16 : begin
              nextPrintValid = 1'b1;
            end
            7'h17 : begin
              nextPrintValid = 1'b1;
            end
            7'h18 : begin
              nextPrintValid = 1'b1;
            end
            7'h19 : begin
              nextPrintValid = 1'b1;
            end
            7'h1a : begin
              nextPrintValid = 1'b1;
            end
            7'h1b : begin
              nextPrintValid = 1'b1;
            end
            7'h1c : begin
              nextPrintValid = 1'b1;
            end
            7'h1d : begin
              nextPrintValid = 1'b1;
            end
            7'h1e : begin
              nextPrintValid = 1'b1;
            end
            7'h1f : begin
              nextPrintValid = 1'b1;
            end
            7'h20 : begin
              nextPrintValid = 1'b1;
            end
            7'h21 : begin
              nextPrintValid = 1'b1;
            end
            7'h22 : begin
              nextPrintValid = 1'b1;
            end
            7'h23 : begin
              nextPrintValid = 1'b1;
            end
            7'h24 : begin
              nextPrintValid = 1'b1;
            end
            7'h25 : begin
              nextPrintValid = 1'b1;
            end
            7'h26 : begin
              nextPrintValid = 1'b1;
            end
            7'h27 : begin
              nextPrintValid = 1'b1;
            end
            7'h28 : begin
              nextPrintValid = 1'b1;
            end
            7'h29 : begin
              nextPrintValid = 1'b1;
            end
            7'h2a : begin
              nextPrintValid = 1'b1;
            end
            7'h2b : begin
              nextPrintValid = 1'b1;
            end
            7'h2c : begin
              nextPrintValid = 1'b1;
            end
            default : begin
            end
          endcase
        end
      end
      fsm_sPrintSweep : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l303) begin
            case(fsm_msgIndex)
              7'h0 : begin
                nextPrintValid = 1'b1;
              end
              7'h01 : begin
                nextPrintValid = 1'b1;
              end
              7'h02 : begin
                nextPrintValid = 1'b1;
              end
              7'h03 : begin
                nextPrintValid = 1'b1;
              end
              7'h04 : begin
                nextPrintValid = 1'b1;
              end
              7'h05 : begin
                nextPrintValid = 1'b1;
              end
              7'h06 : begin
                nextPrintValid = 1'b1;
              end
              7'h07 : begin
                nextPrintValid = 1'b1;
              end
              7'h08 : begin
                nextPrintValid = 1'b1;
              end
              default : begin
              end
            endcase
          end else begin
            if(when_Ddr3MemtestEngine_l315) begin
              nextPrintValid = 1'b1;
            end else begin
              if(when_Ddr3MemtestEngine_l319) begin
                nextPrintValid = 1'b1;
              end else begin
                if(when_Ddr3MemtestEngine_l321) begin
                  nextPrintValid = 1'b1;
                end
              end
            end
          end
        end
      end
      fsm_sSingleWriteCmd : begin
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l471) begin
            nextPrintValid = 1'b1;
          end
        end
      end
      fsm_sReportFail : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l515) begin
            nextPrintValid = 1'b1;
          end
        end
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    nextPrintChar = 8'h0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
        if(canPrint) begin
          case(fsm_msgIndex)
            7'h0 : begin
              nextPrintChar = 8'h0d;
            end
            7'h01 : begin
              nextPrintChar = 8'h0a;
            end
            7'h02 : begin
              nextPrintChar = 8'h5b;
            end
            7'h03 : begin
              nextPrintChar = 8'h42;
            end
            7'h04 : begin
              nextPrintChar = 8'h4f;
            end
            7'h05 : begin
              nextPrintChar = 8'h4f;
            end
            7'h06 : begin
              nextPrintChar = 8'h54;
            end
            7'h07 : begin
              nextPrintChar = 8'h5d;
            end
            7'h08 : begin
              nextPrintChar = 8'h20;
            end
            7'h09 : begin
              nextPrintChar = 8'h44;
            end
            7'h0a : begin
              nextPrintChar = 8'h44;
            end
            7'h0b : begin
              nextPrintChar = 8'h52;
            end
            7'h0c : begin
              nextPrintChar = 8'h33;
            end
            7'h0d : begin
              nextPrintChar = 8'h20;
            end
            7'h0e : begin
              nextPrintChar = 8'h4c;
            end
            7'h0f : begin
              nextPrintChar = 8'h69;
            end
            7'h10 : begin
              nextPrintChar = 8'h74;
            end
            7'h11 : begin
              nextPrintChar = 8'h65;
            end
            7'h12 : begin
              nextPrintChar = 8'h0d;
            end
            7'h13 : begin
              nextPrintChar = 8'h0a;
            end
            default : begin
            end
          endcase
        end
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
        if(canPrint) begin
          case(fsm_msgIndex)
            7'h0 : begin
              nextPrintChar = 8'h5b;
            end
            7'h01 : begin
              nextPrintChar = 8'h43;
            end
            7'h02 : begin
              nextPrintChar = 8'h41;
            end
            7'h03 : begin
              nextPrintChar = 8'h4c;
            end
            7'h04 : begin
              nextPrintChar = 8'h20;
            end
            7'h05 : begin
              nextPrintChar = 8'h73;
            end
            7'h06 : begin
              nextPrintChar = 8'h3d;
            end
            7'h07 : begin
              nextPrintChar = _zz_nextPrintChar_2;
            end
            7'h08 : begin
              nextPrintChar = 8'h20;
            end
            7'h09 : begin
              nextPrintChar = 8'h57;
            end
            7'h0a : begin
              nextPrintChar = 8'h3d;
            end
            7'h0b : begin
              nextPrintChar = _zz_nextPrintChar_4;
            end
            7'h0c : begin
              nextPrintChar = _zz_nextPrintChar_6;
            end
            7'h0d : begin
              nextPrintChar = 8'h0d;
            end
            7'h0e : begin
              nextPrintChar = 8'h0a;
            end
            default : begin
            end
          endcase
        end
      end
      fsm_sPrintBanner : begin
        if(canPrint) begin
          case(fsm_msgIndex)
            7'h0 : begin
              nextPrintChar = 8'h0d;
            end
            7'h01 : begin
              nextPrintChar = 8'h0a;
            end
            7'h02 : begin
              nextPrintChar = 8'h5b;
            end
            7'h03 : begin
              nextPrintChar = 8'h44;
            end
            7'h04 : begin
              nextPrintChar = 8'h44;
            end
            7'h05 : begin
              nextPrintChar = 8'h52;
            end
            7'h06 : begin
              nextPrintChar = 8'h33;
            end
            7'h07 : begin
              nextPrintChar = 8'h2d;
            end
            7'h08 : begin
              nextPrintChar = 8'h4f;
            end
            7'h09 : begin
              nextPrintChar = 8'h4b;
            end
            7'h0a : begin
              nextPrintChar = 8'h5d;
            end
            7'h0b : begin
              nextPrintChar = 8'h20;
            end
            7'h0c : begin
              nextPrintChar = 8'h57;
            end
            7'h0d : begin
              nextPrintChar = 8'h3d;
            end
            7'h0e : begin
              nextPrintChar = _zz_nextPrintChar_8;
            end
            7'h0f : begin
              nextPrintChar = _zz_nextPrintChar_10;
            end
            7'h10 : begin
              nextPrintChar = 8'h20;
            end
            7'h11 : begin
              nextPrintChar = 8'h50;
            end
            7'h12 : begin
              nextPrintChar = 8'h3d;
            end
            7'h13 : begin
              nextPrintChar = _zz_nextPrintChar_12;
            end
            7'h14 : begin
              nextPrintChar = 8'h20;
            end
            7'h15 : begin
              nextPrintChar = 8'h53;
            end
            7'h16 : begin
              nextPrintChar = 8'h3d;
            end
            7'h17 : begin
              nextPrintChar = _zz_nextPrintChar_15;
            end
            7'h18 : begin
              nextPrintChar = 8'h20;
            end
            7'h19 : begin
              nextPrintChar = 8'h52;
            end
            7'h1a : begin
              nextPrintChar = 8'h3d;
            end
            7'h1b : begin
              nextPrintChar = _zz_nextPrintChar_18;
            end
            7'h1c : begin
              nextPrintChar = 8'h20;
            end
            7'h1d : begin
              nextPrintChar = 8'h43;
            end
            7'h1e : begin
              nextPrintChar = 8'h3d;
            end
            7'h1f : begin
              nextPrintChar = _zz_nextPrintChar_22;
            end
            7'h20 : begin
              nextPrintChar = 8'h20;
            end
            7'h21 : begin
              nextPrintChar = 8'h44;
            end
            7'h22 : begin
              nextPrintChar = 8'h3d;
            end
            7'h23 : begin
              nextPrintChar = _zz_nextPrintChar_24;
            end
            7'h24 : begin
              nextPrintChar = _zz_nextPrintChar_26;
            end
            7'h25 : begin
              nextPrintChar = _zz_nextPrintChar_28;
            end
            7'h26 : begin
              nextPrintChar = _zz_nextPrintChar_30;
            end
            7'h27 : begin
              nextPrintChar = _zz_nextPrintChar_32;
            end
            7'h28 : begin
              nextPrintChar = _zz_nextPrintChar_34;
            end
            7'h29 : begin
              nextPrintChar = _zz_nextPrintChar_36;
            end
            7'h2a : begin
              nextPrintChar = _zz_nextPrintChar_38;
            end
            7'h2b : begin
              nextPrintChar = 8'h0d;
            end
            7'h2c : begin
              nextPrintChar = 8'h0a;
            end
            default : begin
            end
          endcase
        end
      end
      fsm_sPrintSweep : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l303) begin
            case(fsm_msgIndex)
              7'h0 : begin
                nextPrintChar = 8'h5b;
              end
              7'h01 : begin
                nextPrintChar = 8'h57;
              end
              7'h02 : begin
                nextPrintChar = 8'h30;
              end
              7'h03 : begin
                nextPrintChar = 8'h30;
              end
              7'h04 : begin
                nextPrintChar = 8'h2d;
              end
              7'h05 : begin
                nextPrintChar = 8'h33;
              end
              7'h06 : begin
                nextPrintChar = 8'h39;
              end
              7'h07 : begin
                nextPrintChar = 8'h5d;
              end
              7'h08 : begin
                nextPrintChar = 8'h20;
              end
              default : begin
              end
            endcase
          end else begin
            if(when_Ddr3MemtestEngine_l315) begin
              nextPrintChar = _zz_nextPrintChar_40;
            end else begin
              if(when_Ddr3MemtestEngine_l319) begin
                nextPrintChar = 8'h0d;
              end else begin
                if(when_Ddr3MemtestEngine_l321) begin
                  nextPrintChar = 8'h0a;
                end
              end
            end
          end
        end
      end
      fsm_sSingleWriteCmd : begin
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l471) begin
            nextPrintChar = _zz_nextPrintChar_45;
          end
        end
      end
      fsm_sReportFail : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l515) begin
            nextPrintChar = _zz_nextPrintChar_46;
          end
        end
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    nextUseNib = 1'b0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l471) begin
            nextUseNib = _zz_nextUseNib;
          end
        end
      end
      fsm_sReportFail : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l515) begin
            nextUseNib = _zz_nextUseNib_1;
          end
        end
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    nextPrintNib = 4'b0000;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l471) begin
            nextPrintNib = _zz_nextPrintNib;
          end
        end
      end
      fsm_sReportFail : begin
        if(canPrint) begin
          if(when_Ddr3MemtestEngine_l515) begin
            nextPrintNib = _zz_nextPrintNib_1;
          end
        end
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  assign txStream_valid = printValid;
  assign txStream_payload = printChar;
  assign txStream_fire = (txStream_valid && txStream_ready);
  assign canPrint = ((! printValid) && (! stageValid));
  assign io_test_error = errorReg;
  assign io_test_pass = passReg;
  assign when_Ddr3MemtestEngine_l98 = (hbCounter == 25'h0);
  assign io_heartbeat = hbReg;
  always @(*) begin
    io_bus_cmd_valid = 1'b0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
        io_bus_cmd_valid = 1'b1;
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
        io_bus_cmd_valid = 1'b1;
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
        io_bus_cmd_valid = 1'b1;
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
        io_bus_cmd_valid = 1'b1;
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
      end
      fsm_sReportFail : begin
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_bus_cmd_payload_write = 1'b0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
        io_bus_cmd_payload_write = 1'b1;
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
        io_bus_cmd_payload_write = 1'b0;
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
        io_bus_cmd_payload_write = 1'b1;
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
        io_bus_cmd_payload_write = 1'b0;
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
      end
      fsm_sReportFail : begin
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_bus_cmd_payload_addr = 27'h0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
        io_bus_cmd_payload_addr = 27'h0;
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
        io_bus_cmd_payload_addr = 27'h0;
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
        io_bus_cmd_payload_addr = 27'h0;
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
        io_bus_cmd_payload_addr = 27'h0;
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
      end
      fsm_sReportFail : begin
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_bus_cmd_payload_count = 16'h0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
        io_bus_cmd_payload_count = 16'h0001;
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
        io_bus_cmd_payload_count = 16'h0001;
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
        io_bus_cmd_payload_count = 16'h0400;
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
        io_bus_cmd_payload_count = 16'h0400;
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
      end
      fsm_sReportFail : begin
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_bus_wdata_valid = 1'b0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
      end
      fsm_sSingleWriteDat : begin
        io_bus_wdata_valid = 1'b1;
      end
      fsm_sSingleReadCmd : begin
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
      end
      fsm_sBulkWriteDat : begin
        io_bus_wdata_valid = 1'b1;
      end
      fsm_sBulkReadCmd : begin
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
      end
      fsm_sReportFail : begin
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_bus_wdata_payload = 128'h0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
      end
      fsm_sSingleWriteDat : begin
        io_bus_wdata_payload = singlePat;
      end
      fsm_sSingleReadCmd : begin
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
      end
      fsm_sBulkWriteDat : begin
        io_bus_wdata_payload = _zz_io_bus_wdata_payload[127 : 0];
      end
      fsm_sBulkReadCmd : begin
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
      end
      fsm_sReportFail : begin
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_bus_rdata_ready = 1'b0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
      end
      fsm_sSingleReadDat : begin
        io_bus_rdata_ready = 1'b1;
      end
      fsm_sBulkWriteCmd : begin
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
      end
      fsm_sBulkReadDat : begin
        io_bus_rdata_ready = 1'b1;
      end
      fsm_sReportPass : begin
      end
      fsm_sReportFail : begin
      end
      fsm_sLoopDelay : begin
      end
      default : begin
      end
    endcase
  end

  assign singlePat = 128'hfedcba98765432100123456789abcdef;
  assign passPrefix_0 = 8'h5b;
  assign passPrefix_1 = 8'h50;
  assign passPrefix_2 = 8'h41;
  assign passPrefix_3 = 8'h53;
  assign passPrefix_4 = 8'h53;
  assign passPrefix_5 = 8'h5d;
  assign passPrefix_6 = 8'h20;
  assign failPrefix_0 = 8'h5b;
  assign failPrefix_1 = 8'h46;
  assign failPrefix_2 = 8'h41;
  assign failPrefix_3 = 8'h49;
  assign failPrefix_4 = 8'h4c;
  assign failPrefix_5 = 8'h5d;
  assign failPrefix_6 = 8'h20;
  assign failPrefix_7 = 8'h41;
  assign failPrefix_8 = 8'h3d;
  assign fsm_wantExit = 1'b0;
  always @(*) begin
    fsm_wantStart = 1'b0;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
      end
      fsm_sWaitCalib : begin
      end
      fsm_sPrintCalib : begin
      end
      fsm_sPrintBanner : begin
      end
      fsm_sPrintSweep : begin
      end
      fsm_sSingleWriteCmd : begin
      end
      fsm_sSingleWriteDat : begin
      end
      fsm_sSingleReadCmd : begin
      end
      fsm_sSingleReadDat : begin
      end
      fsm_sBulkWriteCmd : begin
      end
      fsm_sBulkWriteDat : begin
      end
      fsm_sBulkReadCmd : begin
      end
      fsm_sBulkReadDat : begin
      end
      fsm_sReportPass : begin
      end
      fsm_sReportFail : begin
      end
      fsm_sLoopDelay : begin
      end
      default : begin
        fsm_wantStart = 1'b1;
      end
    endcase
  end

  assign fsm_wantKill = 1'b0;
  assign io_test_busy = (((! (fsm_stateReg == fsm_sBootBanner)) && (! (fsm_stateReg == fsm_sWaitCalib))) && (! (fsm_stateReg == fsm_sLoopDelay)));
  assign fsm_wsweepNibbles_0 = io_dbg_wsweep[3 : 0];
  assign fsm_wsweepNibbles_1 = io_dbg_wsweep[7 : 4];
  assign fsm_wsweepNibbles_2 = io_dbg_wsweep[11 : 8];
  assign fsm_wsweepNibbles_3 = io_dbg_wsweep[15 : 12];
  assign fsm_wsweepNibbles_4 = io_dbg_wsweep[19 : 16];
  assign fsm_wsweepNibbles_5 = io_dbg_wsweep[23 : 20];
  assign fsm_wsweepNibbles_6 = io_dbg_wsweep[27 : 24];
  assign fsm_wsweepNibbles_7 = io_dbg_wsweep[31 : 28];
  assign fsm_wsweepNibbles_8 = io_dbg_wsweep[35 : 32];
  assign fsm_wsweepNibbles_9 = io_dbg_wsweep[39 : 36];
  assign fsm_wsweepNibbles_10 = io_dbg_wsweep[43 : 40];
  assign fsm_wsweepNibbles_11 = io_dbg_wsweep[47 : 44];
  assign fsm_wsweepNibbles_12 = io_dbg_wsweep[51 : 48];
  assign fsm_wsweepNibbles_13 = io_dbg_wsweep[55 : 52];
  assign fsm_wsweepNibbles_14 = io_dbg_wsweep[59 : 56];
  assign fsm_wsweepNibbles_15 = io_dbg_wsweep[63 : 60];
  assign fsm_wsweepNibbles_16 = io_dbg_wsweep[67 : 64];
  assign fsm_wsweepNibbles_17 = io_dbg_wsweep[71 : 68];
  assign fsm_wsweepNibbles_18 = io_dbg_wsweep[75 : 72];
  assign fsm_wsweepNibbles_19 = io_dbg_wsweep[79 : 76];
  assign fsm_wsweepNibbles_20 = io_dbg_wsweep[83 : 80];
  assign fsm_wsweepNibbles_21 = io_dbg_wsweep[87 : 84];
  assign fsm_wsweepNibbles_22 = io_dbg_wsweep[91 : 88];
  assign fsm_wsweepNibbles_23 = io_dbg_wsweep[95 : 92];
  assign fsm_wsweepNibbles_24 = io_dbg_wsweep[99 : 96];
  assign fsm_wsweepNibbles_25 = io_dbg_wsweep[103 : 100];
  assign fsm_wsweepNibbles_26 = io_dbg_wsweep[107 : 104];
  assign fsm_wsweepNibbles_27 = io_dbg_wsweep[111 : 108];
  assign fsm_wsweepNibbles_28 = io_dbg_wsweep[115 : 112];
  assign fsm_wsweepNibbles_29 = io_dbg_wsweep[119 : 116];
  assign fsm_wsweepNibbles_30 = io_dbg_wsweep[123 : 120];
  assign fsm_wsweepNibbles_31 = io_dbg_wsweep[127 : 124];
  assign fsm_wsweepNibbles_32 = io_dbg_wsweep[131 : 128];
  assign fsm_wsweepNibbles_33 = io_dbg_wsweep[135 : 132];
  assign fsm_wsweepNibbles_34 = io_dbg_wsweep[139 : 136];
  assign fsm_wsweepNibbles_35 = io_dbg_wsweep[143 : 140];
  assign fsm_wsweepNibbles_36 = io_dbg_wsweep[147 : 144];
  assign fsm_wsweepNibbles_37 = io_dbg_wsweep[151 : 148];
  assign fsm_wsweepNibbles_38 = io_dbg_wsweep[155 : 152];
  assign fsm_wsweepNibbles_39 = io_dbg_wsweep[159 : 156];
  always @(*) begin
    fsm_stateNext = fsm_stateReg;
    case(fsm_stateReg)
      fsm_sBootBanner : begin
        if(canPrint) begin
          case(fsm_msgIndex)
            7'h0 : begin
            end
            7'h01 : begin
            end
            7'h02 : begin
            end
            7'h03 : begin
            end
            7'h04 : begin
            end
            7'h05 : begin
            end
            7'h06 : begin
            end
            7'h07 : begin
            end
            7'h08 : begin
            end
            7'h09 : begin
            end
            7'h0a : begin
            end
            7'h0b : begin
            end
            7'h0c : begin
            end
            7'h0d : begin
            end
            7'h0e : begin
            end
            7'h0f : begin
            end
            7'h10 : begin
            end
            7'h11 : begin
            end
            7'h12 : begin
            end
            7'h13 : begin
            end
            default : begin
              fsm_stateNext = fsm_sWaitCalib;
            end
          endcase
        end
      end
      fsm_sWaitCalib : begin
        if(when_Ddr3MemtestEngine_l201) begin
          fsm_stateNext = fsm_sPrintBanner;
        end else begin
          if(when_Ddr3MemtestEngine_l206) begin
            fsm_stateNext = fsm_sPrintCalib;
          end
        end
      end
      fsm_sPrintCalib : begin
        if(canPrint) begin
          case(fsm_msgIndex)
            7'h0 : begin
            end
            7'h01 : begin
            end
            7'h02 : begin
            end
            7'h03 : begin
            end
            7'h04 : begin
            end
            7'h05 : begin
            end
            7'h06 : begin
            end
            7'h07 : begin
            end
            7'h08 : begin
            end
            7'h09 : begin
            end
            7'h0a : begin
            end
            7'h0b : begin
            end
            7'h0c : begin
            end
            7'h0d : begin
            end
            7'h0e : begin
            end
            default : begin
              fsm_stateNext = fsm_sWaitCalib;
            end
          endcase
        end
      end
      fsm_sPrintBanner : begin
        if(canPrint) begin
          case(fsm_msgIndex)
            7'h0 : begin
            end
            7'h01 : begin
            end
            7'h02 : begin
            end
            7'h03 : begin
            end
            7'h04 : begin
            end
            7'h05 : begin
            end
            7'h06 : begin
            end
            7'h07 : begin
            end
            7'h08 : begin
            end
            7'h09 : begin
            end
            7'h0a : begin
            end
            7'h0b : begin
            end
            7'h0c : begin
            end
            7'h0d : begin
            end
            7'h0e : begin
            end
            7'h0f : begin
            end
            7'h10 : begin
            end
            7'h11 : begin
            end
            7'h12 : begin
            end
            7'h13 : begin
            end
            7'h14 : begin
            end
            7'h15 : begin
            end
            7'h16 : begin
            end
            7'h17 : begin
            end
            7'h18 : begin
            end
            7'h19 : begin
            end
            7'h1a : begin
            end
            7'h1b : begin
            end
            7'h1c : begin
            end
            7'h1d : begin
            end
            7'h1e : begin
            end
            7'h1f : begin
            end
            7'h20 : begin
            end
            7'h21 : begin
            end
            7'h22 : begin
            end
            7'h23 : begin
            end
            7'h24 : begin
            end
            7'h25 : begin
            end
            7'h26 : begin
            end
            7'h27 : begin
            end
            7'h28 : begin
            end
            7'h29 : begin
            end
            7'h2a : begin
            end
            7'h2b : begin
            end
            7'h2c : begin
            end
            default : begin
              fsm_stateNext = fsm_sPrintSweep;
            end
          endcase
        end
      end
      fsm_sPrintSweep : begin
        if(canPrint) begin
          if(!when_Ddr3MemtestEngine_l303) begin
            if(!when_Ddr3MemtestEngine_l315) begin
              if(!when_Ddr3MemtestEngine_l319) begin
                if(!when_Ddr3MemtestEngine_l321) begin
                  fsm_stateNext = fsm_sSingleWriteCmd;
                end
              end
            end
          end
        end
      end
      fsm_sSingleWriteCmd : begin
        if(io_bus_cmd_ready) begin
          fsm_stateNext = fsm_sSingleWriteDat;
        end
      end
      fsm_sSingleWriteDat : begin
        if(io_bus_wdata_ready) begin
          fsm_stateNext = fsm_sSingleReadCmd;
        end
      end
      fsm_sSingleReadCmd : begin
        if(io_bus_cmd_ready) begin
          fsm_stateNext = fsm_sSingleReadDat;
        end
      end
      fsm_sSingleReadDat : begin
        if(io_bus_rdata_valid) begin
          if(when_Ddr3MemtestEngine_l362) begin
            fsm_stateNext = fsm_sReportFail;
          end else begin
            fsm_stateNext = fsm_sBulkWriteCmd;
          end
        end
      end
      fsm_sBulkWriteCmd : begin
        if(io_bus_cmd_ready) begin
          fsm_stateNext = fsm_sBulkWriteDat;
        end
      end
      fsm_sBulkWriteDat : begin
        if(io_bus_wdata_ready) begin
          if(when_Ddr3MemtestEngine_l399) begin
            fsm_stateNext = fsm_sBulkReadCmd;
          end
        end
      end
      fsm_sBulkReadCmd : begin
        if(io_bus_cmd_ready) begin
          fsm_stateNext = fsm_sBulkReadDat;
        end
      end
      fsm_sBulkReadDat : begin
        if(io_bus_rdata_valid) begin
          if(when_Ddr3MemtestEngine_l424) begin
            fsm_stateNext = fsm_sReportFail;
          end else begin
            if(when_Ddr3MemtestEngine_l435) begin
              fsm_stateNext = fsm_sReportPass;
            end
          end
        end
      end
      fsm_sReportPass : begin
        if(canPrint) begin
          if(!when_Ddr3MemtestEngine_l471) begin
            fsm_stateNext = fsm_sLoopDelay;
          end
        end
      end
      fsm_sReportFail : begin
      end
      fsm_sLoopDelay : begin
        if(when_Ddr3MemtestEngine_l527) begin
          fsm_stateNext = fsm_sBulkWriteCmd;
        end
      end
      default : begin
      end
    endcase
    if(fsm_wantStart) begin
      fsm_stateNext = fsm_sBootBanner;
    end
    if(fsm_wantKill) begin
      fsm_stateNext = fsm_BOOT;
    end
  end

  assign when_Ddr3MemtestEngine_l201 = (((io_pll_lock && io_init_done) && io_write_level_done) && io_read_calib_done);
  assign when_Ddr3MemtestEngine_l206 = (fsm_delayCounter == 28'h2435b6e);
  assign when_Ddr3MemtestEngine_l303 = (fsm_msgIndex < 7'h09);
  assign when_Ddr3MemtestEngine_l315 = (fsm_msgIndex < 7'h31);
  assign when_Ddr3MemtestEngine_l319 = (fsm_msgIndex == 7'h31);
  assign when_Ddr3MemtestEngine_l321 = (fsm_msgIndex == 7'h32);
  assign when_Ddr3MemtestEngine_l362 = (io_bus_rdata_payload != singlePat);
  assign when_Ddr3MemtestEngine_l399 = (wordIdx == 11'h3ff);
  assign _zz_errExpected = _zz__zz_errExpected[127 : 0];
  assign when_Ddr3MemtestEngine_l424 = (io_bus_rdata_payload != _zz_errExpected);
  assign when_Ddr3MemtestEngine_l435 = (wordIdx == 11'h3ff);
  assign _zz_nextPrintChar = fsm_msgIndex[5:0];
  assign when_Ddr3MemtestEngine_l471 = (fsm_msgIndex < 7'h23);
  assign _zz_nextPrintChar_1 = fsm_msgIndex;
  assign when_Ddr3MemtestEngine_l515 = (fsm_msgIndex < 7'h4c);
  assign when_Ddr3MemtestEngine_l527 = (fsm_delayCounter == 28'h00b964f);
  always @(posedge io_clkoutd or posedge _zz_1) begin
    if(_zz_1) begin
      stageValid <= 1'b0;
      stageChar <= 8'h0;
      stageUseNib <= 1'b0;
      stageNib <= 4'b0000;
      printValid <= 1'b0;
      printChar <= 8'h0;
      passCount <= 16'h0;
      errorReg <= 1'b0;
      passReg <= 1'b0;
      errAddr <= 32'h0;
      errExpected <= 64'h0;
      errActual <= 64'h0;
      errActual1 <= 64'h0;
      hbCounter <= 25'h0;
      hbReg <= 1'b0;
      wordIdx <= 11'h0;
      wrCycleCnt <= 32'h0;
      rdCycleCnt <= 32'h0;
      fsm_msgIndex <= 7'h0;
      fsm_delayCounter <= 28'h0;
      fsm_stateReg <= fsm_BOOT;
    end else begin
      stageValid <= nextPrintValid;
      stageChar <= nextPrintChar;
      stageUseNib <= nextUseNib;
      stageNib <= nextPrintNib;
      if(txStream_fire) begin
        printValid <= 1'b0;
      end
      if(stageValid) begin
        printChar <= (stageUseNib ? _zz_printChar : stageChar);
        printValid <= 1'b1;
      end
      hbCounter <= (hbCounter + 25'h0000001);
      if(when_Ddr3MemtestEngine_l98) begin
        hbReg <= (! hbReg);
      end
      fsm_stateReg <= fsm_stateNext;
      case(fsm_stateReg)
        fsm_sBootBanner : begin
          if(canPrint) begin
            case(fsm_msgIndex)
              7'h0 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h01 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h02 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h03 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h04 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h05 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h06 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h07 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h08 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h09 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0a : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0b : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0c : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0d : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0e : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0f : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h10 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h11 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h12 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h13 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              default : begin
                fsm_msgIndex <= 7'h0;
                fsm_delayCounter <= 28'h0;
              end
            endcase
          end
        end
        fsm_sWaitCalib : begin
          if(when_Ddr3MemtestEngine_l201) begin
            fsm_msgIndex <= 7'h0;
          end else begin
            fsm_delayCounter <= (fsm_delayCounter + 28'h0000001);
            if(when_Ddr3MemtestEngine_l206) begin
              fsm_delayCounter <= 28'h0;
              fsm_msgIndex <= 7'h0;
            end
          end
        end
        fsm_sPrintCalib : begin
          if(canPrint) begin
            case(fsm_msgIndex)
              7'h0 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h01 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h02 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h03 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h04 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h05 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h06 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h07 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h08 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h09 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0a : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0b : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0c : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0d : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0e : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              default : begin
                fsm_msgIndex <= 7'h0;
              end
            endcase
          end
        end
        fsm_sPrintBanner : begin
          if(canPrint) begin
            case(fsm_msgIndex)
              7'h0 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h01 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h02 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h03 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h04 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h05 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h06 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h07 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h08 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h09 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0a : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0b : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0c : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0d : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0e : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h0f : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h10 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h11 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h12 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h13 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h14 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h15 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h16 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h17 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h18 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h19 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h1a : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h1b : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h1c : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h1d : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h1e : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h1f : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h20 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h21 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h22 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h23 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h24 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h25 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h26 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h27 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h28 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h29 : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h2a : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h2b : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              7'h2c : begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end
              default : begin
                fsm_msgIndex <= 7'h0;
              end
            endcase
          end
        end
        fsm_sPrintSweep : begin
          if(canPrint) begin
            if(when_Ddr3MemtestEngine_l303) begin
              case(fsm_msgIndex)
                7'h0 : begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end
                7'h01 : begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end
                7'h02 : begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end
                7'h03 : begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end
                7'h04 : begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end
                7'h05 : begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end
                7'h06 : begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end
                7'h07 : begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end
                7'h08 : begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end
                default : begin
                end
              endcase
            end else begin
              if(when_Ddr3MemtestEngine_l315) begin
                fsm_msgIndex <= (fsm_msgIndex + 7'h01);
              end else begin
                if(when_Ddr3MemtestEngine_l319) begin
                  fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                end else begin
                  if(when_Ddr3MemtestEngine_l321) begin
                    fsm_msgIndex <= (fsm_msgIndex + 7'h01);
                  end else begin
                    fsm_msgIndex <= 7'h0;
                  end
                end
              end
            end
          end
        end
        fsm_sSingleWriteCmd : begin
        end
        fsm_sSingleWriteDat : begin
        end
        fsm_sSingleReadCmd : begin
        end
        fsm_sSingleReadDat : begin
          if(io_bus_rdata_valid) begin
            if(when_Ddr3MemtestEngine_l362) begin
              errorReg <= 1'b1;
              errAddr <= 32'h0;
              errExpected <= singlePat[63:0];
              errActual <= io_bus_rdata_payload[63:0];
              errActual1 <= io_bus_rdata_payload[127 : 64];
              fsm_msgIndex <= 7'h0;
            end else begin
              wordIdx <= 11'h0;
              wrCycleCnt <= 32'h0;
              rdCycleCnt <= 32'h0;
            end
          end
        end
        fsm_sBulkWriteCmd : begin
          wrCycleCnt <= (wrCycleCnt + 32'h00000001);
          if(io_bus_cmd_ready) begin
            wordIdx <= 11'h0;
          end
        end
        fsm_sBulkWriteDat : begin
          wrCycleCnt <= (wrCycleCnt + 32'h00000001);
          if(io_bus_wdata_ready) begin
            if(!when_Ddr3MemtestEngine_l399) begin
              wordIdx <= (wordIdx + 11'h001);
            end
          end
        end
        fsm_sBulkReadCmd : begin
          rdCycleCnt <= (rdCycleCnt + 32'h00000001);
          if(io_bus_cmd_ready) begin
            wordIdx <= 11'h0;
          end
        end
        fsm_sBulkReadDat : begin
          rdCycleCnt <= (rdCycleCnt + 32'h00000001);
          if(io_bus_rdata_valid) begin
            if(when_Ddr3MemtestEngine_l424) begin
              errorReg <= 1'b1;
              errAddr <= {21'd0, wordIdx};
              errExpected <= _zz_errExpected[63:0];
              errActual <= io_bus_rdata_payload[63:0];
              errActual1 <= io_bus_rdata_payload[127 : 64];
              fsm_msgIndex <= 7'h0;
            end else begin
              if(when_Ddr3MemtestEngine_l435) begin
                fsm_msgIndex <= 7'h0;
              end else begin
                wordIdx <= (wordIdx + 11'h001);
              end
            end
          end
        end
        fsm_sReportPass : begin
          passReg <= 1'b1;
          if(canPrint) begin
            if(when_Ddr3MemtestEngine_l471) begin
              fsm_msgIndex <= (fsm_msgIndex + 7'h01);
            end else begin
              passCount <= (passCount + 16'h0001);
              fsm_delayCounter <= 28'h0;
            end
          end
        end
        fsm_sReportFail : begin
          if(canPrint) begin
            if(when_Ddr3MemtestEngine_l515) begin
              fsm_msgIndex <= (fsm_msgIndex + 7'h01);
            end
          end
        end
        fsm_sLoopDelay : begin
          fsm_delayCounter <= (fsm_delayCounter + 28'h0000001);
          if(when_Ddr3MemtestEngine_l527) begin
            wrCycleCnt <= 32'h0;
            rdCycleCnt <= 32'h0;
          end
        end
        default : begin
        end
      endcase
    end
  end


endmodule

module TangPrimer20kDdr3 (
  input  wire          io_sys_clk,
  input  wire          io_sys_resetn,
  output wire          io_clk_out,
  output wire          io_rstn_out,
  output wire          io_pll_lock,
  output wire          io_init_done,
  output wire          io_busy,
  output wire          io_status_init_done,
  output wire          io_status_write_level_done,
  output wire          io_status_read_calib_done,
  output wire [7:0]    io_status_wstep,
  output wire [1:0]    io_status_rclkpos,
  output wire [2:0]    io_status_rclksel,
  output wire [2:0]    io_status_best_rot,
  output wire [3:0]    io_status_best_score,
  output wire [3:0]    io_status_dbg_state,
  output wire [31:0]   io_status_dbg_cal,
  output wire [159:0]  io_status_dbg_wsweep,
  input  wire          io_bus_cmd_valid,
  output wire          io_bus_cmd_ready,
  input  wire          io_bus_cmd_payload_write,
  input  wire [26:0]   io_bus_cmd_payload_addr,
  input  wire [15:0]   io_bus_cmd_payload_count,
  input  wire          io_bus_wdata_valid,
  output wire          io_bus_wdata_ready,
  input  wire [127:0]  io_bus_wdata_payload,
  output wire          io_bus_rdata_valid,
  input  wire          io_bus_rdata_ready,
  output wire [127:0]  io_bus_rdata_payload,
  inout  wire [15:0]   io_pad_DDR3_DQ,
  inout  wire [1:0]    io_pad_DDR3_DQS,
  output wire [1:0]    io_pad_DDR3_DM,
  output wire [13:0]   io_pad_DDR3_A,
  output wire [2:0]    io_pad_DDR3_BA,
  output wire          io_pad_DDR3_nRAS,
  output wire          io_pad_DDR3_nCAS,
  output wire          io_pad_DDR3_nWE,
  output wire          io_pad_DDR3_nCS,
  output wire          io_pad_DDR3_CK,
  output wire          io_pad_DDR3_CKE,
  output wire          io_pad_DDR3_nRESET,
  output wire          io_pad_DDR3_ODT,
  output wire          io_clkoutd,
  output wire          _zz_2
);

  wire                pll_io_clkout;
  wire                pll_io_clkoutp;
  wire                pll_io_clkoutd;
  wire                pll_io_lock;
  wire                ddr3_io_bus_cmd_ready;
  wire                ddr3_io_bus_wdata_ready;
  wire                ddr3_io_bus_rdata_valid;
  wire       [127:0]  ddr3_io_bus_rdata_payload;
  wire                ddr3_io_busy;
  wire                ddr3_io_init_done;
  wire                ddr3_io_write_level_done;
  wire                ddr3_io_read_calib_done;
  wire       [7:0]    ddr3_io_wstep;
  wire       [1:0]    ddr3_io_rclkpos;
  wire       [2:0]    ddr3_io_rclksel;
  wire       [2:0]    ddr3_io_best_rot;
  wire       [3:0]    ddr3_io_best_score;
  wire       [3:0]    ddr3_io_dbg_state;
  wire       [31:0]   ddr3_io_dbg_cal;
  wire       [159:0]  ddr3_io_dbg_wsweep;
  wire       [1:0]    ddr3_io_pad_DDR3_DM;
  wire       [13:0]   ddr3_io_pad_DDR3_A;
  wire       [2:0]    ddr3_io_pad_DDR3_BA;
  wire                ddr3_io_pad_DDR3_nRAS;
  wire                ddr3_io_pad_DDR3_nCAS;
  wire                ddr3_io_pad_DDR3_nWE;
  wire                ddr3_io_pad_DDR3_nCS;
  wire                ddr3_io_pad_DDR3_CK;
  wire                ddr3_io_pad_DDR3_CKE;
  wire                ddr3_io_pad_DDR3_nRESET;
  wire                ddr3_io_pad_DDR3_ODT;
  reg        [15:0]   _zz_when_TangPrimer20kDdr3_l51;
  wire                when_TangPrimer20kDdr3_l51;
  wire                when_TangPrimer20kDdr3_l53;
  wire                porDone;
  wire                globalResetn;
  wire                _zz_1;

  Gowin_rPLL pll (
    .io_clkin   (io_sys_clk    ), //i
    .io_clkout  (pll_io_clkout ), //o
    .io_clkoutp (pll_io_clkoutp), //o
    .io_clkoutd (pll_io_clkoutd), //o
    .io_lock    (pll_io_lock   )  //o
  );
  Ddr3Lite ddr3 (
    .io_pclk                  (pll_io_clkoutd                  ), //i
    .io_fclk                  (pll_io_clkout                   ), //i
    .io_ck                    (pll_io_clkoutp                  ), //i
    .io_resetn                (globalResetn                    ), //i
    .io_bus_cmd_valid         (io_bus_cmd_valid                ), //i
    .io_bus_cmd_ready         (ddr3_io_bus_cmd_ready           ), //o
    .io_bus_cmd_payload_write (io_bus_cmd_payload_write        ), //i
    .io_bus_cmd_payload_addr  (io_bus_cmd_payload_addr[26:0]   ), //i
    .io_bus_cmd_payload_count (io_bus_cmd_payload_count[15:0]  ), //i
    .io_bus_wdata_valid       (io_bus_wdata_valid              ), //i
    .io_bus_wdata_ready       (ddr3_io_bus_wdata_ready         ), //o
    .io_bus_wdata_payload     (io_bus_wdata_payload[127:0]     ), //i
    .io_bus_rdata_valid       (ddr3_io_bus_rdata_valid         ), //o
    .io_bus_rdata_ready       (io_bus_rdata_ready              ), //i
    .io_bus_rdata_payload     (ddr3_io_bus_rdata_payload[127:0]), //o
    .io_busy                  (ddr3_io_busy                    ), //o
    .io_init_done             (ddr3_io_init_done               ), //o
    .io_write_level_done      (ddr3_io_write_level_done        ), //o
    .io_read_calib_done       (ddr3_io_read_calib_done         ), //o
    .io_wstep                 (ddr3_io_wstep[7:0]              ), //o
    .io_rclkpos               (ddr3_io_rclkpos[1:0]            ), //o
    .io_rclksel               (ddr3_io_rclksel[2:0]            ), //o
    .io_best_rot              (ddr3_io_best_rot[2:0]           ), //o
    .io_best_score            (ddr3_io_best_score[3:0]         ), //o
    .io_dbg_state             (ddr3_io_dbg_state[3:0]          ), //o
    .io_dbg_cal               (ddr3_io_dbg_cal[31:0]           ), //o
    .io_dbg_wsweep            (ddr3_io_dbg_wsweep[159:0]       ), //o
    .io_pad_DDR3_DQ           (io_pad_DDR3_DQ                  ), //~
    .io_pad_DDR3_DQS          (io_pad_DDR3_DQS                 ), //~
    .io_pad_DDR3_DM           (ddr3_io_pad_DDR3_DM[1:0]        ), //o
    .io_pad_DDR3_A            (ddr3_io_pad_DDR3_A[13:0]        ), //o
    .io_pad_DDR3_BA           (ddr3_io_pad_DDR3_BA[2:0]        ), //o
    .io_pad_DDR3_nRAS         (ddr3_io_pad_DDR3_nRAS           ), //o
    .io_pad_DDR3_nCAS         (ddr3_io_pad_DDR3_nCAS           ), //o
    .io_pad_DDR3_nWE          (ddr3_io_pad_DDR3_nWE            ), //o
    .io_pad_DDR3_nCS          (ddr3_io_pad_DDR3_nCS            ), //o
    .io_pad_DDR3_CK           (ddr3_io_pad_DDR3_CK             ), //o
    .io_pad_DDR3_CKE          (ddr3_io_pad_DDR3_CKE            ), //o
    .io_pad_DDR3_nRESET       (ddr3_io_pad_DDR3_nRESET         ), //o
    .io_pad_DDR3_ODT          (ddr3_io_pad_DDR3_ODT            )  //o
  );
  initial begin
    _zz_when_TangPrimer20kDdr3_l51 = 16'h0;
  end

  assign when_TangPrimer20kDdr3_l51 = (pll_io_lock && (_zz_when_TangPrimer20kDdr3_l51 != 16'hffff));
  assign when_TangPrimer20kDdr3_l53 = (! pll_io_lock);
  assign porDone = (_zz_when_TangPrimer20kDdr3_l51 == 16'hffff);
  assign globalResetn = (io_sys_resetn && porDone);
  assign io_clk_out = pll_io_clkoutd;
  assign io_rstn_out = globalResetn;
  assign io_pll_lock = pll_io_lock;
  assign _zz_1 = (! globalResetn);
  assign io_bus_cmd_ready = ddr3_io_bus_cmd_ready;
  assign io_bus_wdata_ready = ddr3_io_bus_wdata_ready;
  assign io_bus_rdata_valid = ddr3_io_bus_rdata_valid;
  assign io_bus_rdata_payload = ddr3_io_bus_rdata_payload;
  assign io_busy = ddr3_io_busy;
  assign io_pad_DDR3_DM = ddr3_io_pad_DDR3_DM;
  assign io_pad_DDR3_A = ddr3_io_pad_DDR3_A;
  assign io_pad_DDR3_BA = ddr3_io_pad_DDR3_BA;
  assign io_pad_DDR3_nRAS = ddr3_io_pad_DDR3_nRAS;
  assign io_pad_DDR3_nCAS = ddr3_io_pad_DDR3_nCAS;
  assign io_pad_DDR3_nWE = ddr3_io_pad_DDR3_nWE;
  assign io_pad_DDR3_nCS = ddr3_io_pad_DDR3_nCS;
  assign io_pad_DDR3_CK = ddr3_io_pad_DDR3_CK;
  assign io_pad_DDR3_CKE = ddr3_io_pad_DDR3_CKE;
  assign io_pad_DDR3_nRESET = ddr3_io_pad_DDR3_nRESET;
  assign io_pad_DDR3_ODT = ddr3_io_pad_DDR3_ODT;
  assign io_init_done = ddr3_io_init_done;
  assign io_status_init_done = ddr3_io_init_done;
  assign io_status_write_level_done = ddr3_io_write_level_done;
  assign io_status_read_calib_done = ddr3_io_read_calib_done;
  assign io_status_wstep = ddr3_io_wstep;
  assign io_status_rclkpos = ddr3_io_rclkpos;
  assign io_status_rclksel = ddr3_io_rclksel;
  assign io_status_best_rot = ddr3_io_best_rot;
  assign io_status_best_score = ddr3_io_best_score;
  assign io_status_dbg_state = ddr3_io_dbg_state;
  assign io_status_dbg_cal = ddr3_io_dbg_cal;
  assign io_status_dbg_wsweep = ddr3_io_dbg_wsweep;
  assign io_clkoutd = pll_io_clkoutd;
  assign _zz_2 = _zz_1;
  always @(posedge pll_io_clkoutd) begin
    if(when_TangPrimer20kDdr3_l51) begin
      _zz_when_TangPrimer20kDdr3_l51 <= (_zz_when_TangPrimer20kDdr3_l51 + 16'h0001);
    end else begin
      if(when_TangPrimer20kDdr3_l53) begin
        _zz_when_TangPrimer20kDdr3_l51 <= 16'h0;
      end
    end
  end


endmodule

module UartTx (
  input  wire          io_write_valid,
  output wire          io_write_ready,
  input  wire [7:0]    io_write_payload,
  output wire          io_txd,
  output wire          io_busy,
  input  wire          io_clkoutd,
  input  wire          _zz_1
);

  reg        [9:0]    bitCounter;
  wire                bitTick;
  reg        [3:0]    state;
  reg        [7:0]    shiftReg;
  reg                 txdReg;
  wire                when_UartTx_l40;

  assign bitTick = (bitCounter == 10'h292);
  assign io_busy = (state != 4'b0000);
  assign io_write_ready = (state == 4'b0000);
  assign io_txd = txdReg;
  assign when_UartTx_l40 = (state == 4'b0000);
  always @(posedge io_clkoutd or posedge _zz_1) begin
    if(_zz_1) begin
      bitCounter <= 10'h0;
      state <= 4'b0000;
      shiftReg <= 8'h0;
      txdReg <= 1'b1;
    end else begin
      if(bitTick) begin
        bitCounter <= 10'h0;
      end else begin
        bitCounter <= (bitCounter + 10'h001);
      end
      if(when_UartTx_l40) begin
        txdReg <= 1'b1;
        if(io_write_valid) begin
          shiftReg <= io_write_payload;
          state <= 4'b0001;
          bitCounter <= 10'h0;
        end
      end else begin
        if(bitTick) begin
          case(state)
            4'b0001 : begin
              txdReg <= 1'b0;
              state <= 4'b0010;
            end
            4'b0010 : begin
              txdReg <= shiftReg[0];
              state <= 4'b0011;
            end
            4'b0011 : begin
              txdReg <= shiftReg[1];
              state <= 4'b0100;
            end
            4'b0100 : begin
              txdReg <= shiftReg[2];
              state <= 4'b0101;
            end
            4'b0101 : begin
              txdReg <= shiftReg[3];
              state <= 4'b0110;
            end
            4'b0110 : begin
              txdReg <= shiftReg[4];
              state <= 4'b0111;
            end
            4'b0111 : begin
              txdReg <= shiftReg[5];
              state <= 4'b1000;
            end
            4'b1000 : begin
              txdReg <= shiftReg[6];
              state <= 4'b1001;
            end
            4'b1001 : begin
              txdReg <= shiftReg[7];
              state <= 4'b1010;
            end
            4'b1010 : begin
              txdReg <= 1'b1;
              state <= 4'b0000;
            end
            default : begin
            end
          endcase
        end
      end
    end
  end


endmodule

module Ddr3Lite (
  input  wire          io_pclk,
  input  wire          io_fclk,
  input  wire          io_ck,
  input  wire          io_resetn,
  input  wire          io_bus_cmd_valid,
  output wire          io_bus_cmd_ready,
  input  wire          io_bus_cmd_payload_write,
  input  wire [26:0]   io_bus_cmd_payload_addr,
  input  wire [15:0]   io_bus_cmd_payload_count,
  input  wire          io_bus_wdata_valid,
  output wire          io_bus_wdata_ready,
  input  wire [127:0]  io_bus_wdata_payload,
  output wire          io_bus_rdata_valid,
  input  wire          io_bus_rdata_ready,
  output wire [127:0]  io_bus_rdata_payload,
  output wire          io_busy,
  output wire          io_init_done,
  output wire          io_write_level_done,
  output wire          io_read_calib_done,
  output wire [7:0]    io_wstep,
  output wire [1:0]    io_rclkpos,
  output wire [2:0]    io_rclksel,
  output wire [2:0]    io_best_rot,
  output wire [3:0]    io_best_score,
  output wire [3:0]    io_dbg_state,
  output wire [31:0]   io_dbg_cal,
  output wire [159:0]  io_dbg_wsweep,
  inout  wire [15:0]   io_pad_DDR3_DQ,
  inout  wire [1:0]    io_pad_DDR3_DQS,
  output wire [1:0]    io_pad_DDR3_DM,
  output wire [13:0]   io_pad_DDR3_A,
  output wire [2:0]    io_pad_DDR3_BA,
  output wire          io_pad_DDR3_nRAS,
  output wire          io_pad_DDR3_nCAS,
  output wire          io_pad_DDR3_nWE,
  output wire          io_pad_DDR3_nCS,
  output wire          io_pad_DDR3_CK,
  output wire          io_pad_DDR3_CKE,
  output wire          io_pad_DDR3_nRESET,
  output wire          io_pad_DDR3_ODT
);

  wire                area_bridge_io_bus_cmd_ready;
  wire                area_bridge_io_bus_wdata_ready;
  wire                area_bridge_io_bus_rdata_valid;
  wire       [127:0]  area_bridge_io_bus_rdata_payload;
  wire                area_bridge_io_busy;
  wire                area_bridge_io_req_valid;
  wire                area_bridge_io_req_payload_write;
  wire       [26:0]   area_bridge_io_req_payload_addr;
  wire       [127:0]  area_bridge_io_req_payload_wdata;
  wire       [15:0]   area_bridge_io_req_payload_wstrb;
  wire                area_ctrl_io_req_ready;
  wire                area_ctrl_io_rsp_valid;
  wire       [127:0]  area_ctrl_io_rsp_payload_rdata;
  wire                area_ctrl_io_init_done;
  wire                area_ctrl_io_write_level_done;
  wire                area_ctrl_io_read_calib_done;
  wire       [7:0]    area_ctrl_io_wstep;
  wire       [1:0]    area_ctrl_io_rclkpos;
  wire       [2:0]    area_ctrl_io_rclksel;
  wire       [2:0]    area_ctrl_io_best_rot;
  wire       [3:0]    area_ctrl_io_best_score;
  wire       [3:0]    area_ctrl_io_dbg_state;
  wire       [31:0]   area_ctrl_io_dbg_cal;
  wire       [159:0]  area_ctrl_io_dbg_wsweep;
  wire       [1:0]    area_ctrl_io_pad_DDR3_DM;
  wire       [13:0]   area_ctrl_io_pad_DDR3_A;
  wire       [2:0]    area_ctrl_io_pad_DDR3_BA;
  wire                area_ctrl_io_pad_DDR3_nRAS;
  wire                area_ctrl_io_pad_DDR3_nCAS;
  wire                area_ctrl_io_pad_DDR3_nWE;
  wire                area_ctrl_io_pad_DDR3_nCS;
  wire                area_ctrl_io_pad_DDR3_CK;
  wire                area_ctrl_io_pad_DDR3_CKE;
  wire                area_ctrl_io_pad_DDR3_nRESET;
  wire                area_ctrl_io_pad_DDR3_ODT;
  wire                _zz_1;

  Ddr3BurstBridge area_bridge (
    .io_bus_cmd_valid         (io_bus_cmd_valid                       ), //i
    .io_bus_cmd_ready         (area_bridge_io_bus_cmd_ready           ), //o
    .io_bus_cmd_payload_write (io_bus_cmd_payload_write               ), //i
    .io_bus_cmd_payload_addr  (io_bus_cmd_payload_addr[26:0]          ), //i
    .io_bus_cmd_payload_count (io_bus_cmd_payload_count[15:0]         ), //i
    .io_bus_wdata_valid       (io_bus_wdata_valid                     ), //i
    .io_bus_wdata_ready       (area_bridge_io_bus_wdata_ready         ), //o
    .io_bus_wdata_payload     (io_bus_wdata_payload[127:0]            ), //i
    .io_bus_rdata_valid       (area_bridge_io_bus_rdata_valid         ), //o
    .io_bus_rdata_ready       (io_bus_rdata_ready                     ), //i
    .io_bus_rdata_payload     (area_bridge_io_bus_rdata_payload[127:0]), //o
    .io_init_done             (area_ctrl_io_init_done                 ), //i
    .io_busy                  (area_bridge_io_busy                    ), //o
    .io_req_valid             (area_bridge_io_req_valid               ), //o
    .io_req_ready             (area_ctrl_io_req_ready                 ), //i
    .io_req_payload_write     (area_bridge_io_req_payload_write       ), //o
    .io_req_payload_addr      (area_bridge_io_req_payload_addr[26:0]  ), //o
    .io_req_payload_wdata     (area_bridge_io_req_payload_wdata[127:0]), //o
    .io_req_payload_wstrb     (area_bridge_io_req_payload_wstrb[15:0] ), //o
    .io_rsp_valid             (area_ctrl_io_rsp_valid                 ), //i
    .io_rsp_payload_rdata     (area_ctrl_io_rsp_payload_rdata[127:0]  ), //i
    .io_pclk                  (io_pclk                                ), //i
    ._zz_1                    (_zz_1                                  )  //i
  );
  Ddr3Controller area_ctrl (
    .io_pclk              (io_pclk                                ), //i
    .io_fclk              (io_fclk                                ), //i
    .io_ck                (io_ck                                  ), //i
    .io_resetn            (io_resetn                              ), //i
    .io_req_valid         (area_bridge_io_req_valid               ), //i
    .io_req_ready         (area_ctrl_io_req_ready                 ), //o
    .io_req_payload_write (area_bridge_io_req_payload_write       ), //i
    .io_req_payload_addr  (area_bridge_io_req_payload_addr[26:0]  ), //i
    .io_req_payload_wdata (area_bridge_io_req_payload_wdata[127:0]), //i
    .io_req_payload_wstrb (area_bridge_io_req_payload_wstrb[15:0] ), //i
    .io_rsp_valid         (area_ctrl_io_rsp_valid                 ), //o
    .io_rsp_payload_rdata (area_ctrl_io_rsp_payload_rdata[127:0]  ), //o
    .io_init_done         (area_ctrl_io_init_done                 ), //o
    .io_write_level_done  (area_ctrl_io_write_level_done          ), //o
    .io_read_calib_done   (area_ctrl_io_read_calib_done           ), //o
    .io_wstep             (area_ctrl_io_wstep[7:0]                ), //o
    .io_rclkpos           (area_ctrl_io_rclkpos[1:0]              ), //o
    .io_rclksel           (area_ctrl_io_rclksel[2:0]              ), //o
    .io_best_rot          (area_ctrl_io_best_rot[2:0]             ), //o
    .io_best_score        (area_ctrl_io_best_score[3:0]           ), //o
    .io_dbg_state         (area_ctrl_io_dbg_state[3:0]            ), //o
    .io_dbg_cal           (area_ctrl_io_dbg_cal[31:0]             ), //o
    .io_dbg_wsweep        (area_ctrl_io_dbg_wsweep[159:0]         ), //o
    .io_pad_DDR3_DQ       (io_pad_DDR3_DQ                         ), //~
    .io_pad_DDR3_DQS      (io_pad_DDR3_DQS                        ), //~
    .io_pad_DDR3_DM       (area_ctrl_io_pad_DDR3_DM[1:0]          ), //o
    .io_pad_DDR3_A        (area_ctrl_io_pad_DDR3_A[13:0]          ), //o
    .io_pad_DDR3_BA       (area_ctrl_io_pad_DDR3_BA[2:0]          ), //o
    .io_pad_DDR3_nRAS     (area_ctrl_io_pad_DDR3_nRAS             ), //o
    .io_pad_DDR3_nCAS     (area_ctrl_io_pad_DDR3_nCAS             ), //o
    .io_pad_DDR3_nWE      (area_ctrl_io_pad_DDR3_nWE              ), //o
    .io_pad_DDR3_nCS      (area_ctrl_io_pad_DDR3_nCS              ), //o
    .io_pad_DDR3_CK       (area_ctrl_io_pad_DDR3_CK               ), //o
    .io_pad_DDR3_CKE      (area_ctrl_io_pad_DDR3_CKE              ), //o
    .io_pad_DDR3_nRESET   (area_ctrl_io_pad_DDR3_nRESET           ), //o
    .io_pad_DDR3_ODT      (area_ctrl_io_pad_DDR3_ODT              )  //o
  );
  assign _zz_1 = (! io_resetn);
  assign io_pad_DDR3_DM = area_ctrl_io_pad_DDR3_DM;
  assign io_pad_DDR3_A = area_ctrl_io_pad_DDR3_A;
  assign io_pad_DDR3_BA = area_ctrl_io_pad_DDR3_BA;
  assign io_pad_DDR3_nRAS = area_ctrl_io_pad_DDR3_nRAS;
  assign io_pad_DDR3_nCAS = area_ctrl_io_pad_DDR3_nCAS;
  assign io_pad_DDR3_nWE = area_ctrl_io_pad_DDR3_nWE;
  assign io_pad_DDR3_nCS = area_ctrl_io_pad_DDR3_nCS;
  assign io_pad_DDR3_CK = area_ctrl_io_pad_DDR3_CK;
  assign io_pad_DDR3_CKE = area_ctrl_io_pad_DDR3_CKE;
  assign io_pad_DDR3_nRESET = area_ctrl_io_pad_DDR3_nRESET;
  assign io_pad_DDR3_ODT = area_ctrl_io_pad_DDR3_ODT;
  assign io_bus_cmd_ready = area_bridge_io_bus_cmd_ready;
  assign io_bus_wdata_ready = area_bridge_io_bus_wdata_ready;
  assign io_bus_rdata_valid = area_bridge_io_bus_rdata_valid;
  assign io_bus_rdata_payload = area_bridge_io_bus_rdata_payload;
  assign io_busy = area_bridge_io_busy;
  assign io_init_done = area_ctrl_io_init_done;
  assign io_write_level_done = area_ctrl_io_write_level_done;
  assign io_read_calib_done = area_ctrl_io_read_calib_done;
  assign io_wstep = area_ctrl_io_wstep;
  assign io_rclkpos = area_ctrl_io_rclkpos;
  assign io_rclksel = area_ctrl_io_rclksel;
  assign io_best_rot = area_ctrl_io_best_rot;
  assign io_best_score = area_ctrl_io_best_score;
  assign io_dbg_state = area_ctrl_io_dbg_state;
  assign io_dbg_cal = area_ctrl_io_dbg_cal;
  assign io_dbg_wsweep = area_ctrl_io_dbg_wsweep;

endmodule

module Gowin_rPLL (
  input  wire          io_clkin,
  output wire          io_clkout,
  output wire          io_clkoutp,
  output wire          io_clkoutd,
  output wire          io_lock
);

  wire                rpll_inst_CLKOUT;
  wire                rpll_inst_LOCK;
  wire                rpll_inst_CLKOUTP;
  wire                rpll_inst_CLKOUTD;
  wire                rpll_inst_CLKOUTD3;

  rPLL #(
    .FCLKIN           ("27"      ),
    .DYN_IDIV_SEL     ("false"   ),
    .IDIV_SEL         (3         ),
    .DYN_FBDIV_SEL    ("false"   ),
    .FBDIV_SEL        (44        ),
    .DYN_ODIV_SEL     ("false"   ),
    .ODIV_SEL         (2         ),
    .PSDA_SEL         ("0100"    ),
    .DYN_DA_EN        ("false"   ),
    .DUTYDA_SEL       ("1000"    ),
    .CLKOUT_FT_DIR    (1'b1      ),
    .CLKOUTP_FT_DIR   (1'b1      ),
    .CLKOUT_DLY_STEP  (0         ),
    .CLKOUTP_DLY_STEP (0         ),
    .CLKFB_SEL        ("internal"),
    .CLKOUT_BYPASS    ("false"   ),
    .CLKOUTP_BYPASS   ("false"   ),
    .CLKOUTD_BYPASS   ("false"   ),
    .DYN_SDIV_SEL     (4         ),
    .CLKOUTD_SRC      ("CLKOUT"  ),
    .CLKOUTD3_SRC     ("CLKOUT"  ),
    .DEVICE           ("GW2A-18C")
  ) rpll_inst (
    .CLKIN    (io_clkin          ), //i
    .CLKFB    (1'b0              ), //i
    .RESET    (1'b0              ), //i
    .RESET_P  (1'b0              ), //i
    .FBDSEL   (6'h0              ), //i
    .IDSEL    (6'h0              ), //i
    .ODSEL    (6'h0              ), //i
    .PSDA     (4'b0000           ), //i
    .DUTYDA   (4'b0000           ), //i
    .FDLY     (4'b0000           ), //i
    .CLKOUT   (rpll_inst_CLKOUT  ), //o
    .LOCK     (rpll_inst_LOCK    ), //o
    .CLKOUTP  (rpll_inst_CLKOUTP ), //o
    .CLKOUTD  (rpll_inst_CLKOUTD ), //o
    .CLKOUTD3 (rpll_inst_CLKOUTD3)  //o
  );
  assign io_clkout = rpll_inst_CLKOUT;
  assign io_clkoutp = rpll_inst_CLKOUTP;
  assign io_clkoutd = rpll_inst_CLKOUTD;
  assign io_lock = rpll_inst_LOCK;

endmodule

module Ddr3Controller (
  input  wire          io_pclk,
  input  wire          io_fclk,
  input  wire          io_ck,
  input  wire          io_resetn,
  input  wire          io_req_valid,
  output wire          io_req_ready,
  input  wire          io_req_payload_write,
  input  wire [26:0]   io_req_payload_addr,
  input  wire [127:0]  io_req_payload_wdata,
  input  wire [15:0]   io_req_payload_wstrb,
  output wire          io_rsp_valid,
  output wire [127:0]  io_rsp_payload_rdata,
  output wire          io_init_done,
  output wire          io_write_level_done,
  output wire          io_read_calib_done,
  output wire [7:0]    io_wstep,
  output wire [1:0]    io_rclkpos,
  output wire [2:0]    io_rclksel,
  output wire [2:0]    io_best_rot,
  output wire [3:0]    io_best_score,
  output wire [3:0]    io_dbg_state,
  output wire [31:0]   io_dbg_cal,
  output wire [159:0]  io_dbg_wsweep,
  inout  wire [15:0]   io_pad_DDR3_DQ,
  inout  wire [1:0]    io_pad_DDR3_DQS,
  output wire [1:0]    io_pad_DDR3_DM,
  output wire [13:0]   io_pad_DDR3_A,
  output wire [2:0]    io_pad_DDR3_BA,
  output wire          io_pad_DDR3_nRAS,
  output wire          io_pad_DDR3_nCAS,
  output wire          io_pad_DDR3_nWE,
  output wire          io_pad_DDR3_nCS,
  output wire          io_pad_DDR3_CK,
  output wire          io_pad_DDR3_CKE,
  output wire          io_pad_DDR3_nRESET,
  output wire          io_pad_DDR3_ODT
);

  wire                coreArea_core_io_req_ready;
  wire                coreArea_core_io_rsp_valid;
  wire       [127:0]  coreArea_core_io_rsp_payload_rdata;
  wire                coreArea_core_io_init_done;
  wire                coreArea_core_io_write_level_done;
  wire                coreArea_core_io_read_calib_done;
  wire       [7:0]    coreArea_core_io_wstep;
  wire       [1:0]    coreArea_core_io_rclkpos;
  wire       [2:0]    coreArea_core_io_rclksel;
  wire       [2:0]    coreArea_core_io_best_rot;
  wire       [3:0]    coreArea_core_io_best_score;
  wire       [3:0]    coreArea_core_io_dbg_state;
  wire       [31:0]   coreArea_core_io_dbg_cal;
  wire       [159:0]  coreArea_core_io_dbg_wsweep;
  wire                coreArea_core_io_phy_dqs_hold;
  wire                coreArea_core_io_phy_dqs_hold_hi;
  wire       [7:0]    coreArea_core_io_phy_wstep;
  wire                coreArea_core_io_phy_rloadn;
  wire                coreArea_core_io_phy_rmove;
  wire                coreArea_core_io_phy_rdir;
  wire       [1:0]    coreArea_core_io_phy_rclkpos;
  wire       [2:0]    coreArea_core_io_phy_rclksel;
  wire       [3:0]    coreArea_core_io_phy_dqs_read;
  wire       [3:0]    coreArea_core_io_phy_dqs_read_hi;
  wire       [15:0]   coreArea_core_io_phy_dq_out_0;
  wire       [15:0]   coreArea_core_io_phy_dq_out_1;
  wire       [15:0]   coreArea_core_io_phy_dq_out_2;
  wire       [15:0]   coreArea_core_io_phy_dq_out_3;
  wire       [15:0]   coreArea_core_io_phy_dq_out_4;
  wire       [15:0]   coreArea_core_io_phy_dq_out_5;
  wire       [15:0]   coreArea_core_io_phy_dq_out_6;
  wire       [15:0]   coreArea_core_io_phy_dq_out_7;
  wire       [3:0]    coreArea_core_io_phy_dq_oen;
  wire       [7:0]    coreArea_core_io_phy_dqs_out;
  wire       [3:0]    coreArea_core_io_phy_dqs_oen;
  wire       [1:0]    coreArea_core_io_phy_dm_out_0;
  wire       [1:0]    coreArea_core_io_phy_dm_out_1;
  wire       [1:0]    coreArea_core_io_phy_dm_out_2;
  wire       [1:0]    coreArea_core_io_phy_dm_out_3;
  wire       [1:0]    coreArea_core_io_phy_dm_out_4;
  wire       [1:0]    coreArea_core_io_phy_dm_out_5;
  wire       [1:0]    coreArea_core_io_phy_dm_out_6;
  wire       [1:0]    coreArea_core_io_phy_dm_out_7;
  wire                coreArea_core_io_phy_nRAS_0;
  wire                coreArea_core_io_phy_nRAS_1;
  wire                coreArea_core_io_phy_nRAS_2;
  wire                coreArea_core_io_phy_nRAS_3;
  wire                coreArea_core_io_phy_nCAS_0;
  wire                coreArea_core_io_phy_nCAS_1;
  wire                coreArea_core_io_phy_nCAS_2;
  wire                coreArea_core_io_phy_nCAS_3;
  wire                coreArea_core_io_phy_nWE_0;
  wire                coreArea_core_io_phy_nWE_1;
  wire                coreArea_core_io_phy_nWE_2;
  wire                coreArea_core_io_phy_nWE_3;
  wire       [13:0]   coreArea_core_io_phy_A_0;
  wire       [13:0]   coreArea_core_io_phy_A_1;
  wire       [13:0]   coreArea_core_io_phy_A_2;
  wire       [13:0]   coreArea_core_io_phy_A_3;
  wire       [2:0]    coreArea_core_io_phy_BA_0;
  wire       [2:0]    coreArea_core_io_phy_BA_1;
  wire       [2:0]    coreArea_core_io_phy_BA_2;
  wire       [2:0]    coreArea_core_io_phy_BA_3;
  wire                coreArea_core_io_phy_CKE;
  wire                coreArea_core_io_phy_resetn_delay;
  wire                coreArea_core_io_phy_wser_rst;
  wire                phy_io_dlllock;
  wire                phy_io_rst_lock_n;
  wire       [1:0]    phy_io_rburst;
  wire       [1:0]    phy_io_rvalid;
  wire       [2:0]    phy_io_wpoint_0;
  wire       [2:0]    phy_io_wpoint_1;
  wire       [2:0]    phy_io_rpoint_0;
  wire       [2:0]    phy_io_rpoint_1;
  wire       [15:0]   phy_io_dq_in_0;
  wire       [15:0]   phy_io_dq_in_1;
  wire       [15:0]   phy_io_dq_in_2;
  wire       [15:0]   phy_io_dq_in_3;
  wire       [15:0]   phy_io_dq_in_4;
  wire       [15:0]   phy_io_dq_in_5;
  wire       [15:0]   phy_io_dq_in_6;
  wire       [15:0]   phy_io_dq_in_7;
  wire       [15:0]   phy_io_dq_raw;
  wire       [1:0]    phy_io_pad_DDR3_DM;
  wire       [13:0]   phy_io_pad_DDR3_A;
  wire       [2:0]    phy_io_pad_DDR3_BA;
  wire                phy_io_pad_DDR3_nRAS;
  wire                phy_io_pad_DDR3_nCAS;
  wire                phy_io_pad_DDR3_nWE;
  wire                phy_io_pad_DDR3_nCS;
  wire                phy_io_pad_DDR3_CK;
  wire                phy_io_pad_DDR3_CKE;
  wire                phy_io_pad_DDR3_nRESET;
  wire                phy_io_pad_DDR3_ODT;
  wire                _zz_when_Ddr3ControllerCore_l2036;

  Ddr3ControllerCore coreArea_core (
    .io_req_valid                      (io_req_valid                             ), //i
    .io_req_ready                      (coreArea_core_io_req_ready               ), //o
    .io_req_payload_write              (io_req_payload_write                     ), //i
    .io_req_payload_addr               (io_req_payload_addr[26:0]                ), //i
    .io_req_payload_wdata              (io_req_payload_wdata[127:0]              ), //i
    .io_req_payload_wstrb              (io_req_payload_wstrb[15:0]               ), //i
    .io_rsp_valid                      (coreArea_core_io_rsp_valid               ), //o
    .io_rsp_payload_rdata              (coreArea_core_io_rsp_payload_rdata[127:0]), //o
    .io_init_done                      (coreArea_core_io_init_done               ), //o
    .io_write_level_done               (coreArea_core_io_write_level_done        ), //o
    .io_read_calib_done                (coreArea_core_io_read_calib_done         ), //o
    .io_wstep                          (coreArea_core_io_wstep[7:0]              ), //o
    .io_rclkpos                        (coreArea_core_io_rclkpos[1:0]            ), //o
    .io_rclksel                        (coreArea_core_io_rclksel[2:0]            ), //o
    .io_best_rot                       (coreArea_core_io_best_rot[2:0]           ), //o
    .io_best_score                     (coreArea_core_io_best_score[3:0]         ), //o
    .io_dbg_state                      (coreArea_core_io_dbg_state[3:0]          ), //o
    .io_dbg_cal                        (coreArea_core_io_dbg_cal[31:0]           ), //o
    .io_dbg_wsweep                     (coreArea_core_io_dbg_wsweep[159:0]       ), //o
    .io_phy_dlllock                    (phy_io_dlllock                           ), //i
    .io_phy_rst_lock_n                 (phy_io_rst_lock_n                        ), //i
    .io_phy_rburst                     (phy_io_rburst[1:0]                       ), //i
    .io_phy_rvalid                     (phy_io_rvalid[1:0]                       ), //i
    .io_phy_wpoint_0                   (phy_io_wpoint_0[2:0]                     ), //i
    .io_phy_wpoint_1                   (phy_io_wpoint_1[2:0]                     ), //i
    .io_phy_rpoint_0                   (phy_io_rpoint_0[2:0]                     ), //i
    .io_phy_rpoint_1                   (phy_io_rpoint_1[2:0]                     ), //i
    .io_phy_dq_in_0                    (phy_io_dq_in_0[15:0]                     ), //i
    .io_phy_dq_in_1                    (phy_io_dq_in_1[15:0]                     ), //i
    .io_phy_dq_in_2                    (phy_io_dq_in_2[15:0]                     ), //i
    .io_phy_dq_in_3                    (phy_io_dq_in_3[15:0]                     ), //i
    .io_phy_dq_in_4                    (phy_io_dq_in_4[15:0]                     ), //i
    .io_phy_dq_in_5                    (phy_io_dq_in_5[15:0]                     ), //i
    .io_phy_dq_in_6                    (phy_io_dq_in_6[15:0]                     ), //i
    .io_phy_dq_in_7                    (phy_io_dq_in_7[15:0]                     ), //i
    .io_phy_dq_raw                     (phy_io_dq_raw[15:0]                      ), //i
    .io_phy_dqs_hold                   (coreArea_core_io_phy_dqs_hold            ), //o
    .io_phy_dqs_hold_hi                (coreArea_core_io_phy_dqs_hold_hi         ), //o
    .io_phy_wstep                      (coreArea_core_io_phy_wstep[7:0]          ), //o
    .io_phy_rloadn                     (coreArea_core_io_phy_rloadn              ), //o
    .io_phy_rmove                      (coreArea_core_io_phy_rmove               ), //o
    .io_phy_rdir                       (coreArea_core_io_phy_rdir                ), //o
    .io_phy_rclkpos                    (coreArea_core_io_phy_rclkpos[1:0]        ), //o
    .io_phy_rclksel                    (coreArea_core_io_phy_rclksel[2:0]        ), //o
    .io_phy_dqs_read                   (coreArea_core_io_phy_dqs_read[3:0]       ), //o
    .io_phy_dqs_read_hi                (coreArea_core_io_phy_dqs_read_hi[3:0]    ), //o
    .io_phy_dq_out_0                   (coreArea_core_io_phy_dq_out_0[15:0]      ), //o
    .io_phy_dq_out_1                   (coreArea_core_io_phy_dq_out_1[15:0]      ), //o
    .io_phy_dq_out_2                   (coreArea_core_io_phy_dq_out_2[15:0]      ), //o
    .io_phy_dq_out_3                   (coreArea_core_io_phy_dq_out_3[15:0]      ), //o
    .io_phy_dq_out_4                   (coreArea_core_io_phy_dq_out_4[15:0]      ), //o
    .io_phy_dq_out_5                   (coreArea_core_io_phy_dq_out_5[15:0]      ), //o
    .io_phy_dq_out_6                   (coreArea_core_io_phy_dq_out_6[15:0]      ), //o
    .io_phy_dq_out_7                   (coreArea_core_io_phy_dq_out_7[15:0]      ), //o
    .io_phy_dq_oen                     (coreArea_core_io_phy_dq_oen[3:0]         ), //o
    .io_phy_dqs_out                    (coreArea_core_io_phy_dqs_out[7:0]        ), //o
    .io_phy_dqs_oen                    (coreArea_core_io_phy_dqs_oen[3:0]        ), //o
    .io_phy_dm_out_0                   (coreArea_core_io_phy_dm_out_0[1:0]       ), //o
    .io_phy_dm_out_1                   (coreArea_core_io_phy_dm_out_1[1:0]       ), //o
    .io_phy_dm_out_2                   (coreArea_core_io_phy_dm_out_2[1:0]       ), //o
    .io_phy_dm_out_3                   (coreArea_core_io_phy_dm_out_3[1:0]       ), //o
    .io_phy_dm_out_4                   (coreArea_core_io_phy_dm_out_4[1:0]       ), //o
    .io_phy_dm_out_5                   (coreArea_core_io_phy_dm_out_5[1:0]       ), //o
    .io_phy_dm_out_6                   (coreArea_core_io_phy_dm_out_6[1:0]       ), //o
    .io_phy_dm_out_7                   (coreArea_core_io_phy_dm_out_7[1:0]       ), //o
    .io_phy_nRAS_0                     (coreArea_core_io_phy_nRAS_0              ), //o
    .io_phy_nRAS_1                     (coreArea_core_io_phy_nRAS_1              ), //o
    .io_phy_nRAS_2                     (coreArea_core_io_phy_nRAS_2              ), //o
    .io_phy_nRAS_3                     (coreArea_core_io_phy_nRAS_3              ), //o
    .io_phy_nCAS_0                     (coreArea_core_io_phy_nCAS_0              ), //o
    .io_phy_nCAS_1                     (coreArea_core_io_phy_nCAS_1              ), //o
    .io_phy_nCAS_2                     (coreArea_core_io_phy_nCAS_2              ), //o
    .io_phy_nCAS_3                     (coreArea_core_io_phy_nCAS_3              ), //o
    .io_phy_nWE_0                      (coreArea_core_io_phy_nWE_0               ), //o
    .io_phy_nWE_1                      (coreArea_core_io_phy_nWE_1               ), //o
    .io_phy_nWE_2                      (coreArea_core_io_phy_nWE_2               ), //o
    .io_phy_nWE_3                      (coreArea_core_io_phy_nWE_3               ), //o
    .io_phy_A_0                        (coreArea_core_io_phy_A_0[13:0]           ), //o
    .io_phy_A_1                        (coreArea_core_io_phy_A_1[13:0]           ), //o
    .io_phy_A_2                        (coreArea_core_io_phy_A_2[13:0]           ), //o
    .io_phy_A_3                        (coreArea_core_io_phy_A_3[13:0]           ), //o
    .io_phy_BA_0                       (coreArea_core_io_phy_BA_0[2:0]           ), //o
    .io_phy_BA_1                       (coreArea_core_io_phy_BA_1[2:0]           ), //o
    .io_phy_BA_2                       (coreArea_core_io_phy_BA_2[2:0]           ), //o
    .io_phy_BA_3                       (coreArea_core_io_phy_BA_3[2:0]           ), //o
    .io_phy_CKE                        (coreArea_core_io_phy_CKE                 ), //o
    .io_phy_resetn_delay               (coreArea_core_io_phy_resetn_delay        ), //o
    .io_phy_wser_rst                   (coreArea_core_io_phy_wser_rst            ), //o
    ._zz_when_Ddr3ControllerCore_l2036 (_zz_when_Ddr3ControllerCore_l2036        ), //i
    .io_pclk                           (io_pclk                                  )  //i
  );
  GowinDdr3Phy phy (
    .io_pclk            (io_pclk                              ), //i
    .io_fclk            (io_fclk                              ), //i
    .io_ck              (io_ck                                ), //i
    .io_resetn          (io_resetn                            ), //i
    .io_dqs_hold        (coreArea_core_io_phy_dqs_hold        ), //i
    .io_dqs_hold_hi     (coreArea_core_io_phy_dqs_hold_hi     ), //i
    .io_wstep           (coreArea_core_io_phy_wstep[7:0]      ), //i
    .io_rloadn          (coreArea_core_io_phy_rloadn          ), //i
    .io_rmove           (coreArea_core_io_phy_rmove           ), //i
    .io_rdir            (coreArea_core_io_phy_rdir            ), //i
    .io_rclkpos         (coreArea_core_io_phy_rclkpos[1:0]    ), //i
    .io_rclksel         (coreArea_core_io_phy_rclksel[2:0]    ), //i
    .io_dqs_read        (coreArea_core_io_phy_dqs_read[3:0]   ), //i
    .io_dqs_read_hi     (coreArea_core_io_phy_dqs_read_hi[3:0]), //i
    .io_dq_out_0        (coreArea_core_io_phy_dq_out_0[15:0]  ), //i
    .io_dq_out_1        (coreArea_core_io_phy_dq_out_1[15:0]  ), //i
    .io_dq_out_2        (coreArea_core_io_phy_dq_out_2[15:0]  ), //i
    .io_dq_out_3        (coreArea_core_io_phy_dq_out_3[15:0]  ), //i
    .io_dq_out_4        (coreArea_core_io_phy_dq_out_4[15:0]  ), //i
    .io_dq_out_5        (coreArea_core_io_phy_dq_out_5[15:0]  ), //i
    .io_dq_out_6        (coreArea_core_io_phy_dq_out_6[15:0]  ), //i
    .io_dq_out_7        (coreArea_core_io_phy_dq_out_7[15:0]  ), //i
    .io_dq_oen          (coreArea_core_io_phy_dq_oen[3:0]     ), //i
    .io_dqs_out         (coreArea_core_io_phy_dqs_out[7:0]    ), //i
    .io_dqs_oen         (coreArea_core_io_phy_dqs_oen[3:0]    ), //i
    .io_dm_out_0        (coreArea_core_io_phy_dm_out_0[1:0]   ), //i
    .io_dm_out_1        (coreArea_core_io_phy_dm_out_1[1:0]   ), //i
    .io_dm_out_2        (coreArea_core_io_phy_dm_out_2[1:0]   ), //i
    .io_dm_out_3        (coreArea_core_io_phy_dm_out_3[1:0]   ), //i
    .io_dm_out_4        (coreArea_core_io_phy_dm_out_4[1:0]   ), //i
    .io_dm_out_5        (coreArea_core_io_phy_dm_out_5[1:0]   ), //i
    .io_dm_out_6        (coreArea_core_io_phy_dm_out_6[1:0]   ), //i
    .io_dm_out_7        (coreArea_core_io_phy_dm_out_7[1:0]   ), //i
    .io_nRAS_0          (coreArea_core_io_phy_nRAS_0          ), //i
    .io_nRAS_1          (coreArea_core_io_phy_nRAS_1          ), //i
    .io_nRAS_2          (coreArea_core_io_phy_nRAS_2          ), //i
    .io_nRAS_3          (coreArea_core_io_phy_nRAS_3          ), //i
    .io_nCAS_0          (coreArea_core_io_phy_nCAS_0          ), //i
    .io_nCAS_1          (coreArea_core_io_phy_nCAS_1          ), //i
    .io_nCAS_2          (coreArea_core_io_phy_nCAS_2          ), //i
    .io_nCAS_3          (coreArea_core_io_phy_nCAS_3          ), //i
    .io_nWE_0           (coreArea_core_io_phy_nWE_0           ), //i
    .io_nWE_1           (coreArea_core_io_phy_nWE_1           ), //i
    .io_nWE_2           (coreArea_core_io_phy_nWE_2           ), //i
    .io_nWE_3           (coreArea_core_io_phy_nWE_3           ), //i
    .io_A_0             (coreArea_core_io_phy_A_0[13:0]       ), //i
    .io_A_1             (coreArea_core_io_phy_A_1[13:0]       ), //i
    .io_A_2             (coreArea_core_io_phy_A_2[13:0]       ), //i
    .io_A_3             (coreArea_core_io_phy_A_3[13:0]       ), //i
    .io_BA_0            (coreArea_core_io_phy_BA_0[2:0]       ), //i
    .io_BA_1            (coreArea_core_io_phy_BA_1[2:0]       ), //i
    .io_BA_2            (coreArea_core_io_phy_BA_2[2:0]       ), //i
    .io_BA_3            (coreArea_core_io_phy_BA_3[2:0]       ), //i
    .io_CKE             (coreArea_core_io_phy_CKE             ), //i
    .io_resetn_delay    (coreArea_core_io_phy_resetn_delay    ), //i
    .io_wser_rst        (coreArea_core_io_phy_wser_rst        ), //i
    .io_dlllock         (phy_io_dlllock                       ), //o
    .io_rst_lock_n      (phy_io_rst_lock_n                    ), //o
    .io_rburst          (phy_io_rburst[1:0]                   ), //o
    .io_rvalid          (phy_io_rvalid[1:0]                   ), //o
    .io_wpoint_0        (phy_io_wpoint_0[2:0]                 ), //o
    .io_wpoint_1        (phy_io_wpoint_1[2:0]                 ), //o
    .io_rpoint_0        (phy_io_rpoint_0[2:0]                 ), //o
    .io_rpoint_1        (phy_io_rpoint_1[2:0]                 ), //o
    .io_dq_in_0         (phy_io_dq_in_0[15:0]                 ), //o
    .io_dq_in_1         (phy_io_dq_in_1[15:0]                 ), //o
    .io_dq_in_2         (phy_io_dq_in_2[15:0]                 ), //o
    .io_dq_in_3         (phy_io_dq_in_3[15:0]                 ), //o
    .io_dq_in_4         (phy_io_dq_in_4[15:0]                 ), //o
    .io_dq_in_5         (phy_io_dq_in_5[15:0]                 ), //o
    .io_dq_in_6         (phy_io_dq_in_6[15:0]                 ), //o
    .io_dq_in_7         (phy_io_dq_in_7[15:0]                 ), //o
    .io_dq_raw          (phy_io_dq_raw[15:0]                  ), //o
    .io_pad_DDR3_DQ     (io_pad_DDR3_DQ                       ), //~
    .io_pad_DDR3_DQS    (io_pad_DDR3_DQS                      ), //~
    .io_pad_DDR3_DM     (phy_io_pad_DDR3_DM[1:0]              ), //o
    .io_pad_DDR3_A      (phy_io_pad_DDR3_A[13:0]              ), //o
    .io_pad_DDR3_BA     (phy_io_pad_DDR3_BA[2:0]              ), //o
    .io_pad_DDR3_nRAS   (phy_io_pad_DDR3_nRAS                 ), //o
    .io_pad_DDR3_nCAS   (phy_io_pad_DDR3_nCAS                 ), //o
    .io_pad_DDR3_nWE    (phy_io_pad_DDR3_nWE                  ), //o
    .io_pad_DDR3_nCS    (phy_io_pad_DDR3_nCS                  ), //o
    .io_pad_DDR3_CK     (phy_io_pad_DDR3_CK                   ), //o
    .io_pad_DDR3_CKE    (phy_io_pad_DDR3_CKE                  ), //o
    .io_pad_DDR3_nRESET (phy_io_pad_DDR3_nRESET               ), //o
    .io_pad_DDR3_ODT    (phy_io_pad_DDR3_ODT                  )  //o
  );
  assign _zz_when_Ddr3ControllerCore_l2036 = (! io_resetn);
  assign io_pad_DDR3_DM = phy_io_pad_DDR3_DM;
  assign io_pad_DDR3_A = phy_io_pad_DDR3_A;
  assign io_pad_DDR3_BA = phy_io_pad_DDR3_BA;
  assign io_pad_DDR3_nRAS = phy_io_pad_DDR3_nRAS;
  assign io_pad_DDR3_nCAS = phy_io_pad_DDR3_nCAS;
  assign io_pad_DDR3_nWE = phy_io_pad_DDR3_nWE;
  assign io_pad_DDR3_nCS = phy_io_pad_DDR3_nCS;
  assign io_pad_DDR3_CK = phy_io_pad_DDR3_CK;
  assign io_pad_DDR3_CKE = phy_io_pad_DDR3_CKE;
  assign io_pad_DDR3_nRESET = phy_io_pad_DDR3_nRESET;
  assign io_pad_DDR3_ODT = phy_io_pad_DDR3_ODT;
  assign io_req_ready = coreArea_core_io_req_ready;
  assign io_rsp_valid = coreArea_core_io_rsp_valid;
  assign io_rsp_payload_rdata = coreArea_core_io_rsp_payload_rdata;
  assign io_init_done = coreArea_core_io_init_done;
  assign io_write_level_done = coreArea_core_io_write_level_done;
  assign io_read_calib_done = coreArea_core_io_read_calib_done;
  assign io_wstep = coreArea_core_io_wstep;
  assign io_rclkpos = coreArea_core_io_rclkpos;
  assign io_rclksel = coreArea_core_io_rclksel;
  assign io_best_rot = coreArea_core_io_best_rot;
  assign io_best_score = coreArea_core_io_best_score;
  assign io_dbg_state = coreArea_core_io_dbg_state;
  assign io_dbg_cal = coreArea_core_io_dbg_cal;
  assign io_dbg_wsweep = coreArea_core_io_dbg_wsweep;

endmodule

module Ddr3BurstBridge (
  input  wire          io_bus_cmd_valid,
  output wire          io_bus_cmd_ready,
  input  wire          io_bus_cmd_payload_write,
  input  wire [26:0]   io_bus_cmd_payload_addr,
  input  wire [15:0]   io_bus_cmd_payload_count,
  input  wire          io_bus_wdata_valid,
  output reg           io_bus_wdata_ready,
  input  wire [127:0]  io_bus_wdata_payload,
  output wire          io_bus_rdata_valid,
  input  wire          io_bus_rdata_ready,
  output wire [127:0]  io_bus_rdata_payload,
  input  wire          io_init_done,
  output wire          io_busy,
  output wire          io_req_valid,
  input  wire          io_req_ready,
  output wire          io_req_payload_write,
  output wire [26:0]   io_req_payload_addr,
  output wire [127:0]  io_req_payload_wdata,
  output wire [15:0]   io_req_payload_wstrb,
  input  wire          io_rsp_valid,
  input  wire [127:0]  io_rsp_payload_rdata,
  input  wire          io_pclk,
  input  wire          _zz_1
);
  localparam S_IDLE = 2'd0;
  localparam S_WRITE = 2'd1;
  localparam S_READ = 2'd2;

  reg                 rFifo_io_pop_ready;
  wire                rFifo_io_push_ready;
  wire                rFifo_io_pop_valid;
  wire       [127:0]  rFifo_io_pop_payload;
  wire       [5:0]    rFifo_io_occupancy;
  wire       [5:0]    rFifo_io_availability;
  wire       [5:0]    _zz_rdInFlight;
  wire       [5:0]    _zz_rdInFlight_1;
  wire       [0:0]    _zz_rdInFlight_2;
  wire       [5:0]    _zz_rdInFlight_3;
  wire       [0:0]    _zz_rdInFlight_4;
  reg                 outReq_valid;
  wire                outReq_ready;
  reg                 outReq_payload_write;
  reg        [26:0]   outReq_payload_addr;
  reg        [127:0]  outReq_payload_wdata;
  wire       [15:0]   outReq_payload_wstrb;
  wire                outReq_s2mPipe_valid;
  reg                 outReq_s2mPipe_ready;
  wire                outReq_s2mPipe_payload_write;
  wire       [26:0]   outReq_s2mPipe_payload_addr;
  wire       [127:0]  outReq_s2mPipe_payload_wdata;
  wire       [15:0]   outReq_s2mPipe_payload_wstrb;
  reg                 outReq_rValidN;
  reg                 outReq_rData_write;
  reg        [26:0]   outReq_rData_addr;
  reg        [127:0]  outReq_rData_wdata;
  reg        [15:0]   outReq_rData_wstrb;
  wire                outReq_s2mPipe_m2sPipe_valid;
  wire                outReq_s2mPipe_m2sPipe_ready;
  wire                outReq_s2mPipe_m2sPipe_payload_write;
  wire       [26:0]   outReq_s2mPipe_m2sPipe_payload_addr;
  wire       [127:0]  outReq_s2mPipe_m2sPipe_payload_wdata;
  wire       [15:0]   outReq_s2mPipe_m2sPipe_payload_wstrb;
  reg                 outReq_s2mPipe_rValid;
  reg                 outReq_s2mPipe_rData_write;
  reg        [26:0]   outReq_s2mPipe_rData_addr;
  reg        [127:0]  outReq_s2mPipe_rData_wdata;
  reg        [15:0]   outReq_s2mPipe_rData_wstrb;
  wire                when_Stream_l477;
  wire                rPop_valid;
  wire                rPop_ready;
  wire       [127:0]  rPop_payload;
  reg                 rFifo_io_pop_rValid;
  reg        [127:0]  rFifo_io_pop_rData;
  wire                when_Stream_l477_1;
  reg        [5:0]    rdInFlight;
  wire                outReq_fire;
  wire                rdIssued;
  wire                rdRetired;
  reg        [1:0]    state;
  reg        [26:0]   _zz_outReq_payload_addr;
  reg        [15:0]   _zz_when_Ddr3BurstBridge_l99;
  wire                io_bus_cmd_fire;
  wire                when_Ddr3BurstBridge_l82;
  wire       [1:0]    _zz_state;
  wire                when_Ddr3BurstBridge_l99;
  wire                when_Ddr3BurstBridge_l113;
  `ifndef SYNTHESIS
  reg [39:0] state_string;
  reg [39:0] _zz_state_string;
  `endif


  assign _zz_rdInFlight = (rdInFlight + _zz_rdInFlight_1);
  assign _zz_rdInFlight_2 = rdIssued;
  assign _zz_rdInFlight_1 = {5'd0, _zz_rdInFlight_2};
  assign _zz_rdInFlight_4 = rdRetired;
  assign _zz_rdInFlight_3 = {5'd0, _zz_rdInFlight_4};
  StreamFifo rFifo (
    .io_push_valid   (io_rsp_valid               ), //i
    .io_push_ready   (rFifo_io_push_ready        ), //o
    .io_push_payload (io_rsp_payload_rdata[127:0]), //i
    .io_pop_valid    (rFifo_io_pop_valid         ), //o
    .io_pop_ready    (rFifo_io_pop_ready         ), //i
    .io_pop_payload  (rFifo_io_pop_payload[127:0]), //o
    .io_flush        (1'b0                       ), //i
    .io_occupancy    (rFifo_io_occupancy[5:0]    ), //o
    .io_availability (rFifo_io_availability[5:0] ), //o
    .io_pclk         (io_pclk                    ), //i
    ._zz_4           (_zz_1                      )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(state)
      S_IDLE : state_string = "IDLE ";
      S_WRITE : state_string = "WRITE";
      S_READ : state_string = "READ ";
      default : state_string = "?????";
    endcase
  end
  always @(*) begin
    case(_zz_state)
      S_IDLE : _zz_state_string = "IDLE ";
      S_WRITE : _zz_state_string = "WRITE";
      S_READ : _zz_state_string = "READ ";
      default : _zz_state_string = "?????";
    endcase
  end
  `endif

  assign outReq_ready = outReq_rValidN;
  assign outReq_s2mPipe_valid = (outReq_valid || (! outReq_rValidN));
  assign outReq_s2mPipe_payload_write = (outReq_rValidN ? outReq_payload_write : outReq_rData_write);
  assign outReq_s2mPipe_payload_addr = (outReq_rValidN ? outReq_payload_addr : outReq_rData_addr);
  assign outReq_s2mPipe_payload_wdata = (outReq_rValidN ? outReq_payload_wdata : outReq_rData_wdata);
  assign outReq_s2mPipe_payload_wstrb = (outReq_rValidN ? outReq_payload_wstrb : outReq_rData_wstrb);
  always @(*) begin
    outReq_s2mPipe_ready = outReq_s2mPipe_m2sPipe_ready;
    if(when_Stream_l477) begin
      outReq_s2mPipe_ready = 1'b1;
    end
  end

  assign when_Stream_l477 = (! outReq_s2mPipe_m2sPipe_valid);
  assign outReq_s2mPipe_m2sPipe_valid = outReq_s2mPipe_rValid;
  assign outReq_s2mPipe_m2sPipe_payload_write = outReq_s2mPipe_rData_write;
  assign outReq_s2mPipe_m2sPipe_payload_addr = outReq_s2mPipe_rData_addr;
  assign outReq_s2mPipe_m2sPipe_payload_wdata = outReq_s2mPipe_rData_wdata;
  assign outReq_s2mPipe_m2sPipe_payload_wstrb = outReq_s2mPipe_rData_wstrb;
  assign io_req_valid = outReq_s2mPipe_m2sPipe_valid;
  assign outReq_s2mPipe_m2sPipe_ready = io_req_ready;
  assign io_req_payload_write = outReq_s2mPipe_m2sPipe_payload_write;
  assign io_req_payload_addr = outReq_s2mPipe_m2sPipe_payload_addr;
  assign io_req_payload_wdata = outReq_s2mPipe_m2sPipe_payload_wdata;
  assign io_req_payload_wstrb = outReq_s2mPipe_m2sPipe_payload_wstrb;
  always @(*) begin
    rFifo_io_pop_ready = rPop_ready;
    if(when_Stream_l477_1) begin
      rFifo_io_pop_ready = 1'b1;
    end
  end

  assign when_Stream_l477_1 = (! rPop_valid);
  assign rPop_valid = rFifo_io_pop_rValid;
  assign rPop_payload = rFifo_io_pop_rData;
  assign outReq_fire = (outReq_valid && outReq_ready);
  assign rdIssued = (outReq_fire && (! outReq_payload_write));
  assign rdRetired = (rPop_valid && rPop_ready);
  assign io_busy = (state != S_IDLE);
  assign io_bus_cmd_ready = ((state == S_IDLE) && io_init_done);
  always @(*) begin
    io_bus_wdata_ready = 1'b0;
    case(state)
      S_IDLE : begin
      end
      S_WRITE : begin
        io_bus_wdata_ready = outReq_ready;
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    outReq_valid = 1'b0;
    case(state)
      S_IDLE : begin
      end
      S_WRITE : begin
        outReq_valid = io_bus_wdata_valid;
      end
      default : begin
        outReq_valid = (rdInFlight < 6'h20);
      end
    endcase
  end

  always @(*) begin
    outReq_payload_write = 1'b0;
    case(state)
      S_IDLE : begin
      end
      S_WRITE : begin
        outReq_payload_write = 1'b1;
      end
      default : begin
        outReq_payload_write = 1'b0;
      end
    endcase
  end

  always @(*) begin
    outReq_payload_addr = 27'h0;
    case(state)
      S_IDLE : begin
      end
      S_WRITE : begin
        outReq_payload_addr = _zz_outReq_payload_addr;
      end
      default : begin
        outReq_payload_addr = _zz_outReq_payload_addr;
      end
    endcase
  end

  always @(*) begin
    outReq_payload_wdata = 128'h0;
    case(state)
      S_IDLE : begin
      end
      S_WRITE : begin
        outReq_payload_wdata = io_bus_wdata_payload;
      end
      default : begin
      end
    endcase
  end

  assign outReq_payload_wstrb = 16'hffff;
  assign io_bus_rdata_valid = rPop_valid;
  assign rPop_ready = io_bus_rdata_ready;
  assign io_bus_rdata_payload = rPop_payload;
  assign io_bus_cmd_fire = (io_bus_cmd_valid && io_bus_cmd_ready);
  assign when_Ddr3BurstBridge_l82 = (io_bus_cmd_fire && (io_bus_cmd_payload_count != 16'h0));
  assign _zz_state = (io_bus_cmd_payload_write ? S_WRITE : S_READ);
  assign when_Ddr3BurstBridge_l99 = (_zz_when_Ddr3BurstBridge_l99 == 16'h0001);
  assign when_Ddr3BurstBridge_l113 = (_zz_when_Ddr3BurstBridge_l99 == 16'h0001);
  always @(posedge io_pclk or posedge _zz_1) begin
    if(_zz_1) begin
      outReq_rValidN <= 1'b1;
      outReq_s2mPipe_rValid <= 1'b0;
      rFifo_io_pop_rValid <= 1'b0;
      rdInFlight <= 6'h0;
      state <= S_IDLE;
      _zz_outReq_payload_addr <= 27'h0;
      _zz_when_Ddr3BurstBridge_l99 <= 16'h0;
    end else begin
      if(outReq_valid) begin
        outReq_rValidN <= 1'b0;
      end
      if(outReq_s2mPipe_ready) begin
        outReq_rValidN <= 1'b1;
      end
      if(outReq_s2mPipe_ready) begin
        outReq_s2mPipe_rValid <= outReq_s2mPipe_valid;
      end
      if(rFifo_io_pop_ready) begin
        rFifo_io_pop_rValid <= rFifo_io_pop_valid;
      end
      rdInFlight <= (_zz_rdInFlight - _zz_rdInFlight_3);
      case(state)
        S_IDLE : begin
          if(when_Ddr3BurstBridge_l82) begin
            _zz_outReq_payload_addr <= io_bus_cmd_payload_addr;
            _zz_when_Ddr3BurstBridge_l99 <= io_bus_cmd_payload_count;
            state <= _zz_state;
          end
        end
        S_WRITE : begin
          if(outReq_fire) begin
            _zz_outReq_payload_addr <= (_zz_outReq_payload_addr + 27'h0000001);
            _zz_when_Ddr3BurstBridge_l99 <= (_zz_when_Ddr3BurstBridge_l99 - 16'h0001);
            if(when_Ddr3BurstBridge_l99) begin
              state <= S_IDLE;
            end
          end
        end
        default : begin
          if(outReq_fire) begin
            _zz_outReq_payload_addr <= (_zz_outReq_payload_addr + 27'h0000001);
            _zz_when_Ddr3BurstBridge_l99 <= (_zz_when_Ddr3BurstBridge_l99 - 16'h0001);
            if(when_Ddr3BurstBridge_l113) begin
              state <= S_IDLE;
            end
          end
        end
      endcase
    end
  end

  always @(posedge io_pclk) begin
    if(outReq_ready) begin
      outReq_rData_write <= outReq_payload_write;
      outReq_rData_addr <= outReq_payload_addr;
      outReq_rData_wdata <= outReq_payload_wdata;
      outReq_rData_wstrb <= outReq_payload_wstrb;
    end
    if(outReq_s2mPipe_ready) begin
      outReq_s2mPipe_rData_write <= outReq_s2mPipe_payload_write;
      outReq_s2mPipe_rData_addr <= outReq_s2mPipe_payload_addr;
      outReq_s2mPipe_rData_wdata <= outReq_s2mPipe_payload_wdata;
      outReq_s2mPipe_rData_wstrb <= outReq_s2mPipe_payload_wstrb;
    end
    if(rFifo_io_pop_ready) begin
      rFifo_io_pop_rData <= rFifo_io_pop_payload;
    end
  end


endmodule

module GowinDdr3Phy (
  input  wire          io_pclk,
  input  wire          io_fclk,
  input  wire          io_ck,
  input  wire          io_resetn,
  input  wire          io_dqs_hold,
  input  wire          io_dqs_hold_hi,
  input  wire [7:0]    io_wstep,
  input  wire          io_rloadn,
  input  wire          io_rmove,
  input  wire          io_rdir,
  input  wire [1:0]    io_rclkpos,
  input  wire [2:0]    io_rclksel,
  input  wire [3:0]    io_dqs_read,
  input  wire [3:0]    io_dqs_read_hi,
  input  wire [15:0]   io_dq_out_0,
  input  wire [15:0]   io_dq_out_1,
  input  wire [15:0]   io_dq_out_2,
  input  wire [15:0]   io_dq_out_3,
  input  wire [15:0]   io_dq_out_4,
  input  wire [15:0]   io_dq_out_5,
  input  wire [15:0]   io_dq_out_6,
  input  wire [15:0]   io_dq_out_7,
  input  wire [3:0]    io_dq_oen,
  input  wire [7:0]    io_dqs_out,
  input  wire [3:0]    io_dqs_oen,
  input  wire [1:0]    io_dm_out_0,
  input  wire [1:0]    io_dm_out_1,
  input  wire [1:0]    io_dm_out_2,
  input  wire [1:0]    io_dm_out_3,
  input  wire [1:0]    io_dm_out_4,
  input  wire [1:0]    io_dm_out_5,
  input  wire [1:0]    io_dm_out_6,
  input  wire [1:0]    io_dm_out_7,
  input  wire          io_nRAS_0,
  input  wire          io_nRAS_1,
  input  wire          io_nRAS_2,
  input  wire          io_nRAS_3,
  input  wire          io_nCAS_0,
  input  wire          io_nCAS_1,
  input  wire          io_nCAS_2,
  input  wire          io_nCAS_3,
  input  wire          io_nWE_0,
  input  wire          io_nWE_1,
  input  wire          io_nWE_2,
  input  wire          io_nWE_3,
  input  wire [13:0]   io_A_0,
  input  wire [13:0]   io_A_1,
  input  wire [13:0]   io_A_2,
  input  wire [13:0]   io_A_3,
  input  wire [2:0]    io_BA_0,
  input  wire [2:0]    io_BA_1,
  input  wire [2:0]    io_BA_2,
  input  wire [2:0]    io_BA_3,
  input  wire          io_CKE,
  input  wire          io_resetn_delay,
  input  wire          io_wser_rst,
  output wire          io_dlllock,
  output wire          io_rst_lock_n,
  output wire [1:0]    io_rburst,
  output wire [1:0]    io_rvalid,
  output wire [2:0]    io_wpoint_0,
  output wire [2:0]    io_wpoint_1,
  output wire [2:0]    io_rpoint_0,
  output wire [2:0]    io_rpoint_1,
  output reg  [15:0]   io_dq_in_0,
  output reg  [15:0]   io_dq_in_1,
  output reg  [15:0]   io_dq_in_2,
  output reg  [15:0]   io_dq_in_3,
  output reg  [15:0]   io_dq_in_4,
  output reg  [15:0]   io_dq_in_5,
  output reg  [15:0]   io_dq_in_6,
  output reg  [15:0]   io_dq_in_7,
  output wire [15:0]   io_dq_raw,
  inout  wire [15:0]   io_pad_DDR3_DQ,
  inout  wire [1:0]    io_pad_DDR3_DQS,
  output reg  [1:0]    io_pad_DDR3_DM,
  output reg  [13:0]   io_pad_DDR3_A,
  output reg  [2:0]    io_pad_DDR3_BA,
  output wire          io_pad_DDR3_nRAS,
  output wire          io_pad_DDR3_nCAS,
  output wire          io_pad_DDR3_nWE,
  output wire          io_pad_DDR3_nCS,
  output wire          io_pad_DDR3_CK,
  output wire          io_pad_DDR3_CKE,
  output wire          io_pad_DDR3_nRESET,
  output wire          io_pad_DDR3_ODT
);

  wire                dll_1_RESET;
  wire                dQS_1_DQSIN;
  wire                oSER8_MEM_1_D0;
  wire                oSER8_MEM_1_D1;
  wire                oSER8_MEM_1_D2;
  wire                oSER8_MEM_1_D3;
  wire                oSER8_MEM_1_D4;
  wire                oSER8_MEM_1_D5;
  wire                oSER8_MEM_1_D6;
  wire                oSER8_MEM_1_D7;
  wire                oSER8_MEM_1_TX0;
  wire                oSER8_MEM_1_TX1;
  wire                oSER8_MEM_1_TX2;
  wire                oSER8_MEM_1_TX3;
  wire                iOBUF_1_I;
  wire                iOBUF_1_OEN;
  wire                oSER8_MEM_2_D0;
  wire                oSER8_MEM_2_D1;
  wire                oSER8_MEM_2_D2;
  wire                oSER8_MEM_2_D3;
  wire                oSER8_MEM_2_D4;
  wire                oSER8_MEM_2_D5;
  wire                oSER8_MEM_2_D6;
  wire                oSER8_MEM_2_D7;
  wire                dQS_2_DQSIN;
  wire                oSER8_MEM_3_D0;
  wire                oSER8_MEM_3_D1;
  wire                oSER8_MEM_3_D2;
  wire                oSER8_MEM_3_D3;
  wire                oSER8_MEM_3_D4;
  wire                oSER8_MEM_3_D5;
  wire                oSER8_MEM_3_D6;
  wire                oSER8_MEM_3_D7;
  wire                oSER8_MEM_3_TX0;
  wire                oSER8_MEM_3_TX1;
  wire                oSER8_MEM_3_TX2;
  wire                oSER8_MEM_3_TX3;
  wire                iOBUF_2_I;
  wire                iOBUF_2_OEN;
  wire                oSER8_MEM_4_D0;
  wire                oSER8_MEM_4_D1;
  wire                oSER8_MEM_4_D2;
  wire                oSER8_MEM_4_D3;
  wire                oSER8_MEM_4_D4;
  wire                oSER8_MEM_4_D5;
  wire                oSER8_MEM_4_D6;
  wire                oSER8_MEM_4_D7;
  wire                oSER8_MEM_5_D0;
  wire                oSER8_MEM_5_D1;
  wire                oSER8_MEM_5_D2;
  wire                oSER8_MEM_5_D3;
  wire                oSER8_MEM_5_D4;
  wire                oSER8_MEM_5_D5;
  wire                oSER8_MEM_5_D6;
  wire                oSER8_MEM_5_D7;
  wire                oSER8_MEM_5_TX0;
  wire                oSER8_MEM_5_TX1;
  wire                oSER8_MEM_5_TX2;
  wire                oSER8_MEM_5_TX3;
  wire                iOBUF_3_I;
  wire                iOBUF_3_OEN;
  wire                iDES8_MEM_1_D;
  wire                oSER8_MEM_6_D0;
  wire                oSER8_MEM_6_D1;
  wire                oSER8_MEM_6_D2;
  wire                oSER8_MEM_6_D3;
  wire                oSER8_MEM_6_D4;
  wire                oSER8_MEM_6_D5;
  wire                oSER8_MEM_6_D6;
  wire                oSER8_MEM_6_D7;
  wire                oSER8_MEM_6_TX0;
  wire                oSER8_MEM_6_TX1;
  wire                oSER8_MEM_6_TX2;
  wire                oSER8_MEM_6_TX3;
  wire                iOBUF_4_I;
  wire                iOBUF_4_OEN;
  wire                iDES8_MEM_2_D;
  wire                oSER8_MEM_7_D0;
  wire                oSER8_MEM_7_D1;
  wire                oSER8_MEM_7_D2;
  wire                oSER8_MEM_7_D3;
  wire                oSER8_MEM_7_D4;
  wire                oSER8_MEM_7_D5;
  wire                oSER8_MEM_7_D6;
  wire                oSER8_MEM_7_D7;
  wire                oSER8_MEM_7_TX0;
  wire                oSER8_MEM_7_TX1;
  wire                oSER8_MEM_7_TX2;
  wire                oSER8_MEM_7_TX3;
  wire                iOBUF_5_I;
  wire                iOBUF_5_OEN;
  wire                iDES8_MEM_3_D;
  wire                oSER8_MEM_8_D0;
  wire                oSER8_MEM_8_D1;
  wire                oSER8_MEM_8_D2;
  wire                oSER8_MEM_8_D3;
  wire                oSER8_MEM_8_D4;
  wire                oSER8_MEM_8_D5;
  wire                oSER8_MEM_8_D6;
  wire                oSER8_MEM_8_D7;
  wire                oSER8_MEM_8_TX0;
  wire                oSER8_MEM_8_TX1;
  wire                oSER8_MEM_8_TX2;
  wire                oSER8_MEM_8_TX3;
  wire                iOBUF_6_I;
  wire                iOBUF_6_OEN;
  wire                iDES8_MEM_4_D;
  wire                oSER8_MEM_9_D0;
  wire                oSER8_MEM_9_D1;
  wire                oSER8_MEM_9_D2;
  wire                oSER8_MEM_9_D3;
  wire                oSER8_MEM_9_D4;
  wire                oSER8_MEM_9_D5;
  wire                oSER8_MEM_9_D6;
  wire                oSER8_MEM_9_D7;
  wire                oSER8_MEM_9_TX0;
  wire                oSER8_MEM_9_TX1;
  wire                oSER8_MEM_9_TX2;
  wire                oSER8_MEM_9_TX3;
  wire                iOBUF_7_I;
  wire                iOBUF_7_OEN;
  wire                iDES8_MEM_5_D;
  wire                oSER8_MEM_10_D0;
  wire                oSER8_MEM_10_D1;
  wire                oSER8_MEM_10_D2;
  wire                oSER8_MEM_10_D3;
  wire                oSER8_MEM_10_D4;
  wire                oSER8_MEM_10_D5;
  wire                oSER8_MEM_10_D6;
  wire                oSER8_MEM_10_D7;
  wire                oSER8_MEM_10_TX0;
  wire                oSER8_MEM_10_TX1;
  wire                oSER8_MEM_10_TX2;
  wire                oSER8_MEM_10_TX3;
  wire                iOBUF_8_I;
  wire                iOBUF_8_OEN;
  wire                iDES8_MEM_6_D;
  wire                oSER8_MEM_11_D0;
  wire                oSER8_MEM_11_D1;
  wire                oSER8_MEM_11_D2;
  wire                oSER8_MEM_11_D3;
  wire                oSER8_MEM_11_D4;
  wire                oSER8_MEM_11_D5;
  wire                oSER8_MEM_11_D6;
  wire                oSER8_MEM_11_D7;
  wire                oSER8_MEM_11_TX0;
  wire                oSER8_MEM_11_TX1;
  wire                oSER8_MEM_11_TX2;
  wire                oSER8_MEM_11_TX3;
  wire                iOBUF_9_I;
  wire                iOBUF_9_OEN;
  wire                iDES8_MEM_7_D;
  wire                oSER8_MEM_12_D0;
  wire                oSER8_MEM_12_D1;
  wire                oSER8_MEM_12_D2;
  wire                oSER8_MEM_12_D3;
  wire                oSER8_MEM_12_D4;
  wire                oSER8_MEM_12_D5;
  wire                oSER8_MEM_12_D6;
  wire                oSER8_MEM_12_D7;
  wire                oSER8_MEM_12_TX0;
  wire                oSER8_MEM_12_TX1;
  wire                oSER8_MEM_12_TX2;
  wire                oSER8_MEM_12_TX3;
  wire                iOBUF_10_I;
  wire                iOBUF_10_OEN;
  wire                iDES8_MEM_8_D;
  wire                oSER8_MEM_13_D0;
  wire                oSER8_MEM_13_D1;
  wire                oSER8_MEM_13_D2;
  wire                oSER8_MEM_13_D3;
  wire                oSER8_MEM_13_D4;
  wire                oSER8_MEM_13_D5;
  wire                oSER8_MEM_13_D6;
  wire                oSER8_MEM_13_D7;
  wire                oSER8_MEM_13_TX0;
  wire                oSER8_MEM_13_TX1;
  wire                oSER8_MEM_13_TX2;
  wire                oSER8_MEM_13_TX3;
  wire                iOBUF_11_I;
  wire                iOBUF_11_OEN;
  wire                iDES8_MEM_9_D;
  wire                oSER8_MEM_14_D0;
  wire                oSER8_MEM_14_D1;
  wire                oSER8_MEM_14_D2;
  wire                oSER8_MEM_14_D3;
  wire                oSER8_MEM_14_D4;
  wire                oSER8_MEM_14_D5;
  wire                oSER8_MEM_14_D6;
  wire                oSER8_MEM_14_D7;
  wire                oSER8_MEM_14_TX0;
  wire                oSER8_MEM_14_TX1;
  wire                oSER8_MEM_14_TX2;
  wire                oSER8_MEM_14_TX3;
  wire                iOBUF_12_I;
  wire                iOBUF_12_OEN;
  wire                iDES8_MEM_10_D;
  wire                oSER8_MEM_15_D0;
  wire                oSER8_MEM_15_D1;
  wire                oSER8_MEM_15_D2;
  wire                oSER8_MEM_15_D3;
  wire                oSER8_MEM_15_D4;
  wire                oSER8_MEM_15_D5;
  wire                oSER8_MEM_15_D6;
  wire                oSER8_MEM_15_D7;
  wire                oSER8_MEM_15_TX0;
  wire                oSER8_MEM_15_TX1;
  wire                oSER8_MEM_15_TX2;
  wire                oSER8_MEM_15_TX3;
  wire                iOBUF_13_I;
  wire                iOBUF_13_OEN;
  wire                iDES8_MEM_11_D;
  wire                oSER8_MEM_16_D0;
  wire                oSER8_MEM_16_D1;
  wire                oSER8_MEM_16_D2;
  wire                oSER8_MEM_16_D3;
  wire                oSER8_MEM_16_D4;
  wire                oSER8_MEM_16_D5;
  wire                oSER8_MEM_16_D6;
  wire                oSER8_MEM_16_D7;
  wire                oSER8_MEM_16_TX0;
  wire                oSER8_MEM_16_TX1;
  wire                oSER8_MEM_16_TX2;
  wire                oSER8_MEM_16_TX3;
  wire                iOBUF_14_I;
  wire                iOBUF_14_OEN;
  wire                iDES8_MEM_12_D;
  wire                oSER8_MEM_17_D0;
  wire                oSER8_MEM_17_D1;
  wire                oSER8_MEM_17_D2;
  wire                oSER8_MEM_17_D3;
  wire                oSER8_MEM_17_D4;
  wire                oSER8_MEM_17_D5;
  wire                oSER8_MEM_17_D6;
  wire                oSER8_MEM_17_D7;
  wire                oSER8_MEM_17_TX0;
  wire                oSER8_MEM_17_TX1;
  wire                oSER8_MEM_17_TX2;
  wire                oSER8_MEM_17_TX3;
  wire                iOBUF_15_I;
  wire                iOBUF_15_OEN;
  wire                iDES8_MEM_13_D;
  wire                oSER8_MEM_18_D0;
  wire                oSER8_MEM_18_D1;
  wire                oSER8_MEM_18_D2;
  wire                oSER8_MEM_18_D3;
  wire                oSER8_MEM_18_D4;
  wire                oSER8_MEM_18_D5;
  wire                oSER8_MEM_18_D6;
  wire                oSER8_MEM_18_D7;
  wire                oSER8_MEM_18_TX0;
  wire                oSER8_MEM_18_TX1;
  wire                oSER8_MEM_18_TX2;
  wire                oSER8_MEM_18_TX3;
  wire                iOBUF_16_I;
  wire                iOBUF_16_OEN;
  wire                iDES8_MEM_14_D;
  wire                oSER8_MEM_19_D0;
  wire                oSER8_MEM_19_D1;
  wire                oSER8_MEM_19_D2;
  wire                oSER8_MEM_19_D3;
  wire                oSER8_MEM_19_D4;
  wire                oSER8_MEM_19_D5;
  wire                oSER8_MEM_19_D6;
  wire                oSER8_MEM_19_D7;
  wire                oSER8_MEM_19_TX0;
  wire                oSER8_MEM_19_TX1;
  wire                oSER8_MEM_19_TX2;
  wire                oSER8_MEM_19_TX3;
  wire                iOBUF_17_I;
  wire                iOBUF_17_OEN;
  wire                iDES8_MEM_15_D;
  wire                oSER8_MEM_20_D0;
  wire                oSER8_MEM_20_D1;
  wire                oSER8_MEM_20_D2;
  wire                oSER8_MEM_20_D3;
  wire                oSER8_MEM_20_D4;
  wire                oSER8_MEM_20_D5;
  wire                oSER8_MEM_20_D6;
  wire                oSER8_MEM_20_D7;
  wire                oSER8_MEM_20_TX0;
  wire                oSER8_MEM_20_TX1;
  wire                oSER8_MEM_20_TX2;
  wire                oSER8_MEM_20_TX3;
  wire                iOBUF_18_I;
  wire                iOBUF_18_OEN;
  wire                iDES8_MEM_16_D;
  wire                oSER8_4_D0;
  wire                oSER8_4_D1;
  wire                oSER8_4_D2;
  wire                oSER8_4_D3;
  wire                oSER8_4_D4;
  wire                oSER8_4_D5;
  wire                oSER8_4_D6;
  wire                oSER8_4_D7;
  wire                oSER8_5_D0;
  wire                oSER8_5_D1;
  wire                oSER8_5_D2;
  wire                oSER8_5_D3;
  wire                oSER8_5_D4;
  wire                oSER8_5_D5;
  wire                oSER8_5_D6;
  wire                oSER8_5_D7;
  wire                oSER8_6_D0;
  wire                oSER8_6_D1;
  wire                oSER8_6_D2;
  wire                oSER8_6_D3;
  wire                oSER8_6_D4;
  wire                oSER8_6_D5;
  wire                oSER8_6_D6;
  wire                oSER8_6_D7;
  wire                oSER8_7_D0;
  wire                oSER8_7_D1;
  wire                oSER8_7_D2;
  wire                oSER8_7_D3;
  wire                oSER8_7_D4;
  wire                oSER8_7_D5;
  wire                oSER8_7_D6;
  wire                oSER8_7_D7;
  wire                oSER8_8_D0;
  wire                oSER8_8_D1;
  wire                oSER8_8_D2;
  wire                oSER8_8_D3;
  wire                oSER8_8_D4;
  wire                oSER8_8_D5;
  wire                oSER8_8_D6;
  wire                oSER8_8_D7;
  wire                oSER8_9_D0;
  wire                oSER8_9_D1;
  wire                oSER8_9_D2;
  wire                oSER8_9_D3;
  wire                oSER8_9_D4;
  wire                oSER8_9_D5;
  wire                oSER8_9_D6;
  wire                oSER8_9_D7;
  wire                oSER8_10_D0;
  wire                oSER8_10_D1;
  wire                oSER8_10_D2;
  wire                oSER8_10_D3;
  wire                oSER8_10_D4;
  wire                oSER8_10_D5;
  wire                oSER8_10_D6;
  wire                oSER8_10_D7;
  wire                oSER8_11_D0;
  wire                oSER8_11_D1;
  wire                oSER8_11_D2;
  wire                oSER8_11_D3;
  wire                oSER8_11_D4;
  wire                oSER8_11_D5;
  wire                oSER8_11_D6;
  wire                oSER8_11_D7;
  wire                oSER8_12_D0;
  wire                oSER8_12_D1;
  wire                oSER8_12_D2;
  wire                oSER8_12_D3;
  wire                oSER8_12_D4;
  wire                oSER8_12_D5;
  wire                oSER8_12_D6;
  wire                oSER8_12_D7;
  wire                oSER8_13_D0;
  wire                oSER8_13_D1;
  wire                oSER8_13_D2;
  wire                oSER8_13_D3;
  wire                oSER8_13_D4;
  wire                oSER8_13_D5;
  wire                oSER8_13_D6;
  wire                oSER8_13_D7;
  wire                oSER8_14_D0;
  wire                oSER8_14_D1;
  wire                oSER8_14_D2;
  wire                oSER8_14_D3;
  wire                oSER8_14_D4;
  wire                oSER8_14_D5;
  wire                oSER8_14_D6;
  wire                oSER8_14_D7;
  wire                oSER8_15_D0;
  wire                oSER8_15_D1;
  wire                oSER8_15_D2;
  wire                oSER8_15_D3;
  wire                oSER8_15_D4;
  wire                oSER8_15_D5;
  wire                oSER8_15_D6;
  wire                oSER8_15_D7;
  wire                oSER8_16_D0;
  wire                oSER8_16_D1;
  wire                oSER8_16_D2;
  wire                oSER8_16_D3;
  wire                oSER8_16_D4;
  wire                oSER8_16_D5;
  wire                oSER8_16_D6;
  wire                oSER8_16_D7;
  wire                oSER8_17_D0;
  wire                oSER8_17_D1;
  wire                oSER8_17_D2;
  wire                oSER8_17_D3;
  wire                oSER8_17_D4;
  wire                oSER8_17_D5;
  wire                oSER8_17_D6;
  wire                oSER8_17_D7;
  wire                oSER8_18_D0;
  wire                oSER8_18_D1;
  wire                oSER8_18_D2;
  wire                oSER8_18_D3;
  wire                oSER8_18_D4;
  wire                oSER8_18_D5;
  wire                oSER8_18_D6;
  wire                oSER8_18_D7;
  wire                oSER8_19_D0;
  wire                oSER8_19_D1;
  wire                oSER8_19_D2;
  wire                oSER8_19_D3;
  wire                oSER8_19_D4;
  wire                oSER8_19_D5;
  wire                oSER8_19_D6;
  wire                oSER8_19_D7;
  wire                oSER8_20_D0;
  wire                oSER8_20_D1;
  wire                oSER8_20_D2;
  wire                oSER8_20_D3;
  wire                oSER8_20_D4;
  wire                oSER8_20_D5;
  wire                oSER8_20_D6;
  wire                oSER8_20_D7;
  wire       [7:0]    dll_1_STEP;
  wire                dll_1_LOCK;
  wire                dQS_1_DQSR90;
  wire       [2:0]    dQS_1_WPOINT;
  wire       [2:0]    dQS_1_RPOINT;
  wire                dQS_1_DQSW0;
  wire                dQS_1_DQSW270;
  wire                dQS_1_RBURST;
  wire                dQS_1_RVALID;
  wire                oSER8_MEM_1_Q0;
  wire                oSER8_MEM_1_Q1;
  wire                iOBUF_1_O;
  wire                oSER8_MEM_2_Q0;
  wire                oSER8_MEM_2_Q1;
  wire                dQS_2_DQSR90;
  wire       [2:0]    dQS_2_WPOINT;
  wire       [2:0]    dQS_2_RPOINT;
  wire                dQS_2_DQSW0;
  wire                dQS_2_DQSW270;
  wire                dQS_2_RBURST;
  wire                dQS_2_RVALID;
  wire                oSER8_MEM_3_Q0;
  wire                oSER8_MEM_3_Q1;
  wire                iOBUF_2_O;
  wire                oSER8_MEM_4_Q0;
  wire                oSER8_MEM_4_Q1;
  wire                oSER8_MEM_5_Q0;
  wire                oSER8_MEM_5_Q1;
  wire                iOBUF_3_O;
  wire                iDES8_MEM_1_Q0;
  wire                iDES8_MEM_1_Q1;
  wire                iDES8_MEM_1_Q2;
  wire                iDES8_MEM_1_Q3;
  wire                iDES8_MEM_1_Q4;
  wire                iDES8_MEM_1_Q5;
  wire                iDES8_MEM_1_Q6;
  wire                iDES8_MEM_1_Q7;
  wire                oSER8_MEM_6_Q0;
  wire                oSER8_MEM_6_Q1;
  wire                iOBUF_4_O;
  wire                iDES8_MEM_2_Q0;
  wire                iDES8_MEM_2_Q1;
  wire                iDES8_MEM_2_Q2;
  wire                iDES8_MEM_2_Q3;
  wire                iDES8_MEM_2_Q4;
  wire                iDES8_MEM_2_Q5;
  wire                iDES8_MEM_2_Q6;
  wire                iDES8_MEM_2_Q7;
  wire                oSER8_MEM_7_Q0;
  wire                oSER8_MEM_7_Q1;
  wire                iOBUF_5_O;
  wire                iDES8_MEM_3_Q0;
  wire                iDES8_MEM_3_Q1;
  wire                iDES8_MEM_3_Q2;
  wire                iDES8_MEM_3_Q3;
  wire                iDES8_MEM_3_Q4;
  wire                iDES8_MEM_3_Q5;
  wire                iDES8_MEM_3_Q6;
  wire                iDES8_MEM_3_Q7;
  wire                oSER8_MEM_8_Q0;
  wire                oSER8_MEM_8_Q1;
  wire                iOBUF_6_O;
  wire                iDES8_MEM_4_Q0;
  wire                iDES8_MEM_4_Q1;
  wire                iDES8_MEM_4_Q2;
  wire                iDES8_MEM_4_Q3;
  wire                iDES8_MEM_4_Q4;
  wire                iDES8_MEM_4_Q5;
  wire                iDES8_MEM_4_Q6;
  wire                iDES8_MEM_4_Q7;
  wire                oSER8_MEM_9_Q0;
  wire                oSER8_MEM_9_Q1;
  wire                iOBUF_7_O;
  wire                iDES8_MEM_5_Q0;
  wire                iDES8_MEM_5_Q1;
  wire                iDES8_MEM_5_Q2;
  wire                iDES8_MEM_5_Q3;
  wire                iDES8_MEM_5_Q4;
  wire                iDES8_MEM_5_Q5;
  wire                iDES8_MEM_5_Q6;
  wire                iDES8_MEM_5_Q7;
  wire                oSER8_MEM_10_Q0;
  wire                oSER8_MEM_10_Q1;
  wire                iOBUF_8_O;
  wire                iDES8_MEM_6_Q0;
  wire                iDES8_MEM_6_Q1;
  wire                iDES8_MEM_6_Q2;
  wire                iDES8_MEM_6_Q3;
  wire                iDES8_MEM_6_Q4;
  wire                iDES8_MEM_6_Q5;
  wire                iDES8_MEM_6_Q6;
  wire                iDES8_MEM_6_Q7;
  wire                oSER8_MEM_11_Q0;
  wire                oSER8_MEM_11_Q1;
  wire                iOBUF_9_O;
  wire                iDES8_MEM_7_Q0;
  wire                iDES8_MEM_7_Q1;
  wire                iDES8_MEM_7_Q2;
  wire                iDES8_MEM_7_Q3;
  wire                iDES8_MEM_7_Q4;
  wire                iDES8_MEM_7_Q5;
  wire                iDES8_MEM_7_Q6;
  wire                iDES8_MEM_7_Q7;
  wire                oSER8_MEM_12_Q0;
  wire                oSER8_MEM_12_Q1;
  wire                iOBUF_10_O;
  wire                iDES8_MEM_8_Q0;
  wire                iDES8_MEM_8_Q1;
  wire                iDES8_MEM_8_Q2;
  wire                iDES8_MEM_8_Q3;
  wire                iDES8_MEM_8_Q4;
  wire                iDES8_MEM_8_Q5;
  wire                iDES8_MEM_8_Q6;
  wire                iDES8_MEM_8_Q7;
  wire                oSER8_MEM_13_Q0;
  wire                oSER8_MEM_13_Q1;
  wire                iOBUF_11_O;
  wire                iDES8_MEM_9_Q0;
  wire                iDES8_MEM_9_Q1;
  wire                iDES8_MEM_9_Q2;
  wire                iDES8_MEM_9_Q3;
  wire                iDES8_MEM_9_Q4;
  wire                iDES8_MEM_9_Q5;
  wire                iDES8_MEM_9_Q6;
  wire                iDES8_MEM_9_Q7;
  wire                oSER8_MEM_14_Q0;
  wire                oSER8_MEM_14_Q1;
  wire                iOBUF_12_O;
  wire                iDES8_MEM_10_Q0;
  wire                iDES8_MEM_10_Q1;
  wire                iDES8_MEM_10_Q2;
  wire                iDES8_MEM_10_Q3;
  wire                iDES8_MEM_10_Q4;
  wire                iDES8_MEM_10_Q5;
  wire                iDES8_MEM_10_Q6;
  wire                iDES8_MEM_10_Q7;
  wire                oSER8_MEM_15_Q0;
  wire                oSER8_MEM_15_Q1;
  wire                iOBUF_13_O;
  wire                iDES8_MEM_11_Q0;
  wire                iDES8_MEM_11_Q1;
  wire                iDES8_MEM_11_Q2;
  wire                iDES8_MEM_11_Q3;
  wire                iDES8_MEM_11_Q4;
  wire                iDES8_MEM_11_Q5;
  wire                iDES8_MEM_11_Q6;
  wire                iDES8_MEM_11_Q7;
  wire                oSER8_MEM_16_Q0;
  wire                oSER8_MEM_16_Q1;
  wire                iOBUF_14_O;
  wire                iDES8_MEM_12_Q0;
  wire                iDES8_MEM_12_Q1;
  wire                iDES8_MEM_12_Q2;
  wire                iDES8_MEM_12_Q3;
  wire                iDES8_MEM_12_Q4;
  wire                iDES8_MEM_12_Q5;
  wire                iDES8_MEM_12_Q6;
  wire                iDES8_MEM_12_Q7;
  wire                oSER8_MEM_17_Q0;
  wire                oSER8_MEM_17_Q1;
  wire                iOBUF_15_O;
  wire                iDES8_MEM_13_Q0;
  wire                iDES8_MEM_13_Q1;
  wire                iDES8_MEM_13_Q2;
  wire                iDES8_MEM_13_Q3;
  wire                iDES8_MEM_13_Q4;
  wire                iDES8_MEM_13_Q5;
  wire                iDES8_MEM_13_Q6;
  wire                iDES8_MEM_13_Q7;
  wire                oSER8_MEM_18_Q0;
  wire                oSER8_MEM_18_Q1;
  wire                iOBUF_16_O;
  wire                iDES8_MEM_14_Q0;
  wire                iDES8_MEM_14_Q1;
  wire                iDES8_MEM_14_Q2;
  wire                iDES8_MEM_14_Q3;
  wire                iDES8_MEM_14_Q4;
  wire                iDES8_MEM_14_Q5;
  wire                iDES8_MEM_14_Q6;
  wire                iDES8_MEM_14_Q7;
  wire                oSER8_MEM_19_Q0;
  wire                oSER8_MEM_19_Q1;
  wire                iOBUF_17_O;
  wire                iDES8_MEM_15_Q0;
  wire                iDES8_MEM_15_Q1;
  wire                iDES8_MEM_15_Q2;
  wire                iDES8_MEM_15_Q3;
  wire                iDES8_MEM_15_Q4;
  wire                iDES8_MEM_15_Q5;
  wire                iDES8_MEM_15_Q6;
  wire                iDES8_MEM_15_Q7;
  wire                oSER8_MEM_20_Q0;
  wire                oSER8_MEM_20_Q1;
  wire                iOBUF_18_O;
  wire                iDES8_MEM_16_Q0;
  wire                iDES8_MEM_16_Q1;
  wire                iDES8_MEM_16_Q2;
  wire                iDES8_MEM_16_Q3;
  wire                iDES8_MEM_16_Q4;
  wire                iDES8_MEM_16_Q5;
  wire                iDES8_MEM_16_Q6;
  wire                iDES8_MEM_16_Q7;
  wire                oSER8_1_Q0;
  wire                oSER8_1_Q1;
  wire                oSER8_2_Q0;
  wire                oSER8_2_Q1;
  wire                oSER8_3_Q0;
  wire                oSER8_3_Q1;
  wire                oSER8_4_Q0;
  wire                oSER8_4_Q1;
  wire                oSER8_5_Q0;
  wire                oSER8_5_Q1;
  wire                oSER8_6_Q0;
  wire                oSER8_6_Q1;
  wire                oSER8_7_Q0;
  wire                oSER8_7_Q1;
  wire                oSER8_8_Q0;
  wire                oSER8_8_Q1;
  wire                oSER8_9_Q0;
  wire                oSER8_9_Q1;
  wire                oSER8_10_Q0;
  wire                oSER8_10_Q1;
  wire                oSER8_11_Q0;
  wire                oSER8_11_Q1;
  wire                oSER8_12_Q0;
  wire                oSER8_12_Q1;
  wire                oSER8_13_Q0;
  wire                oSER8_13_Q1;
  wire                oSER8_14_Q0;
  wire                oSER8_14_Q1;
  wire                oSER8_15_Q0;
  wire                oSER8_15_Q1;
  wire                oSER8_16_Q0;
  wire                oSER8_16_Q1;
  wire                oSER8_17_Q0;
  wire                oSER8_17_Q1;
  wire                oSER8_18_Q0;
  wire                oSER8_18_Q1;
  wire                oSER8_19_Q0;
  wire                oSER8_19_Q1;
  wire                oSER8_20_Q0;
  wire                oSER8_20_Q1;
  wire                raw_rst_n;
  wire                _zz_1;
  reg        [3:0]    pclkRstArea_holdCnt;
  wire                when_GowinDdr3Phy_l95;
  reg                 pclkRstArea_rst_pclk_n;
  reg                 pclkRstArea_rst_cmd_p;
  reg                 pclkRstArea_rst_io_p;
  wire                _zz_2;
  wire                _zz_3;
  wire                _zz_4;
  (* async_reg = "true" *) reg                 fclkRstArea_s0_cmd;
  (* async_reg = "true" *) reg                 fclkRstArea_s0_io;
  (* async_reg = "true" *) reg                 fclkRstArea_s1_cmd;
  (* async_reg = "true" *) reg                 fclkRstArea_s0_io_regNext;
  (* syn_keep = 1 , keep = 1 *) reg                 fclkRstArea_rst_dqs0;
  (* syn_keep = 1 , keep = 1 *) reg                 fclkRstArea_rst_dqs1;
  (* syn_keep = 1 , keep = 1 *) reg                 fclkRstArea_rst_dq0a;
  (* syn_keep = 1 , keep = 1 *) reg                 fclkRstArea_rst_dq0b;
  (* syn_keep = 1 , keep = 1 *) reg                 fclkRstArea_rst_dq1a;
  (* syn_keep = 1 , keep = 1 *) reg                 fclkRstArea_rst_dq1b;
  (* syn_keep = 1 , keep = 1 , async_reg = "true" *) reg                 fclkRstArea_rst_cmd_a;
  (* syn_keep = 1 , keep = 1 , async_reg = "true" *) reg                 fclkRstArea_rst_cmd_b;
  wire       [2:0]    dqs_waddr_0;
  wire       [2:0]    dqs_waddr_1;
  wire       [2:0]    dqs_raddr_0;
  wire       [2:0]    dqs_raddr_1;
  wire                clk_dqsr_0;
  wire                clk_dqsr_1;
  wire                clk_dqsw_0;
  wire                clk_dqsw_1;
  wire                clk_dqsw270_0;
  wire                clk_dqsw270_1;
  reg        [1:0]    rburst;
  reg        [1:0]    rvalid;
  reg        [1:0]    dqs_pad_in;
  reg        [1:0]    dqs_buf;
  reg        [1:0]    dqs_buf_oen;
  reg        [15:0]   dq_buf;
  reg        [15:0]   dq_buf_oen;
  reg        [15:0]   dq_pad_in;

  DLL #(
    .SCAL_EN  ("true"),
    .CODESCAL ("101" )
  ) dll_1 (
    .CLKIN    (io_fclk        ), //i
    .RESET    (dll_1_RESET    ), //i
    .STOP     (1'b0           ), //i
    .UPDNCNTL (1'b0           ), //i
    .STEP     (dll_1_STEP[7:0]), //o
    .LOCK     (dll_1_LOCK     )  //o
  );
  DQS #(
    .DQS_MODE ("X4"   ),
    .HWL      ("false")
  ) dQS_1 (
    .FCLK    (io_fclk             ), //i
    .PCLK    (io_pclk             ), //i
    .DQSIN   (dQS_1_DQSIN         ), //i
    .RESET   (fclkRstArea_rst_dqs0), //i
    .HOLD    (io_dqs_hold         ), //i
    .RLOADN  (io_rloadn           ), //i
    .WLOADN  (1'b0                ), //i
    .RMOVE   (io_rmove            ), //i
    .WMOVE   (1'b0                ), //i
    .RDIR    (io_rdir             ), //i
    .DLLSTEP (dll_1_STEP[7:0]     ), //i
    .WSTEP   (io_wstep[7:0]       ), //i
    .RCLKSEL (io_rclksel[2:0]     ), //i
    .READ    (io_dqs_read[3:0]    ), //i
    .DQSR90  (dQS_1_DQSR90        ), //o
    .WPOINT  (dQS_1_WPOINT[2:0]   ), //o
    .RPOINT  (dQS_1_RPOINT[2:0]   ), //o
    .DQSW0   (dQS_1_DQSW0         ), //o
    .DQSW270 (dQS_1_DQSW270       ), //o
    .RBURST  (dQS_1_RBURST        ), //o
    .RVALID  (dQS_1_RVALID        )  //o
  );
  OSER8_MEM oSER8_MEM_1 (
    .D0    (oSER8_MEM_1_D0      ), //i
    .D1    (oSER8_MEM_1_D1      ), //i
    .D2    (oSER8_MEM_1_D2      ), //i
    .D3    (oSER8_MEM_1_D3      ), //i
    .D4    (oSER8_MEM_1_D4      ), //i
    .D5    (oSER8_MEM_1_D5      ), //i
    .D6    (oSER8_MEM_1_D6      ), //i
    .D7    (oSER8_MEM_1_D7      ), //i
    .TX0   (oSER8_MEM_1_TX0     ), //i
    .TX1   (oSER8_MEM_1_TX1     ), //i
    .TX2   (oSER8_MEM_1_TX2     ), //i
    .TX3   (oSER8_MEM_1_TX3     ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw_0          ), //i
    .RESET (fclkRstArea_rst_dqs0), //i
    .Q0    (oSER8_MEM_1_Q0      ), //o
    .Q1    (oSER8_MEM_1_Q1      )  //o
  );
  IOBUF iOBUF_1 (
    .I   (iOBUF_1_I         ), //i
    .OEN (iOBUF_1_OEN       ), //i
    .O   (iOBUF_1_O         ), //o
    .IO  (io_pad_DDR3_DQS[0])  //~
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_2 (
    .D0    (oSER8_MEM_2_D0      ), //i
    .D1    (oSER8_MEM_2_D1      ), //i
    .D2    (oSER8_MEM_2_D2      ), //i
    .D3    (oSER8_MEM_2_D3      ), //i
    .D4    (oSER8_MEM_2_D4      ), //i
    .D5    (oSER8_MEM_2_D5      ), //i
    .D6    (oSER8_MEM_2_D6      ), //i
    .D7    (oSER8_MEM_2_D7      ), //i
    .TX0   (1'b0                ), //i
    .TX1   (1'b0                ), //i
    .TX2   (1'b0                ), //i
    .TX3   (1'b0                ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_0       ), //i
    .RESET (fclkRstArea_rst_dqs0), //i
    .Q0    (oSER8_MEM_2_Q0      ), //o
    .Q1    (oSER8_MEM_2_Q1      )  //o
  );
  DQS #(
    .DQS_MODE ("X4"   ),
    .HWL      ("false")
  ) dQS_2 (
    .FCLK    (io_fclk             ), //i
    .PCLK    (io_pclk             ), //i
    .DQSIN   (dQS_2_DQSIN         ), //i
    .RESET   (fclkRstArea_rst_dqs1), //i
    .HOLD    (io_dqs_hold_hi      ), //i
    .RLOADN  (io_rloadn           ), //i
    .WLOADN  (1'b0                ), //i
    .RMOVE   (io_rmove            ), //i
    .WMOVE   (1'b0                ), //i
    .RDIR    (io_rdir             ), //i
    .DLLSTEP (dll_1_STEP[7:0]     ), //i
    .WSTEP   (io_wstep[7:0]       ), //i
    .RCLKSEL (io_rclksel[2:0]     ), //i
    .READ    (io_dqs_read_hi[3:0] ), //i
    .DQSR90  (dQS_2_DQSR90        ), //o
    .WPOINT  (dQS_2_WPOINT[2:0]   ), //o
    .RPOINT  (dQS_2_RPOINT[2:0]   ), //o
    .DQSW0   (dQS_2_DQSW0         ), //o
    .DQSW270 (dQS_2_DQSW270       ), //o
    .RBURST  (dQS_2_RBURST        ), //o
    .RVALID  (dQS_2_RVALID        )  //o
  );
  OSER8_MEM oSER8_MEM_3 (
    .D0    (oSER8_MEM_3_D0      ), //i
    .D1    (oSER8_MEM_3_D1      ), //i
    .D2    (oSER8_MEM_3_D2      ), //i
    .D3    (oSER8_MEM_3_D3      ), //i
    .D4    (oSER8_MEM_3_D4      ), //i
    .D5    (oSER8_MEM_3_D5      ), //i
    .D6    (oSER8_MEM_3_D6      ), //i
    .D7    (oSER8_MEM_3_D7      ), //i
    .TX0   (oSER8_MEM_3_TX0     ), //i
    .TX1   (oSER8_MEM_3_TX1     ), //i
    .TX2   (oSER8_MEM_3_TX2     ), //i
    .TX3   (oSER8_MEM_3_TX3     ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw_1          ), //i
    .RESET (fclkRstArea_rst_dqs1), //i
    .Q0    (oSER8_MEM_3_Q0      ), //o
    .Q1    (oSER8_MEM_3_Q1      )  //o
  );
  IOBUF iOBUF_2 (
    .I   (iOBUF_2_I         ), //i
    .OEN (iOBUF_2_OEN       ), //i
    .O   (iOBUF_2_O         ), //o
    .IO  (io_pad_DDR3_DQS[1])  //~
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_4 (
    .D0    (oSER8_MEM_4_D0      ), //i
    .D1    (oSER8_MEM_4_D1      ), //i
    .D2    (oSER8_MEM_4_D2      ), //i
    .D3    (oSER8_MEM_4_D3      ), //i
    .D4    (oSER8_MEM_4_D4      ), //i
    .D5    (oSER8_MEM_4_D5      ), //i
    .D6    (oSER8_MEM_4_D6      ), //i
    .D7    (oSER8_MEM_4_D7      ), //i
    .TX0   (1'b0                ), //i
    .TX1   (1'b0                ), //i
    .TX2   (1'b0                ), //i
    .TX3   (1'b0                ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_1       ), //i
    .RESET (fclkRstArea_rst_dqs1), //i
    .Q0    (oSER8_MEM_4_Q0      ), //o
    .Q1    (oSER8_MEM_4_Q1      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_5 (
    .D0    (oSER8_MEM_5_D0      ), //i
    .D1    (oSER8_MEM_5_D1      ), //i
    .D2    (oSER8_MEM_5_D2      ), //i
    .D3    (oSER8_MEM_5_D3      ), //i
    .D4    (oSER8_MEM_5_D4      ), //i
    .D5    (oSER8_MEM_5_D5      ), //i
    .D6    (oSER8_MEM_5_D6      ), //i
    .D7    (oSER8_MEM_5_D7      ), //i
    .TX0   (oSER8_MEM_5_TX0     ), //i
    .TX1   (oSER8_MEM_5_TX1     ), //i
    .TX2   (oSER8_MEM_5_TX2     ), //i
    .TX3   (oSER8_MEM_5_TX3     ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_0       ), //i
    .RESET (fclkRstArea_rst_dq0a), //i
    .Q0    (oSER8_MEM_5_Q0      ), //o
    .Q1    (oSER8_MEM_5_Q1      )  //o
  );
  IOBUF iOBUF_3 (
    .I   (iOBUF_3_I        ), //i
    .OEN (iOBUF_3_OEN      ), //i
    .O   (iOBUF_3_O        ), //o
    .IO  (io_pad_DDR3_DQ[0])  //~
  );
  IDES8_MEM iDES8_MEM_1 (
    .D     (iDES8_MEM_1_D       ), //i
    .ICLK  (clk_dqsr_0          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq0a), //i
    .WADDR (dqs_waddr_0[2:0]    ), //i
    .RADDR (dqs_raddr_0[2:0]    ), //i
    .Q0    (iDES8_MEM_1_Q0      ), //o
    .Q1    (iDES8_MEM_1_Q1      ), //o
    .Q2    (iDES8_MEM_1_Q2      ), //o
    .Q3    (iDES8_MEM_1_Q3      ), //o
    .Q4    (iDES8_MEM_1_Q4      ), //o
    .Q5    (iDES8_MEM_1_Q5      ), //o
    .Q6    (iDES8_MEM_1_Q6      ), //o
    .Q7    (iDES8_MEM_1_Q7      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_6 (
    .D0    (oSER8_MEM_6_D0      ), //i
    .D1    (oSER8_MEM_6_D1      ), //i
    .D2    (oSER8_MEM_6_D2      ), //i
    .D3    (oSER8_MEM_6_D3      ), //i
    .D4    (oSER8_MEM_6_D4      ), //i
    .D5    (oSER8_MEM_6_D5      ), //i
    .D6    (oSER8_MEM_6_D6      ), //i
    .D7    (oSER8_MEM_6_D7      ), //i
    .TX0   (oSER8_MEM_6_TX0     ), //i
    .TX1   (oSER8_MEM_6_TX1     ), //i
    .TX2   (oSER8_MEM_6_TX2     ), //i
    .TX3   (oSER8_MEM_6_TX3     ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_0       ), //i
    .RESET (fclkRstArea_rst_dq0a), //i
    .Q0    (oSER8_MEM_6_Q0      ), //o
    .Q1    (oSER8_MEM_6_Q1      )  //o
  );
  IOBUF iOBUF_4 (
    .I   (iOBUF_4_I        ), //i
    .OEN (iOBUF_4_OEN      ), //i
    .O   (iOBUF_4_O        ), //o
    .IO  (io_pad_DDR3_DQ[1])  //~
  );
  IDES8_MEM iDES8_MEM_2 (
    .D     (iDES8_MEM_2_D       ), //i
    .ICLK  (clk_dqsr_0          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq0a), //i
    .WADDR (dqs_waddr_0[2:0]    ), //i
    .RADDR (dqs_raddr_0[2:0]    ), //i
    .Q0    (iDES8_MEM_2_Q0      ), //o
    .Q1    (iDES8_MEM_2_Q1      ), //o
    .Q2    (iDES8_MEM_2_Q2      ), //o
    .Q3    (iDES8_MEM_2_Q3      ), //o
    .Q4    (iDES8_MEM_2_Q4      ), //o
    .Q5    (iDES8_MEM_2_Q5      ), //o
    .Q6    (iDES8_MEM_2_Q6      ), //o
    .Q7    (iDES8_MEM_2_Q7      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_7 (
    .D0    (oSER8_MEM_7_D0      ), //i
    .D1    (oSER8_MEM_7_D1      ), //i
    .D2    (oSER8_MEM_7_D2      ), //i
    .D3    (oSER8_MEM_7_D3      ), //i
    .D4    (oSER8_MEM_7_D4      ), //i
    .D5    (oSER8_MEM_7_D5      ), //i
    .D6    (oSER8_MEM_7_D6      ), //i
    .D7    (oSER8_MEM_7_D7      ), //i
    .TX0   (oSER8_MEM_7_TX0     ), //i
    .TX1   (oSER8_MEM_7_TX1     ), //i
    .TX2   (oSER8_MEM_7_TX2     ), //i
    .TX3   (oSER8_MEM_7_TX3     ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_0       ), //i
    .RESET (fclkRstArea_rst_dq0a), //i
    .Q0    (oSER8_MEM_7_Q0      ), //o
    .Q1    (oSER8_MEM_7_Q1      )  //o
  );
  IOBUF iOBUF_5 (
    .I   (iOBUF_5_I        ), //i
    .OEN (iOBUF_5_OEN      ), //i
    .O   (iOBUF_5_O        ), //o
    .IO  (io_pad_DDR3_DQ[2])  //~
  );
  IDES8_MEM iDES8_MEM_3 (
    .D     (iDES8_MEM_3_D       ), //i
    .ICLK  (clk_dqsr_0          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq0a), //i
    .WADDR (dqs_waddr_0[2:0]    ), //i
    .RADDR (dqs_raddr_0[2:0]    ), //i
    .Q0    (iDES8_MEM_3_Q0      ), //o
    .Q1    (iDES8_MEM_3_Q1      ), //o
    .Q2    (iDES8_MEM_3_Q2      ), //o
    .Q3    (iDES8_MEM_3_Q3      ), //o
    .Q4    (iDES8_MEM_3_Q4      ), //o
    .Q5    (iDES8_MEM_3_Q5      ), //o
    .Q6    (iDES8_MEM_3_Q6      ), //o
    .Q7    (iDES8_MEM_3_Q7      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_8 (
    .D0    (oSER8_MEM_8_D0      ), //i
    .D1    (oSER8_MEM_8_D1      ), //i
    .D2    (oSER8_MEM_8_D2      ), //i
    .D3    (oSER8_MEM_8_D3      ), //i
    .D4    (oSER8_MEM_8_D4      ), //i
    .D5    (oSER8_MEM_8_D5      ), //i
    .D6    (oSER8_MEM_8_D6      ), //i
    .D7    (oSER8_MEM_8_D7      ), //i
    .TX0   (oSER8_MEM_8_TX0     ), //i
    .TX1   (oSER8_MEM_8_TX1     ), //i
    .TX2   (oSER8_MEM_8_TX2     ), //i
    .TX3   (oSER8_MEM_8_TX3     ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_0       ), //i
    .RESET (fclkRstArea_rst_dq0a), //i
    .Q0    (oSER8_MEM_8_Q0      ), //o
    .Q1    (oSER8_MEM_8_Q1      )  //o
  );
  IOBUF iOBUF_6 (
    .I   (iOBUF_6_I        ), //i
    .OEN (iOBUF_6_OEN      ), //i
    .O   (iOBUF_6_O        ), //o
    .IO  (io_pad_DDR3_DQ[3])  //~
  );
  IDES8_MEM iDES8_MEM_4 (
    .D     (iDES8_MEM_4_D       ), //i
    .ICLK  (clk_dqsr_0          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq0a), //i
    .WADDR (dqs_waddr_0[2:0]    ), //i
    .RADDR (dqs_raddr_0[2:0]    ), //i
    .Q0    (iDES8_MEM_4_Q0      ), //o
    .Q1    (iDES8_MEM_4_Q1      ), //o
    .Q2    (iDES8_MEM_4_Q2      ), //o
    .Q3    (iDES8_MEM_4_Q3      ), //o
    .Q4    (iDES8_MEM_4_Q4      ), //o
    .Q5    (iDES8_MEM_4_Q5      ), //o
    .Q6    (iDES8_MEM_4_Q6      ), //o
    .Q7    (iDES8_MEM_4_Q7      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_9 (
    .D0    (oSER8_MEM_9_D0      ), //i
    .D1    (oSER8_MEM_9_D1      ), //i
    .D2    (oSER8_MEM_9_D2      ), //i
    .D3    (oSER8_MEM_9_D3      ), //i
    .D4    (oSER8_MEM_9_D4      ), //i
    .D5    (oSER8_MEM_9_D5      ), //i
    .D6    (oSER8_MEM_9_D6      ), //i
    .D7    (oSER8_MEM_9_D7      ), //i
    .TX0   (oSER8_MEM_9_TX0     ), //i
    .TX1   (oSER8_MEM_9_TX1     ), //i
    .TX2   (oSER8_MEM_9_TX2     ), //i
    .TX3   (oSER8_MEM_9_TX3     ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_0       ), //i
    .RESET (fclkRstArea_rst_dq0b), //i
    .Q0    (oSER8_MEM_9_Q0      ), //o
    .Q1    (oSER8_MEM_9_Q1      )  //o
  );
  IOBUF iOBUF_7 (
    .I   (iOBUF_7_I        ), //i
    .OEN (iOBUF_7_OEN      ), //i
    .O   (iOBUF_7_O        ), //o
    .IO  (io_pad_DDR3_DQ[4])  //~
  );
  IDES8_MEM iDES8_MEM_5 (
    .D     (iDES8_MEM_5_D       ), //i
    .ICLK  (clk_dqsr_0          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq0b), //i
    .WADDR (dqs_waddr_0[2:0]    ), //i
    .RADDR (dqs_raddr_0[2:0]    ), //i
    .Q0    (iDES8_MEM_5_Q0      ), //o
    .Q1    (iDES8_MEM_5_Q1      ), //o
    .Q2    (iDES8_MEM_5_Q2      ), //o
    .Q3    (iDES8_MEM_5_Q3      ), //o
    .Q4    (iDES8_MEM_5_Q4      ), //o
    .Q5    (iDES8_MEM_5_Q5      ), //o
    .Q6    (iDES8_MEM_5_Q6      ), //o
    .Q7    (iDES8_MEM_5_Q7      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_10 (
    .D0    (oSER8_MEM_10_D0     ), //i
    .D1    (oSER8_MEM_10_D1     ), //i
    .D2    (oSER8_MEM_10_D2     ), //i
    .D3    (oSER8_MEM_10_D3     ), //i
    .D4    (oSER8_MEM_10_D4     ), //i
    .D5    (oSER8_MEM_10_D5     ), //i
    .D6    (oSER8_MEM_10_D6     ), //i
    .D7    (oSER8_MEM_10_D7     ), //i
    .TX0   (oSER8_MEM_10_TX0    ), //i
    .TX1   (oSER8_MEM_10_TX1    ), //i
    .TX2   (oSER8_MEM_10_TX2    ), //i
    .TX3   (oSER8_MEM_10_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_0       ), //i
    .RESET (fclkRstArea_rst_dq0b), //i
    .Q0    (oSER8_MEM_10_Q0     ), //o
    .Q1    (oSER8_MEM_10_Q1     )  //o
  );
  IOBUF iOBUF_8 (
    .I   (iOBUF_8_I        ), //i
    .OEN (iOBUF_8_OEN      ), //i
    .O   (iOBUF_8_O        ), //o
    .IO  (io_pad_DDR3_DQ[5])  //~
  );
  IDES8_MEM iDES8_MEM_6 (
    .D     (iDES8_MEM_6_D       ), //i
    .ICLK  (clk_dqsr_0          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq0b), //i
    .WADDR (dqs_waddr_0[2:0]    ), //i
    .RADDR (dqs_raddr_0[2:0]    ), //i
    .Q0    (iDES8_MEM_6_Q0      ), //o
    .Q1    (iDES8_MEM_6_Q1      ), //o
    .Q2    (iDES8_MEM_6_Q2      ), //o
    .Q3    (iDES8_MEM_6_Q3      ), //o
    .Q4    (iDES8_MEM_6_Q4      ), //o
    .Q5    (iDES8_MEM_6_Q5      ), //o
    .Q6    (iDES8_MEM_6_Q6      ), //o
    .Q7    (iDES8_MEM_6_Q7      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_11 (
    .D0    (oSER8_MEM_11_D0     ), //i
    .D1    (oSER8_MEM_11_D1     ), //i
    .D2    (oSER8_MEM_11_D2     ), //i
    .D3    (oSER8_MEM_11_D3     ), //i
    .D4    (oSER8_MEM_11_D4     ), //i
    .D5    (oSER8_MEM_11_D5     ), //i
    .D6    (oSER8_MEM_11_D6     ), //i
    .D7    (oSER8_MEM_11_D7     ), //i
    .TX0   (oSER8_MEM_11_TX0    ), //i
    .TX1   (oSER8_MEM_11_TX1    ), //i
    .TX2   (oSER8_MEM_11_TX2    ), //i
    .TX3   (oSER8_MEM_11_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_0       ), //i
    .RESET (fclkRstArea_rst_dq0b), //i
    .Q0    (oSER8_MEM_11_Q0     ), //o
    .Q1    (oSER8_MEM_11_Q1     )  //o
  );
  IOBUF iOBUF_9 (
    .I   (iOBUF_9_I        ), //i
    .OEN (iOBUF_9_OEN      ), //i
    .O   (iOBUF_9_O        ), //o
    .IO  (io_pad_DDR3_DQ[6])  //~
  );
  IDES8_MEM iDES8_MEM_7 (
    .D     (iDES8_MEM_7_D       ), //i
    .ICLK  (clk_dqsr_0          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq0b), //i
    .WADDR (dqs_waddr_0[2:0]    ), //i
    .RADDR (dqs_raddr_0[2:0]    ), //i
    .Q0    (iDES8_MEM_7_Q0      ), //o
    .Q1    (iDES8_MEM_7_Q1      ), //o
    .Q2    (iDES8_MEM_7_Q2      ), //o
    .Q3    (iDES8_MEM_7_Q3      ), //o
    .Q4    (iDES8_MEM_7_Q4      ), //o
    .Q5    (iDES8_MEM_7_Q5      ), //o
    .Q6    (iDES8_MEM_7_Q6      ), //o
    .Q7    (iDES8_MEM_7_Q7      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_12 (
    .D0    (oSER8_MEM_12_D0     ), //i
    .D1    (oSER8_MEM_12_D1     ), //i
    .D2    (oSER8_MEM_12_D2     ), //i
    .D3    (oSER8_MEM_12_D3     ), //i
    .D4    (oSER8_MEM_12_D4     ), //i
    .D5    (oSER8_MEM_12_D5     ), //i
    .D6    (oSER8_MEM_12_D6     ), //i
    .D7    (oSER8_MEM_12_D7     ), //i
    .TX0   (oSER8_MEM_12_TX0    ), //i
    .TX1   (oSER8_MEM_12_TX1    ), //i
    .TX2   (oSER8_MEM_12_TX2    ), //i
    .TX3   (oSER8_MEM_12_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_0       ), //i
    .RESET (fclkRstArea_rst_dq0b), //i
    .Q0    (oSER8_MEM_12_Q0     ), //o
    .Q1    (oSER8_MEM_12_Q1     )  //o
  );
  IOBUF iOBUF_10 (
    .I   (iOBUF_10_I       ), //i
    .OEN (iOBUF_10_OEN     ), //i
    .O   (iOBUF_10_O       ), //o
    .IO  (io_pad_DDR3_DQ[7])  //~
  );
  IDES8_MEM iDES8_MEM_8 (
    .D     (iDES8_MEM_8_D       ), //i
    .ICLK  (clk_dqsr_0          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq0b), //i
    .WADDR (dqs_waddr_0[2:0]    ), //i
    .RADDR (dqs_raddr_0[2:0]    ), //i
    .Q0    (iDES8_MEM_8_Q0      ), //o
    .Q1    (iDES8_MEM_8_Q1      ), //o
    .Q2    (iDES8_MEM_8_Q2      ), //o
    .Q3    (iDES8_MEM_8_Q3      ), //o
    .Q4    (iDES8_MEM_8_Q4      ), //o
    .Q5    (iDES8_MEM_8_Q5      ), //o
    .Q6    (iDES8_MEM_8_Q6      ), //o
    .Q7    (iDES8_MEM_8_Q7      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_13 (
    .D0    (oSER8_MEM_13_D0     ), //i
    .D1    (oSER8_MEM_13_D1     ), //i
    .D2    (oSER8_MEM_13_D2     ), //i
    .D3    (oSER8_MEM_13_D3     ), //i
    .D4    (oSER8_MEM_13_D4     ), //i
    .D5    (oSER8_MEM_13_D5     ), //i
    .D6    (oSER8_MEM_13_D6     ), //i
    .D7    (oSER8_MEM_13_D7     ), //i
    .TX0   (oSER8_MEM_13_TX0    ), //i
    .TX1   (oSER8_MEM_13_TX1    ), //i
    .TX2   (oSER8_MEM_13_TX2    ), //i
    .TX3   (oSER8_MEM_13_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_1       ), //i
    .RESET (fclkRstArea_rst_dq1a), //i
    .Q0    (oSER8_MEM_13_Q0     ), //o
    .Q1    (oSER8_MEM_13_Q1     )  //o
  );
  IOBUF iOBUF_11 (
    .I   (iOBUF_11_I       ), //i
    .OEN (iOBUF_11_OEN     ), //i
    .O   (iOBUF_11_O       ), //o
    .IO  (io_pad_DDR3_DQ[8])  //~
  );
  IDES8_MEM iDES8_MEM_9 (
    .D     (iDES8_MEM_9_D       ), //i
    .ICLK  (clk_dqsr_1          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq1a), //i
    .WADDR (dqs_waddr_1[2:0]    ), //i
    .RADDR (dqs_raddr_1[2:0]    ), //i
    .Q0    (iDES8_MEM_9_Q0      ), //o
    .Q1    (iDES8_MEM_9_Q1      ), //o
    .Q2    (iDES8_MEM_9_Q2      ), //o
    .Q3    (iDES8_MEM_9_Q3      ), //o
    .Q4    (iDES8_MEM_9_Q4      ), //o
    .Q5    (iDES8_MEM_9_Q5      ), //o
    .Q6    (iDES8_MEM_9_Q6      ), //o
    .Q7    (iDES8_MEM_9_Q7      )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_14 (
    .D0    (oSER8_MEM_14_D0     ), //i
    .D1    (oSER8_MEM_14_D1     ), //i
    .D2    (oSER8_MEM_14_D2     ), //i
    .D3    (oSER8_MEM_14_D3     ), //i
    .D4    (oSER8_MEM_14_D4     ), //i
    .D5    (oSER8_MEM_14_D5     ), //i
    .D6    (oSER8_MEM_14_D6     ), //i
    .D7    (oSER8_MEM_14_D7     ), //i
    .TX0   (oSER8_MEM_14_TX0    ), //i
    .TX1   (oSER8_MEM_14_TX1    ), //i
    .TX2   (oSER8_MEM_14_TX2    ), //i
    .TX3   (oSER8_MEM_14_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_1       ), //i
    .RESET (fclkRstArea_rst_dq1a), //i
    .Q0    (oSER8_MEM_14_Q0     ), //o
    .Q1    (oSER8_MEM_14_Q1     )  //o
  );
  IOBUF iOBUF_12 (
    .I   (iOBUF_12_I       ), //i
    .OEN (iOBUF_12_OEN     ), //i
    .O   (iOBUF_12_O       ), //o
    .IO  (io_pad_DDR3_DQ[9])  //~
  );
  IDES8_MEM iDES8_MEM_10 (
    .D     (iDES8_MEM_10_D      ), //i
    .ICLK  (clk_dqsr_1          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq1a), //i
    .WADDR (dqs_waddr_1[2:0]    ), //i
    .RADDR (dqs_raddr_1[2:0]    ), //i
    .Q0    (iDES8_MEM_10_Q0     ), //o
    .Q1    (iDES8_MEM_10_Q1     ), //o
    .Q2    (iDES8_MEM_10_Q2     ), //o
    .Q3    (iDES8_MEM_10_Q3     ), //o
    .Q4    (iDES8_MEM_10_Q4     ), //o
    .Q5    (iDES8_MEM_10_Q5     ), //o
    .Q6    (iDES8_MEM_10_Q6     ), //o
    .Q7    (iDES8_MEM_10_Q7     )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_15 (
    .D0    (oSER8_MEM_15_D0     ), //i
    .D1    (oSER8_MEM_15_D1     ), //i
    .D2    (oSER8_MEM_15_D2     ), //i
    .D3    (oSER8_MEM_15_D3     ), //i
    .D4    (oSER8_MEM_15_D4     ), //i
    .D5    (oSER8_MEM_15_D5     ), //i
    .D6    (oSER8_MEM_15_D6     ), //i
    .D7    (oSER8_MEM_15_D7     ), //i
    .TX0   (oSER8_MEM_15_TX0    ), //i
    .TX1   (oSER8_MEM_15_TX1    ), //i
    .TX2   (oSER8_MEM_15_TX2    ), //i
    .TX3   (oSER8_MEM_15_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_1       ), //i
    .RESET (fclkRstArea_rst_dq1a), //i
    .Q0    (oSER8_MEM_15_Q0     ), //o
    .Q1    (oSER8_MEM_15_Q1     )  //o
  );
  IOBUF iOBUF_13 (
    .I   (iOBUF_13_I        ), //i
    .OEN (iOBUF_13_OEN      ), //i
    .O   (iOBUF_13_O        ), //o
    .IO  (io_pad_DDR3_DQ[10])  //~
  );
  IDES8_MEM iDES8_MEM_11 (
    .D     (iDES8_MEM_11_D      ), //i
    .ICLK  (clk_dqsr_1          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq1a), //i
    .WADDR (dqs_waddr_1[2:0]    ), //i
    .RADDR (dqs_raddr_1[2:0]    ), //i
    .Q0    (iDES8_MEM_11_Q0     ), //o
    .Q1    (iDES8_MEM_11_Q1     ), //o
    .Q2    (iDES8_MEM_11_Q2     ), //o
    .Q3    (iDES8_MEM_11_Q3     ), //o
    .Q4    (iDES8_MEM_11_Q4     ), //o
    .Q5    (iDES8_MEM_11_Q5     ), //o
    .Q6    (iDES8_MEM_11_Q6     ), //o
    .Q7    (iDES8_MEM_11_Q7     )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_16 (
    .D0    (oSER8_MEM_16_D0     ), //i
    .D1    (oSER8_MEM_16_D1     ), //i
    .D2    (oSER8_MEM_16_D2     ), //i
    .D3    (oSER8_MEM_16_D3     ), //i
    .D4    (oSER8_MEM_16_D4     ), //i
    .D5    (oSER8_MEM_16_D5     ), //i
    .D6    (oSER8_MEM_16_D6     ), //i
    .D7    (oSER8_MEM_16_D7     ), //i
    .TX0   (oSER8_MEM_16_TX0    ), //i
    .TX1   (oSER8_MEM_16_TX1    ), //i
    .TX2   (oSER8_MEM_16_TX2    ), //i
    .TX3   (oSER8_MEM_16_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_1       ), //i
    .RESET (fclkRstArea_rst_dq1a), //i
    .Q0    (oSER8_MEM_16_Q0     ), //o
    .Q1    (oSER8_MEM_16_Q1     )  //o
  );
  IOBUF iOBUF_14 (
    .I   (iOBUF_14_I        ), //i
    .OEN (iOBUF_14_OEN      ), //i
    .O   (iOBUF_14_O        ), //o
    .IO  (io_pad_DDR3_DQ[11])  //~
  );
  IDES8_MEM iDES8_MEM_12 (
    .D     (iDES8_MEM_12_D      ), //i
    .ICLK  (clk_dqsr_1          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq1a), //i
    .WADDR (dqs_waddr_1[2:0]    ), //i
    .RADDR (dqs_raddr_1[2:0]    ), //i
    .Q0    (iDES8_MEM_12_Q0     ), //o
    .Q1    (iDES8_MEM_12_Q1     ), //o
    .Q2    (iDES8_MEM_12_Q2     ), //o
    .Q3    (iDES8_MEM_12_Q3     ), //o
    .Q4    (iDES8_MEM_12_Q4     ), //o
    .Q5    (iDES8_MEM_12_Q5     ), //o
    .Q6    (iDES8_MEM_12_Q6     ), //o
    .Q7    (iDES8_MEM_12_Q7     )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_17 (
    .D0    (oSER8_MEM_17_D0     ), //i
    .D1    (oSER8_MEM_17_D1     ), //i
    .D2    (oSER8_MEM_17_D2     ), //i
    .D3    (oSER8_MEM_17_D3     ), //i
    .D4    (oSER8_MEM_17_D4     ), //i
    .D5    (oSER8_MEM_17_D5     ), //i
    .D6    (oSER8_MEM_17_D6     ), //i
    .D7    (oSER8_MEM_17_D7     ), //i
    .TX0   (oSER8_MEM_17_TX0    ), //i
    .TX1   (oSER8_MEM_17_TX1    ), //i
    .TX2   (oSER8_MEM_17_TX2    ), //i
    .TX3   (oSER8_MEM_17_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_1       ), //i
    .RESET (fclkRstArea_rst_dq1b), //i
    .Q0    (oSER8_MEM_17_Q0     ), //o
    .Q1    (oSER8_MEM_17_Q1     )  //o
  );
  IOBUF iOBUF_15 (
    .I   (iOBUF_15_I        ), //i
    .OEN (iOBUF_15_OEN      ), //i
    .O   (iOBUF_15_O        ), //o
    .IO  (io_pad_DDR3_DQ[12])  //~
  );
  IDES8_MEM iDES8_MEM_13 (
    .D     (iDES8_MEM_13_D      ), //i
    .ICLK  (clk_dqsr_1          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq1b), //i
    .WADDR (dqs_waddr_1[2:0]    ), //i
    .RADDR (dqs_raddr_1[2:0]    ), //i
    .Q0    (iDES8_MEM_13_Q0     ), //o
    .Q1    (iDES8_MEM_13_Q1     ), //o
    .Q2    (iDES8_MEM_13_Q2     ), //o
    .Q3    (iDES8_MEM_13_Q3     ), //o
    .Q4    (iDES8_MEM_13_Q4     ), //o
    .Q5    (iDES8_MEM_13_Q5     ), //o
    .Q6    (iDES8_MEM_13_Q6     ), //o
    .Q7    (iDES8_MEM_13_Q7     )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_18 (
    .D0    (oSER8_MEM_18_D0     ), //i
    .D1    (oSER8_MEM_18_D1     ), //i
    .D2    (oSER8_MEM_18_D2     ), //i
    .D3    (oSER8_MEM_18_D3     ), //i
    .D4    (oSER8_MEM_18_D4     ), //i
    .D5    (oSER8_MEM_18_D5     ), //i
    .D6    (oSER8_MEM_18_D6     ), //i
    .D7    (oSER8_MEM_18_D7     ), //i
    .TX0   (oSER8_MEM_18_TX0    ), //i
    .TX1   (oSER8_MEM_18_TX1    ), //i
    .TX2   (oSER8_MEM_18_TX2    ), //i
    .TX3   (oSER8_MEM_18_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_1       ), //i
    .RESET (fclkRstArea_rst_dq1b), //i
    .Q0    (oSER8_MEM_18_Q0     ), //o
    .Q1    (oSER8_MEM_18_Q1     )  //o
  );
  IOBUF iOBUF_16 (
    .I   (iOBUF_16_I        ), //i
    .OEN (iOBUF_16_OEN      ), //i
    .O   (iOBUF_16_O        ), //o
    .IO  (io_pad_DDR3_DQ[13])  //~
  );
  IDES8_MEM iDES8_MEM_14 (
    .D     (iDES8_MEM_14_D      ), //i
    .ICLK  (clk_dqsr_1          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq1b), //i
    .WADDR (dqs_waddr_1[2:0]    ), //i
    .RADDR (dqs_raddr_1[2:0]    ), //i
    .Q0    (iDES8_MEM_14_Q0     ), //o
    .Q1    (iDES8_MEM_14_Q1     ), //o
    .Q2    (iDES8_MEM_14_Q2     ), //o
    .Q3    (iDES8_MEM_14_Q3     ), //o
    .Q4    (iDES8_MEM_14_Q4     ), //o
    .Q5    (iDES8_MEM_14_Q5     ), //o
    .Q6    (iDES8_MEM_14_Q6     ), //o
    .Q7    (iDES8_MEM_14_Q7     )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_19 (
    .D0    (oSER8_MEM_19_D0     ), //i
    .D1    (oSER8_MEM_19_D1     ), //i
    .D2    (oSER8_MEM_19_D2     ), //i
    .D3    (oSER8_MEM_19_D3     ), //i
    .D4    (oSER8_MEM_19_D4     ), //i
    .D5    (oSER8_MEM_19_D5     ), //i
    .D6    (oSER8_MEM_19_D6     ), //i
    .D7    (oSER8_MEM_19_D7     ), //i
    .TX0   (oSER8_MEM_19_TX0    ), //i
    .TX1   (oSER8_MEM_19_TX1    ), //i
    .TX2   (oSER8_MEM_19_TX2    ), //i
    .TX3   (oSER8_MEM_19_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_1       ), //i
    .RESET (fclkRstArea_rst_dq1b), //i
    .Q0    (oSER8_MEM_19_Q0     ), //o
    .Q1    (oSER8_MEM_19_Q1     )  //o
  );
  IOBUF iOBUF_17 (
    .I   (iOBUF_17_I        ), //i
    .OEN (iOBUF_17_OEN      ), //i
    .O   (iOBUF_17_O        ), //o
    .IO  (io_pad_DDR3_DQ[14])  //~
  );
  IDES8_MEM iDES8_MEM_15 (
    .D     (iDES8_MEM_15_D      ), //i
    .ICLK  (clk_dqsr_1          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq1b), //i
    .WADDR (dqs_waddr_1[2:0]    ), //i
    .RADDR (dqs_raddr_1[2:0]    ), //i
    .Q0    (iDES8_MEM_15_Q0     ), //o
    .Q1    (iDES8_MEM_15_Q1     ), //o
    .Q2    (iDES8_MEM_15_Q2     ), //o
    .Q3    (iDES8_MEM_15_Q3     ), //o
    .Q4    (iDES8_MEM_15_Q4     ), //o
    .Q5    (iDES8_MEM_15_Q5     ), //o
    .Q6    (iDES8_MEM_15_Q6     ), //o
    .Q7    (iDES8_MEM_15_Q7     )  //o
  );
  OSER8_MEM #(
    .TCLK_SOURCE ("DQSW270")
  ) oSER8_MEM_20 (
    .D0    (oSER8_MEM_20_D0     ), //i
    .D1    (oSER8_MEM_20_D1     ), //i
    .D2    (oSER8_MEM_20_D2     ), //i
    .D3    (oSER8_MEM_20_D3     ), //i
    .D4    (oSER8_MEM_20_D4     ), //i
    .D5    (oSER8_MEM_20_D5     ), //i
    .D6    (oSER8_MEM_20_D6     ), //i
    .D7    (oSER8_MEM_20_D7     ), //i
    .TX0   (oSER8_MEM_20_TX0    ), //i
    .TX1   (oSER8_MEM_20_TX1    ), //i
    .TX2   (oSER8_MEM_20_TX2    ), //i
    .TX3   (oSER8_MEM_20_TX3    ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .TCLK  (clk_dqsw270_1       ), //i
    .RESET (fclkRstArea_rst_dq1b), //i
    .Q0    (oSER8_MEM_20_Q0     ), //o
    .Q1    (oSER8_MEM_20_Q1     )  //o
  );
  IOBUF iOBUF_18 (
    .I   (iOBUF_18_I        ), //i
    .OEN (iOBUF_18_OEN      ), //i
    .O   (iOBUF_18_O        ), //o
    .IO  (io_pad_DDR3_DQ[15])  //~
  );
  IDES8_MEM iDES8_MEM_16 (
    .D     (iDES8_MEM_16_D      ), //i
    .ICLK  (clk_dqsr_1          ), //i
    .FCLK  (io_fclk             ), //i
    .PCLK  (io_pclk             ), //i
    .CALIB (1'b0                ), //i
    .RESET (fclkRstArea_rst_dq1b), //i
    .WADDR (dqs_waddr_1[2:0]    ), //i
    .RADDR (dqs_raddr_1[2:0]    ), //i
    .Q0    (iDES8_MEM_16_Q0     ), //o
    .Q1    (iDES8_MEM_16_Q1     ), //o
    .Q2    (iDES8_MEM_16_Q2     ), //o
    .Q3    (iDES8_MEM_16_Q3     ), //o
    .Q4    (iDES8_MEM_16_Q4     ), //o
    .Q5    (iDES8_MEM_16_Q5     ), //o
    .Q6    (iDES8_MEM_16_Q6     ), //o
    .Q7    (iDES8_MEM_16_Q7     )  //o
  );
  OSER8 oSER8_1 (
    .D0    (io_nRAS_0            ), //i
    .D1    (io_nRAS_0            ), //i
    .D2    (io_nRAS_1            ), //i
    .D3    (io_nRAS_1            ), //i
    .D4    (io_nRAS_2            ), //i
    .D5    (io_nRAS_2            ), //i
    .D6    (io_nRAS_3            ), //i
    .D7    (io_nRAS_3            ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_1_Q0           ), //o
    .Q1    (oSER8_1_Q1           )  //o
  );
  OSER8 oSER8_2 (
    .D0    (io_nCAS_0            ), //i
    .D1    (io_nCAS_0            ), //i
    .D2    (io_nCAS_1            ), //i
    .D3    (io_nCAS_1            ), //i
    .D4    (io_nCAS_2            ), //i
    .D5    (io_nCAS_2            ), //i
    .D6    (io_nCAS_3            ), //i
    .D7    (io_nCAS_3            ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_2_Q0           ), //o
    .Q1    (oSER8_2_Q1           )  //o
  );
  OSER8 oSER8_3 (
    .D0    (io_nWE_0             ), //i
    .D1    (io_nWE_0             ), //i
    .D2    (io_nWE_1             ), //i
    .D3    (io_nWE_1             ), //i
    .D4    (io_nWE_2             ), //i
    .D5    (io_nWE_2             ), //i
    .D6    (io_nWE_3             ), //i
    .D7    (io_nWE_3             ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_3_Q0           ), //o
    .Q1    (oSER8_3_Q1           )  //o
  );
  OSER8 oSER8_4 (
    .D0    (oSER8_4_D0           ), //i
    .D1    (oSER8_4_D1           ), //i
    .D2    (oSER8_4_D2           ), //i
    .D3    (oSER8_4_D3           ), //i
    .D4    (oSER8_4_D4           ), //i
    .D5    (oSER8_4_D5           ), //i
    .D6    (oSER8_4_D6           ), //i
    .D7    (oSER8_4_D7           ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_4_Q0           ), //o
    .Q1    (oSER8_4_Q1           )  //o
  );
  OSER8 oSER8_5 (
    .D0    (oSER8_5_D0           ), //i
    .D1    (oSER8_5_D1           ), //i
    .D2    (oSER8_5_D2           ), //i
    .D3    (oSER8_5_D3           ), //i
    .D4    (oSER8_5_D4           ), //i
    .D5    (oSER8_5_D5           ), //i
    .D6    (oSER8_5_D6           ), //i
    .D7    (oSER8_5_D7           ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_5_Q0           ), //o
    .Q1    (oSER8_5_Q1           )  //o
  );
  OSER8 oSER8_6 (
    .D0    (oSER8_6_D0           ), //i
    .D1    (oSER8_6_D1           ), //i
    .D2    (oSER8_6_D2           ), //i
    .D3    (oSER8_6_D3           ), //i
    .D4    (oSER8_6_D4           ), //i
    .D5    (oSER8_6_D5           ), //i
    .D6    (oSER8_6_D6           ), //i
    .D7    (oSER8_6_D7           ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_6_Q0           ), //o
    .Q1    (oSER8_6_Q1           )  //o
  );
  OSER8 oSER8_7 (
    .D0    (oSER8_7_D0           ), //i
    .D1    (oSER8_7_D1           ), //i
    .D2    (oSER8_7_D2           ), //i
    .D3    (oSER8_7_D3           ), //i
    .D4    (oSER8_7_D4           ), //i
    .D5    (oSER8_7_D5           ), //i
    .D6    (oSER8_7_D6           ), //i
    .D7    (oSER8_7_D7           ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_7_Q0           ), //o
    .Q1    (oSER8_7_Q1           )  //o
  );
  OSER8 oSER8_8 (
    .D0    (oSER8_8_D0           ), //i
    .D1    (oSER8_8_D1           ), //i
    .D2    (oSER8_8_D2           ), //i
    .D3    (oSER8_8_D3           ), //i
    .D4    (oSER8_8_D4           ), //i
    .D5    (oSER8_8_D5           ), //i
    .D6    (oSER8_8_D6           ), //i
    .D7    (oSER8_8_D7           ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_8_Q0           ), //o
    .Q1    (oSER8_8_Q1           )  //o
  );
  OSER8 oSER8_9 (
    .D0    (oSER8_9_D0           ), //i
    .D1    (oSER8_9_D1           ), //i
    .D2    (oSER8_9_D2           ), //i
    .D3    (oSER8_9_D3           ), //i
    .D4    (oSER8_9_D4           ), //i
    .D5    (oSER8_9_D5           ), //i
    .D6    (oSER8_9_D6           ), //i
    .D7    (oSER8_9_D7           ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_9_Q0           ), //o
    .Q1    (oSER8_9_Q1           )  //o
  );
  OSER8 oSER8_10 (
    .D0    (oSER8_10_D0          ), //i
    .D1    (oSER8_10_D1          ), //i
    .D2    (oSER8_10_D2          ), //i
    .D3    (oSER8_10_D3          ), //i
    .D4    (oSER8_10_D4          ), //i
    .D5    (oSER8_10_D5          ), //i
    .D6    (oSER8_10_D6          ), //i
    .D7    (oSER8_10_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_a), //i
    .Q0    (oSER8_10_Q0          ), //o
    .Q1    (oSER8_10_Q1          )  //o
  );
  OSER8 oSER8_11 (
    .D0    (oSER8_11_D0          ), //i
    .D1    (oSER8_11_D1          ), //i
    .D2    (oSER8_11_D2          ), //i
    .D3    (oSER8_11_D3          ), //i
    .D4    (oSER8_11_D4          ), //i
    .D5    (oSER8_11_D5          ), //i
    .D6    (oSER8_11_D6          ), //i
    .D7    (oSER8_11_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_11_Q0          ), //o
    .Q1    (oSER8_11_Q1          )  //o
  );
  OSER8 oSER8_12 (
    .D0    (oSER8_12_D0          ), //i
    .D1    (oSER8_12_D1          ), //i
    .D2    (oSER8_12_D2          ), //i
    .D3    (oSER8_12_D3          ), //i
    .D4    (oSER8_12_D4          ), //i
    .D5    (oSER8_12_D5          ), //i
    .D6    (oSER8_12_D6          ), //i
    .D7    (oSER8_12_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_12_Q0          ), //o
    .Q1    (oSER8_12_Q1          )  //o
  );
  OSER8 oSER8_13 (
    .D0    (oSER8_13_D0          ), //i
    .D1    (oSER8_13_D1          ), //i
    .D2    (oSER8_13_D2          ), //i
    .D3    (oSER8_13_D3          ), //i
    .D4    (oSER8_13_D4          ), //i
    .D5    (oSER8_13_D5          ), //i
    .D6    (oSER8_13_D6          ), //i
    .D7    (oSER8_13_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_13_Q0          ), //o
    .Q1    (oSER8_13_Q1          )  //o
  );
  OSER8 oSER8_14 (
    .D0    (oSER8_14_D0          ), //i
    .D1    (oSER8_14_D1          ), //i
    .D2    (oSER8_14_D2          ), //i
    .D3    (oSER8_14_D3          ), //i
    .D4    (oSER8_14_D4          ), //i
    .D5    (oSER8_14_D5          ), //i
    .D6    (oSER8_14_D6          ), //i
    .D7    (oSER8_14_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_14_Q0          ), //o
    .Q1    (oSER8_14_Q1          )  //o
  );
  OSER8 oSER8_15 (
    .D0    (oSER8_15_D0          ), //i
    .D1    (oSER8_15_D1          ), //i
    .D2    (oSER8_15_D2          ), //i
    .D3    (oSER8_15_D3          ), //i
    .D4    (oSER8_15_D4          ), //i
    .D5    (oSER8_15_D5          ), //i
    .D6    (oSER8_15_D6          ), //i
    .D7    (oSER8_15_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_15_Q0          ), //o
    .Q1    (oSER8_15_Q1          )  //o
  );
  OSER8 oSER8_16 (
    .D0    (oSER8_16_D0          ), //i
    .D1    (oSER8_16_D1          ), //i
    .D2    (oSER8_16_D2          ), //i
    .D3    (oSER8_16_D3          ), //i
    .D4    (oSER8_16_D4          ), //i
    .D5    (oSER8_16_D5          ), //i
    .D6    (oSER8_16_D6          ), //i
    .D7    (oSER8_16_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_16_Q0          ), //o
    .Q1    (oSER8_16_Q1          )  //o
  );
  OSER8 oSER8_17 (
    .D0    (oSER8_17_D0          ), //i
    .D1    (oSER8_17_D1          ), //i
    .D2    (oSER8_17_D2          ), //i
    .D3    (oSER8_17_D3          ), //i
    .D4    (oSER8_17_D4          ), //i
    .D5    (oSER8_17_D5          ), //i
    .D6    (oSER8_17_D6          ), //i
    .D7    (oSER8_17_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_17_Q0          ), //o
    .Q1    (oSER8_17_Q1          )  //o
  );
  OSER8 oSER8_18 (
    .D0    (oSER8_18_D0          ), //i
    .D1    (oSER8_18_D1          ), //i
    .D2    (oSER8_18_D2          ), //i
    .D3    (oSER8_18_D3          ), //i
    .D4    (oSER8_18_D4          ), //i
    .D5    (oSER8_18_D5          ), //i
    .D6    (oSER8_18_D6          ), //i
    .D7    (oSER8_18_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_18_Q0          ), //o
    .Q1    (oSER8_18_Q1          )  //o
  );
  OSER8 oSER8_19 (
    .D0    (oSER8_19_D0          ), //i
    .D1    (oSER8_19_D1          ), //i
    .D2    (oSER8_19_D2          ), //i
    .D3    (oSER8_19_D3          ), //i
    .D4    (oSER8_19_D4          ), //i
    .D5    (oSER8_19_D5          ), //i
    .D6    (oSER8_19_D6          ), //i
    .D7    (oSER8_19_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_19_Q0          ), //o
    .Q1    (oSER8_19_Q1          )  //o
  );
  OSER8 oSER8_20 (
    .D0    (oSER8_20_D0          ), //i
    .D1    (oSER8_20_D1          ), //i
    .D2    (oSER8_20_D2          ), //i
    .D3    (oSER8_20_D3          ), //i
    .D4    (oSER8_20_D4          ), //i
    .D5    (oSER8_20_D5          ), //i
    .D6    (oSER8_20_D6          ), //i
    .D7    (oSER8_20_D7          ), //i
    .TX0   (1'b0                 ), //i
    .TX1   (1'b0                 ), //i
    .TX2   (1'b0                 ), //i
    .TX3   (1'b0                 ), //i
    .FCLK  (io_fclk              ), //i
    .PCLK  (io_pclk              ), //i
    .RESET (fclkRstArea_rst_cmd_b), //i
    .Q0    (oSER8_20_Q0          ), //o
    .Q1    (oSER8_20_Q1          )  //o
  );
  assign dll_1_RESET = (! io_resetn);
  assign io_dlllock = dll_1_LOCK;
  assign raw_rst_n = (io_resetn && dll_1_LOCK);
  assign _zz_1 = (! raw_rst_n);
  assign when_GowinDdr3Phy_l95 = (pclkRstArea_holdCnt != 4'b1111);
  assign _zz_2 = (! raw_rst_n);
  assign _zz_3 = (! raw_rst_n);
  assign _zz_4 = (! raw_rst_n);
  assign io_rst_lock_n = pclkRstArea_rst_pclk_n;
  assign io_pad_DDR3_nRESET = (pclkRstArea_rst_pclk_n && io_resetn_delay);
  assign io_pad_DDR3_ODT = 1'b1;
  assign io_pad_DDR3_CK = io_ck;
  assign io_pad_DDR3_nCS = 1'b0;
  assign io_pad_DDR3_CKE = io_CKE;
  assign dQS_1_DQSIN = dqs_pad_in[0];
  assign clk_dqsr_0 = dQS_1_DQSR90;
  assign dqs_waddr_0 = dQS_1_WPOINT;
  assign dqs_raddr_0 = dQS_1_RPOINT;
  assign clk_dqsw_0 = dQS_1_DQSW0;
  assign clk_dqsw270_0 = dQS_1_DQSW270;
  always @(*) begin
    rburst[0] = dQS_1_RBURST;
    rburst[1] = dQS_2_RBURST;
  end

  always @(*) begin
    rvalid[0] = dQS_1_RVALID;
    rvalid[1] = dQS_2_RVALID;
  end

  assign oSER8_MEM_1_D0 = io_dqs_out[0];
  assign oSER8_MEM_1_D1 = io_dqs_out[1];
  assign oSER8_MEM_1_D2 = io_dqs_out[2];
  assign oSER8_MEM_1_D3 = io_dqs_out[3];
  assign oSER8_MEM_1_D4 = io_dqs_out[4];
  assign oSER8_MEM_1_D5 = io_dqs_out[5];
  assign oSER8_MEM_1_D6 = io_dqs_out[6];
  assign oSER8_MEM_1_D7 = io_dqs_out[7];
  assign oSER8_MEM_1_TX0 = io_dqs_oen[0];
  assign oSER8_MEM_1_TX1 = io_dqs_oen[1];
  assign oSER8_MEM_1_TX2 = io_dqs_oen[2];
  assign oSER8_MEM_1_TX3 = io_dqs_oen[3];
  always @(*) begin
    dqs_buf[0] = oSER8_MEM_1_Q0;
    dqs_buf[1] = oSER8_MEM_3_Q0;
  end

  always @(*) begin
    dqs_buf_oen[0] = oSER8_MEM_1_Q1;
    dqs_buf_oen[1] = oSER8_MEM_3_Q1;
  end

  assign iOBUF_1_I = dqs_buf[0];
  assign iOBUF_1_OEN = dqs_buf_oen[0];
  always @(*) begin
    dqs_pad_in[0] = iOBUF_1_O;
    dqs_pad_in[1] = iOBUF_2_O;
  end

  assign oSER8_MEM_2_D0 = io_dm_out_0[0];
  assign oSER8_MEM_2_D1 = io_dm_out_1[0];
  assign oSER8_MEM_2_D2 = io_dm_out_2[0];
  assign oSER8_MEM_2_D3 = io_dm_out_3[0];
  assign oSER8_MEM_2_D4 = io_dm_out_4[0];
  assign oSER8_MEM_2_D5 = io_dm_out_5[0];
  assign oSER8_MEM_2_D6 = io_dm_out_6[0];
  assign oSER8_MEM_2_D7 = io_dm_out_7[0];
  always @(*) begin
    io_pad_DDR3_DM[0] = oSER8_MEM_2_Q0;
    io_pad_DDR3_DM[1] = oSER8_MEM_4_Q0;
  end

  assign dQS_2_DQSIN = dqs_pad_in[1];
  assign clk_dqsr_1 = dQS_2_DQSR90;
  assign dqs_waddr_1 = dQS_2_WPOINT;
  assign dqs_raddr_1 = dQS_2_RPOINT;
  assign clk_dqsw_1 = dQS_2_DQSW0;
  assign clk_dqsw270_1 = dQS_2_DQSW270;
  assign oSER8_MEM_3_D0 = io_dqs_out[0];
  assign oSER8_MEM_3_D1 = io_dqs_out[1];
  assign oSER8_MEM_3_D2 = io_dqs_out[2];
  assign oSER8_MEM_3_D3 = io_dqs_out[3];
  assign oSER8_MEM_3_D4 = io_dqs_out[4];
  assign oSER8_MEM_3_D5 = io_dqs_out[5];
  assign oSER8_MEM_3_D6 = io_dqs_out[6];
  assign oSER8_MEM_3_D7 = io_dqs_out[7];
  assign oSER8_MEM_3_TX0 = io_dqs_oen[0];
  assign oSER8_MEM_3_TX1 = io_dqs_oen[1];
  assign oSER8_MEM_3_TX2 = io_dqs_oen[2];
  assign oSER8_MEM_3_TX3 = io_dqs_oen[3];
  assign iOBUF_2_I = dqs_buf[1];
  assign iOBUF_2_OEN = dqs_buf_oen[1];
  assign oSER8_MEM_4_D0 = io_dm_out_0[1];
  assign oSER8_MEM_4_D1 = io_dm_out_1[1];
  assign oSER8_MEM_4_D2 = io_dm_out_2[1];
  assign oSER8_MEM_4_D3 = io_dm_out_3[1];
  assign oSER8_MEM_4_D4 = io_dm_out_4[1];
  assign oSER8_MEM_4_D5 = io_dm_out_5[1];
  assign oSER8_MEM_4_D6 = io_dm_out_6[1];
  assign oSER8_MEM_4_D7 = io_dm_out_7[1];
  assign io_rburst = rburst;
  assign io_rvalid = rvalid;
  assign io_wpoint_0 = dqs_waddr_0;
  assign io_wpoint_1 = dqs_waddr_1;
  assign io_rpoint_0 = dqs_raddr_0;
  assign io_rpoint_1 = dqs_raddr_1;
  assign oSER8_MEM_5_D0 = io_dq_out_0[0];
  assign oSER8_MEM_5_D1 = io_dq_out_1[0];
  assign oSER8_MEM_5_D2 = io_dq_out_2[0];
  assign oSER8_MEM_5_D3 = io_dq_out_3[0];
  assign oSER8_MEM_5_D4 = io_dq_out_4[0];
  assign oSER8_MEM_5_D5 = io_dq_out_5[0];
  assign oSER8_MEM_5_D6 = io_dq_out_6[0];
  assign oSER8_MEM_5_D7 = io_dq_out_7[0];
  assign oSER8_MEM_5_TX0 = io_dq_oen[0];
  assign oSER8_MEM_5_TX1 = io_dq_oen[1];
  assign oSER8_MEM_5_TX2 = io_dq_oen[2];
  assign oSER8_MEM_5_TX3 = io_dq_oen[3];
  always @(*) begin
    dq_buf[0] = oSER8_MEM_5_Q0;
    dq_buf[1] = oSER8_MEM_6_Q0;
    dq_buf[2] = oSER8_MEM_7_Q0;
    dq_buf[3] = oSER8_MEM_8_Q0;
    dq_buf[4] = oSER8_MEM_9_Q0;
    dq_buf[5] = oSER8_MEM_10_Q0;
    dq_buf[6] = oSER8_MEM_11_Q0;
    dq_buf[7] = oSER8_MEM_12_Q0;
    dq_buf[8] = oSER8_MEM_13_Q0;
    dq_buf[9] = oSER8_MEM_14_Q0;
    dq_buf[10] = oSER8_MEM_15_Q0;
    dq_buf[11] = oSER8_MEM_16_Q0;
    dq_buf[12] = oSER8_MEM_17_Q0;
    dq_buf[13] = oSER8_MEM_18_Q0;
    dq_buf[14] = oSER8_MEM_19_Q0;
    dq_buf[15] = oSER8_MEM_20_Q0;
  end

  always @(*) begin
    dq_buf_oen[0] = oSER8_MEM_5_Q1;
    dq_buf_oen[1] = oSER8_MEM_6_Q1;
    dq_buf_oen[2] = oSER8_MEM_7_Q1;
    dq_buf_oen[3] = oSER8_MEM_8_Q1;
    dq_buf_oen[4] = oSER8_MEM_9_Q1;
    dq_buf_oen[5] = oSER8_MEM_10_Q1;
    dq_buf_oen[6] = oSER8_MEM_11_Q1;
    dq_buf_oen[7] = oSER8_MEM_12_Q1;
    dq_buf_oen[8] = oSER8_MEM_13_Q1;
    dq_buf_oen[9] = oSER8_MEM_14_Q1;
    dq_buf_oen[10] = oSER8_MEM_15_Q1;
    dq_buf_oen[11] = oSER8_MEM_16_Q1;
    dq_buf_oen[12] = oSER8_MEM_17_Q1;
    dq_buf_oen[13] = oSER8_MEM_18_Q1;
    dq_buf_oen[14] = oSER8_MEM_19_Q1;
    dq_buf_oen[15] = oSER8_MEM_20_Q1;
  end

  assign iOBUF_3_I = dq_buf[0];
  assign iOBUF_3_OEN = dq_buf_oen[0];
  always @(*) begin
    dq_pad_in[0] = iOBUF_3_O;
    dq_pad_in[1] = iOBUF_4_O;
    dq_pad_in[2] = iOBUF_5_O;
    dq_pad_in[3] = iOBUF_6_O;
    dq_pad_in[4] = iOBUF_7_O;
    dq_pad_in[5] = iOBUF_8_O;
    dq_pad_in[6] = iOBUF_9_O;
    dq_pad_in[7] = iOBUF_10_O;
    dq_pad_in[8] = iOBUF_11_O;
    dq_pad_in[9] = iOBUF_12_O;
    dq_pad_in[10] = iOBUF_13_O;
    dq_pad_in[11] = iOBUF_14_O;
    dq_pad_in[12] = iOBUF_15_O;
    dq_pad_in[13] = iOBUF_16_O;
    dq_pad_in[14] = iOBUF_17_O;
    dq_pad_in[15] = iOBUF_18_O;
  end

  assign iDES8_MEM_1_D = dq_pad_in[0];
  always @(*) begin
    io_dq_in_0[0] = iDES8_MEM_1_Q0;
    io_dq_in_0[1] = iDES8_MEM_2_Q0;
    io_dq_in_0[2] = iDES8_MEM_3_Q0;
    io_dq_in_0[3] = iDES8_MEM_4_Q0;
    io_dq_in_0[4] = iDES8_MEM_5_Q0;
    io_dq_in_0[5] = iDES8_MEM_6_Q0;
    io_dq_in_0[6] = iDES8_MEM_7_Q0;
    io_dq_in_0[7] = iDES8_MEM_8_Q0;
    io_dq_in_0[8] = iDES8_MEM_9_Q0;
    io_dq_in_0[9] = iDES8_MEM_10_Q0;
    io_dq_in_0[10] = iDES8_MEM_11_Q0;
    io_dq_in_0[11] = iDES8_MEM_12_Q0;
    io_dq_in_0[12] = iDES8_MEM_13_Q0;
    io_dq_in_0[13] = iDES8_MEM_14_Q0;
    io_dq_in_0[14] = iDES8_MEM_15_Q0;
    io_dq_in_0[15] = iDES8_MEM_16_Q0;
  end

  always @(*) begin
    io_dq_in_1[0] = iDES8_MEM_1_Q1;
    io_dq_in_1[1] = iDES8_MEM_2_Q1;
    io_dq_in_1[2] = iDES8_MEM_3_Q1;
    io_dq_in_1[3] = iDES8_MEM_4_Q1;
    io_dq_in_1[4] = iDES8_MEM_5_Q1;
    io_dq_in_1[5] = iDES8_MEM_6_Q1;
    io_dq_in_1[6] = iDES8_MEM_7_Q1;
    io_dq_in_1[7] = iDES8_MEM_8_Q1;
    io_dq_in_1[8] = iDES8_MEM_9_Q1;
    io_dq_in_1[9] = iDES8_MEM_10_Q1;
    io_dq_in_1[10] = iDES8_MEM_11_Q1;
    io_dq_in_1[11] = iDES8_MEM_12_Q1;
    io_dq_in_1[12] = iDES8_MEM_13_Q1;
    io_dq_in_1[13] = iDES8_MEM_14_Q1;
    io_dq_in_1[14] = iDES8_MEM_15_Q1;
    io_dq_in_1[15] = iDES8_MEM_16_Q1;
  end

  always @(*) begin
    io_dq_in_2[0] = iDES8_MEM_1_Q2;
    io_dq_in_2[1] = iDES8_MEM_2_Q2;
    io_dq_in_2[2] = iDES8_MEM_3_Q2;
    io_dq_in_2[3] = iDES8_MEM_4_Q2;
    io_dq_in_2[4] = iDES8_MEM_5_Q2;
    io_dq_in_2[5] = iDES8_MEM_6_Q2;
    io_dq_in_2[6] = iDES8_MEM_7_Q2;
    io_dq_in_2[7] = iDES8_MEM_8_Q2;
    io_dq_in_2[8] = iDES8_MEM_9_Q2;
    io_dq_in_2[9] = iDES8_MEM_10_Q2;
    io_dq_in_2[10] = iDES8_MEM_11_Q2;
    io_dq_in_2[11] = iDES8_MEM_12_Q2;
    io_dq_in_2[12] = iDES8_MEM_13_Q2;
    io_dq_in_2[13] = iDES8_MEM_14_Q2;
    io_dq_in_2[14] = iDES8_MEM_15_Q2;
    io_dq_in_2[15] = iDES8_MEM_16_Q2;
  end

  always @(*) begin
    io_dq_in_3[0] = iDES8_MEM_1_Q3;
    io_dq_in_3[1] = iDES8_MEM_2_Q3;
    io_dq_in_3[2] = iDES8_MEM_3_Q3;
    io_dq_in_3[3] = iDES8_MEM_4_Q3;
    io_dq_in_3[4] = iDES8_MEM_5_Q3;
    io_dq_in_3[5] = iDES8_MEM_6_Q3;
    io_dq_in_3[6] = iDES8_MEM_7_Q3;
    io_dq_in_3[7] = iDES8_MEM_8_Q3;
    io_dq_in_3[8] = iDES8_MEM_9_Q3;
    io_dq_in_3[9] = iDES8_MEM_10_Q3;
    io_dq_in_3[10] = iDES8_MEM_11_Q3;
    io_dq_in_3[11] = iDES8_MEM_12_Q3;
    io_dq_in_3[12] = iDES8_MEM_13_Q3;
    io_dq_in_3[13] = iDES8_MEM_14_Q3;
    io_dq_in_3[14] = iDES8_MEM_15_Q3;
    io_dq_in_3[15] = iDES8_MEM_16_Q3;
  end

  always @(*) begin
    io_dq_in_4[0] = iDES8_MEM_1_Q4;
    io_dq_in_4[1] = iDES8_MEM_2_Q4;
    io_dq_in_4[2] = iDES8_MEM_3_Q4;
    io_dq_in_4[3] = iDES8_MEM_4_Q4;
    io_dq_in_4[4] = iDES8_MEM_5_Q4;
    io_dq_in_4[5] = iDES8_MEM_6_Q4;
    io_dq_in_4[6] = iDES8_MEM_7_Q4;
    io_dq_in_4[7] = iDES8_MEM_8_Q4;
    io_dq_in_4[8] = iDES8_MEM_9_Q4;
    io_dq_in_4[9] = iDES8_MEM_10_Q4;
    io_dq_in_4[10] = iDES8_MEM_11_Q4;
    io_dq_in_4[11] = iDES8_MEM_12_Q4;
    io_dq_in_4[12] = iDES8_MEM_13_Q4;
    io_dq_in_4[13] = iDES8_MEM_14_Q4;
    io_dq_in_4[14] = iDES8_MEM_15_Q4;
    io_dq_in_4[15] = iDES8_MEM_16_Q4;
  end

  always @(*) begin
    io_dq_in_5[0] = iDES8_MEM_1_Q5;
    io_dq_in_5[1] = iDES8_MEM_2_Q5;
    io_dq_in_5[2] = iDES8_MEM_3_Q5;
    io_dq_in_5[3] = iDES8_MEM_4_Q5;
    io_dq_in_5[4] = iDES8_MEM_5_Q5;
    io_dq_in_5[5] = iDES8_MEM_6_Q5;
    io_dq_in_5[6] = iDES8_MEM_7_Q5;
    io_dq_in_5[7] = iDES8_MEM_8_Q5;
    io_dq_in_5[8] = iDES8_MEM_9_Q5;
    io_dq_in_5[9] = iDES8_MEM_10_Q5;
    io_dq_in_5[10] = iDES8_MEM_11_Q5;
    io_dq_in_5[11] = iDES8_MEM_12_Q5;
    io_dq_in_5[12] = iDES8_MEM_13_Q5;
    io_dq_in_5[13] = iDES8_MEM_14_Q5;
    io_dq_in_5[14] = iDES8_MEM_15_Q5;
    io_dq_in_5[15] = iDES8_MEM_16_Q5;
  end

  always @(*) begin
    io_dq_in_6[0] = iDES8_MEM_1_Q6;
    io_dq_in_6[1] = iDES8_MEM_2_Q6;
    io_dq_in_6[2] = iDES8_MEM_3_Q6;
    io_dq_in_6[3] = iDES8_MEM_4_Q6;
    io_dq_in_6[4] = iDES8_MEM_5_Q6;
    io_dq_in_6[5] = iDES8_MEM_6_Q6;
    io_dq_in_6[6] = iDES8_MEM_7_Q6;
    io_dq_in_6[7] = iDES8_MEM_8_Q6;
    io_dq_in_6[8] = iDES8_MEM_9_Q6;
    io_dq_in_6[9] = iDES8_MEM_10_Q6;
    io_dq_in_6[10] = iDES8_MEM_11_Q6;
    io_dq_in_6[11] = iDES8_MEM_12_Q6;
    io_dq_in_6[12] = iDES8_MEM_13_Q6;
    io_dq_in_6[13] = iDES8_MEM_14_Q6;
    io_dq_in_6[14] = iDES8_MEM_15_Q6;
    io_dq_in_6[15] = iDES8_MEM_16_Q6;
  end

  always @(*) begin
    io_dq_in_7[0] = iDES8_MEM_1_Q7;
    io_dq_in_7[1] = iDES8_MEM_2_Q7;
    io_dq_in_7[2] = iDES8_MEM_3_Q7;
    io_dq_in_7[3] = iDES8_MEM_4_Q7;
    io_dq_in_7[4] = iDES8_MEM_5_Q7;
    io_dq_in_7[5] = iDES8_MEM_6_Q7;
    io_dq_in_7[6] = iDES8_MEM_7_Q7;
    io_dq_in_7[7] = iDES8_MEM_8_Q7;
    io_dq_in_7[8] = iDES8_MEM_9_Q7;
    io_dq_in_7[9] = iDES8_MEM_10_Q7;
    io_dq_in_7[10] = iDES8_MEM_11_Q7;
    io_dq_in_7[11] = iDES8_MEM_12_Q7;
    io_dq_in_7[12] = iDES8_MEM_13_Q7;
    io_dq_in_7[13] = iDES8_MEM_14_Q7;
    io_dq_in_7[14] = iDES8_MEM_15_Q7;
    io_dq_in_7[15] = iDES8_MEM_16_Q7;
  end

  assign oSER8_MEM_6_D0 = io_dq_out_0[1];
  assign oSER8_MEM_6_D1 = io_dq_out_1[1];
  assign oSER8_MEM_6_D2 = io_dq_out_2[1];
  assign oSER8_MEM_6_D3 = io_dq_out_3[1];
  assign oSER8_MEM_6_D4 = io_dq_out_4[1];
  assign oSER8_MEM_6_D5 = io_dq_out_5[1];
  assign oSER8_MEM_6_D6 = io_dq_out_6[1];
  assign oSER8_MEM_6_D7 = io_dq_out_7[1];
  assign oSER8_MEM_6_TX0 = io_dq_oen[0];
  assign oSER8_MEM_6_TX1 = io_dq_oen[1];
  assign oSER8_MEM_6_TX2 = io_dq_oen[2];
  assign oSER8_MEM_6_TX3 = io_dq_oen[3];
  assign iOBUF_4_I = dq_buf[1];
  assign iOBUF_4_OEN = dq_buf_oen[1];
  assign iDES8_MEM_2_D = dq_pad_in[1];
  assign oSER8_MEM_7_D0 = io_dq_out_0[2];
  assign oSER8_MEM_7_D1 = io_dq_out_1[2];
  assign oSER8_MEM_7_D2 = io_dq_out_2[2];
  assign oSER8_MEM_7_D3 = io_dq_out_3[2];
  assign oSER8_MEM_7_D4 = io_dq_out_4[2];
  assign oSER8_MEM_7_D5 = io_dq_out_5[2];
  assign oSER8_MEM_7_D6 = io_dq_out_6[2];
  assign oSER8_MEM_7_D7 = io_dq_out_7[2];
  assign oSER8_MEM_7_TX0 = io_dq_oen[0];
  assign oSER8_MEM_7_TX1 = io_dq_oen[1];
  assign oSER8_MEM_7_TX2 = io_dq_oen[2];
  assign oSER8_MEM_7_TX3 = io_dq_oen[3];
  assign iOBUF_5_I = dq_buf[2];
  assign iOBUF_5_OEN = dq_buf_oen[2];
  assign iDES8_MEM_3_D = dq_pad_in[2];
  assign oSER8_MEM_8_D0 = io_dq_out_0[3];
  assign oSER8_MEM_8_D1 = io_dq_out_1[3];
  assign oSER8_MEM_8_D2 = io_dq_out_2[3];
  assign oSER8_MEM_8_D3 = io_dq_out_3[3];
  assign oSER8_MEM_8_D4 = io_dq_out_4[3];
  assign oSER8_MEM_8_D5 = io_dq_out_5[3];
  assign oSER8_MEM_8_D6 = io_dq_out_6[3];
  assign oSER8_MEM_8_D7 = io_dq_out_7[3];
  assign oSER8_MEM_8_TX0 = io_dq_oen[0];
  assign oSER8_MEM_8_TX1 = io_dq_oen[1];
  assign oSER8_MEM_8_TX2 = io_dq_oen[2];
  assign oSER8_MEM_8_TX3 = io_dq_oen[3];
  assign iOBUF_6_I = dq_buf[3];
  assign iOBUF_6_OEN = dq_buf_oen[3];
  assign iDES8_MEM_4_D = dq_pad_in[3];
  assign oSER8_MEM_9_D0 = io_dq_out_0[4];
  assign oSER8_MEM_9_D1 = io_dq_out_1[4];
  assign oSER8_MEM_9_D2 = io_dq_out_2[4];
  assign oSER8_MEM_9_D3 = io_dq_out_3[4];
  assign oSER8_MEM_9_D4 = io_dq_out_4[4];
  assign oSER8_MEM_9_D5 = io_dq_out_5[4];
  assign oSER8_MEM_9_D6 = io_dq_out_6[4];
  assign oSER8_MEM_9_D7 = io_dq_out_7[4];
  assign oSER8_MEM_9_TX0 = io_dq_oen[0];
  assign oSER8_MEM_9_TX1 = io_dq_oen[1];
  assign oSER8_MEM_9_TX2 = io_dq_oen[2];
  assign oSER8_MEM_9_TX3 = io_dq_oen[3];
  assign iOBUF_7_I = dq_buf[4];
  assign iOBUF_7_OEN = dq_buf_oen[4];
  assign iDES8_MEM_5_D = dq_pad_in[4];
  assign oSER8_MEM_10_D0 = io_dq_out_0[5];
  assign oSER8_MEM_10_D1 = io_dq_out_1[5];
  assign oSER8_MEM_10_D2 = io_dq_out_2[5];
  assign oSER8_MEM_10_D3 = io_dq_out_3[5];
  assign oSER8_MEM_10_D4 = io_dq_out_4[5];
  assign oSER8_MEM_10_D5 = io_dq_out_5[5];
  assign oSER8_MEM_10_D6 = io_dq_out_6[5];
  assign oSER8_MEM_10_D7 = io_dq_out_7[5];
  assign oSER8_MEM_10_TX0 = io_dq_oen[0];
  assign oSER8_MEM_10_TX1 = io_dq_oen[1];
  assign oSER8_MEM_10_TX2 = io_dq_oen[2];
  assign oSER8_MEM_10_TX3 = io_dq_oen[3];
  assign iOBUF_8_I = dq_buf[5];
  assign iOBUF_8_OEN = dq_buf_oen[5];
  assign iDES8_MEM_6_D = dq_pad_in[5];
  assign oSER8_MEM_11_D0 = io_dq_out_0[6];
  assign oSER8_MEM_11_D1 = io_dq_out_1[6];
  assign oSER8_MEM_11_D2 = io_dq_out_2[6];
  assign oSER8_MEM_11_D3 = io_dq_out_3[6];
  assign oSER8_MEM_11_D4 = io_dq_out_4[6];
  assign oSER8_MEM_11_D5 = io_dq_out_5[6];
  assign oSER8_MEM_11_D6 = io_dq_out_6[6];
  assign oSER8_MEM_11_D7 = io_dq_out_7[6];
  assign oSER8_MEM_11_TX0 = io_dq_oen[0];
  assign oSER8_MEM_11_TX1 = io_dq_oen[1];
  assign oSER8_MEM_11_TX2 = io_dq_oen[2];
  assign oSER8_MEM_11_TX3 = io_dq_oen[3];
  assign iOBUF_9_I = dq_buf[6];
  assign iOBUF_9_OEN = dq_buf_oen[6];
  assign iDES8_MEM_7_D = dq_pad_in[6];
  assign oSER8_MEM_12_D0 = io_dq_out_0[7];
  assign oSER8_MEM_12_D1 = io_dq_out_1[7];
  assign oSER8_MEM_12_D2 = io_dq_out_2[7];
  assign oSER8_MEM_12_D3 = io_dq_out_3[7];
  assign oSER8_MEM_12_D4 = io_dq_out_4[7];
  assign oSER8_MEM_12_D5 = io_dq_out_5[7];
  assign oSER8_MEM_12_D6 = io_dq_out_6[7];
  assign oSER8_MEM_12_D7 = io_dq_out_7[7];
  assign oSER8_MEM_12_TX0 = io_dq_oen[0];
  assign oSER8_MEM_12_TX1 = io_dq_oen[1];
  assign oSER8_MEM_12_TX2 = io_dq_oen[2];
  assign oSER8_MEM_12_TX3 = io_dq_oen[3];
  assign iOBUF_10_I = dq_buf[7];
  assign iOBUF_10_OEN = dq_buf_oen[7];
  assign iDES8_MEM_8_D = dq_pad_in[7];
  assign oSER8_MEM_13_D0 = io_dq_out_0[8];
  assign oSER8_MEM_13_D1 = io_dq_out_1[8];
  assign oSER8_MEM_13_D2 = io_dq_out_2[8];
  assign oSER8_MEM_13_D3 = io_dq_out_3[8];
  assign oSER8_MEM_13_D4 = io_dq_out_4[8];
  assign oSER8_MEM_13_D5 = io_dq_out_5[8];
  assign oSER8_MEM_13_D6 = io_dq_out_6[8];
  assign oSER8_MEM_13_D7 = io_dq_out_7[8];
  assign oSER8_MEM_13_TX0 = io_dq_oen[0];
  assign oSER8_MEM_13_TX1 = io_dq_oen[1];
  assign oSER8_MEM_13_TX2 = io_dq_oen[2];
  assign oSER8_MEM_13_TX3 = io_dq_oen[3];
  assign iOBUF_11_I = dq_buf[8];
  assign iOBUF_11_OEN = dq_buf_oen[8];
  assign iDES8_MEM_9_D = dq_pad_in[8];
  assign oSER8_MEM_14_D0 = io_dq_out_0[9];
  assign oSER8_MEM_14_D1 = io_dq_out_1[9];
  assign oSER8_MEM_14_D2 = io_dq_out_2[9];
  assign oSER8_MEM_14_D3 = io_dq_out_3[9];
  assign oSER8_MEM_14_D4 = io_dq_out_4[9];
  assign oSER8_MEM_14_D5 = io_dq_out_5[9];
  assign oSER8_MEM_14_D6 = io_dq_out_6[9];
  assign oSER8_MEM_14_D7 = io_dq_out_7[9];
  assign oSER8_MEM_14_TX0 = io_dq_oen[0];
  assign oSER8_MEM_14_TX1 = io_dq_oen[1];
  assign oSER8_MEM_14_TX2 = io_dq_oen[2];
  assign oSER8_MEM_14_TX3 = io_dq_oen[3];
  assign iOBUF_12_I = dq_buf[9];
  assign iOBUF_12_OEN = dq_buf_oen[9];
  assign iDES8_MEM_10_D = dq_pad_in[9];
  assign oSER8_MEM_15_D0 = io_dq_out_0[10];
  assign oSER8_MEM_15_D1 = io_dq_out_1[10];
  assign oSER8_MEM_15_D2 = io_dq_out_2[10];
  assign oSER8_MEM_15_D3 = io_dq_out_3[10];
  assign oSER8_MEM_15_D4 = io_dq_out_4[10];
  assign oSER8_MEM_15_D5 = io_dq_out_5[10];
  assign oSER8_MEM_15_D6 = io_dq_out_6[10];
  assign oSER8_MEM_15_D7 = io_dq_out_7[10];
  assign oSER8_MEM_15_TX0 = io_dq_oen[0];
  assign oSER8_MEM_15_TX1 = io_dq_oen[1];
  assign oSER8_MEM_15_TX2 = io_dq_oen[2];
  assign oSER8_MEM_15_TX3 = io_dq_oen[3];
  assign iOBUF_13_I = dq_buf[10];
  assign iOBUF_13_OEN = dq_buf_oen[10];
  assign iDES8_MEM_11_D = dq_pad_in[10];
  assign oSER8_MEM_16_D0 = io_dq_out_0[11];
  assign oSER8_MEM_16_D1 = io_dq_out_1[11];
  assign oSER8_MEM_16_D2 = io_dq_out_2[11];
  assign oSER8_MEM_16_D3 = io_dq_out_3[11];
  assign oSER8_MEM_16_D4 = io_dq_out_4[11];
  assign oSER8_MEM_16_D5 = io_dq_out_5[11];
  assign oSER8_MEM_16_D6 = io_dq_out_6[11];
  assign oSER8_MEM_16_D7 = io_dq_out_7[11];
  assign oSER8_MEM_16_TX0 = io_dq_oen[0];
  assign oSER8_MEM_16_TX1 = io_dq_oen[1];
  assign oSER8_MEM_16_TX2 = io_dq_oen[2];
  assign oSER8_MEM_16_TX3 = io_dq_oen[3];
  assign iOBUF_14_I = dq_buf[11];
  assign iOBUF_14_OEN = dq_buf_oen[11];
  assign iDES8_MEM_12_D = dq_pad_in[11];
  assign oSER8_MEM_17_D0 = io_dq_out_0[12];
  assign oSER8_MEM_17_D1 = io_dq_out_1[12];
  assign oSER8_MEM_17_D2 = io_dq_out_2[12];
  assign oSER8_MEM_17_D3 = io_dq_out_3[12];
  assign oSER8_MEM_17_D4 = io_dq_out_4[12];
  assign oSER8_MEM_17_D5 = io_dq_out_5[12];
  assign oSER8_MEM_17_D6 = io_dq_out_6[12];
  assign oSER8_MEM_17_D7 = io_dq_out_7[12];
  assign oSER8_MEM_17_TX0 = io_dq_oen[0];
  assign oSER8_MEM_17_TX1 = io_dq_oen[1];
  assign oSER8_MEM_17_TX2 = io_dq_oen[2];
  assign oSER8_MEM_17_TX3 = io_dq_oen[3];
  assign iOBUF_15_I = dq_buf[12];
  assign iOBUF_15_OEN = dq_buf_oen[12];
  assign iDES8_MEM_13_D = dq_pad_in[12];
  assign oSER8_MEM_18_D0 = io_dq_out_0[13];
  assign oSER8_MEM_18_D1 = io_dq_out_1[13];
  assign oSER8_MEM_18_D2 = io_dq_out_2[13];
  assign oSER8_MEM_18_D3 = io_dq_out_3[13];
  assign oSER8_MEM_18_D4 = io_dq_out_4[13];
  assign oSER8_MEM_18_D5 = io_dq_out_5[13];
  assign oSER8_MEM_18_D6 = io_dq_out_6[13];
  assign oSER8_MEM_18_D7 = io_dq_out_7[13];
  assign oSER8_MEM_18_TX0 = io_dq_oen[0];
  assign oSER8_MEM_18_TX1 = io_dq_oen[1];
  assign oSER8_MEM_18_TX2 = io_dq_oen[2];
  assign oSER8_MEM_18_TX3 = io_dq_oen[3];
  assign iOBUF_16_I = dq_buf[13];
  assign iOBUF_16_OEN = dq_buf_oen[13];
  assign iDES8_MEM_14_D = dq_pad_in[13];
  assign oSER8_MEM_19_D0 = io_dq_out_0[14];
  assign oSER8_MEM_19_D1 = io_dq_out_1[14];
  assign oSER8_MEM_19_D2 = io_dq_out_2[14];
  assign oSER8_MEM_19_D3 = io_dq_out_3[14];
  assign oSER8_MEM_19_D4 = io_dq_out_4[14];
  assign oSER8_MEM_19_D5 = io_dq_out_5[14];
  assign oSER8_MEM_19_D6 = io_dq_out_6[14];
  assign oSER8_MEM_19_D7 = io_dq_out_7[14];
  assign oSER8_MEM_19_TX0 = io_dq_oen[0];
  assign oSER8_MEM_19_TX1 = io_dq_oen[1];
  assign oSER8_MEM_19_TX2 = io_dq_oen[2];
  assign oSER8_MEM_19_TX3 = io_dq_oen[3];
  assign iOBUF_17_I = dq_buf[14];
  assign iOBUF_17_OEN = dq_buf_oen[14];
  assign iDES8_MEM_15_D = dq_pad_in[14];
  assign oSER8_MEM_20_D0 = io_dq_out_0[15];
  assign oSER8_MEM_20_D1 = io_dq_out_1[15];
  assign oSER8_MEM_20_D2 = io_dq_out_2[15];
  assign oSER8_MEM_20_D3 = io_dq_out_3[15];
  assign oSER8_MEM_20_D4 = io_dq_out_4[15];
  assign oSER8_MEM_20_D5 = io_dq_out_5[15];
  assign oSER8_MEM_20_D6 = io_dq_out_6[15];
  assign oSER8_MEM_20_D7 = io_dq_out_7[15];
  assign oSER8_MEM_20_TX0 = io_dq_oen[0];
  assign oSER8_MEM_20_TX1 = io_dq_oen[1];
  assign oSER8_MEM_20_TX2 = io_dq_oen[2];
  assign oSER8_MEM_20_TX3 = io_dq_oen[3];
  assign iOBUF_18_I = dq_buf[15];
  assign iOBUF_18_OEN = dq_buf_oen[15];
  assign iDES8_MEM_16_D = dq_pad_in[15];
  assign io_dq_raw = dq_pad_in;
  assign io_pad_DDR3_nRAS = oSER8_1_Q0;
  assign io_pad_DDR3_nCAS = oSER8_2_Q0;
  assign io_pad_DDR3_nWE = oSER8_3_Q0;
  assign oSER8_4_D0 = io_A_0[0];
  assign oSER8_4_D1 = io_A_0[0];
  assign oSER8_4_D2 = io_A_1[0];
  assign oSER8_4_D3 = io_A_1[0];
  assign oSER8_4_D4 = io_A_2[0];
  assign oSER8_4_D5 = io_A_2[0];
  assign oSER8_4_D6 = io_A_3[0];
  assign oSER8_4_D7 = io_A_3[0];
  always @(*) begin
    io_pad_DDR3_A[0] = oSER8_4_Q0;
    io_pad_DDR3_A[1] = oSER8_5_Q0;
    io_pad_DDR3_A[2] = oSER8_6_Q0;
    io_pad_DDR3_A[3] = oSER8_7_Q0;
    io_pad_DDR3_A[4] = oSER8_8_Q0;
    io_pad_DDR3_A[5] = oSER8_9_Q0;
    io_pad_DDR3_A[6] = oSER8_10_Q0;
    io_pad_DDR3_A[7] = oSER8_11_Q0;
    io_pad_DDR3_A[8] = oSER8_12_Q0;
    io_pad_DDR3_A[9] = oSER8_13_Q0;
    io_pad_DDR3_A[10] = oSER8_14_Q0;
    io_pad_DDR3_A[11] = oSER8_15_Q0;
    io_pad_DDR3_A[12] = oSER8_16_Q0;
    io_pad_DDR3_A[13] = oSER8_17_Q0;
  end

  assign oSER8_5_D0 = io_A_0[1];
  assign oSER8_5_D1 = io_A_0[1];
  assign oSER8_5_D2 = io_A_1[1];
  assign oSER8_5_D3 = io_A_1[1];
  assign oSER8_5_D4 = io_A_2[1];
  assign oSER8_5_D5 = io_A_2[1];
  assign oSER8_5_D6 = io_A_3[1];
  assign oSER8_5_D7 = io_A_3[1];
  assign oSER8_6_D0 = io_A_0[2];
  assign oSER8_6_D1 = io_A_0[2];
  assign oSER8_6_D2 = io_A_1[2];
  assign oSER8_6_D3 = io_A_1[2];
  assign oSER8_6_D4 = io_A_2[2];
  assign oSER8_6_D5 = io_A_2[2];
  assign oSER8_6_D6 = io_A_3[2];
  assign oSER8_6_D7 = io_A_3[2];
  assign oSER8_7_D0 = io_A_0[3];
  assign oSER8_7_D1 = io_A_0[3];
  assign oSER8_7_D2 = io_A_1[3];
  assign oSER8_7_D3 = io_A_1[3];
  assign oSER8_7_D4 = io_A_2[3];
  assign oSER8_7_D5 = io_A_2[3];
  assign oSER8_7_D6 = io_A_3[3];
  assign oSER8_7_D7 = io_A_3[3];
  assign oSER8_8_D0 = io_A_0[4];
  assign oSER8_8_D1 = io_A_0[4];
  assign oSER8_8_D2 = io_A_1[4];
  assign oSER8_8_D3 = io_A_1[4];
  assign oSER8_8_D4 = io_A_2[4];
  assign oSER8_8_D5 = io_A_2[4];
  assign oSER8_8_D6 = io_A_3[4];
  assign oSER8_8_D7 = io_A_3[4];
  assign oSER8_9_D0 = io_A_0[5];
  assign oSER8_9_D1 = io_A_0[5];
  assign oSER8_9_D2 = io_A_1[5];
  assign oSER8_9_D3 = io_A_1[5];
  assign oSER8_9_D4 = io_A_2[5];
  assign oSER8_9_D5 = io_A_2[5];
  assign oSER8_9_D6 = io_A_3[5];
  assign oSER8_9_D7 = io_A_3[5];
  assign oSER8_10_D0 = io_A_0[6];
  assign oSER8_10_D1 = io_A_0[6];
  assign oSER8_10_D2 = io_A_1[6];
  assign oSER8_10_D3 = io_A_1[6];
  assign oSER8_10_D4 = io_A_2[6];
  assign oSER8_10_D5 = io_A_2[6];
  assign oSER8_10_D6 = io_A_3[6];
  assign oSER8_10_D7 = io_A_3[6];
  assign oSER8_11_D0 = io_A_0[7];
  assign oSER8_11_D1 = io_A_0[7];
  assign oSER8_11_D2 = io_A_1[7];
  assign oSER8_11_D3 = io_A_1[7];
  assign oSER8_11_D4 = io_A_2[7];
  assign oSER8_11_D5 = io_A_2[7];
  assign oSER8_11_D6 = io_A_3[7];
  assign oSER8_11_D7 = io_A_3[7];
  assign oSER8_12_D0 = io_A_0[8];
  assign oSER8_12_D1 = io_A_0[8];
  assign oSER8_12_D2 = io_A_1[8];
  assign oSER8_12_D3 = io_A_1[8];
  assign oSER8_12_D4 = io_A_2[8];
  assign oSER8_12_D5 = io_A_2[8];
  assign oSER8_12_D6 = io_A_3[8];
  assign oSER8_12_D7 = io_A_3[8];
  assign oSER8_13_D0 = io_A_0[9];
  assign oSER8_13_D1 = io_A_0[9];
  assign oSER8_13_D2 = io_A_1[9];
  assign oSER8_13_D3 = io_A_1[9];
  assign oSER8_13_D4 = io_A_2[9];
  assign oSER8_13_D5 = io_A_2[9];
  assign oSER8_13_D6 = io_A_3[9];
  assign oSER8_13_D7 = io_A_3[9];
  assign oSER8_14_D0 = io_A_0[10];
  assign oSER8_14_D1 = io_A_0[10];
  assign oSER8_14_D2 = io_A_1[10];
  assign oSER8_14_D3 = io_A_1[10];
  assign oSER8_14_D4 = io_A_2[10];
  assign oSER8_14_D5 = io_A_2[10];
  assign oSER8_14_D6 = io_A_3[10];
  assign oSER8_14_D7 = io_A_3[10];
  assign oSER8_15_D0 = io_A_0[11];
  assign oSER8_15_D1 = io_A_0[11];
  assign oSER8_15_D2 = io_A_1[11];
  assign oSER8_15_D3 = io_A_1[11];
  assign oSER8_15_D4 = io_A_2[11];
  assign oSER8_15_D5 = io_A_2[11];
  assign oSER8_15_D6 = io_A_3[11];
  assign oSER8_15_D7 = io_A_3[11];
  assign oSER8_16_D0 = io_A_0[12];
  assign oSER8_16_D1 = io_A_0[12];
  assign oSER8_16_D2 = io_A_1[12];
  assign oSER8_16_D3 = io_A_1[12];
  assign oSER8_16_D4 = io_A_2[12];
  assign oSER8_16_D5 = io_A_2[12];
  assign oSER8_16_D6 = io_A_3[12];
  assign oSER8_16_D7 = io_A_3[12];
  assign oSER8_17_D0 = io_A_0[13];
  assign oSER8_17_D1 = io_A_0[13];
  assign oSER8_17_D2 = io_A_1[13];
  assign oSER8_17_D3 = io_A_1[13];
  assign oSER8_17_D4 = io_A_2[13];
  assign oSER8_17_D5 = io_A_2[13];
  assign oSER8_17_D6 = io_A_3[13];
  assign oSER8_17_D7 = io_A_3[13];
  assign oSER8_18_D0 = io_BA_0[0];
  assign oSER8_18_D1 = io_BA_0[0];
  assign oSER8_18_D2 = io_BA_1[0];
  assign oSER8_18_D3 = io_BA_1[0];
  assign oSER8_18_D4 = io_BA_2[0];
  assign oSER8_18_D5 = io_BA_2[0];
  assign oSER8_18_D6 = io_BA_3[0];
  assign oSER8_18_D7 = io_BA_3[0];
  always @(*) begin
    io_pad_DDR3_BA[0] = oSER8_18_Q0;
    io_pad_DDR3_BA[1] = oSER8_19_Q0;
    io_pad_DDR3_BA[2] = oSER8_20_Q0;
  end

  assign oSER8_19_D0 = io_BA_0[1];
  assign oSER8_19_D1 = io_BA_0[1];
  assign oSER8_19_D2 = io_BA_1[1];
  assign oSER8_19_D3 = io_BA_1[1];
  assign oSER8_19_D4 = io_BA_2[1];
  assign oSER8_19_D5 = io_BA_2[1];
  assign oSER8_19_D6 = io_BA_3[1];
  assign oSER8_19_D7 = io_BA_3[1];
  assign oSER8_20_D0 = io_BA_0[2];
  assign oSER8_20_D1 = io_BA_0[2];
  assign oSER8_20_D2 = io_BA_1[2];
  assign oSER8_20_D3 = io_BA_1[2];
  assign oSER8_20_D4 = io_BA_2[2];
  assign oSER8_20_D5 = io_BA_2[2];
  assign oSER8_20_D6 = io_BA_3[2];
  assign oSER8_20_D7 = io_BA_3[2];
  always @(posedge io_pclk or posedge _zz_1) begin
    if(_zz_1) begin
      pclkRstArea_holdCnt <= 4'b0000;
      pclkRstArea_rst_pclk_n <= 1'b0;
      pclkRstArea_rst_cmd_p <= 1'b1;
      pclkRstArea_rst_io_p <= 1'b1;
    end else begin
      if(when_GowinDdr3Phy_l95) begin
        pclkRstArea_holdCnt <= (pclkRstArea_holdCnt + 4'b0001);
      end
      pclkRstArea_rst_pclk_n <= (pclkRstArea_holdCnt == 4'b1111);
      pclkRstArea_rst_cmd_p <= (pclkRstArea_holdCnt != 4'b1111);
      pclkRstArea_rst_io_p <= ((pclkRstArea_holdCnt != 4'b1111) || io_wser_rst);
    end
  end

  always @(posedge io_fclk or posedge _zz_2) begin
    if(_zz_2) begin
      fclkRstArea_s0_cmd <= 1'b1;
      fclkRstArea_s0_io <= 1'b1;
    end else begin
      fclkRstArea_s0_cmd <= pclkRstArea_rst_cmd_p;
      fclkRstArea_s0_io <= pclkRstArea_rst_io_p;
    end
  end

  always @(negedge io_fclk or posedge _zz_3) begin
    if(_zz_3) begin
      fclkRstArea_s1_cmd <= 1'b1;
      fclkRstArea_s0_io_regNext <= 1'b1;
      fclkRstArea_rst_dqs0 <= 1'b1;
      fclkRstArea_rst_dqs1 <= 1'b1;
      fclkRstArea_rst_dq0a <= 1'b1;
      fclkRstArea_rst_dq0b <= 1'b1;
      fclkRstArea_rst_dq1a <= 1'b1;
      fclkRstArea_rst_dq1b <= 1'b1;
    end else begin
      fclkRstArea_s1_cmd <= fclkRstArea_s0_cmd;
      fclkRstArea_s0_io_regNext <= fclkRstArea_s0_io;
      fclkRstArea_rst_dqs0 <= fclkRstArea_s0_io_regNext;
      fclkRstArea_rst_dqs1 <= fclkRstArea_s0_io_regNext;
      fclkRstArea_rst_dq0a <= fclkRstArea_s0_io_regNext;
      fclkRstArea_rst_dq0b <= fclkRstArea_s0_io_regNext;
      fclkRstArea_rst_dq1a <= fclkRstArea_s0_io_regNext;
      fclkRstArea_rst_dq1b <= fclkRstArea_s0_io_regNext;
    end
  end

  always @(posedge io_ck or posedge _zz_4) begin
    if(_zz_4) begin
      fclkRstArea_rst_cmd_a <= 1'b1;
      fclkRstArea_rst_cmd_b <= 1'b1;
    end else begin
      fclkRstArea_rst_cmd_a <= fclkRstArea_s1_cmd;
      fclkRstArea_rst_cmd_b <= fclkRstArea_s1_cmd;
    end
  end


endmodule

module Ddr3ControllerCore (
  input  wire          io_req_valid,
  output wire          io_req_ready,
  input  wire          io_req_payload_write,
  input  wire [26:0]   io_req_payload_addr,
  input  wire [127:0]  io_req_payload_wdata,
  input  wire [15:0]   io_req_payload_wstrb,
  output wire          io_rsp_valid,
  output wire [127:0]  io_rsp_payload_rdata,
  output wire          io_init_done,
  output wire          io_write_level_done,
  output wire          io_read_calib_done,
  output wire [7:0]    io_wstep,
  output wire [1:0]    io_rclkpos,
  output wire [2:0]    io_rclksel,
  output wire [2:0]    io_best_rot,
  output wire [3:0]    io_best_score,
  output wire [3:0]    io_dbg_state,
  output wire [31:0]   io_dbg_cal,
  output wire [159:0]  io_dbg_wsweep,
  input  wire          io_phy_dlllock,
  input  wire          io_phy_rst_lock_n,
  input  wire [1:0]    io_phy_rburst,
  input  wire [1:0]    io_phy_rvalid,
  input  wire [2:0]    io_phy_wpoint_0,
  input  wire [2:0]    io_phy_wpoint_1,
  input  wire [2:0]    io_phy_rpoint_0,
  input  wire [2:0]    io_phy_rpoint_1,
  input  wire [15:0]   io_phy_dq_in_0,
  input  wire [15:0]   io_phy_dq_in_1,
  input  wire [15:0]   io_phy_dq_in_2,
  input  wire [15:0]   io_phy_dq_in_3,
  input  wire [15:0]   io_phy_dq_in_4,
  input  wire [15:0]   io_phy_dq_in_5,
  input  wire [15:0]   io_phy_dq_in_6,
  input  wire [15:0]   io_phy_dq_in_7,
  input  wire [15:0]   io_phy_dq_raw,
  output wire          io_phy_dqs_hold,
  output wire          io_phy_dqs_hold_hi,
  output wire [7:0]    io_phy_wstep,
  output wire          io_phy_rloadn,
  output wire          io_phy_rmove,
  output wire          io_phy_rdir,
  output wire [1:0]    io_phy_rclkpos,
  output wire [2:0]    io_phy_rclksel,
  output wire [3:0]    io_phy_dqs_read,
  output wire [3:0]    io_phy_dqs_read_hi,
  output wire [15:0]   io_phy_dq_out_0,
  output wire [15:0]   io_phy_dq_out_1,
  output wire [15:0]   io_phy_dq_out_2,
  output wire [15:0]   io_phy_dq_out_3,
  output wire [15:0]   io_phy_dq_out_4,
  output wire [15:0]   io_phy_dq_out_5,
  output wire [15:0]   io_phy_dq_out_6,
  output wire [15:0]   io_phy_dq_out_7,
  output wire [3:0]    io_phy_dq_oen,
  output wire [7:0]    io_phy_dqs_out,
  output wire [3:0]    io_phy_dqs_oen,
  output wire [1:0]    io_phy_dm_out_0,
  output wire [1:0]    io_phy_dm_out_1,
  output wire [1:0]    io_phy_dm_out_2,
  output wire [1:0]    io_phy_dm_out_3,
  output wire [1:0]    io_phy_dm_out_4,
  output wire [1:0]    io_phy_dm_out_5,
  output wire [1:0]    io_phy_dm_out_6,
  output wire [1:0]    io_phy_dm_out_7,
  output wire          io_phy_nRAS_0,
  output wire          io_phy_nRAS_1,
  output wire          io_phy_nRAS_2,
  output wire          io_phy_nRAS_3,
  output wire          io_phy_nCAS_0,
  output wire          io_phy_nCAS_1,
  output wire          io_phy_nCAS_2,
  output wire          io_phy_nCAS_3,
  output wire          io_phy_nWE_0,
  output wire          io_phy_nWE_1,
  output wire          io_phy_nWE_2,
  output wire          io_phy_nWE_3,
  output wire [13:0]   io_phy_A_0,
  output wire [13:0]   io_phy_A_1,
  output wire [13:0]   io_phy_A_2,
  output wire [13:0]   io_phy_A_3,
  output wire [2:0]    io_phy_BA_0,
  output wire [2:0]    io_phy_BA_1,
  output wire [2:0]    io_phy_BA_2,
  output wire [2:0]    io_phy_BA_3,
  output wire          io_phy_CKE,
  output wire          io_phy_resetn_delay,
  output wire          io_phy_wser_rst,
  input  wire          _zz_when_Ddr3ControllerCore_l2036,
  input  wire          io_pclk
);
  localparam Ddr3State_RST_WAIT = 4'd0;
  localparam Ddr3State_CKE_WAIT = 4'd1;
  localparam Ddr3State_CONFIG_1 = 4'd2;
  localparam Ddr3State_ZQCL = 4'd3;
  localparam Ddr3State_WRITE_LEVELING = 4'd4;
  localparam Ddr3State_READ_CALIB = 4'd5;
  localparam Ddr3State_IDLE = 4'd6;
  localparam Ddr3State_READ = 4'd7;
  localparam Ddr3State_WRITE = 4'd8;
  localparam Ddr3State_PRECHARGE = 4'd9;
  localparam Ddr3State_REFRESH = 4'd10;

  wire       [3:0]    _zz_rotScorer_curScore_8;
  reg        [3:0]    _zz_rotScorer_curScore_9;
  wire       [2:0]    _zz_rotScorer_curScore_10;
  reg        [3:0]    _zz_rotScorer_curScore_11;
  wire       [2:0]    _zz_rotScorer_curScore_12;
  reg        [3:0]    _zz_rotScorer_curScore_13;
  wire       [2:0]    _zz_rotScorer_curScore_14;
  wire       [1:0]    _zz_rotScorer_curScore_15;
  wire       [8:0]    _zz_rdCyc;
  wire       [1:0]    _zz_rdCyc_1;
  wire       [0:0]    _zz_rotSplit;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l459;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l464;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l464_1;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l464_2;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l464_3;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l464_4;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l464_5;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l464_6;
  wire       [8:0]    _zz_cycle_1;
  wire       [16:0]   _zz_tick_counter;
  wire       [12:0]   _zz_A_0_1;
  wire       [12:0]   _zz_A_0_2;
  wire       [12:0]   _zz_A_0_3;
  wire       [12:0]   _zz_A_0_4;
  wire       [13:0]   _zz_A_0_5;
  wire       [0:0]    _zz_A_0_6;
  wire       [12:0]   _zz_A_0_7;
  wire       [12:0]   _zz_A_0_8;
  wire       [7:0]    _zz_wstep_2;
  wire       [7:0]    _zz_wstep_3;
  wire       [8:0]    _zz_wstep_4;
  wire       [8:0]    _zz_wstep_5;
  wire       [8:0]    _zz_wstep_6;
  wire       [7:0]    _zz_wstep_7;
  wire       [12:0]   _zz_A_0_9;
  wire       [2:0]    _zz_when_Ddr3ControllerCore_l614;
  wire       [2:0]    _zz_when_Ddr3ControllerCore_l614_1;
  wire       [0:0]    _zz_when_Ddr3ControllerCore_l614_2;
  wire       [12:0]   _zz_A_0_10;
  wire       [8:0]    _zz__zz_rotScorer_sweepRot;
  wire       [0:0]    _zz_A_0_11;
  wire       [13:0]   _zz_A_2_2;
  wire       [0:0]    _zz_A_2_3;
  wire       [13:0]   _zz_A_2_4;
  wire       [0:0]    _zz_A_2_5;
  wire       [0:0]    _zz_A_0_12;
  wire       [1:0]    _zz_rclkpos;
  wire       [0:0]    _zz_A_0_13;
  wire       [2:0]    _zz_rclksel;
  wire       [1:0]    _zz_rclkpos_1;
  wire       [6:0]    _zz_when_Ddr3ControllerCore_l1172;
  wire       [6:0]    _zz_when_Ddr3ControllerCore_l1184;
  wire       [5:0]    _zz__zz_wOffMag;
  wire       [7:0]    _zz_wstep_8;
  wire       [8:0]    _zz__zz_wstep;
  wire       [7:0]    _zz__zz_wstep_1;
  wire       [7:0]    _zz_wstep_9;
  wire       [8:0]    _zz__zz_wstep_1_1;
  wire       [7:0]    _zz__zz_wstep_1_2;
  wire       [8:0]    _zz__zz_wstep_1_3;
  wire       [7:0]    _zz_wstep_10;
  wire       [7:0]    _zz_when_Ddr3ControllerCore_l1329;
  wire       [7:0]    _zz_wstep_11;
  wire       [7:0]    _zz_wstep_12;
  wire       [0:0]    _zz_A_0_14;
  wire       [0:0]    _zz_A_0_15;
  wire       [0:0]    _zz_A_0_16;
  wire       [0:0]    _zz_A_0_17;
  wire       [15:0]   _zz_A_0_18;
  wire       [0:0]    _zz_A_0_19;
  wire       [15:0]   _zz_A_0_20;
  wire       [0:0]    _zz_A_0_21;
  wire       [15:0]   _zz__zz_A_2;
  wire       [9:0]    _zz__zz_A_2_1;
  wire       [7:0]    _zz_rdRspLeft;
  wire       [7:0]    _zz_rdRspLeft_1;
  wire       [0:0]    _zz_rdRspLeft_2;
  wire       [7:0]    _zz_rdRspLeft_3;
  wire       [0:0]    _zz_rdRspLeft_4;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l1632_1;
  wire       [15:0]   _zz_A_2_6;
  wire       [15:0]   _zz_A_2_7;
  wire       [15:0]   _zz_A_2_8;
  wire       [2:0]    CMD_SetModeReg;
  wire       [2:0]    CMD_AutoRefresh;
  wire       [2:0]    CMD_PreCharge;
  wire       [2:0]    CMD_BankActivate;
  wire       [2:0]    CMD_Write;
  wire       [2:0]    CMD_Read;
  wire       [2:0]    CMD_ZQCL;
  wire       [2:0]    CMD_NOP;
  wire       [1:0]    M_BL;
  wire       [3:0]    M_CAS;
  wire       [2:0]    M_CWL;
  wire       [2:0]    M_WR;
  wire                M_DLLReset;
  wire       [2:0]    M_RTT_NOM;
  wire       [1:0]    M_RTT_WR;
  wire       [1:0]    M_DRIVE;
  wire       [1:0]    M_AL;
  wire       [15:0]   MR0;
  wire       [15:0]   MR1;
  wire       [15:0]   MR2;
  wire       [15:0]   MR2_RTT_WR;
  wire       [15:0]   MR3;
  reg        [3:0]    state;
  reg        [8:0]    cycle;
  reg        [16:0]   tick_counter;
  reg                 tick;
  reg                 resetn_delay;
  reg                 CKE;
  reg                 busy;
  reg                 data_ready;
  reg                 init_done_latched;
  reg                 rowOpen;
  reg        [2:0]    openBank;
  reg        [13:0]   openRow;
  reg                 prechForReq;
  reg                 wrStreamOpen;
  reg                 wrHavePending;
  reg        [7:0]    wrExtraCnt;
  reg        [3:0]    wrCooldown;
  reg                 st1Valid;
  reg                 st2Valid;
  reg                 st3Valid;
  reg                 st1Req_write;
  reg        [26:0]   st1Req_addr;
  reg        [127:0]  st1Req_wdata;
  reg        [15:0]   st1Req_wstrb;
  reg                 st2Req_write;
  reg        [26:0]   st2Req_addr;
  reg        [127:0]  st2Req_wdata;
  reg        [15:0]   st2Req_wstrb;
  reg                 st3Req_write;
  reg        [26:0]   st3Req_addr;
  reg        [127:0]  st3Req_wdata;
  reg        [15:0]   st3Req_wstrb;
  reg                 rdStreamOpen;
  reg                 rdHavePending;
  reg        [7:0]    rdExtraCnt;
  reg        [7:0]    rdRspLeft;
  reg                 wlevel_done;
  reg        [3:0]    wlevel_cnt;
  reg        [8:0]    wlevel_tries;
  reg        [2:0]    wlVoteN;
  reg        [2:0]    wlVoteCnt;
  reg        [2:0]    wlVoteCnt0;
  reg        [2:0]    wlVoteCnt1;
  reg                 wlLockedR;
  reg        [7:0]    wlLockedStepR;
  reg        [7:0]    wstep;
  reg                 rcalib_done;
  reg        [3:0]    rcalib_cnt;
  reg        [9:0]    rcalib_tries;
  reg        [1:0]    rclkpos;
  reg        [2:0]    rclksel;
  reg        [1:0]    rburst_seen;
  (* syn_keep = 1 , keep = 1 *) reg                 dqs_hold;
  (* syn_keep = 1 , keep = 1 *) reg                 dqs_hold_hi;
  wire       [127:0]  trainPat;
  wire       [127:0]  poisonPat;
  reg                 training;
  reg                 trainDone;
  reg                 needPoison;
  reg        [127:0]  rotScorer_trainLatch;
  reg        [7:0]    rotScorer_eqBits;
  wire       [3:0]    _zz_rotScorer_curScore;
  wire       [3:0]    _zz_rotScorer_curScore_1;
  wire       [3:0]    _zz_rotScorer_curScore_2;
  wire       [3:0]    _zz_rotScorer_curScore_3;
  wire       [3:0]    _zz_rotScorer_curScore_4;
  wire       [3:0]    _zz_rotScorer_curScore_5;
  wire       [3:0]    _zz_rotScorer_curScore_6;
  wire       [3:0]    _zz_rotScorer_curScore_7;
  wire       [3:0]    rotScorer_curScore;
  reg        [3:0]    rotScorer_sweepScore;
  reg        [2:0]    rotScorer_sweepRot;
  reg        [7:0]    rotScorer_sweepMiss;
  reg        [2:0]    wserRstCnt;
  reg                 wser_rst;
  reg        [3:0]    bestCnt;
  reg        [1:0]    bestPos;
  reg        [2:0]    bestSel;
  reg        [2:0]    bestRot;
  reg        [1:0]    wrMode;
  reg                 shiftCalDone;
  reg        [1:0]    tryMode;
  reg                 wCalDone;
  reg        [5:0]    wTry;
  reg        [7:0]    wBase;
  reg        [5:0]    wOffMag;
  reg                 wOffNeg;
  reg        [7:0]    wlSavedWstep;
  reg        [7:0]    bestWstep;
  reg        [3:0]    best0;
  reg        [1:0]    best0Pos;
  reg        [2:0]    best0Sel;
  reg        [2:0]    best0Rot;
  reg        [1:0]    bestMode;
  reg        [3:0]    bestWCnt;
  reg        [1:0]    bestWPos;
  reg        [2:0]    bestWSel;
  reg        [2:0]    bestWRot;
  reg        [1:0]    bestWMode;
  reg                 dllSweepOn;
  reg                 dllSweepDone;
  reg        [3:0]    bestCntDll;
  reg                 needFinalSurvey;
  reg                 s0Side;
  reg        [6:0]    s0Mag;
  reg                 s1Side;
  reg        [6:0]    s1Mag;
  reg                 s2Side;
  reg        [6:0]    s2Mag;
  reg                 bestSide;
  reg        [6:0]    bestMag;
  reg                 scanOn;
  reg                 scSide;
  reg        [6:0]    scMag;
  reg        [3:0]    bestSurveyCnt;
  reg                 bestSurveySide;
  reg        [6:0]    bestSurveyMag;
  reg        [1:0]    anchorLeft;
  reg                 aligning;
  reg        [1:0]    settleLeft;
  reg        [1:0]    pinLeft;
  reg                 bistReturn;
  reg        [6:0]    sweepMag0;
  reg        [6:0]    sweepMagN;
  wire       [6:0]    winEndRaw;
  wire       [6:0]    winEnd;
  wire                winDoneNow;
  reg                 applyArmed;
  reg        [7:0]    navigateLeft;
  reg                 rmove;
  reg                 rdir;
  reg        [10:0]   refresh_timer;
  reg                 refresh_due;
  wire                when_Ddr3ControllerCore_l306;
  wire                when_Ddr3ControllerCore_l307;
  reg                 reqReg_write;
  reg        [26:0]   reqReg_addr;
  reg        [127:0]  reqReg_wdata;
  reg        [15:0]   reqReg_wstrb;
  reg                 nRAS_0;
  reg                 nRAS_1;
  reg                 nRAS_2;
  reg                 nRAS_3;
  reg                 nCAS_0;
  reg                 nCAS_1;
  reg                 nCAS_2;
  reg                 nCAS_3;
  reg                 nWE_0;
  reg                 nWE_1;
  reg                 nWE_2;
  reg                 nWE_3;
  reg        [13:0]   A_0;
  reg        [13:0]   A_1;
  reg        [13:0]   A_2;
  reg        [13:0]   A_3;
  reg        [2:0]    BA_0;
  reg        [2:0]    BA_1;
  reg        [2:0]    BA_2;
  reg        [2:0]    BA_3;
  reg        [15:0]   dq_out_0;
  reg        [15:0]   dq_out_1;
  reg        [15:0]   dq_out_2;
  reg        [15:0]   dq_out_3;
  reg        [15:0]   dq_out_4;
  reg        [15:0]   dq_out_5;
  reg        [15:0]   dq_out_6;
  reg        [15:0]   dq_out_7;
  reg        [3:0]    dq_oen;
  reg        [7:0]    dqs_out;
  reg        [3:0]    dqs_oen;
  reg        [1:0]    dm_out_0;
  reg        [1:0]    dm_out_1;
  reg        [1:0]    dm_out_2;
  reg        [1:0]    dm_out_3;
  reg        [1:0]    dm_out_4;
  reg        [1:0]    dm_out_5;
  reg        [1:0]    dm_out_6;
  reg        [1:0]    dm_out_7;
  wire                when_Ddr3ControllerCore_l413;
  wire                when_Ddr3ControllerCore_l414;
  wire       [8:0]    rdCyc;
  wire       [8:0]    rotSplit;
  (* syn_keep = 1 , keep = 1 *) reg                 dqs_read_lo;
  (* syn_keep = 1 , keep = 1 *) reg                 dqs_read_hi;
  wire                when_Ddr3ControllerCore_l459;
  wire                when_Ddr3ControllerCore_l464;
  wire       [13:0]   inRow;
  wire       [2:0]    inBank;
  wire                inSameRow;
  wire                canAcceptWrStream;
  wire                canAcceptRdStream;
  wire                acceptReq;
  wire                when_Ddr3ControllerCore_l504;
  wire                when_Ddr3ControllerCore_l509;
  wire                when_Ddr3ControllerCore_l524;
  wire       [15:0]   _zz_A_0;
  wire                when_Ddr3ControllerCore_l637;
  wire                when_Ddr3ControllerCore_l596;
  wire                when_Ddr3ControllerCore_l609;
  wire                when_Ddr3ControllerCore_l625;
  wire                when_Ddr3ControllerCore_l614;
  wire                when_Ddr3ControllerCore_l770;
  wire       [2:0]    _zz_rotScorer_sweepRot;
  wire                when_Ddr3Calibration_l25;
  wire                when_Ddr3ControllerCore_l787;
  wire                when_Ddr3ControllerCore_l792;
  wire                when_Ddr3ControllerCore_l812;
  wire                when_Ddr3ControllerCore_l814;
  wire                when_Ddr3ControllerCore_l826;
  wire                when_Ddr3ControllerCore_l850;
  wire                when_Ddr3ControllerCore_l851;
  wire                when_Ddr3ControllerCore_l866;
  wire                when_Ddr3ControllerCore_l891;
  wire                when_Ddr3ControllerCore_l909;
  wire                when_Ddr3ControllerCore_l934;
  wire                when_Ddr3ControllerCore_l939;
  wire                when_Ddr3ControllerCore_l949;
  wire                when_Ddr3ControllerCore_l974;
  wire                when_Ddr3ControllerCore_l1010;
  wire                when_Ddr3ControllerCore_l1016;
  wire                when_Ddr3ControllerCore_l1038;
  wire                when_Ddr3ControllerCore_l1057;
  wire                when_Ddr3ControllerCore_l1062;
  wire                when_Ddr3ControllerCore_l1087;
  wire                when_Ddr3ControllerCore_l1095;
  wire                when_Ddr3ControllerCore_l1099;
  wire                when_Ddr3ControllerCore_l1106;
  wire                when_Ddr3ControllerCore_l1114;
  wire                when_Ddr3ControllerCore_l1116;
  wire                when_Ddr3ControllerCore_l1122;
  wire                when_Ddr3ControllerCore_l1130;
  wire       [1:0]    _zz_wrMode;
  wire                when_Ddr3ControllerCore_l1138;
  wire                when_Ddr3ControllerCore_l1156;
  wire                when_Ddr3ControllerCore_l1163;
  wire                when_Ddr3ControllerCore_l1172;
  wire       [6:0]    _zz_s0Mag;
  wire                when_Ddr3ControllerCore_l1184;
  wire       [6:0]    _zz_s0Mag_1;
  wire                when_Ddr3ControllerCore_l1177;
  wire                when_Ddr3ControllerCore_l1213;
  wire                when_Ddr3ControllerCore_l1250;
  wire                when_Ddr3ControllerCore_l1295;
  wire                when_Ddr3ControllerCore_l1303;
  wire                when_Ddr3ControllerCore_l1304;
  wire       [5:0]    _zz_wOffMag;
  wire                when_Ddr3ControllerCore_l1314;
  wire       [8:0]    _zz_wstep;
  wire                when_Ddr3ControllerCore_l1325;
  wire                when_Ddr3ControllerCore_l1326;
  wire       [8:0]    _zz_wstep_1;
  wire                when_Ddr3ControllerCore_l1329;
  wire                when_Ddr3ControllerCore_l1318;
  wire                when_Ddr3ControllerCore_l1354;
  wire       [13:0]   _zz_openRow;
  wire       [2:0]    _zz_openBank;
  wire                _zz_cycle;
  wire                when_Ddr3ControllerCore_l1529;
  wire                when_Ddr3ControllerCore_l1538;
  wire                when_Ddr3ControllerCore_l1564;
  wire       [13:0]   _zz_openRow_1;
  wire       [2:0]    _zz_openBank_1;
  wire       [2:0]    _zz_BA_2;
  wire       [15:0]   _zz_A_2;
  wire                when_Ddr3ControllerCore_l1604;
  wire                when_Ddr3ControllerCore_l1608;
  wire                when_Ddr3ControllerCore_l1614;
  wire                when_Ddr3ControllerCore_l1613;
  wire       [8:0]    _zz_when_Ddr3ControllerCore_l1632;
  wire                _zz_data_ready;
  wire                when_Ddr3ControllerCore_l1632;
  wire       [9:0]    _zz_A_2_1;
  wire                _zz_when_Ddr3ControllerCore_l1649;
  wire                when_Ddr3ControllerCore_l1649;
  wire                when_Ddr3ControllerCore_l1673;
  wire                when_Ddr3ControllerCore_l1662;
  wire                when_Ddr3ControllerCore_l1684;
  wire                when_Ddr3ControllerCore_l1688;
  wire                when_Ddr3ControllerCore_l1696;
  wire                when_Ddr3ControllerCore_l1726;
  wire                when_Ddr3ControllerCore_l1762;
  wire                when_Ddr3ControllerCore_l1765;
  wire                when_Ddr3ControllerCore_l1775;
  wire                when_Ddr3ControllerCore_l1796;
  wire                when_Ddr3ControllerCore_l1806;
  wire                when_Ddr3ControllerCore_l1836;
  wire                when_Ddr3ControllerCore_l1840;
  reg        [15:0]   dqPrevVec_0;
  reg        [15:0]   dqPrevVec_1;
  reg        [15:0]   dqPrevVec_2;
  reg        [15:0]   dqPrevVec_3;
  reg        [15:0]   dqPrevVec_4;
  reg        [15:0]   dqPrevVec_5;
  reg        [15:0]   dqPrevVec_6;
  reg        [15:0]   dqPrevVec_7;
  wire       [15:0]   selVec_1;
  wire       [15:0]   selVec_2;
  wire       [15:0]   selVec_3;
  wire       [15:0]   selVec_4;
  wire       [15:0]   selVec_5;
  wire       [15:0]   selVec_6;
  wire       [15:0]   selVec_7;
  wire       [15:0]   rotS0_0;
  wire       [15:0]   rotS0_1;
  wire       [15:0]   rotS0_2;
  wire       [15:0]   rotS0_3;
  wire       [15:0]   rotS0_4;
  wire       [15:0]   rotS0_5;
  wire       [15:0]   rotS0_6;
  wire       [15:0]   rotS0_7;
  wire       [15:0]   rotS1_0;
  wire       [15:0]   rotS1_1;
  wire       [15:0]   rotS1_2;
  wire       [15:0]   rotS1_3;
  wire       [15:0]   rotS1_4;
  wire       [15:0]   rotS1_5;
  wire       [15:0]   rotS1_6;
  wire       [15:0]   rotS1_7;
  wire       [15:0]   rdataVec_0;
  wire       [15:0]   rdataVec_1;
  wire       [15:0]   rdataVec_2;
  wire       [15:0]   rdataVec_3;
  wire       [15:0]   rdataVec_4;
  wire       [15:0]   rdataVec_5;
  wire       [15:0]   rdataVec_6;
  wire       [15:0]   rdataVec_7;
  wire                when_Ddr3ControllerCore_l2036;
  `ifndef SYNTHESIS
  reg [111:0] state_string;
  `endif


  assign _zz_rotScorer_curScore_8 = (_zz_rotScorer_curScore_9 + _zz_rotScorer_curScore_11);
  assign _zz_rotScorer_curScore_15 = {rotScorer_eqBits[7],rotScorer_eqBits[6]};
  assign _zz_rotScorer_curScore_14 = {1'd0, _zz_rotScorer_curScore_15};
  assign _zz_rdCyc_1 = rclkpos;
  assign _zz_rdCyc = {7'd0, _zz_rdCyc_1};
  assign _zz_rotSplit = (bestRot != 3'b000);
  assign _zz_when_Ddr3ControllerCore_l459 = (rdCyc + 9'h007);
  assign _zz_when_Ddr3ControllerCore_l464 = (_zz_when_Ddr3ControllerCore_l464_1 + _zz_when_Ddr3ControllerCore_l464_3);
  assign _zz_when_Ddr3ControllerCore_l464_1 = (_zz_when_Ddr3ControllerCore_l464_2 + rotSplit);
  assign _zz_when_Ddr3ControllerCore_l464_2 = (rdCyc + 9'h007);
  assign _zz_when_Ddr3ControllerCore_l464_3 = {1'd0, rdExtraCnt};
  assign _zz_when_Ddr3ControllerCore_l464_4 = (_zz_when_Ddr3ControllerCore_l464_5 + _zz_when_Ddr3ControllerCore_l464_6);
  assign _zz_when_Ddr3ControllerCore_l464_5 = (9'h00a + rotSplit);
  assign _zz_when_Ddr3ControllerCore_l464_6 = {1'd0, rdExtraCnt};
  assign _zz_cycle_1 = (cycle + 9'h001);
  assign _zz_tick_counter = (tick_counter - 17'h00001);
  assign _zz_A_0_1 = MR2[12 : 0];
  assign _zz_A_0_2 = MR3[12 : 0];
  assign _zz_A_0_3 = MR1[12 : 0];
  assign _zz_A_0_4 = MR0[12 : 0];
  assign _zz_A_0_6 = 1'b1;
  assign _zz_A_0_5 = {13'd0, _zz_A_0_6};
  assign _zz_A_0_7 = _zz_A_0[12 : 0];
  assign _zz_A_0_8 = MR1[12 : 0];
  assign _zz_wstep_2 = (wstep + 8'h01);
  assign _zz_wstep_4 = ($signed(_zz_wstep_5) + $signed(9'h0));
  assign _zz_wstep_3 = _zz_wstep_4[7 : 0];
  assign _zz_wstep_5 = _zz_wstep_6;
  assign _zz_wstep_7 = wstep;
  assign _zz_wstep_6 = {1'd0, _zz_wstep_7};
  assign _zz_A_0_9 = MR1[12 : 0];
  assign _zz_when_Ddr3ControllerCore_l614 = (wlVoteCnt + _zz_when_Ddr3ControllerCore_l614_1);
  assign _zz_when_Ddr3ControllerCore_l614_2 = when_Ddr3ControllerCore_l637;
  assign _zz_when_Ddr3ControllerCore_l614_1 = {2'd0, _zz_when_Ddr3ControllerCore_l614_2};
  assign _zz_A_0_10 = MR2_RTT_WR[12 : 0];
  assign _zz__zz_rotScorer_sweepRot = (cycle - 9'h00b);
  assign _zz_A_0_11 = 1'b0;
  assign _zz_A_2_3 = 1'b1;
  assign _zz_A_2_2 = {13'd0, _zz_A_2_3};
  assign _zz_A_2_5 = 1'b1;
  assign _zz_A_2_4 = {13'd0, _zz_A_2_5};
  assign _zz_A_0_12 = 1'b0;
  assign _zz_rclkpos = (rclkpos + 2'b01);
  assign _zz_A_0_13 = 1'b0;
  assign _zz_rclksel = (rclksel + 3'b001);
  assign _zz_rclkpos_1 = (rclkpos + 2'b01);
  assign _zz_when_Ddr3ControllerCore_l1172 = (scMag + 7'h02);
  assign _zz_when_Ddr3ControllerCore_l1184 = (scMag + 7'h02);
  assign _zz__zz_wOffMag = (wOffMag + 6'h02);
  assign _zz_wstep_8 = (wstep - 8'h06);
  assign _zz__zz_wstep_1 = wBase;
  assign _zz__zz_wstep = {1'd0, _zz__zz_wstep_1};
  assign _zz_wstep_9 = _zz_wstep[7:0];
  assign _zz__zz_wstep_1_2 = wBase;
  assign _zz__zz_wstep_1_1 = {1'd0, _zz__zz_wstep_1_2};
  assign _zz__zz_wstep_1_3 = {3'd0, wOffMag};
  assign _zz_wstep_10 = _zz_wstep_1[7:0];
  assign _zz_when_Ddr3ControllerCore_l1329 = {2'd0, wOffMag};
  assign _zz_wstep_11 = (wBase - _zz_wstep_12);
  assign _zz_wstep_12 = {2'd0, wOffMag};
  assign _zz_A_0_14 = 1'b0;
  assign _zz_A_0_15 = 1'b0;
  assign _zz_A_0_16 = 1'b0;
  assign _zz_A_0_17 = 1'b0;
  assign _zz_A_0_18 = 16'h0400;
  assign _zz_A_0_19 = 1'b0;
  assign _zz_A_0_20 = 16'h0400;
  assign _zz_A_0_21 = 1'b0;
  assign _zz__zz_A_2_1 = {reqReg_addr[6 : 0],3'b000};
  assign _zz__zz_A_2 = {6'd0, _zz__zz_A_2_1};
  assign _zz_rdRspLeft = (rdRspLeft + _zz_rdRspLeft_1);
  assign _zz_rdRspLeft_2 = when_Ddr3ControllerCore_l1614;
  assign _zz_rdRspLeft_1 = {7'd0, _zz_rdRspLeft_2};
  assign _zz_rdRspLeft_4 = _zz_data_ready;
  assign _zz_rdRspLeft_3 = {7'd0, _zz_rdRspLeft_4};
  assign _zz_when_Ddr3ControllerCore_l1632_1 = (_zz_when_Ddr3ControllerCore_l1632 + 9'h002);
  assign _zz_A_2_6 = (trainDone ? (_zz_A_2_7 | 16'h1400) : (_zz_A_2_8 | 16'h1000));
  assign _zz_A_2_7 = {6'd0, _zz_A_2_1};
  assign _zz_A_2_8 = {6'd0, _zz_A_2_1};
  assign _zz_rotScorer_curScore_10 = {rotScorer_eqBits[2],{rotScorer_eqBits[1],rotScorer_eqBits[0]}};
  assign _zz_rotScorer_curScore_12 = {rotScorer_eqBits[5],{rotScorer_eqBits[4],rotScorer_eqBits[3]}};
  always @(*) begin
    case(_zz_rotScorer_curScore_10)
      3'b000 : _zz_rotScorer_curScore_9 = _zz_rotScorer_curScore;
      3'b001 : _zz_rotScorer_curScore_9 = _zz_rotScorer_curScore_1;
      3'b010 : _zz_rotScorer_curScore_9 = _zz_rotScorer_curScore_2;
      3'b011 : _zz_rotScorer_curScore_9 = _zz_rotScorer_curScore_3;
      3'b100 : _zz_rotScorer_curScore_9 = _zz_rotScorer_curScore_4;
      3'b101 : _zz_rotScorer_curScore_9 = _zz_rotScorer_curScore_5;
      3'b110 : _zz_rotScorer_curScore_9 = _zz_rotScorer_curScore_6;
      default : _zz_rotScorer_curScore_9 = _zz_rotScorer_curScore_7;
    endcase
  end

  always @(*) begin
    case(_zz_rotScorer_curScore_12)
      3'b000 : _zz_rotScorer_curScore_11 = _zz_rotScorer_curScore;
      3'b001 : _zz_rotScorer_curScore_11 = _zz_rotScorer_curScore_1;
      3'b010 : _zz_rotScorer_curScore_11 = _zz_rotScorer_curScore_2;
      3'b011 : _zz_rotScorer_curScore_11 = _zz_rotScorer_curScore_3;
      3'b100 : _zz_rotScorer_curScore_11 = _zz_rotScorer_curScore_4;
      3'b101 : _zz_rotScorer_curScore_11 = _zz_rotScorer_curScore_5;
      3'b110 : _zz_rotScorer_curScore_11 = _zz_rotScorer_curScore_6;
      default : _zz_rotScorer_curScore_11 = _zz_rotScorer_curScore_7;
    endcase
  end

  always @(*) begin
    case(_zz_rotScorer_curScore_14)
      3'b000 : _zz_rotScorer_curScore_13 = _zz_rotScorer_curScore;
      3'b001 : _zz_rotScorer_curScore_13 = _zz_rotScorer_curScore_1;
      3'b010 : _zz_rotScorer_curScore_13 = _zz_rotScorer_curScore_2;
      3'b011 : _zz_rotScorer_curScore_13 = _zz_rotScorer_curScore_3;
      3'b100 : _zz_rotScorer_curScore_13 = _zz_rotScorer_curScore_4;
      3'b101 : _zz_rotScorer_curScore_13 = _zz_rotScorer_curScore_5;
      3'b110 : _zz_rotScorer_curScore_13 = _zz_rotScorer_curScore_6;
      default : _zz_rotScorer_curScore_13 = _zz_rotScorer_curScore_7;
    endcase
  end

  `ifndef SYNTHESIS
  always @(*) begin
    case(state)
      Ddr3State_RST_WAIT : state_string = "RST_WAIT      ";
      Ddr3State_CKE_WAIT : state_string = "CKE_WAIT      ";
      Ddr3State_CONFIG_1 : state_string = "CONFIG_1      ";
      Ddr3State_ZQCL : state_string = "ZQCL          ";
      Ddr3State_WRITE_LEVELING : state_string = "WRITE_LEVELING";
      Ddr3State_READ_CALIB : state_string = "READ_CALIB    ";
      Ddr3State_IDLE : state_string = "IDLE          ";
      Ddr3State_READ : state_string = "READ          ";
      Ddr3State_WRITE : state_string = "WRITE         ";
      Ddr3State_PRECHARGE : state_string = "PRECHARGE     ";
      Ddr3State_REFRESH : state_string = "REFRESH       ";
      default : state_string = "??????????????";
    endcase
  end
  `endif

  assign CMD_SetModeReg = 3'b000;
  assign CMD_AutoRefresh = 3'b001;
  assign CMD_PreCharge = 3'b010;
  assign CMD_BankActivate = 3'b011;
  assign CMD_Write = 3'b100;
  assign CMD_Read = 3'b101;
  assign CMD_ZQCL = 3'b110;
  assign CMD_NOP = 3'b111;
  assign M_BL = 2'b01;
  assign M_CAS = 4'b0100;
  assign M_CWL = 3'b000;
  assign M_WR = 3'b010;
  assign M_DLLReset = 1'b1;
  assign M_RTT_NOM = 3'b000;
  assign M_RTT_WR = 2'b01;
  assign M_DRIVE = 2'b00;
  assign M_AL = 2'b00;
  assign MR0 = {{{{{{{{3'b000,1'b0},M_WR},M_DLLReset},1'b0},M_CAS[3 : 1]},1'b0},M_CAS[0]},M_BL};
  assign MR1 = {{{{{{{{{3'b001,3'b000},M_RTT_NOM[2]},2'b00},M_RTT_NOM[1]},M_DRIVE[1]},M_AL},M_RTT_NOM[0]},M_DRIVE[0]},1'b0};
  assign MR2 = {{{3'b010,7'h0},M_CWL},3'b000};
  assign MR2_RTT_WR = {{{{{3'b010,2'b00},M_RTT_WR},3'b000},M_CWL},3'b000};
  assign MR3 = {3'b011,13'h0};
  assign trainPat = 128'ha707a606a505a404a303a202a101a000;
  assign poisonPat = (~ trainPat);
  always @(*) begin
    rotScorer_eqBits[0] = (rotScorer_trainLatch[15 : 0] == trainPat[15 : 0]);
    rotScorer_eqBits[1] = (rotScorer_trainLatch[31 : 16] == trainPat[31 : 16]);
    rotScorer_eqBits[2] = (rotScorer_trainLatch[47 : 32] == trainPat[47 : 32]);
    rotScorer_eqBits[3] = (rotScorer_trainLatch[63 : 48] == trainPat[63 : 48]);
    rotScorer_eqBits[4] = (rotScorer_trainLatch[79 : 64] == trainPat[79 : 64]);
    rotScorer_eqBits[5] = (rotScorer_trainLatch[95 : 80] == trainPat[95 : 80]);
    rotScorer_eqBits[6] = (rotScorer_trainLatch[111 : 96] == trainPat[111 : 96]);
    rotScorer_eqBits[7] = (rotScorer_trainLatch[127 : 112] == trainPat[127 : 112]);
  end

  assign _zz_rotScorer_curScore = 4'b0000;
  assign _zz_rotScorer_curScore_1 = 4'b0001;
  assign _zz_rotScorer_curScore_2 = 4'b0001;
  assign _zz_rotScorer_curScore_3 = 4'b0010;
  assign _zz_rotScorer_curScore_4 = 4'b0001;
  assign _zz_rotScorer_curScore_5 = 4'b0010;
  assign _zz_rotScorer_curScore_6 = 4'b0010;
  assign _zz_rotScorer_curScore_7 = 4'b0011;
  assign rotScorer_curScore = (_zz_rotScorer_curScore_8 + _zz_rotScorer_curScore_13);
  assign winEndRaw = (sweepMag0 + sweepMagN);
  assign winEnd = (((sweepMagN == 7'h0) || (7'h40 < winEndRaw)) ? 7'h40 : winEndRaw[6 : 0]);
  assign winDoneNow = (((sweepMagN != 7'h0) && (! s2Side)) && (s2Mag == winEnd));
  assign when_Ddr3ControllerCore_l306 = ((((state == Ddr3State_IDLE) || (state == Ddr3State_READ)) || (state == Ddr3State_WRITE)) || (state == Ddr3State_PRECHARGE));
  assign when_Ddr3ControllerCore_l307 = (refresh_timer == 11'h250);
  assign when_Ddr3ControllerCore_l413 = io_phy_rburst[0];
  assign when_Ddr3ControllerCore_l414 = io_phy_rburst[1];
  assign rdCyc = (_zz_rdCyc + 9'h001);
  assign rotSplit = {8'd0, _zz_rotSplit};
  assign when_Ddr3ControllerCore_l459 = ((state == Ddr3State_READ_CALIB) && (((rdCyc <= cycle) && (cycle <= _zz_when_Ddr3ControllerCore_l459)) && (cycle <= 9'h00a)));
  assign when_Ddr3ControllerCore_l464 = ((state == Ddr3State_READ) && (((rdCyc <= cycle) && (cycle <= _zz_when_Ddr3ControllerCore_l464)) && (cycle <= _zz_when_Ddr3ControllerCore_l464_4)));
  assign inRow = io_req_payload_addr[20 : 7];
  assign inBank = io_req_payload_addr[23 : 21];
  assign inSameRow = ((inBank == openBank) && (inRow == openRow));
  assign canAcceptWrStream = ((((((((state == Ddr3State_WRITE) && (! trainDone)) && wrStreamOpen) && (! refresh_due)) && (wrExtraCnt < 8'h7f)) && (9'h001 <= cycle)) && io_req_payload_write) && inSameRow);
  assign canAcceptRdStream = (((((((state == Ddr3State_READ) && rdStreamOpen) && (! refresh_due)) && (rdExtraCnt < 8'h7f)) && (9'h002 <= cycle)) && (! io_req_payload_write)) && inSameRow);
  assign acceptReq = (((((state == Ddr3State_IDLE) && (! busy)) && (! refresh_due)) || canAcceptWrStream) || canAcceptRdStream);
  assign io_req_ready = acceptReq;
  assign when_Ddr3ControllerCore_l504 = (wserRstCnt != 3'b000);
  assign when_Ddr3ControllerCore_l509 = (! (wserRstCnt != 3'b000));
  assign when_Ddr3ControllerCore_l524 = (tick_counter == 17'h0000f);
  assign _zz_A_0 = (MR1 | 16'h0084);
  assign when_Ddr3ControllerCore_l637 = (io_phy_dq_raw[0] && io_phy_dq_raw[8]);
  assign when_Ddr3ControllerCore_l596 = (wlVoteN == 3'b011);
  assign when_Ddr3ControllerCore_l609 = (wlevel_tries == 9'h1ff);
  assign when_Ddr3ControllerCore_l625 = (wlevel_cnt == 4'b0001);
  assign when_Ddr3ControllerCore_l614 = ((! (3'b010 <= _zz_when_Ddr3ControllerCore_l614)) || (wstep < 8'h08));
  assign when_Ddr3ControllerCore_l770 = ((9'h00b <= cycle) && (cycle < 9'h013));
  assign _zz_rotScorer_sweepRot = _zz__zz_rotScorer_sweepRot[2:0];
  assign when_Ddr3Calibration_l25 = ((_zz_rotScorer_sweepRot == 3'b000) || (rotScorer_sweepScore < rotScorer_curScore));
  assign when_Ddr3ControllerCore_l787 = ((((! aligning) && (anchorLeft == 2'b00)) && (settleLeft == 2'b00)) && (pinLeft == 2'b00));
  assign when_Ddr3ControllerCore_l792 = ((((! aligning) && (anchorLeft == 2'b00)) && (settleLeft == 2'b00)) && (pinLeft == 2'b00));
  assign when_Ddr3ControllerCore_l812 = (scanOn && ((aligning || (anchorLeft != 2'b00)) || (settleLeft != 2'b00)));
  assign when_Ddr3ControllerCore_l814 = (anchorLeft != 2'b00);
  assign when_Ddr3ControllerCore_l826 = (navigateLeft != 8'h0);
  assign when_Ddr3ControllerCore_l850 = (((aligning || (anchorLeft != 2'b00)) || (settleLeft != 2'b00)) || (pinLeft != 2'b00));
  assign when_Ddr3ControllerCore_l851 = (anchorLeft != 2'b00);
  assign when_Ddr3ControllerCore_l866 = (navigateLeft != 8'h0);
  assign when_Ddr3ControllerCore_l891 = (pinLeft != 2'b00);
  assign when_Ddr3ControllerCore_l909 = ((settleLeft == 2'b01) && applyArmed);
  assign when_Ddr3ControllerCore_l934 = (settleLeft == 2'b00);
  assign when_Ddr3ControllerCore_l939 = (bestCntDll < rotScorer_sweepScore);
  assign when_Ddr3ControllerCore_l949 = (bestCntDll == 4'b1000);
  assign when_Ddr3ControllerCore_l974 = ((s2Side && (s2Mag == 7'h40)) && (rclkpos == 2'b11));
  assign when_Ddr3ControllerCore_l1010 = (rclkpos == 2'b11);
  assign when_Ddr3ControllerCore_l1016 = (((! s2Side) && (s2Mag == 7'h40)) && (! winDoneNow));
  assign when_Ddr3ControllerCore_l1038 = ((s0Mag != 7'h40) && (! winDoneNow));
  assign when_Ddr3ControllerCore_l1057 = (! training);
  assign when_Ddr3ControllerCore_l1062 = (! winDoneNow);
  assign when_Ddr3ControllerCore_l1087 = (bestCnt < rotScorer_sweepScore);
  assign when_Ddr3ControllerCore_l1095 = (rclksel == 3'b111);
  assign when_Ddr3ControllerCore_l1099 = (rcalib_tries == 10'h028);
  assign when_Ddr3ControllerCore_l1106 = ((! training) && (! dllSweepDone));
  assign when_Ddr3ControllerCore_l1114 = ((! scanOn) && (! shiftCalDone));
  assign when_Ddr3ControllerCore_l1116 = ((bestCnt == 4'b1000) && ((tryMode == 2'b00) || (! 1'b0)));
  assign when_Ddr3ControllerCore_l1122 = ((tryMode == 2'b00) || (best0 < bestCnt));
  assign when_Ddr3ControllerCore_l1130 = (tryMode < 2'b11);
  assign _zz_wrMode = (tryMode + 2'b01);
  assign when_Ddr3ControllerCore_l1138 = (bestCnt <= best0);
  assign when_Ddr3ControllerCore_l1156 = (bestSurveyCnt < bestCnt);
  assign when_Ddr3ControllerCore_l1163 = (bestCnt == 4'b1000);
  assign when_Ddr3ControllerCore_l1172 = ((! scSide) && (_zz_when_Ddr3ControllerCore_l1172 <= 7'h40));
  assign _zz_s0Mag = (scMag + 7'h02);
  assign when_Ddr3ControllerCore_l1184 = (_zz_when_Ddr3ControllerCore_l1184 <= 7'h40);
  assign _zz_s0Mag_1 = (scMag + 7'h02);
  assign when_Ddr3ControllerCore_l1177 = (! scSide);
  assign when_Ddr3ControllerCore_l1213 = (sweepMagN != 7'h0);
  assign when_Ddr3ControllerCore_l1250 = (bestCnt == 4'b1000);
  assign when_Ddr3ControllerCore_l1295 = (! training);
  assign when_Ddr3ControllerCore_l1303 = ((bestCnt < 4'b1000) && ((wTry < 6'h02) || (wOffMag <= 6'h38)));
  assign when_Ddr3ControllerCore_l1304 = ((wTry == 6'h0) || (bestWCnt < bestCnt));
  assign _zz_wOffMag = ((wOffMag == 6'h04) ? 6'h08 : _zz__zz_wOffMag);
  assign when_Ddr3ControllerCore_l1314 = (wTry == 6'h0);
  assign _zz_wstep = (_zz__zz_wstep + 9'h006);
  assign when_Ddr3ControllerCore_l1325 = (wTry < 6'h3f);
  assign when_Ddr3ControllerCore_l1326 = (! wOffNeg);
  assign _zz_wstep_1 = (_zz__zz_wstep_1_1 + _zz__zz_wstep_1_3);
  assign when_Ddr3ControllerCore_l1329 = (_zz_when_Ddr3ControllerCore_l1329 <= wBase);
  assign when_Ddr3ControllerCore_l1318 = (wTry == 6'h01);
  assign when_Ddr3ControllerCore_l1354 = (bestCnt < bestWCnt);
  assign _zz_openRow = io_req_payload_addr[20 : 7];
  assign _zz_openBank = io_req_payload_addr[23 : 21];
  assign _zz_cycle = ((rowOpen && (_zz_openBank == openBank)) && (_zz_openRow == openRow));
  assign when_Ddr3ControllerCore_l1529 = (rowOpen && (! _zz_cycle));
  assign when_Ddr3ControllerCore_l1538 = (! rowOpen);
  assign when_Ddr3ControllerCore_l1564 = (cycle == 9'h002);
  assign _zz_openRow_1 = reqReg_addr[20 : 7];
  assign _zz_openBank_1 = reqReg_addr[23 : 21];
  assign _zz_BA_2 = reqReg_addr[23 : 21];
  assign _zz_A_2 = (_zz__zz_A_2 | 16'h1000);
  assign when_Ddr3ControllerCore_l1604 = (cycle == 9'h001);
  assign when_Ddr3ControllerCore_l1608 = ((cycle == 9'h002) || rdHavePending);
  assign when_Ddr3ControllerCore_l1614 = (canAcceptRdStream && io_req_valid);
  assign when_Ddr3ControllerCore_l1613 = (9'h002 <= cycle);
  assign _zz_when_Ddr3ControllerCore_l1632 = (9'h009 + rotSplit);
  assign _zz_data_ready = ((_zz_when_Ddr3ControllerCore_l1632 <= cycle) && (rdRspLeft != 8'h0));
  assign when_Ddr3ControllerCore_l1632 = (((((! rdStreamOpen) && (! rdHavePending)) && (rdRspLeft == 8'h0)) && (! data_ready)) && (_zz_when_Ddr3ControllerCore_l1632_1 <= cycle));
  assign _zz_A_2_1 = {reqReg_addr[6 : 0],3'b000};
  assign _zz_when_Ddr3ControllerCore_l1649 = (cycle == 9'h001);
  assign when_Ddr3ControllerCore_l1649 = (trainDone ? _zz_when_Ddr3ControllerCore_l1649 : (_zz_when_Ddr3ControllerCore_l1649 || wrHavePending));
  assign when_Ddr3ControllerCore_l1673 = (((! trainDone) && canAcceptWrStream) && io_req_valid);
  assign when_Ddr3ControllerCore_l1662 = (cycle == ((2'b10 <= wrMode) ? 9'h008 : 9'h007));
  assign when_Ddr3ControllerCore_l1684 = (wrCooldown != 4'b0000);
  assign when_Ddr3ControllerCore_l1688 = (((((! when_Ddr3ControllerCore_l1649) && (! st1Valid)) && (! st2Valid)) && (! st3Valid)) && (wrCooldown == 4'b0000));
  assign when_Ddr3ControllerCore_l1696 = (st1Valid && (! st2Valid));
  assign when_Ddr3ControllerCore_l1726 = (st1Valid && (! st2Valid));
  assign when_Ddr3ControllerCore_l1762 = (st1Valid && (! st2Valid));
  assign when_Ddr3ControllerCore_l1765 = (st2Valid && (! st3Valid));
  assign when_Ddr3ControllerCore_l1775 = (st3Valid && st2Valid);
  assign when_Ddr3ControllerCore_l1796 = (st2Valid && (! st3Valid));
  assign when_Ddr3ControllerCore_l1806 = (st3Valid && st2Valid);
  assign when_Ddr3ControllerCore_l1836 = ((cycle == 9'h001) || (cycle == 9'h002));
  assign when_Ddr3ControllerCore_l1840 = (cycle == 9'h010);
  assign selVec_1 = ((3'b111 <= bestRot) ? dqPrevVec_1 : io_phy_dq_in_1);
  assign selVec_2 = ((3'b110 <= bestRot) ? dqPrevVec_2 : io_phy_dq_in_2);
  assign selVec_3 = ((3'b101 <= bestRot) ? dqPrevVec_3 : io_phy_dq_in_3);
  assign selVec_4 = ((3'b100 <= bestRot) ? dqPrevVec_4 : io_phy_dq_in_4);
  assign selVec_5 = ((3'b011 <= bestRot) ? dqPrevVec_5 : io_phy_dq_in_5);
  assign selVec_6 = ((3'b010 <= bestRot) ? dqPrevVec_6 : io_phy_dq_in_6);
  assign selVec_7 = ((3'b001 <= bestRot) ? dqPrevVec_7 : io_phy_dq_in_7);
  assign rotS0_0 = (bestRot[0] ? selVec_7 : io_phy_dq_in_0);
  assign rotS0_1 = (bestRot[0] ? io_phy_dq_in_0 : selVec_1);
  assign rotS0_2 = (bestRot[0] ? selVec_1 : selVec_2);
  assign rotS0_3 = (bestRot[0] ? selVec_2 : selVec_3);
  assign rotS0_4 = (bestRot[0] ? selVec_3 : selVec_4);
  assign rotS0_5 = (bestRot[0] ? selVec_4 : selVec_5);
  assign rotS0_6 = (bestRot[0] ? selVec_5 : selVec_6);
  assign rotS0_7 = (bestRot[0] ? selVec_6 : selVec_7);
  assign rotS1_0 = (bestRot[1] ? rotS0_6 : rotS0_0);
  assign rotS1_1 = (bestRot[1] ? rotS0_7 : rotS0_1);
  assign rotS1_2 = (bestRot[1] ? rotS0_0 : rotS0_2);
  assign rotS1_3 = (bestRot[1] ? rotS0_1 : rotS0_3);
  assign rotS1_4 = (bestRot[1] ? rotS0_2 : rotS0_4);
  assign rotS1_5 = (bestRot[1] ? rotS0_3 : rotS0_5);
  assign rotS1_6 = (bestRot[1] ? rotS0_4 : rotS0_6);
  assign rotS1_7 = (bestRot[1] ? rotS0_5 : rotS0_7);
  assign rdataVec_0 = (bestRot[2] ? rotS1_4 : rotS1_0);
  assign rdataVec_1 = (bestRot[2] ? rotS1_5 : rotS1_1);
  assign rdataVec_2 = (bestRot[2] ? rotS1_6 : rotS1_2);
  assign rdataVec_3 = (bestRot[2] ? rotS1_7 : rotS1_3);
  assign rdataVec_4 = (bestRot[2] ? rotS1_0 : rotS1_4);
  assign rdataVec_5 = (bestRot[2] ? rotS1_1 : rotS1_5);
  assign rdataVec_6 = (bestRot[2] ? rotS1_2 : rotS1_6);
  assign rdataVec_7 = (bestRot[2] ? rotS1_3 : rotS1_7);
  assign io_rsp_valid = data_ready;
  assign io_rsp_payload_rdata = {{{{{{{rdataVec_7,rdataVec_6},rdataVec_5},rdataVec_4},rdataVec_3},rdataVec_2},rdataVec_1},rdataVec_0};
  assign io_phy_dqs_hold = dqs_hold;
  assign io_phy_dqs_hold_hi = dqs_hold_hi;
  assign io_phy_wstep = wstep;
  assign io_phy_rloadn = 1'b0;
  assign io_phy_rmove = rmove;
  assign io_phy_rdir = rdir;
  assign io_phy_rclkpos = rclkpos;
  assign io_phy_rclksel = rclksel;
  assign io_phy_dqs_read = (dqs_read_lo ? 4'b1111 : 4'b0000);
  assign io_phy_dqs_read_hi = (dqs_read_hi ? 4'b1111 : 4'b0000);
  assign io_phy_dq_out_0 = dq_out_0;
  assign io_phy_dq_out_1 = dq_out_1;
  assign io_phy_dq_out_2 = dq_out_2;
  assign io_phy_dq_out_3 = dq_out_3;
  assign io_phy_dq_out_4 = dq_out_4;
  assign io_phy_dq_out_5 = dq_out_5;
  assign io_phy_dq_out_6 = dq_out_6;
  assign io_phy_dq_out_7 = dq_out_7;
  assign io_phy_dq_oen = dq_oen;
  assign io_phy_dqs_out = dqs_out;
  assign io_phy_dqs_oen = dqs_oen;
  assign io_phy_dm_out_0 = dm_out_0;
  assign io_phy_dm_out_1 = dm_out_1;
  assign io_phy_dm_out_2 = dm_out_2;
  assign io_phy_dm_out_3 = dm_out_3;
  assign io_phy_dm_out_4 = dm_out_4;
  assign io_phy_dm_out_5 = dm_out_5;
  assign io_phy_dm_out_6 = dm_out_6;
  assign io_phy_dm_out_7 = dm_out_7;
  assign io_phy_nRAS_0 = nRAS_0;
  assign io_phy_nRAS_1 = nRAS_1;
  assign io_phy_nRAS_2 = nRAS_2;
  assign io_phy_nRAS_3 = nRAS_3;
  assign io_phy_nCAS_0 = nCAS_0;
  assign io_phy_nCAS_1 = nCAS_1;
  assign io_phy_nCAS_2 = nCAS_2;
  assign io_phy_nCAS_3 = nCAS_3;
  assign io_phy_nWE_0 = nWE_0;
  assign io_phy_nWE_1 = nWE_1;
  assign io_phy_nWE_2 = nWE_2;
  assign io_phy_nWE_3 = nWE_3;
  assign io_phy_A_0 = A_0;
  assign io_phy_A_1 = A_1;
  assign io_phy_A_2 = A_2;
  assign io_phy_A_3 = A_3;
  assign io_phy_BA_0 = BA_0;
  assign io_phy_BA_1 = BA_1;
  assign io_phy_BA_2 = BA_2;
  assign io_phy_BA_3 = BA_3;
  assign io_phy_CKE = CKE;
  assign io_phy_resetn_delay = resetn_delay;
  assign io_phy_wser_rst = wser_rst;
  assign when_Ddr3ControllerCore_l2036 = (((((io_phy_rst_lock_n && (! _zz_when_Ddr3ControllerCore_l2036)) && (! busy)) && (state == Ddr3State_IDLE)) && wlevel_done) && rcalib_done);
  assign io_init_done = init_done_latched;
  assign io_write_level_done = wlevel_done;
  assign io_read_calib_done = rcalib_done;
  assign io_wstep = wstep;
  assign io_rclkpos = rclkpos;
  assign io_rclksel = rclksel;
  assign io_best_rot = bestRot;
  assign io_best_score = bestCnt;
  assign io_dbg_state = state;
  assign io_dbg_cal = 32'h0;
  assign io_dbg_wsweep = 160'h0;
  always @(posedge io_pclk or posedge _zz_when_Ddr3ControllerCore_l2036) begin
    if(_zz_when_Ddr3ControllerCore_l2036) begin
      state <= Ddr3State_RST_WAIT;
      cycle <= 9'h0;
      tick_counter <= 17'h0ea60;
      tick <= 1'b0;
      resetn_delay <= 1'b0;
      CKE <= 1'b0;
      busy <= 1'b1;
      data_ready <= 1'b0;
      init_done_latched <= 1'b0;
      rowOpen <= 1'b0;
      openBank <= 3'b000;
      openRow <= 14'h0;
      prechForReq <= 1'b0;
      wrStreamOpen <= 1'b0;
      wrHavePending <= 1'b0;
      wrExtraCnt <= 8'h0;
      wrCooldown <= 4'b0000;
      st1Valid <= 1'b0;
      st2Valid <= 1'b0;
      st3Valid <= 1'b0;
      rdStreamOpen <= 1'b0;
      rdHavePending <= 1'b0;
      rdExtraCnt <= 8'h0;
      rdRspLeft <= 8'h0;
      wlevel_done <= 1'b0;
      wlevel_cnt <= 4'b0000;
      wlevel_tries <= 9'h0;
      wlVoteN <= 3'b000;
      wlVoteCnt <= 3'b000;
      wlVoteCnt0 <= 3'b000;
      wlVoteCnt1 <= 3'b000;
      wlLockedR <= 1'b0;
      wlLockedStepR <= 8'h0;
      wstep <= 8'h0;
      rcalib_done <= 1'b0;
      rcalib_cnt <= 4'b0000;
      rcalib_tries <= 10'h0;
      rclkpos <= 2'b00;
      rclksel <= 3'b000;
      rburst_seen <= 2'b00;
      dqs_hold <= 1'b0;
      dqs_hold_hi <= 1'b0;
      training <= 1'b1;
      trainDone <= 1'b0;
      needPoison <= 1'b0;
      rotScorer_trainLatch <= 128'h0;
      rotScorer_sweepScore <= 4'b0000;
      rotScorer_sweepRot <= 3'b000;
      rotScorer_sweepMiss <= 8'h0;
      wserRstCnt <= 3'b000;
      wser_rst <= 1'b0;
      bestCnt <= 4'b0000;
      bestPos <= 2'b00;
      bestSel <= 3'b000;
      bestRot <= 3'b000;
      wrMode <= 2'b00;
      shiftCalDone <= 1'b0;
      tryMode <= 2'b00;
      wCalDone <= 1'b0;
      wTry <= 6'h0;
      wBase <= 8'h0;
      wOffMag <= 6'h0;
      wOffNeg <= 1'b0;
      wlSavedWstep <= 8'h0;
      bestWstep <= 8'h0;
      best0 <= 4'b0000;
      best0Pos <= 2'b00;
      best0Sel <= 3'b000;
      best0Rot <= 3'b000;
      bestMode <= 2'b00;
      bestWCnt <= 4'b0000;
      bestWPos <= 2'b00;
      bestWSel <= 3'b000;
      bestWRot <= 3'b000;
      bestWMode <= 2'b00;
      dllSweepOn <= 1'b0;
      dllSweepDone <= 1'b0;
      bestCntDll <= 4'b0000;
      needFinalSurvey <= 1'b0;
      s0Side <= 1'b0;
      s0Mag <= 7'h0;
      s1Side <= 1'b0;
      s1Mag <= 7'h0;
      s2Side <= 1'b0;
      s2Mag <= 7'h0;
      bestSide <= 1'b0;
      bestMag <= 7'h0;
      scanOn <= 1'b0;
      scSide <= 1'b0;
      scMag <= 7'h0;
      bestSurveyCnt <= 4'b0000;
      bestSurveySide <= 1'b0;
      bestSurveyMag <= 7'h0;
      anchorLeft <= 2'b00;
      aligning <= 1'b0;
      settleLeft <= 2'b00;
      pinLeft <= 2'b00;
      bistReturn <= 1'b0;
      sweepMag0 <= 7'h0;
      sweepMagN <= 7'h0;
      applyArmed <= 1'b0;
      navigateLeft <= 8'h0;
      rmove <= 1'b0;
      rdir <= 1'b0;
      refresh_timer <= 11'h0;
      refresh_due <= 1'b0;
      nRAS_0 <= 1'b1;
      nRAS_1 <= 1'b1;
      nRAS_2 <= 1'b1;
      nRAS_3 <= 1'b1;
      nCAS_0 <= 1'b1;
      nCAS_1 <= 1'b1;
      nCAS_2 <= 1'b1;
      nCAS_3 <= 1'b1;
      nWE_0 <= 1'b1;
      nWE_1 <= 1'b1;
      nWE_2 <= 1'b1;
      nWE_3 <= 1'b1;
      A_0 <= 14'h0;
      A_1 <= 14'h0;
      A_2 <= 14'h0;
      A_3 <= 14'h0;
      BA_0 <= 3'b000;
      BA_1 <= 3'b000;
      BA_2 <= 3'b000;
      BA_3 <= 3'b000;
      dq_out_0 <= 16'h0;
      dq_out_1 <= 16'h0;
      dq_out_2 <= 16'h0;
      dq_out_3 <= 16'h0;
      dq_out_4 <= 16'h0;
      dq_out_5 <= 16'h0;
      dq_out_6 <= 16'h0;
      dq_out_7 <= 16'h0;
      dq_oen <= 4'b1111;
      dqs_out <= 8'h0;
      dqs_oen <= 4'b1111;
      dm_out_0 <= 2'b11;
      dm_out_1 <= 2'b11;
      dm_out_2 <= 2'b11;
      dm_out_3 <= 2'b11;
      dm_out_4 <= 2'b11;
      dm_out_5 <= 2'b11;
      dm_out_6 <= 2'b11;
      dm_out_7 <= 2'b11;
      dqs_read_lo <= 1'b0;
      dqs_read_hi <= 1'b0;
      dqPrevVec_0 <= 16'h0;
      dqPrevVec_1 <= 16'h0;
      dqPrevVec_2 <= 16'h0;
      dqPrevVec_3 <= 16'h0;
      dqPrevVec_4 <= 16'h0;
      dqPrevVec_5 <= 16'h0;
      dqPrevVec_6 <= 16'h0;
      dqPrevVec_7 <= 16'h0;
    end else begin
      sweepMag0 <= 7'h0;
      sweepMagN <= 7'h0;
      if(when_Ddr3ControllerCore_l306) begin
        if(when_Ddr3ControllerCore_l307) begin
          refresh_due <= 1'b1;
          refresh_timer <= 11'h0;
        end else begin
          refresh_timer <= (refresh_timer + 11'h001);
        end
      end
      if(when_Ddr3ControllerCore_l413) begin
        rburst_seen[0] <= 1'b1;
      end
      if(when_Ddr3ControllerCore_l414) begin
        rburst_seen[1] <= 1'b1;
      end
      dqs_read_lo <= 1'b0;
      dqs_read_hi <= 1'b0;
      if(when_Ddr3ControllerCore_l459) begin
        dqs_read_lo <= 1'b1;
        dqs_read_hi <= 1'b1;
      end
      if(when_Ddr3ControllerCore_l464) begin
        dqs_read_lo <= 1'b1;
        dqs_read_hi <= 1'b1;
      end
      if(io_phy_rst_lock_n) begin
        nRAS_0 <= 1'b1;
        nCAS_0 <= 1'b1;
        nWE_0 <= 1'b1;
        A_0 <= 14'h0;
        BA_0 <= 3'b000;
        nRAS_1 <= 1'b1;
        nCAS_1 <= 1'b1;
        nWE_1 <= 1'b1;
        A_1 <= 14'h0;
        BA_1 <= 3'b000;
        nRAS_2 <= 1'b1;
        nCAS_2 <= 1'b1;
        nWE_2 <= 1'b1;
        A_2 <= 14'h0;
        BA_2 <= 3'b000;
        nRAS_3 <= 1'b1;
        nCAS_3 <= 1'b1;
        nWE_3 <= 1'b1;
        A_3 <= 14'h0;
        BA_3 <= 3'b000;
        dm_out_0 <= 2'b11;
        dm_out_1 <= 2'b11;
        dm_out_2 <= 2'b11;
        dm_out_3 <= 2'b11;
        dm_out_4 <= 2'b11;
        dm_out_5 <= 2'b11;
        dm_out_6 <= 2'b11;
        dm_out_7 <= 2'b11;
        dqs_oen <= 4'b1111;
        dq_oen <= 4'b1111;
        dqs_out <= 8'h0;
        dqs_hold <= 1'b0;
        dqs_hold_hi <= 1'b0;
        wser_rst <= 1'b0;
        if(when_Ddr3ControllerCore_l504) begin
          wserRstCnt <= (wserRstCnt - 3'b001);
          wser_rst <= (3'b010 < wserRstCnt);
        end
        if(when_Ddr3ControllerCore_l509) begin
          cycle <= ((cycle == 9'h1ff) ? 9'h1ff : _zz_cycle_1);
          tick <= (tick_counter == 17'h00001);
          tick_counter <= ((tick_counter == 17'h0) ? 17'h0 : _zz_tick_counter);
          case(state)
            Ddr3State_RST_WAIT : begin
              if(tick) begin
                resetn_delay <= 1'b1;
                tick_counter <= 17'h09484;
                state <= Ddr3State_CKE_WAIT;
              end
            end
            Ddr3State_CKE_WAIT : begin
              if(when_Ddr3ControllerCore_l524) begin
                CKE <= 1'b1;
              end
              if(tick) begin
                state <= Ddr3State_CONFIG_1;
                cycle <= 9'h0;
              end
            end
            Ddr3State_CONFIG_1 : begin
              case(cycle)
                9'h0 : begin
                  nRAS_0 <= CMD_SetModeReg[2];
                  nCAS_0 <= CMD_SetModeReg[1];
                  nWE_0 <= CMD_SetModeReg[0];
                  BA_0 <= MR2[15 : 13];
                  A_0 <= {1'd0, _zz_A_0_1};
                end
                9'h002 : begin
                  nRAS_0 <= CMD_SetModeReg[2];
                  nCAS_0 <= CMD_SetModeReg[1];
                  nWE_0 <= CMD_SetModeReg[0];
                  BA_0 <= MR3[15 : 13];
                  A_0 <= {1'd0, _zz_A_0_2};
                end
                9'h004 : begin
                  nRAS_0 <= CMD_SetModeReg[2];
                  nCAS_0 <= CMD_SetModeReg[1];
                  nWE_0 <= CMD_SetModeReg[0];
                  BA_0 <= MR1[15 : 13];
                  A_0 <= {1'd0, _zz_A_0_3};
                end
                9'h006 : begin
                  nRAS_0 <= CMD_SetModeReg[2];
                  nCAS_0 <= CMD_SetModeReg[1];
                  nWE_0 <= CMD_SetModeReg[0];
                  BA_0 <= MR0[15 : 13];
                  A_0 <= {1'd0, _zz_A_0_4};
                end
                9'h00a : begin
                  nRAS_0 <= CMD_ZQCL[2];
                  nCAS_0 <= CMD_ZQCL[1];
                  nWE_0 <= CMD_ZQCL[0];
                  BA_0 <= 3'b000;
                  A_0 <= (_zz_A_0_5 <<< 10);
                  tick_counter <= 17'h00202;
                  state <= Ddr3State_ZQCL;
                end
                default : begin
                end
              endcase
            end
            Ddr3State_ZQCL : begin
              if(tick) begin
                state <= Ddr3State_WRITE_LEVELING;
                cycle <= 9'h0;
              end
            end
            Ddr3State_WRITE_LEVELING : begin
              case(cycle)
                9'h0 : begin
                  nRAS_0 <= CMD_SetModeReg[2];
                  nCAS_0 <= CMD_SetModeReg[1];
                  nWE_0 <= CMD_SetModeReg[0];
                  BA_0 <= _zz_A_0[15 : 13];
                  A_0 <= {1'd0, _zz_A_0_7};
                  wlevel_cnt <= 4'b0000;
                  wlVoteN <= 3'b000;
                  wlVoteCnt <= 3'b000;
                end
                9'h00a, 9'h00c, 9'h00d, 9'h00e, 9'h00f, 9'h010 : begin
                  dqs_out <= 8'h0;
                  dqs_oen <= 4'b0000;
                end
                9'h00b : begin
                  dqs_out <= 8'h55;
                  dqs_oen <= 4'b0000;
                end
                9'h011 : begin
                  dqs_out <= 8'h0;
                  dqs_oen <= 4'b0000;
                  if(when_Ddr3ControllerCore_l596) begin
                    wlVoteN <= 3'b000;
                    wlVoteCnt <= 3'b000;
                    wlevel_tries <= (wlevel_tries + 9'h001);
                    if(when_Ddr3ControllerCore_l609) begin
                      wlevel_done <= 1'b1;
                      wstep <= 8'hff;
                      nRAS_0 <= CMD_SetModeReg[2];
                      nCAS_0 <= CMD_SetModeReg[1];
                      nWE_0 <= CMD_SetModeReg[0];
                      BA_0 <= MR1[15 : 13];
                      A_0 <= {1'd0, _zz_A_0_8};
                    end else begin
                      if(when_Ddr3ControllerCore_l614) begin
                        wstep <= _zz_wstep_2;
                        wlevel_cnt <= 4'b0000;
                        cycle <= 9'h00a;
                      end else begin
                        wlevel_cnt <= (wlevel_cnt + 4'b0001);
                        if(when_Ddr3ControllerCore_l625) begin
                          wlevel_done <= 1'b1;
                          wstep <= _zz_wstep_3;
                          nRAS_0 <= CMD_SetModeReg[2];
                          nCAS_0 <= CMD_SetModeReg[1];
                          nWE_0 <= CMD_SetModeReg[0];
                          BA_0 <= MR1[15 : 13];
                          A_0 <= {1'd0, _zz_A_0_9};
                        end else begin
                          cycle <= 9'h00a;
                        end
                      end
                    end
                  end else begin
                    if(when_Ddr3ControllerCore_l637) begin
                      wlVoteCnt <= (wlVoteCnt + 3'b001);
                    end
                    wlVoteN <= (wlVoteN + 3'b001);
                    cycle <= 9'h00a;
                  end
                end
                9'h013 : begin
                  nRAS_0 <= CMD_SetModeReg[2];
                  nCAS_0 <= CMD_SetModeReg[1];
                  nWE_0 <= CMD_SetModeReg[0];
                  BA_0 <= MR2_RTT_WR[15 : 13];
                  A_0 <= {1'd0, _zz_A_0_10};
                end
                9'h016 : begin
                  wserRstCnt <= 3'b101;
                  wlSavedWstep <= wstep;
                  state <= Ddr3State_READ_CALIB;
                  cycle <= 9'h0;
                end
                default : begin
                end
              endcase
            end
            Ddr3State_READ_CALIB : begin
              if(when_Ddr3ControllerCore_l770) begin
                if(when_Ddr3Calibration_l25) begin
                  rotScorer_sweepScore <= rotScorer_curScore;
                  rotScorer_sweepRot <= _zz_rotScorer_sweepRot;
                  rotScorer_sweepMiss <= (~ rotScorer_eqBits);
                end
                rotScorer_trainLatch <= {rotScorer_trainLatch[111 : 0],rotScorer_trainLatch[127 : 112]};
              end
              case(cycle)
                9'h0 : begin
                  nRAS_0 <= CMD_BankActivate[2];
                  nCAS_0 <= CMD_BankActivate[1];
                  nWE_0 <= CMD_BankActivate[0];
                  BA_0 <= 3'b000;
                  A_0 <= {13'd0, _zz_A_0_11};
                  dqs_hold <= 1'b1;
                  dqs_hold_hi <= 1'b1;
                  if(bistReturn) begin
                    bistReturn <= 1'b0;
                  end else begin
                    if(training) begin
                      shiftCalDone <= 1'b0;
                      tryMode <= 2'b00;
                      wrMode <= 2'b00;
                      bestMode <= 2'b00;
                      wCalDone <= 1'b0;
                      wTry <= 6'h0;
                      wBase <= 8'h0;
                      wOffMag <= 6'h0;
                      wOffNeg <= 1'b0;
                      bestWstep <= 8'h0;
                      bestWCnt <= 4'b0000;
                      bestWPos <= 2'b00;
                      bestWSel <= 3'b000;
                      bestWRot <= 3'b000;
                      bestWMode <= 2'b00;
                    end
                    rcalib_cnt <= 4'b0000;
                    rcalib_tries <= 10'h0;
                    bestCnt <= 4'b0000;
                    bestPos <= rclkpos;
                    bestSel <= rclksel;
                    bestRot <= 3'b000;
                    dllSweepOn <= 1'b0;
                    bestCntDll <= 4'b0000;
                    s0Side <= 1'b0;
                    s0Mag <= 7'h0;
                    s1Side <= 1'b0;
                    s1Mag <= 7'h0;
                    s2Side <= 1'b0;
                    s2Mag <= 7'h0;
                    bestSide <= 1'b0;
                    bestMag <= 7'h0;
                    scanOn <= 1'b0;
                    scSide <= 1'b0;
                    scMag <= 7'h0;
                    bestSurveyCnt <= 4'b0000;
                    bestSurveySide <= 1'b0;
                    bestSurveyMag <= 7'h0;
                    anchorLeft <= 2'b00;
                    aligning <= 1'b0;
                    settleLeft <= 2'b00;
                    pinLeft <= 2'b00;
                    applyArmed <= 1'b0;
                    navigateLeft <= 8'h0;
                  end
                end
                9'h001 : begin
                  nRAS_2 <= CMD_Read[2];
                  nCAS_2 <= CMD_Read[1];
                  nWE_2 <= CMD_Read[0];
                  BA_2 <= 3'b000;
                  A_2 <= (_zz_A_2_2 <<< 12);
                  rburst_seen <= 2'b00;
                end
                9'h002 : begin
                  nRAS_2 <= CMD_Read[2];
                  nCAS_2 <= CMD_Read[1];
                  nWE_2 <= CMD_Read[0];
                  BA_2 <= 3'b000;
                  A_2 <= (_zz_A_2_4 <<< 12);
                end
                9'h00a : begin
                  rotScorer_trainLatch <= {{{{{{{io_phy_dq_in_7,io_phy_dq_in_6},io_phy_dq_in_5},io_phy_dq_in_4},io_phy_dq_in_3},io_phy_dq_in_2},io_phy_dq_in_1},io_phy_dq_in_0};
                end
                9'h013 : begin
                  if(when_Ddr3ControllerCore_l787) begin
                    `ifndef SYNTHESIS
                      `ifdef FORMAL
                        assert(1'b0); // Ddr3ControllerCore.scala:L788
                      `else
                        if(!1'b0) begin
                          $display("NOTE RCALIB chk pos=%x sel=%x seen=%x score=%x rot=%x latch=%x best=%x tries=%x", rclkpos, rclksel, rburst_seen, rotScorer_sweepScore, rotScorer_sweepRot, rotScorer_trainLatch, bestCnt, rcalib_tries); // Ddr3ControllerCore.scala:L788
                        end
                      `endif
                    `endif
                  end
                  rcalib_cnt <= 4'b0000;
                  if(when_Ddr3ControllerCore_l792) begin
                    rcalib_tries <= (rcalib_tries + 10'h001);
                  end
                  if(when_Ddr3ControllerCore_l812) begin
                    rmove <= 1'b0;
                    if(when_Ddr3ControllerCore_l814) begin
                      anchorLeft <= (anchorLeft - 2'b01);
                      cycle <= 9'h001;
                    end else begin
                      if(aligning) begin
                        if(when_Ddr3ControllerCore_l826) begin
                          rdir <= s0Side;
                          rmove <= navigateLeft[0];
                          navigateLeft <= (navigateLeft - 8'h01);
                          cycle <= 9'h001;
                        end else begin
                          settleLeft <= 2'b10;
                          aligning <= 1'b0;
                          cycle <= 9'h001;
                        end
                      end else begin
                        settleLeft <= (settleLeft - 2'b01);
                        cycle <= 9'h001;
                      end
                    end
                  end else begin
                    if(dllSweepOn) begin
                      rmove <= 1'b0;
                      if(when_Ddr3ControllerCore_l850) begin
                        if(when_Ddr3ControllerCore_l851) begin
                          anchorLeft <= (anchorLeft - 2'b01);
                          cycle <= 9'h001;
                        end else begin
                          if(aligning) begin
                            if(when_Ddr3ControllerCore_l866) begin
                              rdir <= (applyArmed ? bestSide : s0Side);
                              rmove <= navigateLeft[0];
                              navigateLeft <= (navigateLeft - 8'h01);
                              cycle <= 9'h001;
                            end else begin
                              settleLeft <= 2'b10;
                              aligning <= 1'b0;
                              cycle <= 9'h001;
                            end
                          end else begin
                            if(when_Ddr3ControllerCore_l891) begin
                              dqs_hold <= 1'b1;
                              dqs_hold_hi <= 1'b1;
                              s1Side <= s0Side;
                              s1Mag <= s0Mag;
                              s2Side <= s1Side;
                              s2Mag <= s1Mag;
                              pinLeft <= (pinLeft - 2'b01);
                              cycle <= 9'h001;
                            end else begin
                              settleLeft <= (settleLeft - 2'b01);
                              s1Side <= s0Side;
                              s1Mag <= s0Mag;
                              s2Side <= s1Side;
                              s2Mag <= s1Mag;
                              if(when_Ddr3ControllerCore_l909) begin
                                rclkpos <= bestPos;
                                needFinalSurvey <= 1'b1;
                                dllSweepDone <= 1'b1;
                                dllSweepOn <= 1'b0;
                                applyArmed <= 1'b0;
                                `ifndef SYNTHESIS
                                  `ifdef FORMAL
                                    assert(1'b0); // Ddr3ControllerCore.scala:L919
                                  `else
                                    if(!1'b0) begin
                                      $display("NOTE RCALIB dll side=%x mag=%x pos=%x score=%x", bestSide, bestMag, bestPos, bestCntDll); // Ddr3ControllerCore.scala:L919
                                    end
                                  `endif
                                `endif
                                nRAS_0 <= CMD_PreCharge[2];
                                nCAS_0 <= CMD_PreCharge[1];
                                nWE_0 <= CMD_PreCharge[0];
                                BA_0 <= 3'b000;
                                A_0 <= {13'd0, _zz_A_0_12};
                              end else begin
                                cycle <= 9'h001;
                              end
                            end
                          end
                        end
                      end else begin
                        if(when_Ddr3ControllerCore_l934) begin
                          if(when_Ddr3ControllerCore_l939) begin
                            bestCntDll <= rotScorer_sweepScore;
                            bestMag <= s2Mag;
                            bestSide <= s2Side;
                            bestPos <= rclkpos;
                            bestSel <= rclksel;
                            bestRot <= rotScorer_sweepRot;
                          end
                          if(when_Ddr3ControllerCore_l949) begin
                            aligning <= 1'b1;
                            anchorLeft <= 2'b10;
                            navigateLeft <= ({1'd0,bestMag} <<< 1'd1);
                            applyArmed <= 1'b1;
                            s0Side <= bestSide;
                            s0Mag <= bestMag;
                            s1Side <= bestSide;
                            s1Mag <= bestMag;
                            s2Side <= bestSide;
                            s2Mag <= bestMag;
                            `ifndef SYNTHESIS
                              `ifdef FORMAL
                                assert(1'b0); // Ddr3ControllerCore.scala:L964
                              `else
                                if(!1'b0) begin
                                  $display("NOTE RCALIB dll side=%x mag=%x pos=%x score=%x", bestSide, bestMag, bestPos, bestCntDll); // Ddr3ControllerCore.scala:L964
                                end
                              `endif
                            `endif
                            cycle <= 9'h001;
                          end else begin
                            if(when_Ddr3ControllerCore_l974) begin
                              aligning <= 1'b1;
                              anchorLeft <= 2'b10;
                              navigateLeft <= ({1'd0,bestMag} <<< 1'd1);
                              applyArmed <= 1'b1;
                              s0Side <= bestSide;
                              s0Mag <= bestMag;
                              s1Side <= bestSide;
                              s1Mag <= bestMag;
                              s2Side <= bestSide;
                              s2Mag <= bestMag;
                              `ifndef SYNTHESIS
                                `ifdef FORMAL
                                  assert(1'b0); // Ddr3ControllerCore.scala:L987
                                `else
                                  if(!1'b0) begin
                                    $display("NOTE RCALIB dll side=%x mag=%x pos=%x score=%x", bestSide, bestMag, bestPos, bestCntDll); // Ddr3ControllerCore.scala:L987
                                  end
                                `endif
                              `endif
                              cycle <= 9'h001;
                            end else begin
                              s1Side <= s0Side;
                              s1Mag <= s0Mag;
                              s2Side <= s1Side;
                              s2Mag <= s1Mag;
                              rclkpos <= _zz_rclkpos;
                              rdir <= s0Side;
                              if(when_Ddr3ControllerCore_l1010) begin
                                if(when_Ddr3ControllerCore_l1016) begin
                                  s0Side <= 1'b1;
                                  s0Mag <= 7'h01;
                                  s1Side <= 1'b1;
                                  s1Mag <= 7'h01;
                                  s2Side <= 1'b1;
                                  s2Mag <= 7'h01;
                                  aligning <= 1'b1;
                                  anchorLeft <= 2'b10;
                                  navigateLeft <= 8'h02;
                                  applyArmed <= 1'b0;
                                  `ifndef SYNTHESIS
                                    `ifdef FORMAL
                                      assert(1'b0); // Ddr3ControllerCore.scala:L1028
                                    `else
                                      if(!1'b0) begin
                                        $display("NOTE RCALIB dll side switch to minus"); // Ddr3ControllerCore.scala:L1028
                                      end
                                    `endif
                                  `endif
                                end else begin
                                  if(when_Ddr3ControllerCore_l1038) begin
                                    s0Mag <= (s0Mag + 7'h01);
                                    rmove <= 1'b1;
                                    pinLeft <= 2'b10;
                                  end
                                end
                              end
                              if(winDoneNow) begin
                                dllSweepOn <= 1'b0;
                                `ifndef SYNTHESIS
                                  `ifdef FORMAL
                                    assert(1'b0); // Ddr3ControllerCore.scala:L1055
                                  `else
                                    if(!1'b0) begin
                                      $display("NOTE RCALIB window side=%x mag=%x pos=%x rot=%x score=%x", bestSide, bestMag, bestPos, bestRot, bestCntDll); // Ddr3ControllerCore.scala:L1055
                                    end
                                  `endif
                                `endif
                                if(when_Ddr3ControllerCore_l1057) begin
                                  rcalib_done <= 1'b1;
                                end
                                nRAS_0 <= CMD_PreCharge[2];
                                nCAS_0 <= CMD_PreCharge[1];
                                nWE_0 <= CMD_PreCharge[0];
                                BA_0 <= 3'b000;
                                A_0 <= {13'd0, _zz_A_0_13};
                              end
                              if(when_Ddr3ControllerCore_l1062) begin
                                trainDone <= 1'b1;
                                needPoison <= 1'b0;
                                bistReturn <= 1'b1;
                                state <= Ddr3State_WRITE;
                                cycle <= 9'h0;
                              end
                            end
                          end
                        end
                      end
                    end else begin
                      if(when_Ddr3ControllerCore_l1087) begin
                        bestCnt <= rotScorer_sweepScore;
                        bestPos <= rclkpos;
                        bestSel <= rclksel;
                        bestRot <= rotScorer_sweepRot;
                      end
                      rclksel <= _zz_rclksel;
                      if(when_Ddr3ControllerCore_l1095) begin
                        rclkpos <= _zz_rclkpos_1;
                      end
                      if(when_Ddr3ControllerCore_l1099) begin
                        rclkpos <= bestPos;
                        rclksel <= bestSel;
                        if(when_Ddr3ControllerCore_l1106) begin
                          if(when_Ddr3ControllerCore_l1114) begin
                            if(when_Ddr3ControllerCore_l1116) begin
                              shiftCalDone <= 1'b1;
                              dllSweepDone <= 1'b1;
                              rcalib_tries <= 10'h028;
                              trainDone <= 1'b1;
                              needPoison <= 1'b0;
                              bistReturn <= 1'b1;
                              state <= Ddr3State_WRITE;
                              cycle <= 9'h0;
                            end else begin
                              if(when_Ddr3ControllerCore_l1122) begin
                                best0 <= bestCnt;
                                bestMode <= wrMode;
                                best0Pos <= bestPos;
                                best0Sel <= bestSel;
                                best0Rot <= bestRot;
                              end
                              if(when_Ddr3ControllerCore_l1130) begin
                                tryMode <= _zz_wrMode;
                                wrMode <= _zz_wrMode;
                                rcalib_tries <= 10'h0;
                                bestCnt <= 4'b0000;
                                trainDone <= 1'b1;
                                needPoison <= 1'b0;
                                bistReturn <= 1'b1;
                                state <= Ddr3State_WRITE;
                                cycle <= 9'h0;
                              end else begin
                                if(when_Ddr3ControllerCore_l1138) begin
                                  bestCnt <= best0;
                                  bestPos <= best0Pos;
                                  bestSel <= best0Sel;
                                  bestRot <= best0Rot;
                                  wrMode <= bestMode;
                                end
                                shiftCalDone <= 1'b1;
                                dllSweepDone <= 1'b1;
                                rcalib_tries <= 10'h028;
                                trainDone <= 1'b1;
                                needPoison <= 1'b0;
                                bistReturn <= 1'b1;
                                state <= Ddr3State_WRITE;
                                cycle <= 9'h0;
                              end
                            end
                          end
                          if(scanOn) begin
                            if(when_Ddr3ControllerCore_l1156) begin
                              bestSurveyCnt <= bestCnt;
                              bestSurveySide <= scSide;
                              bestSurveyMag <= scMag;
                            end
                            if(when_Ddr3ControllerCore_l1163) begin
                              `ifndef SYNTHESIS
                                `ifdef FORMAL
                                  assert(1'b0); // Ddr3ControllerCore.scala:L1165
                                `else
                                  if(!1'b0) begin
                                    $display("NOTE RCALIB scan sweep at side=%x mag=%x score=%x", scSide, scMag, bestCnt); // Ddr3ControllerCore.scala:L1165
                                  end
                                `endif
                              `endif
                              scanOn <= 1'b0;
                              dllSweepOn <= 1'b1;
                              bestCntDll <= 4'b0000;
                              bestSide <= 1'b0;
                              bestMag <= 7'h0;
                              rcalib_tries <= 10'h0;
                              rclksel[0] <= 1'b0;
                              s0Side <= scSide;
                              s0Mag <= scMag;
                              s1Side <= scSide;
                              s1Mag <= scMag;
                              s2Side <= scSide;
                              s2Mag <= scMag;
                              rclkpos <= 2'b00;
                              aligning <= 1'b1;
                              anchorLeft <= 2'b10;
                              navigateLeft <= ({1'd0,scMag} <<< 1'd1);
                              applyArmed <= 1'b0;
                              cycle <= 9'h001;
                            end else begin
                              if(when_Ddr3ControllerCore_l1172) begin
                                scMag <= (scMag + 7'h02);
                                rcalib_tries <= 10'h0;
                                bestCnt <= 4'b0000;
                                s0Side <= 1'b0;
                                s0Mag <= _zz_s0Mag;
                                s1Side <= 1'b0;
                                s1Mag <= _zz_s0Mag;
                                s2Side <= 1'b0;
                                s2Mag <= _zz_s0Mag;
                                rclkpos <= 2'b00;
                                aligning <= 1'b1;
                                anchorLeft <= 2'b10;
                                navigateLeft <= ({1'd0,_zz_s0Mag} <<< 1'd1);
                                applyArmed <= 1'b0;
                                cycle <= 9'h001;
                              end else begin
                                if(when_Ddr3ControllerCore_l1177) begin
                                  scSide <= 1'b1;
                                  scMag <= 7'h02;
                                  rcalib_tries <= 10'h0;
                                  bestCnt <= 4'b0000;
                                  s0Side <= 1'b1;
                                  s0Mag <= 7'h02;
                                  s1Side <= 1'b1;
                                  s1Mag <= 7'h02;
                                  s2Side <= 1'b1;
                                  s2Mag <= 7'h02;
                                  rclkpos <= 2'b00;
                                  aligning <= 1'b1;
                                  anchorLeft <= 2'b10;
                                  navigateLeft <= ({1'd0,7'h02} <<< 1'd1);
                                  applyArmed <= 1'b0;
                                  cycle <= 9'h001;
                                end else begin
                                  if(when_Ddr3ControllerCore_l1184) begin
                                    scMag <= (scMag + 7'h02);
                                    rcalib_tries <= 10'h0;
                                    bestCnt <= 4'b0000;
                                    s0Side <= 1'b1;
                                    s0Mag <= _zz_s0Mag_1;
                                    s1Side <= 1'b1;
                                    s1Mag <= _zz_s0Mag_1;
                                    s2Side <= 1'b1;
                                    s2Mag <= _zz_s0Mag_1;
                                    rclkpos <= 2'b00;
                                    aligning <= 1'b1;
                                    anchorLeft <= 2'b10;
                                    navigateLeft <= ({1'd0,_zz_s0Mag_1} <<< 1'd1);
                                    applyArmed <= 1'b0;
                                    cycle <= 9'h001;
                                  end else begin
                                    `ifndef SYNTHESIS
                                      `ifdef FORMAL
                                        assert(1'b0); // Ddr3ControllerCore.scala:L1192
                                      `else
                                        if(!1'b0) begin
                                          $display("NOTE RCALIB scan done best side=%x mag=%x score=%x", bestSurveySide, bestSurveyMag, bestSurveyCnt); // Ddr3ControllerCore.scala:L1192
                                        end
                                      `endif
                                    `endif
                                    scanOn <= 1'b0;
                                    dllSweepOn <= 1'b1;
                                    bestCntDll <= 4'b0000;
                                    bestSide <= 1'b0;
                                    bestMag <= 7'h0;
                                    rcalib_tries <= 10'h0;
                                    rclksel[0] <= 1'b0;
                                    s0Side <= bestSurveySide;
                                    s0Mag <= bestSurveyMag;
                                    s1Side <= bestSurveySide;
                                    s1Mag <= bestSurveyMag;
                                    s2Side <= bestSurveySide;
                                    s2Mag <= bestSurveyMag;
                                    rclkpos <= 2'b00;
                                    aligning <= 1'b1;
                                    anchorLeft <= 2'b10;
                                    navigateLeft <= ({1'd0,bestSurveyMag} <<< 1'd1);
                                    applyArmed <= 1'b0;
                                    cycle <= 9'h001;
                                  end
                                end
                              end
                            end
                          end else begin
                            if(shiftCalDone) begin
                              bestSurveyCnt <= bestCnt;
                              bestSurveySide <= 1'b0;
                              bestSurveyMag <= 7'h0;
                              rclksel[0] <= 1'b0;
                              if(when_Ddr3ControllerCore_l1213) begin
                                dllSweepOn <= 1'b1;
                                bestCntDll <= 4'b0000;
                                bestSide <= 1'b0;
                                bestMag <= 7'h0;
                                rcalib_tries <= 10'h0;
                                s0Side <= 1'b0;
                                s0Mag <= sweepMag0;
                                s1Side <= 1'b0;
                                s1Mag <= sweepMag0;
                                s2Side <= 1'b0;
                                s2Mag <= sweepMag0;
                                rclkpos <= 2'b00;
                                aligning <= 1'b1;
                                anchorLeft <= 2'b10;
                                navigateLeft <= ({1'd0,sweepMag0} <<< 1'd1);
                                applyArmed <= 1'b0;
                                `ifndef SYNTHESIS
                                  `ifdef FORMAL
                                    assert(1'b0); // Ddr3ControllerCore.scala:L1242
                                  `else
                                    if(!1'b0) begin
                                      $display("NOTE RCALIB window start mag0=%x n=%x", sweepMag0, sweepMagN); // Ddr3ControllerCore.scala:L1242
                                    end
                                  `endif
                                `endif
                                cycle <= 9'h001;
                              end else begin
                                if(when_Ddr3ControllerCore_l1250) begin
                                  dllSweepOn <= 1'b1;
                                  bestCntDll <= 4'b0000;
                                  bestSide <= 1'b0;
                                  bestMag <= 7'h0;
                                  rcalib_tries <= 10'h0;
                                  trainDone <= 1'b1;
                                  needPoison <= 1'b0;
                                  bistReturn <= 1'b1;
                                  state <= Ddr3State_WRITE;
                                  cycle <= 9'h0;
                                end else begin
                                  scanOn <= 1'b1;
                                  scSide <= 1'b0;
                                  scMag <= 7'h02;
                                  rcalib_tries <= 10'h0;
                                  bestCnt <= 4'b0000;
                                  `ifndef SYNTHESIS
                                    `ifdef FORMAL
                                      assert(1'b0); // Ddr3ControllerCore.scala:L1279
                                    `else
                                      if(!1'b0) begin
                                        $display("NOTE RCALIB scan start"); // Ddr3ControllerCore.scala:L1279
                                      end
                                    `endif
                                  `endif
                                  s0Side <= 1'b0;
                                  s0Mag <= 7'h02;
                                  s1Side <= 1'b0;
                                  s1Mag <= 7'h02;
                                  s2Side <= 1'b0;
                                  s2Mag <= 7'h02;
                                  rclkpos <= 2'b00;
                                  aligning <= 1'b1;
                                  anchorLeft <= 2'b10;
                                  navigateLeft <= ({1'd0,7'h02} <<< 1'd1);
                                  applyArmed <= 1'b0;
                                  cycle <= 9'h001;
                                end
                              end
                            end
                          end
                        end else begin
                          dllSweepOn <= 1'b0;
                          `ifndef SYNTHESIS
                            `ifdef FORMAL
                              assert(1'b0); // Ddr3ControllerCore.scala:L1288
                            `else
                              if(!1'b0) begin
                                $display("NOTE RCALIB lock best pos=%x sel=%x rot=%x score=%x", bestPos, bestSel, bestRot, bestCnt); // Ddr3ControllerCore.scala:L1288
                              end
                            `endif
                          `endif
                          if(when_Ddr3ControllerCore_l1295) begin
                            if(when_Ddr3ControllerCore_l1303) begin
                              if(when_Ddr3ControllerCore_l1304) begin
                                bestWCnt <= bestCnt;
                                bestWstep <= wstep;
                                bestWPos <= bestPos;
                                bestWSel <= bestSel;
                                bestWRot <= bestRot;
                                bestWMode <= wrMode;
                              end
                              if(when_Ddr3ControllerCore_l1314) begin
                                wBase <= wstep;
                                wTry <= 6'h01;
                                wstep <= ((8'h06 <= wstep) ? _zz_wstep_8 : 8'h0);
                              end else begin
                                if(when_Ddr3ControllerCore_l1318) begin
                                  wTry <= 6'h02;
                                  wstep <= ((9'h0ff < _zz_wstep) ? 8'hff : _zz_wstep_9);
                                  wOffMag <= 6'h02;
                                  wOffNeg <= 1'b0;
                                end else begin
                                  if(when_Ddr3ControllerCore_l1325) begin
                                    wTry <= (wTry + 6'h01);
                                  end
                                  if(when_Ddr3ControllerCore_l1326) begin
                                    wstep <= ((9'h0ff < _zz_wstep_1) ? 8'hff : _zz_wstep_10);
                                    if(when_Ddr3ControllerCore_l1329) begin
                                      wOffNeg <= 1'b1;
                                    end else begin
                                      wOffMag <= _zz_wOffMag;
                                    end
                                  end else begin
                                    wstep <= _zz_wstep_11;
                                    wOffNeg <= 1'b0;
                                    wOffMag <= _zz_wOffMag;
                                  end
                                end
                              end
                              wserRstCnt <= 3'b101;
                              dllSweepDone <= 1'b0;
                              scanOn <= 1'b0;
                              shiftCalDone <= 1'b0;
                              tryMode <= 2'b00;
                              wrMode <= 2'b00;
                              bestCnt <= 4'b0000;
                              rcalib_tries <= 10'h0;
                              rclkpos <= 2'b00;
                              rclksel <= 3'b000;
                              bestRot <= 3'b000;
                              trainDone <= 1'b1;
                              needPoison <= 1'b0;
                              bistReturn <= 1'b1;
                              state <= Ddr3State_WRITE;
                              cycle <= 9'h0;
                            end else begin
                              if(when_Ddr3ControllerCore_l1354) begin
                                bestCnt <= bestWCnt;
                                wstep <= bestWstep;
                                rclkpos <= bestWPos;
                                rclksel <= bestWSel;
                                bestPos <= bestWPos;
                                bestSel <= bestWSel;
                                bestRot <= bestWRot;
                                wrMode <= bestWMode;
                              end
                              rcalib_done <= 1'b1;
                              nRAS_0 <= CMD_PreCharge[2];
                              nCAS_0 <= CMD_PreCharge[1];
                              nWE_0 <= CMD_PreCharge[0];
                              BA_0 <= 3'b000;
                              A_0 <= {13'd0, _zz_A_0_14};
                            end
                          end else begin
                            nRAS_0 <= CMD_PreCharge[2];
                            nCAS_0 <= CMD_PreCharge[1];
                            nWE_0 <= CMD_PreCharge[0];
                            BA_0 <= 3'b000;
                            A_0 <= {13'd0, _zz_A_0_15};
                          end
                        end
                      end else begin
                        trainDone <= 1'b1;
                        needPoison <= 1'b0;
                        bistReturn <= 1'b1;
                        state <= Ddr3State_WRITE;
                        cycle <= 9'h0;
                      end
                    end
                  end
                end
                9'h014 : begin
                  busy <= 1'b0;
                  state <= Ddr3State_IDLE;
                end
                default : begin
                end
              endcase
            end
            Ddr3State_IDLE : begin
              if(training) begin
                training <= 1'b0;
                trainDone <= 1'b1;
                needPoison <= 1'b1;
                nRAS_0 <= CMD_BankActivate[2];
                nCAS_0 <= CMD_BankActivate[1];
                nWE_0 <= CMD_BankActivate[0];
                BA_0 <= 3'b000;
                A_0 <= {13'd0, _zz_A_0_16};
                state <= Ddr3State_WRITE;
                cycle <= 9'h001;
                busy <= 1'b1;
              end else begin
                if(needPoison) begin
                  needPoison <= 1'b0;
                  trainDone <= 1'b1;
                  nRAS_0 <= CMD_BankActivate[2];
                  nCAS_0 <= CMD_BankActivate[1];
                  nWE_0 <= CMD_BankActivate[0];
                  BA_0 <= 3'b000;
                  A_0 <= {13'd0, _zz_A_0_17};
                  state <= Ddr3State_WRITE;
                  cycle <= 9'h001;
                  busy <= 1'b1;
                end else begin
                  if(refresh_due) begin
                    if(rowOpen) begin
                      nRAS_0 <= CMD_PreCharge[2];
                      nCAS_0 <= CMD_PreCharge[1];
                      nWE_0 <= CMD_PreCharge[0];
                      BA_0 <= 3'b000;
                      A_0 <= _zz_A_0_18[13:0];
                      rowOpen <= 1'b0;
                      prechForReq <= 1'b0;
                      state <= Ddr3State_PRECHARGE;
                      cycle <= 9'h001;
                      busy <= 1'b1;
                    end else begin
                      nRAS_0 <= CMD_AutoRefresh[2];
                      nCAS_0 <= CMD_AutoRefresh[1];
                      nWE_0 <= CMD_AutoRefresh[0];
                      BA_0 <= 3'b000;
                      A_0 <= {13'd0, _zz_A_0_19};
                      state <= Ddr3State_REFRESH;
                      cycle <= 9'h001;
                      busy <= 1'b1;
                      refresh_due <= 1'b0;
                    end
                  end else begin
                    if(needFinalSurvey) begin
                      needFinalSurvey <= 1'b0;
                      state <= Ddr3State_READ_CALIB;
                      cycle <= 9'h0;
                    end else begin
                      if(io_req_valid) begin
                        if(when_Ddr3ControllerCore_l1529) begin
                          nRAS_0 <= CMD_PreCharge[2];
                          nCAS_0 <= CMD_PreCharge[1];
                          nWE_0 <= CMD_PreCharge[0];
                          BA_0 <= 3'b000;
                          A_0 <= _zz_A_0_20[13:0];
                          rowOpen <= 1'b0;
                          prechForReq <= 1'b1;
                          state <= Ddr3State_PRECHARGE;
                          cycle <= 9'h001;
                          busy <= 1'b1;
                        end else begin
                          if(when_Ddr3ControllerCore_l1538) begin
                            nRAS_0 <= CMD_BankActivate[2];
                            nCAS_0 <= CMD_BankActivate[1];
                            nWE_0 <= CMD_BankActivate[0];
                            BA_0 <= _zz_openBank;
                            A_0 <= _zz_openRow;
                            rowOpen <= 1'b1;
                            openBank <= _zz_openBank;
                            openRow <= _zz_openRow;
                          end
                          busy <= 1'b1;
                          if(io_req_payload_write) begin
                            wrStreamOpen <= 1'b1;
                            wrHavePending <= 1'b0;
                            wrExtraCnt <= 8'h0;
                            wrCooldown <= 4'b0000;
                            st1Valid <= 1'b0;
                            st2Valid <= 1'b0;
                            st3Valid <= 1'b0;
                            state <= Ddr3State_WRITE;
                            cycle <= (_zz_cycle ? 9'h001 : 9'h001);
                          end else begin
                            dqs_hold <= 1'b1;
                            dqs_hold_hi <= 1'b1;
                            dqs_oen <= 4'b0000;
                            dqs_out <= 8'h0;
                            rdStreamOpen <= 1'b1;
                            rdHavePending <= 1'b0;
                            rdExtraCnt <= 8'h0;
                            rdRspLeft <= 8'h01;
                            state <= Ddr3State_READ;
                            cycle <= (_zz_cycle ? 9'h001 : 9'h001);
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
            Ddr3State_PRECHARGE : begin
              if(when_Ddr3ControllerCore_l1564) begin
                if(prechForReq) begin
                  prechForReq <= 1'b0;
                  nRAS_0 <= CMD_BankActivate[2];
                  nCAS_0 <= CMD_BankActivate[1];
                  nWE_0 <= CMD_BankActivate[0];
                  BA_0 <= _zz_openBank_1;
                  A_0 <= _zz_openRow_1;
                  rowOpen <= 1'b1;
                  openBank <= _zz_openBank_1;
                  openRow <= _zz_openRow_1;
                  if(reqReg_write) begin
                    wrStreamOpen <= 1'b1;
                    wrHavePending <= 1'b0;
                    wrExtraCnt <= 8'h0;
                    wrCooldown <= 4'b0000;
                    st1Valid <= 1'b0;
                    st2Valid <= 1'b0;
                    st3Valid <= 1'b0;
                    state <= Ddr3State_WRITE;
                    cycle <= 9'h001;
                  end else begin
                    dqs_hold <= 1'b1;
                    dqs_hold_hi <= 1'b1;
                    dqs_oen <= 4'b0000;
                    dqs_out <= 8'h0;
                    rdStreamOpen <= 1'b1;
                    rdHavePending <= 1'b0;
                    rdExtraCnt <= 8'h0;
                    rdRspLeft <= 8'h01;
                    state <= Ddr3State_READ;
                    cycle <= 9'h001;
                  end
                end else begin
                  nRAS_0 <= CMD_AutoRefresh[2];
                  nCAS_0 <= CMD_AutoRefresh[1];
                  nWE_0 <= CMD_AutoRefresh[0];
                  BA_0 <= 3'b000;
                  A_0 <= {13'd0, _zz_A_0_21};
                  refresh_due <= 1'b0;
                  state <= Ddr3State_REFRESH;
                  cycle <= 9'h001;
                end
              end
            end
            Ddr3State_READ : begin
              if(when_Ddr3ControllerCore_l1604) begin
                nRAS_2 <= CMD_Read[2];
                nCAS_2 <= CMD_Read[1];
                nWE_2 <= CMD_Read[0];
                BA_2 <= _zz_BA_2;
                A_2 <= _zz_A_2[13:0];
              end
              if(when_Ddr3ControllerCore_l1608) begin
                nRAS_2 <= CMD_Read[2];
                nCAS_2 <= CMD_Read[1];
                nWE_2 <= CMD_Read[0];
                BA_2 <= _zz_BA_2;
                A_2 <= _zz_A_2[13:0];
              end
              if(when_Ddr3ControllerCore_l1613) begin
                if(when_Ddr3ControllerCore_l1614) begin
                  rdHavePending <= 1'b1;
                  rdExtraCnt <= (rdExtraCnt + 8'h01);
                end else begin
                  rdHavePending <= 1'b0;
                  rdStreamOpen <= 1'b0;
                end
              end else begin
                rdHavePending <= 1'b0;
              end
              data_ready <= _zz_data_ready;
              rdRspLeft <= (_zz_rdRspLeft - _zz_rdRspLeft_3);
              if(when_Ddr3ControllerCore_l1632) begin
                busy <= 1'b0;
                state <= Ddr3State_IDLE;
              end
            end
            Ddr3State_WRITE : begin
              if(when_Ddr3ControllerCore_l1649) begin
                nRAS_2 <= CMD_Write[2];
                nCAS_2 <= CMD_Write[1];
                nWE_2 <= CMD_Write[0];
                BA_2 <= reqReg_addr[23 : 21];
                A_2 <= _zz_A_2_6[13:0];
              end
              st1Valid <= when_Ddr3ControllerCore_l1649;
              st2Valid <= st1Valid;
              st3Valid <= st2Valid;
              if(trainDone) begin
                if(when_Ddr3ControllerCore_l1662) begin
                  trainDone <= 1'b0;
                  if(needPoison) begin
                    state <= Ddr3State_IDLE;
                    cycle <= 9'h0;
                  end else begin
                    state <= Ddr3State_READ_CALIB;
                    cycle <= 9'h0;
                  end
                end
              end else begin
                if(when_Ddr3ControllerCore_l1673) begin
                  wrHavePending <= 1'b1;
                  wrExtraCnt <= (wrExtraCnt + 8'h01);
                end else begin
                  wrHavePending <= 1'b0;
                  wrStreamOpen <= 1'b0;
                end
                if(when_Ddr3ControllerCore_l1649) begin
                  wrCooldown <= ((2'b10 <= wrMode) ? 4'b0101 : 4'b0100);
                end else begin
                  if(when_Ddr3ControllerCore_l1684) begin
                    wrCooldown <= (wrCooldown - 4'b0001);
                  end
                end
                if(when_Ddr3ControllerCore_l1688) begin
                  busy <= 1'b0;
                  state <= Ddr3State_IDLE;
                end
              end
              case(wrMode)
                2'b00 : begin
                  if(when_Ddr3ControllerCore_l1696) begin
                    dqs_out <= 8'h40;
                    dqs_oen <= 4'b0011;
                    dq_oen <= 4'b0111;
                    dq_out_6 <= 16'h0;
                    dq_out_7 <= st1Req_wdata[15 : 0];
                    dm_out_6 <= 2'b11;
                    dm_out_7 <= (~ st1Req_wstrb[1 : 0]);
                  end else begin
                    if(st2Valid) begin
                      dqs_out <= 8'h55;
                      dqs_oen <= 4'b0000;
                      dq_oen <= 4'b0000;
                      dq_out_0 <= st2Req_wdata[31 : 16];
                      dm_out_0 <= (~ st2Req_wstrb[3 : 2]);
                      dq_out_1 <= st2Req_wdata[47 : 32];
                      dm_out_1 <= (~ st2Req_wstrb[5 : 4]);
                      dq_out_2 <= st2Req_wdata[63 : 48];
                      dm_out_2 <= (~ st2Req_wstrb[7 : 6]);
                      dq_out_3 <= st2Req_wdata[79 : 64];
                      dm_out_3 <= (~ st2Req_wstrb[9 : 8]);
                      dq_out_4 <= st2Req_wdata[95 : 80];
                      dm_out_4 <= (~ st2Req_wstrb[11 : 10]);
                      dq_out_5 <= st2Req_wdata[111 : 96];
                      dm_out_5 <= (~ st2Req_wstrb[13 : 12]);
                      dq_out_6 <= st2Req_wdata[127 : 112];
                      dm_out_6 <= (~ st2Req_wstrb[15 : 14]);
                      if(st1Valid) begin
                        dq_out_7 <= st1Req_wdata[15 : 0];
                        dm_out_7 <= (~ st1Req_wstrb[1 : 0]);
                      end else begin
                        dq_out_7 <= 16'h0;
                        dm_out_7 <= 2'b11;
                      end
                    end else begin
                      if(st3Valid) begin
                        dqs_out <= 8'h0;
                        dqs_oen <= 4'b1110;
                        dq_oen <= 4'b1111;
                      end
                    end
                  end
                end
                2'b01 : begin
                  if(when_Ddr3ControllerCore_l1726) begin
                    dqs_out <= 8'h40;
                    dqs_oen <= 4'b0011;
                    dq_oen <= 4'b0011;
                    dq_out_4 <= 16'h0;
                    dm_out_4 <= 2'b11;
                    dq_out_5 <= st1Req_wdata[15 : 0];
                    dm_out_5 <= (~ st1Req_wstrb[1 : 0]);
                    dq_out_6 <= st1Req_wdata[31 : 16];
                    dm_out_6 <= (~ st1Req_wstrb[3 : 2]);
                    dq_out_7 <= st1Req_wdata[47 : 32];
                    dm_out_7 <= (~ st1Req_wstrb[5 : 4]);
                  end else begin
                    if(st2Valid) begin
                      dqs_out <= 8'h55;
                      dqs_oen <= 4'b0000;
                      dq_oen <= 4'b0000;
                      dq_out_0 <= st2Req_wdata[63 : 48];
                      dm_out_0 <= (~ st2Req_wstrb[7 : 6]);
                      dq_out_1 <= st2Req_wdata[79 : 64];
                      dm_out_1 <= (~ st2Req_wstrb[9 : 8]);
                      dq_out_2 <= st2Req_wdata[95 : 80];
                      dm_out_2 <= (~ st2Req_wstrb[11 : 10]);
                      dq_out_3 <= st2Req_wdata[111 : 96];
                      dm_out_3 <= (~ st2Req_wstrb[13 : 12]);
                      dq_out_4 <= st2Req_wdata[127 : 112];
                      dm_out_4 <= (~ st2Req_wstrb[15 : 14]);
                      if(st1Valid) begin
                        dq_out_5 <= st1Req_wdata[15 : 0];
                        dm_out_5 <= (~ st1Req_wstrb[1 : 0]);
                        dq_out_6 <= st1Req_wdata[31 : 16];
                        dm_out_6 <= (~ st1Req_wstrb[3 : 2]);
                        dq_out_7 <= st1Req_wdata[47 : 32];
                        dm_out_7 <= (~ st1Req_wstrb[5 : 4]);
                      end else begin
                        dq_out_5 <= 16'h0;
                        dm_out_5 <= 2'b11;
                        dq_out_6 <= 16'h0;
                        dm_out_6 <= 2'b11;
                        dq_out_7 <= 16'h0;
                        dm_out_7 <= 2'b11;
                      end
                    end else begin
                      if(st3Valid) begin
                        dqs_out <= 8'h0;
                        dqs_oen <= 4'b1110;
                        dq_oen <= 4'b1111;
                      end
                    end
                  end
                end
                2'b10 : begin
                  if(when_Ddr3ControllerCore_l1762) begin
                    dqs_out <= 8'h0;
                    dqs_oen <= 4'b0111;
                  end else begin
                    if(when_Ddr3ControllerCore_l1765) begin
                      dqs_out <= 8'h55;
                      dqs_oen <= 4'b0000;
                      dq_oen <= 4'b0000;
                      dq_out_0 <= 16'h0;
                      dm_out_0 <= 2'b11;
                      dq_out_1 <= st2Req_wdata[15 : 0];
                      dm_out_1 <= (~ st2Req_wstrb[1 : 0]);
                      dq_out_2 <= st2Req_wdata[31 : 16];
                      dm_out_2 <= (~ st2Req_wstrb[3 : 2]);
                      dq_out_3 <= st2Req_wdata[47 : 32];
                      dm_out_3 <= (~ st2Req_wstrb[5 : 4]);
                      dq_out_4 <= st2Req_wdata[63 : 48];
                      dm_out_4 <= (~ st2Req_wstrb[7 : 6]);
                      dq_out_5 <= st2Req_wdata[79 : 64];
                      dm_out_5 <= (~ st2Req_wstrb[9 : 8]);
                      dq_out_6 <= st2Req_wdata[95 : 80];
                      dm_out_6 <= (~ st2Req_wstrb[11 : 10]);
                      dq_out_7 <= st2Req_wdata[111 : 96];
                      dm_out_7 <= (~ st2Req_wstrb[13 : 12]);
                    end else begin
                      if(when_Ddr3ControllerCore_l1775) begin
                        dqs_out <= 8'h55;
                        dqs_oen <= 4'b0000;
                        dq_oen <= 4'b0000;
                        dq_out_0 <= st3Req_wdata[127 : 112];
                        dm_out_0 <= (~ st3Req_wstrb[15 : 14]);
                        dq_out_1 <= st2Req_wdata[15 : 0];
                        dm_out_1 <= (~ st2Req_wstrb[1 : 0]);
                        dq_out_2 <= st2Req_wdata[31 : 16];
                        dm_out_2 <= (~ st2Req_wstrb[3 : 2]);
                        dq_out_3 <= st2Req_wdata[47 : 32];
                        dm_out_3 <= (~ st2Req_wstrb[5 : 4]);
                        dq_out_4 <= st2Req_wdata[63 : 48];
                        dm_out_4 <= (~ st2Req_wstrb[7 : 6]);
                        dq_out_5 <= st2Req_wdata[79 : 64];
                        dm_out_5 <= (~ st2Req_wstrb[9 : 8]);
                        dq_out_6 <= st2Req_wdata[95 : 80];
                        dm_out_6 <= (~ st2Req_wstrb[11 : 10]);
                        dq_out_7 <= st2Req_wdata[111 : 96];
                        dm_out_7 <= (~ st2Req_wstrb[13 : 12]);
                      end else begin
                        if(st3Valid) begin
                          dqs_out <= 8'h01;
                          dqs_oen <= 4'b1100;
                          dq_oen <= 4'b1110;
                          dq_out_0 <= st3Req_wdata[127 : 112];
                          dq_out_1 <= 16'h0;
                          dm_out_0 <= (~ st3Req_wstrb[15 : 14]);
                          dm_out_1 <= 2'b11;
                        end
                      end
                    end
                  end
                end
                default : begin
                  if(when_Ddr3ControllerCore_l1796) begin
                    dqs_out <= 8'h54;
                    dqs_oen <= 4'b0000;
                    dq_oen <= 4'b0001;
                    dq_out_2 <= 16'h0;
                    dm_out_2 <= 2'b11;
                    dq_out_3 <= st2Req_wdata[15 : 0];
                    dm_out_3 <= (~ st2Req_wstrb[1 : 0]);
                    dq_out_4 <= st2Req_wdata[31 : 16];
                    dm_out_4 <= (~ st2Req_wstrb[3 : 2]);
                    dq_out_5 <= st2Req_wdata[47 : 32];
                    dm_out_5 <= (~ st2Req_wstrb[5 : 4]);
                    dq_out_6 <= st2Req_wdata[63 : 48];
                    dm_out_6 <= (~ st2Req_wstrb[7 : 6]);
                    dq_out_7 <= st2Req_wdata[79 : 64];
                    dm_out_7 <= (~ st2Req_wstrb[9 : 8]);
                  end else begin
                    if(when_Ddr3ControllerCore_l1806) begin
                      dqs_out <= 8'h55;
                      dqs_oen <= 4'b0000;
                      dq_oen <= 4'b0000;
                      dq_out_0 <= st3Req_wdata[95 : 80];
                      dm_out_0 <= (~ st3Req_wstrb[11 : 10]);
                      dq_out_1 <= st3Req_wdata[111 : 96];
                      dm_out_1 <= (~ st3Req_wstrb[13 : 12]);
                      dq_out_2 <= st3Req_wdata[127 : 112];
                      dm_out_2 <= (~ st3Req_wstrb[15 : 14]);
                      dq_out_3 <= st2Req_wdata[15 : 0];
                      dm_out_3 <= (~ st2Req_wstrb[1 : 0]);
                      dq_out_4 <= st2Req_wdata[31 : 16];
                      dm_out_4 <= (~ st2Req_wstrb[3 : 2]);
                      dq_out_5 <= st2Req_wdata[47 : 32];
                      dm_out_5 <= (~ st2Req_wstrb[5 : 4]);
                      dq_out_6 <= st2Req_wdata[63 : 48];
                      dm_out_6 <= (~ st2Req_wstrb[7 : 6]);
                      dq_out_7 <= st2Req_wdata[79 : 64];
                      dm_out_7 <= (~ st2Req_wstrb[9 : 8]);
                    end else begin
                      if(st3Valid) begin
                        dqs_out <= 8'h05;
                        dqs_oen <= 4'b1000;
                        dq_oen <= 4'b1100;
                        dq_out_0 <= st3Req_wdata[95 : 80];
                        dm_out_0 <= (~ st3Req_wstrb[11 : 10]);
                        dq_out_1 <= st3Req_wdata[111 : 96];
                        dm_out_1 <= (~ st3Req_wstrb[13 : 12]);
                        dq_out_2 <= st3Req_wdata[127 : 112];
                        dm_out_2 <= (~ st3Req_wstrb[15 : 14]);
                        dq_out_3 <= 16'h0;
                        dm_out_3 <= 2'b11;
                      end
                    end
                  end
                end
              endcase
            end
            default : begin
              if(when_Ddr3ControllerCore_l1836) begin
                dqs_oen <= 4'b0000;
                dqs_out <= 8'h0;
              end
              if(when_Ddr3ControllerCore_l1840) begin
                busy <= 1'b0;
                state <= Ddr3State_IDLE;
              end
            end
          endcase
        end
      end else begin
        busy <= 1'b1;
        data_ready <= 1'b0;
        CKE <= 1'b0;
        nRAS_0 <= 1'b1;
        nCAS_0 <= 1'b1;
        nWE_0 <= 1'b1;
        nRAS_1 <= 1'b1;
        nCAS_1 <= 1'b1;
        nWE_1 <= 1'b1;
        nRAS_2 <= 1'b1;
        nCAS_2 <= 1'b1;
        nWE_2 <= 1'b1;
        nRAS_3 <= 1'b1;
        nCAS_3 <= 1'b1;
        nWE_3 <= 1'b1;
        dq_oen <= 4'b1111;
        dqs_oen <= 4'b1111;
        dqs_out <= 8'h0;
        dm_out_0 <= 2'b11;
        dm_out_1 <= 2'b11;
        dm_out_2 <= 2'b11;
        dm_out_3 <= 2'b11;
        dm_out_4 <= 2'b11;
        dm_out_5 <= 2'b11;
        dm_out_6 <= 2'b11;
        dm_out_7 <= 2'b11;
        dq_out_0 <= 16'h0;
        dq_out_1 <= 16'h0;
        dq_out_2 <= 16'h0;
        dq_out_3 <= 16'h0;
        dq_out_4 <= 16'h0;
        dq_out_5 <= 16'h0;
        dq_out_6 <= 16'h0;
        dq_out_7 <= 16'h0;
        dqs_read_lo <= 1'b0;
        dqs_read_hi <= 1'b0;
        dqs_hold <= 1'b0;
        dqs_hold_hi <= 1'b0;
        tick_counter <= 17'h0ea60;
        tick <= 1'b0;
        cycle <= 9'h0;
        wlevel_cnt <= 4'b0000;
        wlevel_tries <= 9'h0;
        wlVoteN <= 3'b000;
        wlVoteCnt <= 3'b000;
        wlVoteCnt0 <= 3'b000;
        wlVoteCnt1 <= 3'b000;
        wlLockedR <= 1'b0;
        wlLockedStepR <= 8'h0;
        wlevel_done <= 1'b0;
        wstep <= 8'h0;
        rcalib_cnt <= 4'b0000;
        rcalib_done <= 1'b0;
        rcalib_tries <= 10'h0;
        dllSweepOn <= 1'b0;
        dllSweepDone <= 1'b0;
        bestCntDll <= 4'b0000;
        needFinalSurvey <= 1'b0;
        s0Side <= 1'b0;
        s0Mag <= 7'h0;
        s1Side <= 1'b0;
        s1Mag <= 7'h0;
        s2Side <= 1'b0;
        s2Mag <= 7'h0;
        bestSide <= 1'b0;
        bestMag <= 7'h0;
        anchorLeft <= 2'b00;
        aligning <= 1'b0;
        settleLeft <= 2'b00;
        applyArmed <= 1'b0;
        navigateLeft <= 8'h0;
        bistReturn <= 1'b0;
        rmove <= 1'b0;
        rdir <= 1'b0;
        bestRot <= 3'b000;
        wrMode <= 2'b00;
        shiftCalDone <= 1'b0;
        tryMode <= 2'b00;
        wCalDone <= 1'b0;
        wTry <= 6'h0;
        wBase <= 8'h0;
        wOffMag <= 6'h0;
        wOffNeg <= 1'b0;
        wlSavedWstep <= 8'h0;
        bestWstep <= 8'h0;
        best0 <= 4'b0000;
        best0Pos <= 2'b00;
        best0Sel <= 3'b000;
        best0Rot <= 3'b000;
        bestMode <= 2'b00;
        bestWCnt <= 4'b0000;
        bestWPos <= 2'b00;
        bestWSel <= 3'b000;
        bestWRot <= 3'b000;
        bestWMode <= 2'b00;
        rotScorer_sweepScore <= 4'b0000;
        rotScorer_sweepRot <= 3'b000;
        rotScorer_sweepMiss <= 8'h0;
        rotScorer_trainLatch <= 128'h0;
        training <= 1'b1;
        trainDone <= 1'b0;
        needPoison <= 1'b0;
        rclkpos <= 2'b00;
        rclksel <= 3'b000;
        init_done_latched <= 1'b0;
        rowOpen <= 1'b0;
        openBank <= 3'b000;
        openRow <= 14'h0;
        prechForReq <= 1'b0;
        wrStreamOpen <= 1'b0;
        wrHavePending <= 1'b0;
        wrExtraCnt <= 8'h0;
        wrCooldown <= 4'b0000;
        st1Valid <= 1'b0;
        st2Valid <= 1'b0;
        st3Valid <= 1'b0;
        rdStreamOpen <= 1'b0;
        rdHavePending <= 1'b0;
        rdExtraCnt <= 8'h0;
        rdRspLeft <= 8'h0;
        rburst_seen <= 2'b00;
        resetn_delay <= 1'b0;
        wserRstCnt <= 3'b000;
        wser_rst <= 1'b0;
        state <= Ddr3State_RST_WAIT;
      end
      dqPrevVec_0 <= io_phy_dq_in_0;
      dqPrevVec_1 <= io_phy_dq_in_1;
      dqPrevVec_2 <= io_phy_dq_in_2;
      dqPrevVec_3 <= io_phy_dq_in_3;
      dqPrevVec_4 <= io_phy_dq_in_4;
      dqPrevVec_5 <= io_phy_dq_in_5;
      dqPrevVec_6 <= io_phy_dq_in_6;
      dqPrevVec_7 <= io_phy_dq_in_7;
      if(when_Ddr3ControllerCore_l2036) begin
        init_done_latched <= 1'b1;
      end
    end
  end

  always @(posedge io_pclk) begin
    if(io_phy_rst_lock_n) begin
      if(when_Ddr3ControllerCore_l509) begin
        case(state)
          Ddr3State_RST_WAIT : begin
          end
          Ddr3State_CKE_WAIT : begin
          end
          Ddr3State_CONFIG_1 : begin
          end
          Ddr3State_ZQCL : begin
          end
          Ddr3State_WRITE_LEVELING : begin
          end
          Ddr3State_READ_CALIB : begin
            case(cycle)
              9'h013 : begin
                if(!when_Ddr3ControllerCore_l812) begin
                  if(dllSweepOn) begin
                    if(!when_Ddr3ControllerCore_l850) begin
                      if(when_Ddr3ControllerCore_l934) begin
                        if(!when_Ddr3ControllerCore_l949) begin
                          if(!when_Ddr3ControllerCore_l974) begin
                            if(when_Ddr3ControllerCore_l1062) begin
                              reqReg_write <= 1'b1;
                              reqReg_addr <= 27'h0;
                              reqReg_wdata <= trainPat;
                              reqReg_wstrb <= 16'hffff;
                            end
                          end
                        end
                      end
                    end
                  end else begin
                    if(when_Ddr3ControllerCore_l1099) begin
                      if(when_Ddr3ControllerCore_l1106) begin
                        if(when_Ddr3ControllerCore_l1114) begin
                          if(when_Ddr3ControllerCore_l1116) begin
                            reqReg_write <= 1'b1;
                            reqReg_addr <= 27'h0;
                            reqReg_wdata <= trainPat;
                            reqReg_wstrb <= 16'hffff;
                          end else begin
                            if(when_Ddr3ControllerCore_l1130) begin
                              reqReg_write <= 1'b1;
                              reqReg_addr <= 27'h0;
                              reqReg_wdata <= trainPat;
                              reqReg_wstrb <= 16'hffff;
                            end else begin
                              reqReg_write <= 1'b1;
                              reqReg_addr <= 27'h0;
                              reqReg_wdata <= trainPat;
                              reqReg_wstrb <= 16'hffff;
                            end
                          end
                        end
                        if(!scanOn) begin
                          if(shiftCalDone) begin
                            if(!when_Ddr3ControllerCore_l1213) begin
                              if(when_Ddr3ControllerCore_l1250) begin
                                reqReg_write <= 1'b1;
                                reqReg_addr <= 27'h0;
                                reqReg_wdata <= trainPat;
                                reqReg_wstrb <= 16'hffff;
                              end
                            end
                          end
                        end
                      end else begin
                        if(when_Ddr3ControllerCore_l1295) begin
                          if(when_Ddr3ControllerCore_l1303) begin
                            reqReg_write <= 1'b1;
                            reqReg_addr <= 27'h0;
                            reqReg_wdata <= trainPat;
                            reqReg_wstrb <= 16'hffff;
                          end
                        end
                      end
                    end else begin
                      reqReg_write <= 1'b1;
                      reqReg_addr <= 27'h0;
                      reqReg_wdata <= trainPat;
                      reqReg_wstrb <= 16'hffff;
                    end
                  end
                end
              end
              default : begin
              end
            endcase
          end
          Ddr3State_IDLE : begin
            if(training) begin
              reqReg_write <= 1'b1;
              reqReg_addr <= 27'h0;
              reqReg_wdata <= trainPat;
              reqReg_wstrb <= 16'hffff;
            end else begin
              if(needPoison) begin
                reqReg_write <= 1'b1;
                reqReg_addr <= 27'h0000001;
                reqReg_wdata <= poisonPat;
                reqReg_wstrb <= 16'hffff;
              end else begin
                if(!refresh_due) begin
                  if(!needFinalSurvey) begin
                    if(io_req_valid) begin
                      reqReg_write <= io_req_payload_write;
                      reqReg_addr <= io_req_payload_addr;
                      reqReg_wdata <= io_req_payload_wdata;
                      reqReg_wstrb <= io_req_payload_wstrb;
                    end
                  end
                end
              end
            end
          end
          Ddr3State_PRECHARGE : begin
          end
          Ddr3State_READ : begin
            if(when_Ddr3ControllerCore_l1613) begin
              if(when_Ddr3ControllerCore_l1614) begin
                reqReg_write <= io_req_payload_write;
                reqReg_addr <= io_req_payload_addr;
                reqReg_wdata <= io_req_payload_wdata;
                reqReg_wstrb <= io_req_payload_wstrb;
              end
            end
          end
          Ddr3State_WRITE : begin
            if(when_Ddr3ControllerCore_l1649) begin
              st1Req_write <= reqReg_write;
              st1Req_addr <= reqReg_addr;
              st1Req_wdata <= reqReg_wdata;
              st1Req_wstrb <= reqReg_wstrb;
            end
            st2Req_write <= st1Req_write;
            st2Req_addr <= st1Req_addr;
            st2Req_wdata <= st1Req_wdata;
            st2Req_wstrb <= st1Req_wstrb;
            st3Req_write <= st2Req_write;
            st3Req_addr <= st2Req_addr;
            st3Req_wdata <= st2Req_wdata;
            st3Req_wstrb <= st2Req_wstrb;
            if(!trainDone) begin
              if(when_Ddr3ControllerCore_l1673) begin
                reqReg_write <= io_req_payload_write;
                reqReg_addr <= io_req_payload_addr;
                reqReg_wdata <= io_req_payload_wdata;
                reqReg_wstrb <= io_req_payload_wstrb;
              end
            end
          end
          default : begin
          end
        endcase
      end
    end
  end


endmodule

module StreamFifo (
  input  wire          io_push_valid,
  output wire          io_push_ready,
  input  wire [127:0]  io_push_payload,
  output wire          io_pop_valid,
  input  wire          io_pop_ready,
  output wire [127:0]  io_pop_payload,
  input  wire          io_flush,
  output wire [5:0]    io_occupancy,
  output wire [5:0]    io_availability,
  input  wire          io_pclk,
  input  wire          _zz_4
);

  reg        [127:0]  logic_ram_spinal_port1;
  reg                 _zz_1;
  wire                logic_ptr_doPush;
  wire                logic_ptr_doPop;
  wire                logic_ptr_full;
  wire                logic_ptr_empty;
  reg        [5:0]    logic_ptr_push;
  reg        [5:0]    logic_ptr_pop;
  wire       [5:0]    logic_ptr_occupancy;
  wire       [5:0]    logic_ptr_popOnIo;
  wire                when_Stream_l1557;
  reg                 logic_ptr_wentUp;
  wire                logic_ptr_arb_fmax_emptyTracker_incr;
  wire                logic_ptr_arb_fmax_emptyTracker_decr;
  reg        [5:0]    logic_ptr_arb_fmax_emptyTracker_value;
  (* keep , syn_keep *) wire       [5:0]    logic_ptr_arb_fmax_emptyTracker_plusOne /* synthesis syn_keep = 1 */ ;
  (* keep , syn_keep *) wire       [5:0]    logic_ptr_arb_fmax_emptyTracker_minusOne /* synthesis syn_keep = 1 */ ;
  wire                when_Stream_l1511;
  wire                logic_ptr_arb_fmax_fullTracker_incr;
  wire                logic_ptr_arb_fmax_fullTracker_decr;
  reg        [5:0]    logic_ptr_arb_fmax_fullTracker_value;
  (* keep , syn_keep *) wire       [5:0]    logic_ptr_arb_fmax_fullTracker_plusOne /* synthesis syn_keep = 1 */ ;
  (* keep , syn_keep *) wire       [5:0]    logic_ptr_arb_fmax_fullTracker_minusOne /* synthesis syn_keep = 1 */ ;
  wire                when_Stream_l1511_1;
  wire                io_push_fire;
  wire                io_pop_fire;
  wire                logic_ptr_fmax_incr;
  wire                logic_ptr_fmax_decr;
  reg        [5:0]    logic_ptr_fmax_value;
  (* keep , syn_keep *) wire       [5:0]    logic_ptr_fmax_plusOne /* synthesis syn_keep = 1 */ ;
  (* keep , syn_keep *) wire       [5:0]    logic_ptr_fmax_minusOne /* synthesis syn_keep = 1 */ ;
  wire                when_Stream_l1511_2;
  wire                logic_push_onRam_write_valid;
  wire       [4:0]    logic_push_onRam_write_payload_address;
  wire       [127:0]  logic_push_onRam_write_payload_data;
  wire                logic_pop_addressGen_valid;
  reg                 logic_pop_addressGen_ready;
  wire       [4:0]    logic_pop_addressGen_payload;
  wire                logic_pop_addressGen_fire;
  wire                logic_pop_sync_readArbitration_valid;
  wire                logic_pop_sync_readArbitration_ready;
  wire       [4:0]    logic_pop_sync_readArbitration_payload;
  reg                 logic_pop_addressGen_rValid;
  reg        [4:0]    logic_pop_addressGen_rData;
  wire                when_Stream_l477;
  wire                logic_pop_sync_readPort_cmd_valid;
  wire       [4:0]    logic_pop_sync_readPort_cmd_payload;
  wire       [127:0]  logic_pop_sync_readPort_rsp;
  wire                logic_pop_addressGen_toFlowFire_valid;
  wire       [4:0]    logic_pop_addressGen_toFlowFire_payload;
  wire                logic_pop_sync_readArbitration_translated_valid;
  wire                logic_pop_sync_readArbitration_translated_ready;
  wire       [127:0]  logic_pop_sync_readArbitration_translated_payload;
  wire                logic_pop_sync_readArbitration_fire;
  reg        [5:0]    logic_pop_sync_popReg;
  wire                logic_fmaxAvail_incr;
  wire                logic_fmaxAvail_decr;
  reg        [5:0]    logic_fmaxAvail_value;
  (* keep , syn_keep *) wire       [5:0]    logic_fmaxAvail_plusOne /* synthesis syn_keep = 1 */ ;
  (* keep , syn_keep *) wire       [5:0]    logic_fmaxAvail_minusOne /* synthesis syn_keep = 1 */ ;
  wire                when_Stream_l1511_3;
  reg [127:0] logic_ram [0:31];

  always @(posedge io_pclk) begin
    if(_zz_1) begin
      logic_ram[logic_push_onRam_write_payload_address] <= logic_push_onRam_write_payload_data;
    end
  end

  always @(posedge io_pclk) begin
    if(logic_pop_sync_readPort_cmd_valid) begin
      logic_ram_spinal_port1 <= logic_ram[logic_pop_sync_readPort_cmd_payload];
    end
  end

  always @(*) begin
    _zz_1 = 1'b0;
    if(logic_push_onRam_write_valid) begin
      _zz_1 = 1'b1;
    end
  end

  assign when_Stream_l1557 = (logic_ptr_doPush != logic_ptr_doPop);
  assign logic_ptr_arb_fmax_emptyTracker_plusOne = (logic_ptr_arb_fmax_emptyTracker_value + 6'h01);
  assign logic_ptr_arb_fmax_emptyTracker_minusOne = (logic_ptr_arb_fmax_emptyTracker_value - 6'h01);
  assign when_Stream_l1511 = (logic_ptr_arb_fmax_emptyTracker_incr != logic_ptr_arb_fmax_emptyTracker_decr);
  assign logic_ptr_arb_fmax_emptyTracker_incr = logic_ptr_doPop;
  assign logic_ptr_arb_fmax_emptyTracker_decr = logic_ptr_doPush;
  assign logic_ptr_empty = logic_ptr_arb_fmax_emptyTracker_value[5];
  assign logic_ptr_arb_fmax_fullTracker_plusOne = (logic_ptr_arb_fmax_fullTracker_value + 6'h01);
  assign logic_ptr_arb_fmax_fullTracker_minusOne = (logic_ptr_arb_fmax_fullTracker_value - 6'h01);
  assign when_Stream_l1511_1 = (logic_ptr_arb_fmax_fullTracker_incr != logic_ptr_arb_fmax_fullTracker_decr);
  assign io_push_fire = (io_push_valid && io_push_ready);
  assign logic_ptr_arb_fmax_fullTracker_incr = io_push_fire;
  assign io_pop_fire = (io_pop_valid && io_pop_ready);
  assign logic_ptr_arb_fmax_fullTracker_decr = io_pop_fire;
  assign logic_ptr_full = logic_ptr_arb_fmax_fullTracker_value[5];
  assign logic_ptr_fmax_plusOne = (logic_ptr_fmax_value + 6'h01);
  assign logic_ptr_fmax_minusOne = (logic_ptr_fmax_value - 6'h01);
  assign when_Stream_l1511_2 = (logic_ptr_fmax_incr != logic_ptr_fmax_decr);
  assign logic_ptr_fmax_incr = io_push_fire;
  assign logic_ptr_fmax_decr = io_pop_fire;
  assign logic_ptr_occupancy = logic_ptr_fmax_value;
  assign io_push_ready = (! logic_ptr_full);
  assign logic_ptr_doPush = io_push_fire;
  assign logic_push_onRam_write_valid = io_push_fire;
  assign logic_push_onRam_write_payload_address = logic_ptr_push[4:0];
  assign logic_push_onRam_write_payload_data = io_push_payload;
  assign logic_pop_addressGen_valid = (! logic_ptr_empty);
  assign logic_pop_addressGen_payload = logic_ptr_pop[4:0];
  assign logic_pop_addressGen_fire = (logic_pop_addressGen_valid && logic_pop_addressGen_ready);
  assign logic_ptr_doPop = logic_pop_addressGen_fire;
  always @(*) begin
    logic_pop_addressGen_ready = logic_pop_sync_readArbitration_ready;
    if(when_Stream_l477) begin
      logic_pop_addressGen_ready = 1'b1;
    end
  end

  assign when_Stream_l477 = (! logic_pop_sync_readArbitration_valid);
  assign logic_pop_sync_readArbitration_valid = logic_pop_addressGen_rValid;
  assign logic_pop_sync_readArbitration_payload = logic_pop_addressGen_rData;
  assign logic_pop_sync_readPort_rsp = logic_ram_spinal_port1;
  assign logic_pop_addressGen_toFlowFire_valid = logic_pop_addressGen_fire;
  assign logic_pop_addressGen_toFlowFire_payload = logic_pop_addressGen_payload;
  assign logic_pop_sync_readPort_cmd_valid = logic_pop_addressGen_toFlowFire_valid;
  assign logic_pop_sync_readPort_cmd_payload = logic_pop_addressGen_toFlowFire_payload;
  assign logic_pop_sync_readArbitration_translated_valid = logic_pop_sync_readArbitration_valid;
  assign logic_pop_sync_readArbitration_ready = logic_pop_sync_readArbitration_translated_ready;
  assign logic_pop_sync_readArbitration_translated_payload = logic_pop_sync_readPort_rsp;
  assign io_pop_valid = logic_pop_sync_readArbitration_translated_valid;
  assign logic_pop_sync_readArbitration_translated_ready = io_pop_ready;
  assign io_pop_payload = logic_pop_sync_readArbitration_translated_payload;
  assign logic_pop_sync_readArbitration_fire = (logic_pop_sync_readArbitration_valid && logic_pop_sync_readArbitration_ready);
  assign logic_ptr_popOnIo = logic_pop_sync_popReg;
  assign io_occupancy = logic_ptr_occupancy;
  assign logic_fmaxAvail_plusOne = (logic_fmaxAvail_value + 6'h01);
  assign logic_fmaxAvail_minusOne = (logic_fmaxAvail_value - 6'h01);
  assign when_Stream_l1511_3 = (logic_fmaxAvail_incr != logic_fmaxAvail_decr);
  assign logic_fmaxAvail_incr = io_pop_fire;
  assign logic_fmaxAvail_decr = io_push_fire;
  assign io_availability = logic_fmaxAvail_value;
  always @(posedge io_pclk or posedge _zz_4) begin
    if(_zz_4) begin
      logic_ptr_push <= 6'h0;
      logic_ptr_pop <= 6'h0;
      logic_ptr_wentUp <= 1'b0;
      logic_ptr_arb_fmax_emptyTracker_value <= 6'h20;
      logic_ptr_arb_fmax_fullTracker_value <= 6'h0;
      logic_ptr_fmax_value <= 6'h0;
      logic_pop_addressGen_rValid <= 1'b0;
      logic_pop_sync_popReg <= 6'h0;
      logic_fmaxAvail_value <= 6'h20;
    end else begin
      if(when_Stream_l1557) begin
        logic_ptr_wentUp <= logic_ptr_doPush;
      end
      if(io_flush) begin
        logic_ptr_wentUp <= 1'b0;
      end
      if(when_Stream_l1511) begin
        logic_ptr_arb_fmax_emptyTracker_value <= (logic_ptr_arb_fmax_emptyTracker_incr ? logic_ptr_arb_fmax_emptyTracker_plusOne : logic_ptr_arb_fmax_emptyTracker_minusOne);
      end
      if(io_flush) begin
        logic_ptr_arb_fmax_emptyTracker_value <= 6'h20;
      end
      if(when_Stream_l1511_1) begin
        logic_ptr_arb_fmax_fullTracker_value <= (logic_ptr_arb_fmax_fullTracker_incr ? logic_ptr_arb_fmax_fullTracker_plusOne : logic_ptr_arb_fmax_fullTracker_minusOne);
      end
      if(io_flush) begin
        logic_ptr_arb_fmax_fullTracker_value <= 6'h0;
      end
      if(logic_ptr_doPush) begin
        logic_ptr_push <= (logic_ptr_push + 6'h01);
      end
      if(logic_ptr_doPop) begin
        logic_ptr_pop <= (logic_ptr_pop + 6'h01);
      end
      if(io_flush) begin
        logic_ptr_push <= 6'h0;
        logic_ptr_pop <= 6'h0;
      end
      if(when_Stream_l1511_2) begin
        logic_ptr_fmax_value <= (logic_ptr_fmax_incr ? logic_ptr_fmax_plusOne : logic_ptr_fmax_minusOne);
      end
      if(io_flush) begin
        logic_ptr_fmax_value <= 6'h0;
      end
      if(logic_pop_addressGen_ready) begin
        logic_pop_addressGen_rValid <= logic_pop_addressGen_valid;
      end
      if(io_flush) begin
        logic_pop_addressGen_rValid <= 1'b0;
      end
      if(logic_pop_sync_readArbitration_fire) begin
        logic_pop_sync_popReg <= logic_ptr_pop;
      end
      if(io_flush) begin
        logic_pop_sync_popReg <= 6'h0;
      end
      if(when_Stream_l1511_3) begin
        logic_fmaxAvail_value <= (logic_fmaxAvail_incr ? logic_fmaxAvail_plusOne : logic_fmaxAvail_minusOne);
      end
      if(io_flush) begin
        logic_fmaxAvail_value <= 6'h20;
      end
    end
  end

  always @(posedge io_pclk) begin
    if(logic_pop_addressGen_ready) begin
      logic_pop_addressGen_rData <= logic_pop_addressGen_payload;
    end
  end


endmodule
