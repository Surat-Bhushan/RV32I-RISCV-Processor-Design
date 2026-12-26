# File saved with Nlview 6.8.5  2018-01-30 bk=1.4354 VDI=40 GEI=35 GUI=JA:1.6 non-TLS-threadsafe
# 
# non-default properties - (restore without -noprops)
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 12
property maxzoom 5
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #ff6666
property objecthighlight4 #0000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #eb591b
property overlapcolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 8
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 12
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 4
property timelimit 1
#
module new rv32i_core work:rv32i_core:NOFILE -nosplit
load symbol alu work:alu:NOFILE HIERBOX pinBus a input.left [31:0] pinBus alu_ctrl input.left [3:0] pinBus b input.left [31:0] pinBus result output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol alu_decoder work:alu_decoder:NOFILE HIERBOX pin funct7_5 input.left pin opcode_5 input.left pinBus alu_ctrl output.right [3:0] pinBus alu_op input.left [1:0] pinBus funct3 input.left [2:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol branch_unit work:branch_unit:NOFILE HIERBOX pin branch input.left pin branch_taken output.right pinBus funct3 input.left [2:0] pinBus rs1_data input.left [31:0] pinBus rs2_data input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol control_unit work:control_unit:NOFILE HIERBOX pin alu_src_a output.right pin alu_src_b output.right pin branch output.right pin jalr output.right pin jump output.right pin mem_read output.right pin mem_write output.right pin reg_write output.right pinBus alu_op output.right [1:0] pinBus imm_src output.right [2:0] pinBus opcode input.left [6:0] pinBus result_src output.right [1:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol imm_gen work:imm_gen:NOFILE HIERBOX pinBus imm_out output.right [31:0] pinBus imm_src input.left [2:0] pinBus instr input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol lsu work:lsu:NOFILE HIERBOX pin mem_write input.left pinBus addr_lsb input.left [1:0] pinBus funct3 input.left [2:0] pinBus load_data output.right [31:0] pinBus mem_rdata input.left [31:0] pinBus mem_wdata output.right [31:0] pinBus store_data input.left [31:0] pinBus wstrb output.right [3:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol mux4 work:mux4:NOFILE HIERBOX pinBus d0 input.left [31:0] pinBus d1 input.left [31:0] pinBus d2 input.left [31:0] pinBus d3 input.left [31:0] pinBus sel input.left [1:0] pinBus y output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol mux2 work:mux2:NOFILE HIERBOX pin sel input.left pinBus d0 input.left [31:0] pinBus d1 input.left [31:0] pinBus y output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol mux2 work:abstract:NOFILE HIERBOX pin sel input.left pinBus d0 input.left [31:0] pinBus d1 input.left [31:0] pinBus y output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol next_pc work:next_pc:NOFILE HIERBOX pin branch_taken input.left pin jalr input.left pin jump input.left pinBus imm input.left [31:0] pinBus pc input.left [31:0] pinBus pc_next output.right [31:0] pinBus pc_plus4 output.right [31:0] pinBus rs1_data input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol pc_reg work:pc_reg:NOFILE HIERBOX pin clk input.left pin rst input.left pinBus pc output.right [31:0] pinBus pc_next input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol regfile work:regfile:NOFILE HIERBOX pin clk input.left pin reg_write input.left pin rst input.left pinBus rd_addr input.left [4:0] pinBus rd_data input.left [31:0] pinBus rs1_addr input.left [4:0] pinBus rs1_data output.right [31:0] pinBus rs2_addr input.left [4:0] pinBus rs2_data output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol OBUF hdi_primitives[2:0] BUF pinBus O output [2:0] pinBus I input [2:0] fillcolor 1 sandwich 3 prop @bundle 3
load symbol IBUF hdi_primitives[14:12] BUF pinBus O output [14:12] pinBus I input [14:12] fillcolor 1 sandwich 3 prop @bundle 3
load port clk input -pg 1 -y 460
load port rst input -pg 1 -y 480
load port mem_write output -pg 1 -y 690
load port mem_read output -pg 1 -y 710
load portBus pc output [31:0] -attr @name pc[31:0] -pg 1 -y 70
load portBus funct3 output [2:0] -attr @name funct3[2:0] -pg 1 -y 630
load portBus mem_rdata input [31:0] -attr @name mem_rdata[31:0] -pg 1 -y 680
load portBus instr input [31:0] -attr @name instr[31:0] -pg 1 -y 210
load portBus wstrb output [3:0] -attr @name wstrb[3:0] -pg 1 -y 540
load portBus alu_result output [31:0] -attr @name alu_result[31:0] -pg 1 -y 340
load portBus mem_wdata output [31:0] -attr @name mem_wdata[31:0] -pg 1 -y 520
load inst u_pc pc_reg work:pc_reg:NOFILE -autohide -attr @cell(#000000) pc_reg -pinBusAttr pc @name pc[31:0] -pinBusAttr pc_next @name pc_next[31:0] -pg 1 -lvl 7 -y 180
load inst u_regfile regfile work:regfile:NOFILE -autohide -attr @cell(#000000) regfile -pinBusAttr rd_addr @name rd_addr[4:0] -pinBusAttr rd_data @name rd_data[31:0] -pinBusAttr rs1_addr @name rs1_addr[4:0] -pinBusAttr rs1_data @name rs1_data[31:0] -pinBusAttr rs2_addr @name rs2_addr[4:0] -pinBusAttr rs2_data @name rs2_data[31:0] -pg 1 -lvl 5 -y 280
load inst u_alu alu work:alu:NOFILE -autohide -attr @cell(#000000) alu -pinBusAttr a @name a[31:0] -pinBusAttr alu_ctrl @name alu_ctrl[3:0] -pinBusAttr b @name b[31:0] -pinBusAttr result @name result[31:0] -pg 1 -lvl 7 -y 310
load inst funct3[2:0]_OBUF_inst OBUF hdi_primitives[2:0] -attr @cell(#000000) OBUF -pg 1 -lvl 7 -y 630
load inst u_branch branch_unit work:branch_unit:NOFILE -autohide -attr @cell(#000000) branch_unit -pinBusAttr funct3 @name funct3[2:0] -pinBusAttr rs1_data @name rs1_data[31:0] -pinBusAttr rs2_data @name rs2_data[31:0] -pg 1 -lvl 2 -y 80
load inst u_mux_result mux4 work:mux4:NOFILE -autohide -attr @cell(#000000) mux4 -pinBusAttr d0 @name d0[31:0] -pinBusAttr d1 @name d1[31:0] -pinBusAttr d2 @name d2[31:0] -pinBusAttr d3 @name d3[31:0] -pinBusAttr sel @name sel[1:0] -pinBusAttr y @name y[31:0] -pg 1 -lvl 4 -y 200
load inst u_mux_srca mux2 work:mux2:NOFILE -autohide -attr @cell(#000000) mux2 -pinBusAttr d0 @name d0[31:0] -pinBusAttr d1 @name d1[31:0] -pinBusAttr y @name y[31:0] -pg 1 -lvl 6 -y 120
load inst u_mux_srcb mux2 work:abstract:NOFILE -autohide -attr @cell(#000000) mux2 -pinBusAttr d0 @name d0[31:0] -pinBusAttr d1 @name d1[31:0] -pinBusAttr y @name y[31:0] -pg 1 -lvl 6 -y 330
load inst u_next_pc next_pc work:next_pc:NOFILE -autohide -attr @cell(#000000) next_pc -pinBusAttr imm @name imm[31:0] -pinBusAttr pc @name pc[31:0] -pinBusAttr pc_next @name pc_next[31:0] -pinBusAttr pc_plus4 @name pc_plus4[31:0] -pinBusAttr rs1_data @name rs1_data[31:0] -pg 1 -lvl 3 -y 80
load inst u_immgen imm_gen work:imm_gen:NOFILE -autohide -attr @cell(#000000) imm_gen -pinBusAttr imm_out @name imm_out[31:0] -pinBusAttr imm_src @name imm_src[2:0] -pinBusAttr instr @name instr[31:0] -pg 1 -lvl 2 -y 280
load inst instr[14:12]_IBUF_inst IBUF hdi_primitives[14:12] -attr @cell(#000000) IBUF -pg 1 -lvl 1 -y 380
load inst u_ctrl control_unit work:control_unit:NOFILE -autohide -attr @cell(#000000) control_unit -pinBusAttr alu_op @name alu_op[1:0] -pinBusAttr imm_src @name imm_src[2:0] -pinBusAttr opcode @name opcode[6:0] -pinBusAttr result_src @name result_src[1:0] -pg 1 -lvl 1 -y 100
load inst u_aludec alu_decoder work:alu_decoder:NOFILE -autohide -attr @cell(#000000) alu_decoder -pinBusAttr alu_ctrl @name alu_ctrl[3:0] -pinBusAttr alu_op @name alu_op[1:0] -pinBusAttr funct3 @name funct3[2:0] -pg 1 -lvl 6 -y 530
load inst u_lsu lsu work:lsu:NOFILE -autohide -attr @cell(#000000) lsu -pinBusAttr addr_lsb @name addr_lsb[1:0] -pinBusAttr funct3 @name funct3[2:0] -pinBusAttr load_data @name load_data[31:0] -pinBusAttr mem_rdata @name mem_rdata[31:0] -pinBusAttr mem_wdata @name mem_wdata[31:0] -pinBusAttr store_data @name store_data[31:0] -pinBusAttr wstrb @name wstrb[3:0] -pg 1 -lvl 7 -y 470
load net load_data[28] -attr @rip load_data[28] -pin u_lsu load_data[28] -pin u_mux_result d1[28]
load net rs1_data[0] -attr @rip rs1_data[0] -pin u_branch rs1_data[0] -pin u_mux_srca d0[0] -pin u_next_pc rs1_data[0] -pin u_regfile rs1_data[0]
load net rs1_data[12] -attr @rip rs1_data[12] -pin u_branch rs1_data[12] -pin u_mux_srca d0[12] -pin u_next_pc rs1_data[12] -pin u_regfile rs1_data[12]
load net pc_next[6] -attr @rip pc_next[6] -pin u_next_pc pc_next[6] -pin u_pc pc_next[6]
load net rs1_data[19] -attr @rip rs1_data[19] -pin u_branch rs1_data[19] -pin u_mux_srca d0[19] -pin u_next_pc rs1_data[19] -pin u_regfile rs1_data[19]
load net alu_a[7] -attr @rip y[7] -pin u_alu a[7] -pin u_mux_srca y[7]
load net imm[23] -attr @rip imm_out[23] -pin u_immgen imm_out[23] -pin u_mux_srcb d1[23] -pin u_next_pc imm[23]
load net mem_rdata[2] -attr @rip mem_rdata[2] -port mem_rdata[2] -pin u_lsu mem_rdata[2]
load net mem_wdata[24] -attr @rip mem_wdata[24] -port mem_wdata[24] -pin u_lsu mem_wdata[24]
load net pc_next[3] -attr @rip pc_next[3] -pin u_next_pc pc_next[3] -pin u_pc pc_next[3]
load net rs2_data[23] -attr @rip rs2_data[23] -pin u_branch rs2_data[23] -pin u_lsu store_data[23] -pin u_mux_srcb d0[23] -pin u_regfile rs2_data[23]
load net instr_IBUF[17] -attr @rip instr[17] -port instr[17] -pin u_immgen instr[17] -pin u_regfile rs1_addr[2]
load net alu_a[17] -attr @rip y[17] -pin u_alu a[17] -pin u_mux_srca y[17]
load net alu_result[24] -attr @rip result[24] -port alu_result[24] -pin u_alu result[24] -pin u_mux_result d0[24]
load net instr_IBUF[12] -pin funct3[2:0]_OBUF_inst I[0] -pin instr[14:12]_IBUF_inst O[12] -pin u_aludec funct3[0] -pin u_branch funct3[0] -pin u_immgen instr[12] -pin u_lsu funct3[0]
load net imm[13] -attr @rip imm_out[13] -pin u_immgen imm_out[13] -pin u_mux_srcb d1[13] -pin u_next_pc imm[13]
load net alu_b[16] -attr @rip y[16] -pin u_alu b[16] -pin u_mux_srcb y[16]
load net pc[10] -attr @rip pc[10] -port pc[10] -pin u_mux_srca d1[10] -pin u_next_pc pc[10] -pin u_pc pc[10]
load net pc_plus4[18] -attr @rip pc_plus4[18] -pin u_mux_result d2[18] -pin u_next_pc pc_plus4[18]
load net pc_next[13] -attr @rip pc_next[13] -pin u_next_pc pc_next[13] -pin u_pc pc_next[13]
load net instr_IBUF[2] -attr @rip instr[2] -port instr[2] -pin u_ctrl opcode[2] -pin u_immgen instr[2]
load net pc[9] -attr @rip pc[9] -port pc[9] -pin u_mux_srca d1[9] -pin u_next_pc pc[9] -pin u_pc pc[9]
load net alu_b[25] -attr @rip y[25] -pin u_alu b[25] -pin u_mux_srcb y[25]
load net mem_rdata[24] -attr @rip mem_rdata[24] -port mem_rdata[24] -pin u_lsu mem_rdata[24]
load net mem_wdata[11] -attr @rip mem_wdata[11] -port mem_wdata[11] -pin u_lsu mem_wdata[11]
load net funct3[1] -attr @rip 1 -port funct3[1] -pin funct3[2:0]_OBUF_inst O[1]
load net alu_result[8] -attr @rip result[8] -port alu_result[8] -pin u_alu result[8] -pin u_mux_result d0[8]
load net imm[6] -attr @rip imm_out[6] -pin u_immgen imm_out[6] -pin u_mux_srcb d1[6] -pin u_next_pc imm[6]
load net alu_ctrl[0] -attr @rip alu_ctrl[0] -pin u_alu alu_ctrl[0] -pin u_aludec alu_ctrl[0]
load net load_data[27] -attr @rip load_data[27] -pin u_lsu load_data[27] -pin u_mux_result d1[27]
load net alu_b[19] -attr @rip y[19] -pin u_alu b[19] -pin u_mux_srcb y[19]
load net alu_b[5] -attr @rip y[5] -pin u_alu b[5] -pin u_mux_srcb y[5]
load net rs1_data[11] -attr @rip rs1_data[11] -pin u_branch rs1_data[11] -pin u_mux_srca d0[11] -pin u_next_pc rs1_data[11] -pin u_regfile rs1_data[11]
load net wb_data[17] -attr @rip y[17] -pin u_mux_result y[17] -pin u_regfile rd_data[17]
load net alu_result[0] -attr @rip result[0] -port alu_result[0] -pin u_alu result[0] -pin u_lsu addr_lsb[0] -pin u_mux_result d0[0]
load net wstrb[2] -attr @rip wstrb[2] -pin u_lsu wstrb[2] -port wstrb[2]
load net imm[20] -attr @rip imm_out[20] -pin u_immgen imm_out[20] -pin u_mux_srcb d1[20] -pin u_next_pc imm[20]
load net pc_plus4[31] -attr @rip pc_plus4[31] -pin u_mux_result d2[31] -pin u_next_pc pc_plus4[31]
load net alu_src_a -pin u_ctrl alu_src_a -pin u_mux_srca sel
netloc alu_src_a 1 1 5 320J 30 NJ 30 NJ 30 NJ 30 1840
load net load_data[6] -attr @rip load_data[6] -pin u_lsu load_data[6] -pin u_mux_result d1[6]
load net pc_next[7] -attr @rip pc_next[7] -pin u_next_pc pc_next[7] -pin u_pc pc_next[7]
load net alu_src_b -pin u_ctrl alu_src_b -pin u_mux_srcb sel
netloc alu_src_b 1 1 5 300J 10 NJ 10 NJ 10 NJ 10 1880
load net funct3[2] -attr @rip 2 -port funct3[2] -pin funct3[2:0]_OBUF_inst O[2]
load net mem_rdata[20] -attr @rip mem_rdata[20] -port mem_rdata[20] -pin u_lsu mem_rdata[20]
load net pc_next[2] -attr @rip pc_next[2] -pin u_next_pc pc_next[2] -pin u_pc pc_next[2]
load net load_data[17] -attr @rip load_data[17] -pin u_lsu load_data[17] -pin u_mux_result d1[17]
load net pc_plus4[13] -attr @rip pc_plus4[13] -pin u_mux_result d2[13] -pin u_next_pc pc_plus4[13]
load net alu_result[23] -attr @rip result[23] -port alu_result[23] -pin u_alu result[23] -pin u_mux_result d0[23]
load net instr_IBUF[11] -attr @rip instr[11] -port instr[11] -pin u_immgen instr[11] -pin u_regfile rd_addr[4]
load net mem_rdata[3] -attr @rip mem_rdata[3] -port mem_rdata[3] -pin u_lsu mem_rdata[3]
load net mem_wdata[25] -attr @rip mem_wdata[25] -port mem_wdata[25] -pin u_lsu mem_wdata[25]
load net alu_b[15] -attr @rip y[15] -pin u_alu b[15] -pin u_mux_srcb y[15]
load net alu_a[18] -attr @rip y[18] -pin u_alu a[18] -pin u_mux_srca y[18]
load net alu_result[20] -attr @rip result[20] -port alu_result[20] -pin u_alu result[20] -pin u_mux_result d0[20]
load net rs2_data[26] -attr @rip rs2_data[26] -pin u_branch rs2_data[26] -pin u_lsu store_data[26] -pin u_mux_srcb d0[26] -pin u_regfile rs2_data[26]
load net <const0> -ground -pin u_mux_result d3[31] -pin u_mux_result d3[30] -pin u_mux_result d3[29] -pin u_mux_result d3[28] -pin u_mux_result d3[27] -pin u_mux_result d3[26] -pin u_mux_result d3[25] -pin u_mux_result d3[24] -pin u_mux_result d3[23] -pin u_mux_result d3[22] -pin u_mux_result d3[21] -pin u_mux_result d3[20] -pin u_mux_result d3[19] -pin u_mux_result d3[18] -pin u_mux_result d3[17] -pin u_mux_result d3[16] -pin u_mux_result d3[15] -pin u_mux_result d3[14] -pin u_mux_result d3[13] -pin u_mux_result d3[12] -pin u_mux_result d3[11] -pin u_mux_result d3[10] -pin u_mux_result d3[9] -pin u_mux_result d3[8] -pin u_mux_result d3[7] -pin u_mux_result d3[6] -pin u_mux_result d3[5] -pin u_mux_result d3[4] -pin u_mux_result d3[3] -pin u_mux_result d3[2] -pin u_mux_result d3[1] -pin u_mux_result d3[0]
load net alu_a[30] -attr @rip y[30] -pin u_alu a[30] -pin u_mux_srca y[30]
load net alu_b[22] -attr @rip y[22] -pin u_alu b[22] -pin u_mux_srcb y[22]
load net mem_rdata[21] -attr @rip mem_rdata[21] -port mem_rdata[21] -pin u_lsu mem_rdata[21]
load net imm[16] -attr @rip imm_out[16] -pin u_immgen imm_out[16] -pin u_mux_srcb d1[16] -pin u_next_pc imm[16]
load net pc[8] -attr @rip pc[8] -port pc[8] -pin u_mux_srca d1[8] -pin u_next_pc pc[8] -pin u_pc pc[8]
load net pc_next[14] -attr @rip pc_next[14] -pin u_next_pc pc_next[14] -pin u_pc pc_next[14]
load net alu_a[22] -attr @rip y[22] -pin u_alu a[22] -pin u_mux_srca y[22]
load net rs2_data[20] -attr @rip rs2_data[20] -pin u_branch rs2_data[20] -pin u_lsu store_data[20] -pin u_mux_srcb d0[20] -pin u_regfile rs2_data[20]
load net instr_IBUF[28] -attr @rip instr[28] -port instr[28] -pin u_immgen instr[28]
load net alu_result[7] -attr @rip result[7] -port alu_result[7] -pin u_alu result[7] -pin u_mux_result d0[7]
load net alu_b[31] -attr @rip y[31] -pin u_alu b[31] -pin u_mux_srcb y[31]
load net mem_wdata[12] -attr @rip mem_wdata[12] -port mem_wdata[12] -pin u_lsu mem_wdata[12]
load net pc_plus4[7] -attr @rip pc_plus4[7] -pin u_mux_result d2[7] -pin u_next_pc pc_plus4[7]
load net rs2_data[13] -attr @rip rs2_data[13] -pin u_branch rs2_data[13] -pin u_lsu store_data[13] -pin u_mux_srcb d0[13] -pin u_regfile rs2_data[13]
load net alu_b[4] -attr @rip y[4] -pin u_alu b[4] -pin u_mux_srcb y[4]
load net load_data[21] -attr @rip load_data[21] -pin u_lsu load_data[21] -pin u_mux_result d1[21]
load net load_data[26] -attr @rip load_data[26] -pin u_lsu load_data[26] -pin u_mux_result d1[26]
load net imm[10] -attr @rip imm_out[10] -pin u_immgen imm_out[10] -pin u_mux_srcb d1[10] -pin u_next_pc imm[10]
load net pc_next[4] -attr @rip pc_next[4] -pin u_next_pc pc_next[4] -pin u_pc pc_next[4]
load net wstrb[1] -attr @rip wstrb[1] -pin u_lsu wstrb[1] -port wstrb[1]
load net pc_plus4[30] -attr @rip pc_plus4[30] -pin u_mux_result d2[30] -pin u_next_pc pc_plus4[30]
load net wb_data[18] -attr @rip y[18] -pin u_mux_result y[18] -pin u_regfile rd_data[18]
load net wb_data[6] -attr @rip y[6] -pin u_mux_result y[6] -pin u_regfile rd_data[6]
load net imm[19] -attr @rip imm_out[19] -pin u_immgen imm_out[19] -pin u_mux_srcb d1[19] -pin u_next_pc imm[19]
load net imm[21] -attr @rip imm_out[21] -pin u_immgen imm_out[21] -pin u_mux_srcb d1[21] -pin u_next_pc imm[21]
load net branch_taken -pin u_branch branch_taken -pin u_next_pc branch_taken
netloc branch_taken 1 2 1 780
load net rs1_data[14] -attr @rip rs1_data[14] -pin u_branch rs1_data[14] -pin u_mux_srca d0[14] -pin u_next_pc rs1_data[14] -pin u_regfile rs1_data[14]
load net load_data[7] -attr @rip load_data[7] -pin u_lsu load_data[7] -pin u_mux_result d1[7]
load net clk -port clk -pin u_pc clk -pin u_regfile clk
netloc clk 1 0 7 NJ 460 440J 390 NJ 390 NJ 390 1440 210 NJ 210 2140J
load net pc_plus4[12] -attr @rip pc_plus4[12] -pin u_mux_result d2[12] -pin u_next_pc pc_plus4[12]
load net instr_IBUF[24] -attr @rip instr[24] -port instr[24] -pin u_immgen instr[24] -pin u_regfile rs2_addr[4]
load net instr_IBUF[10] -attr @rip instr[10] -port instr[10] -pin u_immgen instr[10] -pin u_regfile rd_addr[3]
load net pc_plus4[27] -attr @rip pc_plus4[27] -pin u_mux_result d2[27] -pin u_next_pc pc_plus4[27]
load net load_data[18] -attr @rip load_data[18] -pin u_lsu load_data[18] -pin u_mux_result d1[18]
load net wb_data[22] -attr @rip y[22] -pin u_mux_result y[22] -pin u_regfile rd_data[22]
load net mem_rdata[13] -attr @rip mem_rdata[13] -port mem_rdata[13] -pin u_lsu mem_rdata[13]
load net mem_rdata[4] -attr @rip mem_rdata[4] -port mem_rdata[4] -pin u_lsu mem_rdata[4]
load net mem_wdata[26] -attr @rip mem_wdata[26] -port mem_wdata[26] -pin u_lsu mem_wdata[26]
load net rs2_data[25] -attr @rip rs2_data[25] -pin u_branch rs2_data[25] -pin u_lsu store_data[25] -pin u_mux_srcb d0[25] -pin u_regfile rs2_data[25]
load net pc_plus4[11] -attr @rip pc_plus4[11] -pin u_mux_result d2[11] -pin u_next_pc pc_plus4[11]
load net alu_result[21] -attr @rip result[21] -port alu_result[21] -pin u_alu result[21] -pin u_mux_result d0[21]
load net alu_result[26] -attr @rip result[26] -port alu_result[26] -pin u_alu result[26] -pin u_mux_result d0[26]
load net alu_a[19] -attr @rip y[19] -pin u_alu a[19] -pin u_mux_srca y[19]
load net pc[0] -attr @rip pc[0] -port pc[0] -pin u_mux_srca d1[0] -pin u_next_pc pc[0] -pin u_pc pc[0]
load net alu_b[18] -attr @rip y[18] -pin u_alu b[18] -pin u_mux_srcb y[18]
load net imm[15] -attr @rip imm_out[15] -pin u_immgen imm_out[15] -pin u_mux_srcb d1[15] -pin u_next_pc imm[15]
load net alu_a[31] -attr @rip y[31] -pin u_alu a[31] -pin u_mux_srca y[31]
load net alu_b[23] -attr @rip y[23] -pin u_alu b[23] -pin u_mux_srcb y[23]
load net mem_rdata[22] -attr @rip mem_rdata[22] -port mem_rdata[22] -pin u_lsu mem_rdata[22]
load net mem_wdata[19] -attr @rip mem_wdata[19] -port mem_wdata[19] -pin u_lsu mem_wdata[19]
load net alu_b[10] -attr @rip y[10] -pin u_alu b[10] -pin u_mux_srcb y[10]
load net alu_a[21] -attr @rip y[21] -pin u_alu a[21] -pin u_mux_srca y[21]
load net pc[24] -attr @rip pc[24] -port pc[24] -pin u_mux_srca d1[24] -pin u_next_pc pc[24] -pin u_pc pc[24]
load net wstrb[3] -attr @rip wstrb[3] -pin u_lsu wstrb[3] -port wstrb[3]
load net mem_read -port mem_read -pin u_ctrl mem_read
netloc mem_read 1 1 7 320J 660 NJ 660 NJ 660 NJ 660 NJ 660 2140J 710 NJ
load net pc_next[15] -attr @rip pc_next[15] -pin u_next_pc pc_next[15] -pin u_pc pc_next[15]
load net pc_next[20] -attr @rip pc_next[20] -pin u_next_pc pc_next[20] -pin u_pc pc_next[20]
load net rs2_data[12] -attr @rip rs2_data[12] -pin u_branch rs2_data[12] -pin u_lsu store_data[12] -pin u_mux_srcb d0[12] -pin u_regfile rs2_data[12]
load net alu_b[3] -attr @rip y[3] -pin u_alu b[3] -pin u_mux_srcb y[3]
load net load_data[20] -attr @rip load_data[20] -pin u_lsu load_data[20] -pin u_mux_result d1[20]
load net load_data[25] -attr @rip load_data[25] -pin u_lsu load_data[25] -pin u_mux_result d1[25]
load net pc[14] -attr @rip pc[14] -port pc[14] -pin u_mux_srca d1[14] -pin u_next_pc pc[14] -pin u_pc pc[14]
load net pc[19] -attr @rip pc[19] -port pc[19] -pin u_mux_srca d1[19] -pin u_next_pc pc[19] -pin u_pc pc[19]
load net reg_write -pin u_ctrl reg_write -pin u_regfile reg_write
netloc reg_write 1 1 4 400J 370 NJ 370 NJ 370 1460
load net rs2_data[21] -attr @rip rs2_data[21] -pin u_branch rs2_data[21] -pin u_lsu store_data[21] -pin u_mux_srcb d0[21] -pin u_regfile rs2_data[21]
load net instr_IBUF[29] -attr @rip instr[29] -port instr[29] -pin u_immgen instr[29]
load net pc_plus4[8] -attr @rip pc_plus4[8] -pin u_mux_result d2[8] -pin u_next_pc pc_plus4[8]
load net mem_wdata[2] -attr @rip mem_wdata[2] -port mem_wdata[2] -pin u_lsu mem_wdata[2]
load net wb_data[5] -attr @rip y[5] -pin u_mux_result y[5] -pin u_regfile rd_data[5]
load net load_data[4] -attr @rip load_data[4] -pin u_lsu load_data[4] -pin u_mux_result d1[4]
load net pc_next[5] -attr @rip pc_next[5] -pin u_next_pc pc_next[5] -pin u_pc pc_next[5]
load net rs1_data[13] -attr @rip rs1_data[13] -pin u_branch rs1_data[13] -pin u_mux_srca d0[13] -pin u_next_pc rs1_data[13] -pin u_regfile rs1_data[13]
load net wb_data[19] -attr @rip y[19] -pin u_mux_result y[19] -pin u_regfile rd_data[19]
load net rs1_data[20] -attr @rip rs1_data[20] -pin u_branch rs1_data[20] -pin u_mux_srca d0[20] -pin u_next_pc rs1_data[20] -pin u_regfile rs1_data[20]
load net alu_result[18] -attr @rip result[18] -port alu_result[18] -pin u_alu result[18] -pin u_mux_result d0[18]
load net result_src[0] -attr @rip result_src[0] -pin u_ctrl result_src[0] -pin u_mux_result sel[0]
load net wb_data[21] -attr @rip y[21] -pin u_mux_result y[21] -pin u_regfile rd_data[21]
load net instr_IBUF[25] -attr @rip instr[25] -port instr[25] -pin u_immgen instr[25]
load net mem_rdata[12] -attr @rip mem_rdata[12] -port mem_rdata[12] -pin u_lsu mem_rdata[12]
load net pc_plus4[28] -attr @rip pc_plus4[28] -pin u_mux_result d2[28] -pin u_next_pc pc_plus4[28]
load net jump -pin u_ctrl jump -pin u_next_pc jump
netloc jump 1 1 2 NJ 230 820
load net pc_plus4[10] -attr @rip pc_plus4[10] -pin u_mux_result d2[10] -pin u_next_pc pc_plus4[10]
load net pc_plus4[15] -attr @rip pc_plus4[15] -pin u_mux_result d2[15] -pin u_next_pc pc_plus4[15]
load net wb_data[1] -attr @rip y[1] -pin u_mux_result y[1] -pin u_regfile rd_data[1]
load net alu_b[20] -attr @rip y[20] -pin u_alu b[20] -pin u_mux_srcb y[20]
load net alu_result[13] -attr @rip result[13] -port alu_result[13] -pin u_alu result[13] -pin u_mux_result d0[13]
load net alu_result[25] -attr @rip result[25] -port alu_result[25] -pin u_alu result[25] -pin u_mux_result d0[25]
load net mem_rdata[29] -attr @rip mem_rdata[29] -port mem_rdata[29] -pin u_lsu mem_rdata[29]
load net mem_rdata[5] -attr @rip mem_rdata[5] -port mem_rdata[5] -pin u_lsu mem_rdata[5]
load net mem_wdata[27] -attr @rip mem_wdata[27] -port mem_wdata[27] -pin u_lsu mem_wdata[27]
load net alu_b[17] -attr @rip y[17] -pin u_alu b[17] -pin u_mux_srcb y[17]
load net branch -pin u_branch branch -pin u_ctrl branch
netloc branch 1 1 1 340
load net alu_result[22] -attr @rip result[22] -port alu_result[22] -pin u_alu result[22] -pin u_mux_result d0[22]
load net pc[1] -attr @rip pc[1] -port pc[1] -pin u_mux_srca d1[1] -pin u_next_pc pc[1] -pin u_pc pc[1]
load net rs2_data[28] -attr @rip rs2_data[28] -pin u_branch rs2_data[28] -pin u_lsu store_data[28] -pin u_mux_srcb d0[28] -pin u_regfile rs2_data[28]
load net alu_op[1] -attr @rip alu_op[1] -pin u_aludec alu_op[1] -pin u_ctrl alu_op[1]
load net pc[28] -attr @rip pc[28] -port pc[28] -pin u_mux_srca d1[28] -pin u_next_pc pc[28] -pin u_pc pc[28]
load net instr[13] -attr @rip instr[13] -port instr[13] -pin instr[14:12]_IBUF_inst I[13]
load net instr_IBUF[26] -attr @rip instr[26] -port instr[26] -pin u_immgen instr[26]
load net pc_next[29] -attr @rip pc_next[29] -pin u_next_pc pc_next[29] -pin u_pc pc_next[29]
load net rs2_data[11] -attr @rip rs2_data[11] -pin u_branch rs2_data[11] -pin u_lsu store_data[11] -pin u_mux_srcb d0[11] -pin u_regfile rs2_data[11]
load net load_data[24] -attr @rip load_data[24] -pin u_lsu load_data[24] -pin u_mux_result d1[24]
load net imm[18] -attr @rip imm_out[18] -pin u_immgen imm_out[18] -pin u_mux_srcb d1[18] -pin u_next_pc imm[18]
load net alu_b[2] -attr @rip y[2] -pin u_alu b[2] -pin u_mux_srcb y[2]
load net pc[13] -attr @rip pc[13] -port pc[13] -pin u_mux_srca d1[13] -pin u_next_pc pc[13] -pin u_pc pc[13]
load net pc[25] -attr @rip pc[25] -port pc[25] -pin u_mux_srca d1[25] -pin u_next_pc pc[25] -pin u_pc pc[25]
load net pc_next[16] -attr @rip pc_next[16] -pin u_next_pc pc_next[16] -pin u_pc pc_next[16]
load net pc_next[21] -attr @rip pc_next[21] -pin u_next_pc pc_next[21] -pin u_pc pc_next[21]
load net alu_a[24] -attr @rip y[24] -pin u_alu a[24] -pin u_mux_srca y[24]
load net rs2_data[22] -attr @rip rs2_data[22] -pin u_branch rs2_data[22] -pin u_lsu store_data[22] -pin u_mux_srcb d0[22] -pin u_regfile rs2_data[22]
load net wb_data[4] -attr @rip y[4] -pin u_mux_result y[4] -pin u_regfile rd_data[4]
load net mem_rdata[27] -attr @rip mem_rdata[27] -port mem_rdata[27] -pin u_lsu mem_rdata[27]
load net pc_plus4[9] -attr @rip pc_plus4[9] -pin u_mux_result d2[9] -pin u_next_pc pc_plus4[9]
load net rs2_data[14] -attr @rip rs2_data[14] -pin u_branch rs2_data[14] -pin u_lsu store_data[14] -pin u_mux_srcb d0[14] -pin u_regfile rs2_data[14]
load net mem_wdata[3] -attr @rip mem_wdata[3] -port mem_wdata[3] -pin u_lsu mem_wdata[3]
load net load_data[5] -attr @rip load_data[5] -pin u_lsu load_data[5] -pin u_mux_result d1[5]
load net rs1_data[29] -attr @rip rs1_data[29] -pin u_branch rs1_data[29] -pin u_mux_srca d0[29] -pin u_next_pc rs1_data[29] -pin u_regfile rs1_data[29]
load net instr_IBUF[22] -attr @rip instr[22] -port instr[22] -pin u_immgen instr[22] -pin u_regfile rs2_addr[2]
load net pc_plus4[25] -attr @rip pc_plus4[25] -pin u_mux_result d2[25] -pin u_next_pc pc_plus4[25]
load net rs1_data[21] -attr @rip rs1_data[21] -pin u_branch rs1_data[21] -pin u_mux_srca d0[21] -pin u_next_pc rs1_data[21] -pin u_regfile rs1_data[21]
load net alu_b[0] -attr @rip y[0] -pin u_alu b[0] -pin u_mux_srcb y[0]
load net alu_result[19] -attr @rip result[19] -port alu_result[19] -pin u_alu result[19] -pin u_mux_result d0[19]
load net result_src[1] -attr @rip result_src[1] -pin u_ctrl result_src[1] -pin u_mux_result sel[1]
load net pc_plus4[14] -attr @rip pc_plus4[14] -pin u_mux_result d2[14] -pin u_next_pc pc_plus4[14]
load net alu_result[12] -attr @rip result[12] -port alu_result[12] -pin u_alu result[12] -pin u_mux_result d0[12]
load net alu_a[6] -attr @rip y[6] -pin u_alu a[6] -pin u_mux_srca y[6]
load net load_data[31] -attr @rip load_data[31] -pin u_lsu load_data[31] -pin u_mux_result d1[31]
load net wb_data[24] -attr @rip y[24] -pin u_mux_result y[24] -pin u_regfile rd_data[24]
load net wb_data[2] -attr @rip y[2] -pin u_mux_result y[2] -pin u_regfile rd_data[2]
load net alu_b[21] -attr @rip y[21] -pin u_alu b[21] -pin u_mux_srcb y[21]
load net mem_rdata[15] -attr @rip mem_rdata[15] -port mem_rdata[15] -pin u_lsu mem_rdata[15]
load net mem_rdata[6] -attr @rip mem_rdata[6] -port mem_rdata[6] -pin u_lsu mem_rdata[6]
load net rs1_data[3] -attr @rip rs1_data[3] -pin u_branch rs1_data[3] -pin u_mux_srca d0[3] -pin u_next_pc rs1_data[3] -pin u_regfile rs1_data[3]
load net rs2_data[27] -attr @rip rs2_data[27] -pin u_branch rs2_data[27] -pin u_lsu store_data[27] -pin u_mux_srcb d0[27] -pin u_regfile rs2_data[27]
load net pc_next[31] -attr @rip pc_next[31] -pin u_next_pc pc_next[31] -pin u_pc pc_next[31]
load net instr[12] -attr @rip instr[12] -port instr[12] -pin instr[14:12]_IBUF_inst I[12]
load net pc_next[28] -attr @rip pc_next[28] -pin u_next_pc pc_next[28] -pin u_pc pc_next[28]
load net rs2_data[10] -attr @rip rs2_data[10] -pin u_branch rs2_data[10] -pin u_lsu store_data[10] -pin u_mux_srcb d0[10] -pin u_regfile rs2_data[10]
load net load_data[23] -attr @rip load_data[23] -pin u_lsu load_data[23] -pin u_mux_result d1[23]
load net imm[17] -attr @rip imm_out[17] -pin u_immgen imm_out[17] -pin u_mux_srcb d1[17] -pin u_next_pc imm[17]
load net pc[12] -attr @rip pc[12] -port pc[12] -pin u_mux_srca d1[12] -pin u_next_pc pc[12] -pin u_pc pc[12]
load net pc[29] -attr @rip pc[29] -port pc[29] -pin u_mux_srca d1[29] -pin u_next_pc pc[29] -pin u_pc pc[29]
load net instr_IBUF[27] -attr @rip instr[27] -port instr[27] -pin u_immgen instr[27]
load net instr_IBUF[30] -attr @rip instr[30] -port instr[30] -pin u_aludec funct7_5 -pin u_immgen instr[30]
load net alu_a[23] -attr @rip y[23] -pin u_alu a[23] -pin u_mux_srca y[23]
load net pc[26] -attr @rip pc[26] -port pc[26] -pin u_mux_srca d1[26] -pin u_next_pc pc[26] -pin u_pc pc[26]
load net wb_data[3] -attr @rip y[3] -pin u_mux_result y[3] -pin u_regfile rd_data[3]
load net imm[28] -attr @rip imm_out[28] -pin u_immgen imm_out[28] -pin u_mux_srcb d1[28] -pin u_next_pc imm[28]
load net rst -port rst -pin u_pc rst -pin u_regfile rst
netloc rst 1 0 7 NJ 480 460J 430 NJ 430 NJ 430 1480 230 NJ 230 NJ
load net mem_rdata[11] -attr @rip mem_rdata[11] -port mem_rdata[11] -pin u_lsu mem_rdata[11]
load net mem_rdata[28] -attr @rip mem_rdata[28] -port mem_rdata[28] -pin u_lsu mem_rdata[28]
load net rs1_data[28] -attr @rip rs1_data[28] -pin u_branch rs1_data[28] -pin u_mux_srca d0[28] -pin u_next_pc rs1_data[28] -pin u_regfile rs1_data[28]
load net rs2_data[15] -attr @rip rs2_data[15] -pin u_branch rs2_data[15] -pin u_lsu store_data[15] -pin u_mux_srcb d0[15] -pin u_regfile rs2_data[15]
load net mem_wdata[4] -attr @rip mem_wdata[4] -port mem_wdata[4] -pin u_lsu mem_wdata[4]
load net pc_plus4[29] -attr @rip pc_plus4[29] -pin u_mux_result d2[29] -pin u_next_pc pc_plus4[29]
load net imm[5] -attr @rip imm_out[5] -pin u_immgen imm_out[5] -pin u_mux_srcb d1[5] -pin u_next_pc imm[5]
load net alu_b[9] -attr @rip y[9] -pin u_alu b[9] -pin u_mux_srcb y[9]
load net instr_IBUF[5] -attr @rip instr[5] -port instr[5] -pin u_aludec opcode_5 -pin u_ctrl opcode[5] -pin u_immgen instr[5]
load net instr_IBUF[23] -attr @rip instr[23] -port instr[23] -pin u_immgen instr[23] -pin u_regfile rs2_addr[3]
load net pc_plus4[26] -attr @rip pc_plus4[26] -pin u_mux_result d2[26] -pin u_next_pc pc_plus4[26]
load net rs1_data[17] -attr @rip rs1_data[17] -pin u_branch rs1_data[17] -pin u_mux_srca d0[17] -pin u_next_pc rs1_data[17] -pin u_regfile rs1_data[17]
load net rs1_data[22] -attr @rip rs1_data[22] -pin u_branch rs1_data[22] -pin u_mux_srca d0[22] -pin u_next_pc rs1_data[22] -pin u_regfile rs1_data[22]
load net alu_b[1] -attr @rip y[1] -pin u_alu b[1] -pin u_mux_srcb y[1]
load net alu_result[11] -attr @rip result[11] -port alu_result[11] -pin u_alu result[11] -pin u_mux_result d0[11]
load net alu_a[5] -attr @rip y[5] -pin u_alu a[5] -pin u_mux_srca y[5]
load net alu_result[1] -attr @rip result[1] -port alu_result[1] -pin u_alu result[1] -pin u_lsu addr_lsb[1] -pin u_mux_result d0[1]
load net wb_data[23] -attr @rip y[23] -pin u_mux_result y[23] -pin u_regfile rd_data[23]
load net mem_rdata[14] -attr @rip mem_rdata[14] -port mem_rdata[14] -pin u_lsu mem_rdata[14]
load net rs1_data[2] -attr @rip rs1_data[2] -pin u_branch rs1_data[2] -pin u_mux_srca d0[2] -pin u_next_pc rs1_data[2] -pin u_regfile rs1_data[2]
load net mem_rdata[7] -attr @rip mem_rdata[7] -port mem_rdata[7] -pin u_lsu mem_rdata[7]
load net pc_next[27] -attr @rip pc_next[27] -pin u_next_pc pc_next[27] -pin u_pc pc_next[27]
load net pc_plus4[3] -attr @rip pc_plus4[3] -pin u_mux_result d2[3] -pin u_next_pc pc_plus4[3]
load net load_data[22] -attr @rip load_data[22] -pin u_lsu load_data[22] -pin u_mux_result d1[22]
load net pc[11] -attr @rip pc[11] -port pc[11] -pin u_mux_srca d1[11] -pin u_next_pc pc[11] -pin u_pc pc[11]
load net pc[3] -attr @rip pc[3] -port pc[3] -pin u_mux_srca d1[3] -pin u_next_pc pc[3] -pin u_pc pc[3]
load net imm_src[0] -attr @rip imm_src[0] -pin u_ctrl imm_src[0] -pin u_immgen imm_src[0]
load net pc_plus4[0] -attr @rip pc_plus4[0] -pin u_mux_result d2[0] -pin u_next_pc pc_plus4[0]
load net alu_a[1] -attr @rip y[1] -pin u_alu a[1] -pin u_mux_srca y[1]
load net imm[30] -attr @rip imm_out[30] -pin u_immgen imm_out[30] -pin u_mux_srcb d1[30] -pin u_next_pc imm[30]
load net rs2_data[6] -attr @rip rs2_data[6] -pin u_branch rs2_data[6] -pin u_lsu store_data[6] -pin u_mux_srcb d0[6] -pin u_regfile rs2_data[6]
load net mem_rdata[25] -attr @rip mem_rdata[25] -port mem_rdata[25] -pin u_lsu mem_rdata[25]
load net mem_rdata[10] -attr @rip mem_rdata[10] -port mem_rdata[10] -pin u_lsu mem_rdata[10]
load net pc[27] -attr @rip pc[27] -port pc[27] -pin u_mux_srca d1[27] -pin u_next_pc pc[27] -pin u_pc pc[27]
load net imm[29] -attr @rip imm_out[29] -pin u_immgen imm_out[29] -pin u_mux_srcb d1[29] -pin u_next_pc imm[29]
load net alu_a[26] -attr @rip y[26] -pin u_alu a[26] -pin u_mux_srca y[26]
load net pc_plus4[23] -attr @rip pc_plus4[23] -pin u_mux_result d2[23] -pin u_next_pc pc_plus4[23]
load net wb_data[30] -attr @rip y[30] -pin u_mux_result y[30] -pin u_regfile rd_data[30]
load net imm[4] -attr @rip imm_out[4] -pin u_immgen imm_out[4] -pin u_mux_srcb d1[4] -pin u_next_pc imm[4]
load net mem_wdata[30] -attr @rip mem_wdata[30] -port mem_wdata[30] -pin u_lsu mem_wdata[30]
load net rs2_data[0] -attr @rip rs2_data[0] -pin u_branch rs2_data[0] -pin u_lsu store_data[0] -pin u_mux_srcb d0[0] -pin u_regfile rs2_data[0]
load net rs2_data[16] -attr @rip rs2_data[16] -pin u_branch rs2_data[16] -pin u_lsu store_data[16] -pin u_mux_srcb d0[16] -pin u_regfile rs2_data[16]
load net instr_IBUF[9] -attr @rip instr[9] -port instr[9] -pin u_immgen instr[9] -pin u_regfile rd_addr[2]
load net alu_b[8] -attr @rip y[8] -pin u_alu b[8] -pin u_mux_srcb y[8]
load net instr_IBUF[4] -attr @rip instr[4] -port instr[4] -pin u_ctrl opcode[4] -pin u_immgen instr[4]
load net mem_wdata[5] -attr @rip mem_wdata[5] -port mem_wdata[5] -pin u_lsu mem_wdata[5]
load net pc_plus4[20] -attr @rip pc_plus4[20] -pin u_mux_result d2[20] -pin u_next_pc pc_plus4[20]
load net alu_a[4] -attr @rip y[4] -pin u_alu a[4] -pin u_mux_srca y[4]
load net alu_result[10] -attr @rip result[10] -port alu_result[10] -pin u_alu result[10] -pin u_mux_result d0[10]
load net alu_a[20] -attr @rip y[20] -pin u_alu a[20] -pin u_mux_srca y[20]
load net mem_rdata[31] -attr @rip mem_rdata[31] -port mem_rdata[31] -pin u_lsu mem_rdata[31]
load net rs1_data[18] -attr @rip rs1_data[18] -pin u_branch rs1_data[18] -pin u_mux_srca d0[18] -pin u_next_pc rs1_data[18] -pin u_regfile rs1_data[18]
load net rs1_data[23] -attr @rip rs1_data[23] -pin u_branch rs1_data[23] -pin u_mux_srca d0[23] -pin u_next_pc rs1_data[23] -pin u_regfile rs1_data[23]
load net wb_data[0] -attr @rip y[0] -pin u_mux_result y[0] -pin u_regfile rd_data[0]
load net alu_a[12] -attr @rip y[12] -pin u_alu a[12] -pin u_mux_srca y[12]
load net alu_result[2] -attr @rip result[2] -port alu_result[2] -pin u_alu result[2] -pin u_mux_result d0[2]
load net load_data[15] -attr @rip load_data[15] -pin u_lsu load_data[15] -pin u_mux_result d1[15]
load net pc[20] -attr @rip pc[20] -port pc[20] -pin u_mux_srca d1[20] -pin u_next_pc pc[20] -pin u_pc pc[20]
load net rs1_data[8] -attr @rip rs1_data[8] -pin u_branch rs1_data[8] -pin u_mux_srca d0[8] -pin u_next_pc rs1_data[8] -pin u_regfile rs1_data[8]
load net imm[0] -attr @rip imm_out[0] -pin u_immgen imm_out[0] -pin u_mux_srcb d1[0] -pin u_next_pc imm[0]
load net alu_a[29] -attr @rip y[29] -pin u_alu a[29] -pin u_mux_srca y[29]
load net mem_write -port mem_write -pin u_ctrl mem_write -pin u_lsu mem_write
netloc mem_write 1 1 7 300 640 NJ 640 NJ 640 NJ 640 NJ 640 2200 690 NJ
load net pc_next[26] -attr @rip pc_next[26] -pin u_next_pc pc_next[26] -pin u_pc pc_next[26]
load net pc[2] -attr @rip pc[2] -port pc[2] -pin u_mux_srca d1[2] -pin u_next_pc pc[2] -pin u_pc pc[2]
load net wb_data[26] -attr @rip y[26] -pin u_mux_result y[26] -pin u_regfile rd_data[26]
load net mem_rdata[17] -attr @rip mem_rdata[17] -port mem_rdata[17] -pin u_lsu mem_rdata[17]
load net mem_rdata[8] -attr @rip mem_rdata[8] -port mem_rdata[8] -pin u_lsu mem_rdata[8]
load net pc_plus4[4] -attr @rip pc_plus4[4] -pin u_mux_result d2[4] -pin u_next_pc pc_plus4[4]
load net rs1_data[5] -attr @rip rs1_data[5] -pin u_branch rs1_data[5] -pin u_mux_srca d0[5] -pin u_next_pc rs1_data[5] -pin u_regfile rs1_data[5]
load net rs2_data[29] -attr @rip rs2_data[29] -pin u_branch rs2_data[29] -pin u_lsu store_data[29] -pin u_mux_srcb d0[29] -pin u_regfile rs2_data[29]
load net rs2_data[5] -attr @rip rs2_data[5] -pin u_branch rs2_data[5] -pin u_lsu store_data[5] -pin u_mux_srcb d0[5] -pin u_regfile rs2_data[5]
load net imm_src[1] -attr @rip imm_src[1] -pin u_ctrl imm_src[1] -pin u_immgen imm_src[1]
load net imm[26] -attr @rip imm_out[26] -pin u_immgen imm_out[26] -pin u_mux_srcb d1[26] -pin u_next_pc imm[26]
load net instr[14] -attr @rip instr[14] -port instr[14] -pin instr[14:12]_IBUF_inst I[14]
load net pc_plus4[1] -attr @rip pc_plus4[1] -pin u_mux_result d2[1] -pin u_next_pc pc_plus4[1]
load net alu_a[2] -attr @rip y[2] -pin u_alu a[2] -pin u_mux_srca y[2]
load net load_data[11] -attr @rip load_data[11] -pin u_lsu load_data[11] -pin u_mux_result d1[11]
load net mem_rdata[26] -attr @rip mem_rdata[26] -port mem_rdata[26] -pin u_lsu mem_rdata[26]
load net mem_wdata[18] -attr @rip mem_wdata[18] -port mem_wdata[18] -pin u_lsu mem_wdata[18]
load net wb_data[20] -attr @rip y[20] -pin u_mux_result y[20] -pin u_regfile rd_data[20]
load net alu_a[25] -attr @rip y[25] -pin u_alu a[25] -pin u_mux_srca y[25]
load net alu_result[14] -attr @rip result[14] -port alu_result[14] -pin u_alu result[14] -pin u_mux_result d0[14]
load net wb_data[12] -attr @rip y[12] -pin u_mux_result y[12] -pin u_regfile rd_data[12]
load net imm[3] -attr @rip imm_out[3] -pin u_immgen imm_out[3] -pin u_mux_srcb d1[3] -pin u_next_pc imm[3]
load net mem_wdata[10] -attr @rip mem_wdata[10] -port mem_wdata[10] -pin u_lsu mem_wdata[10]
load net alu_b[7] -attr @rip y[7] -pin u_alu b[7] -pin u_mux_srcb y[7]
load net instr_IBUF[8] -attr @rip instr[8] -port instr[8] -pin u_immgen instr[8] -pin u_regfile rd_addr[1]
load net pc[18] -attr @rip pc[18] -port pc[18] -pin u_mux_srca d1[18] -pin u_next_pc pc[18] -pin u_pc pc[18]
load net pc_plus4[24] -attr @rip pc_plus4[24] -pin u_mux_result d2[24] -pin u_next_pc pc_plus4[24]
load net wb_data[29] -attr @rip y[29] -pin u_mux_result y[29] -pin u_regfile rd_data[29]
load net wb_data[31] -attr @rip y[31] -pin u_mux_result y[31] -pin u_regfile rd_data[31]
load net mem_wdata[31] -attr @rip mem_wdata[31] -port mem_wdata[31] -pin u_lsu mem_wdata[31]
load net rs1_data[15] -attr @rip rs1_data[15] -pin u_branch rs1_data[15] -pin u_mux_srca d0[15] -pin u_next_pc rs1_data[15] -pin u_regfile rs1_data[15]
load net rs2_data[17] -attr @rip rs2_data[17] -pin u_branch rs2_data[17] -pin u_lsu store_data[17] -pin u_mux_srcb d0[17] -pin u_regfile rs2_data[17]
load net rs2_data[1] -attr @rip rs2_data[1] -pin u_branch rs2_data[1] -pin u_lsu store_data[1] -pin u_mux_srcb d0[1] -pin u_regfile rs2_data[1]
load net alu_a[3] -attr @rip y[3] -pin u_alu a[3] -pin u_mux_srca y[3]
load net wb_data[9] -attr @rip y[9] -pin u_mux_result y[9] -pin u_regfile rd_data[9]
load net alu_result[31] -attr @rip result[31] -port alu_result[31] -pin u_alu result[31] -pin u_mux_result d0[31]
load net alu_result[9] -attr @rip result[9] -port alu_result[9] -pin u_alu result[9] -pin u_mux_result d0[9]
load net alu_b[28] -attr @rip y[28] -pin u_alu b[28] -pin u_mux_srcb y[28]
load net load_data[8] -attr @rip load_data[8] -pin u_lsu load_data[8] -pin u_mux_result d1[8]
load net mem_rdata[30] -attr @rip mem_rdata[30] -port mem_rdata[30] -pin u_lsu mem_rdata[30]
load net instr_IBUF[7] -attr @rip instr[7] -port instr[7] -pin u_immgen instr[7] -pin u_regfile rd_addr[0]
load net alu_ctrl[3] -attr @rip alu_ctrl[3] -pin u_alu alu_ctrl[3] -pin u_aludec alu_ctrl[3]
load net alu_a[13] -attr @rip y[13] -pin u_alu a[13] -pin u_mux_srca y[13]
load net pc_next[25] -attr @rip pc_next[25] -pin u_next_pc pc_next[25] -pin u_pc pc_next[25]
load net rs1_data[31] -attr @rip rs1_data[31] -pin u_branch rs1_data[31] -pin u_mux_srca d0[31] -pin u_next_pc rs1_data[31] -pin u_regfile rs1_data[31]
load net alu_result[3] -attr @rip result[3] -port alu_result[3] -pin u_alu result[3] -pin u_mux_result d0[3]
load net load_data[16] -attr @rip load_data[16] -pin u_lsu load_data[16] -pin u_mux_result d1[16]
load net alu_b[12] -attr @rip y[12] -pin u_alu b[12] -pin u_mux_srcb y[12]
load net pc[21] -attr @rip pc[21] -port pc[21] -pin u_mux_srca d1[21] -pin u_next_pc pc[21] -pin u_pc pc[21]
load net rs1_data[9] -attr @rip rs1_data[9] -pin u_branch rs1_data[9] -pin u_mux_srca d0[9] -pin u_next_pc rs1_data[9] -pin u_regfile rs1_data[9]
load net wb_data[25] -attr @rip y[25] -pin u_mux_result y[25] -pin u_regfile rd_data[25]
load net imm[1] -attr @rip imm_out[1] -pin u_immgen imm_out[1] -pin u_mux_srcb d1[1] -pin u_next_pc imm[1]
load net mem_rdata[16] -attr @rip mem_rdata[16] -port mem_rdata[16] -pin u_lsu mem_rdata[16]
load net pc_next[30] -attr @rip pc_next[30] -pin u_next_pc pc_next[30] -pin u_pc pc_next[30]
load net rs1_data[4] -attr @rip rs1_data[4] -pin u_branch rs1_data[4] -pin u_mux_srca d0[4] -pin u_next_pc rs1_data[4] -pin u_regfile rs1_data[4]
load net mem_wdata[7] -attr @rip mem_wdata[7] -port mem_wdata[7] -pin u_lsu mem_wdata[7]
load net pc_next[12] -attr @rip pc_next[12] -pin u_next_pc pc_next[12] -pin u_pc pc_next[12]
load net mem_rdata[9] -attr @rip mem_rdata[9] -port mem_rdata[9] -pin u_lsu mem_rdata[9]
load net pc_plus4[5] -attr @rip pc_plus4[5] -pin u_mux_result d2[5] -pin u_next_pc pc_plus4[5]
load net pc[5] -attr @rip pc[5] -port pc[5] -pin u_mux_srca d1[5] -pin u_next_pc pc[5] -pin u_pc pc[5]
load net imm_src[2] -attr @rip imm_src[2] -pin u_ctrl imm_src[2] -pin u_immgen imm_src[2]
load net instr_IBUF[31] -attr @rip instr[31] -port instr[31] -pin u_immgen instr[31]
load net imm[27] -attr @rip imm_out[27] -pin u_immgen imm_out[27] -pin u_mux_srcb d1[27] -pin u_next_pc imm[27]
load net mem_wdata[17] -attr @rip mem_wdata[17] -port mem_wdata[17] -pin u_lsu mem_wdata[17]
load net mem_wdata[28] -attr @rip mem_wdata[28] -port mem_wdata[28] -pin u_lsu mem_wdata[28]
load net pc_plus4[2] -attr @rip pc_plus4[2] -pin u_mux_result d2[2] -pin u_next_pc pc_plus4[2]
load net rs1_data[25] -attr @rip rs1_data[25] -pin u_branch rs1_data[25] -pin u_mux_srca d0[25] -pin u_next_pc rs1_data[25] -pin u_regfile rs1_data[25]
load net pc_plus4[21] -attr @rip pc_plus4[21] -pin u_mux_result d2[21] -pin u_next_pc pc_plus4[21]
load net rs2_data[8] -attr @rip rs2_data[8] -pin u_branch rs2_data[8] -pin u_lsu store_data[8] -pin u_mux_srcb d0[8] -pin u_regfile rs2_data[8]
load net alu_result[28] -attr @rip result[28] -port alu_result[28] -pin u_alu result[28] -pin u_mux_result d0[28]
load net instr_IBUF[16] -attr @rip instr[16] -port instr[16] -pin u_immgen instr[16] -pin u_regfile rs1_addr[1]
load net load_data[12] -attr @rip load_data[12] -pin u_lsu load_data[12] -pin u_mux_result d1[12]
load net imm[2] -attr @rip imm_out[2] -pin u_immgen imm_out[2] -pin u_mux_srcb d1[2] -pin u_next_pc imm[2]
load net alu_result[15] -attr @rip result[15] -port alu_result[15] -pin u_alu result[15] -pin u_mux_result d0[15]
load net load_data[30] -attr @rip load_data[30] -pin u_lsu load_data[30] -pin u_mux_result d1[30]
load net alu_b[6] -attr @rip y[6] -pin u_alu b[6] -pin u_mux_srcb y[6]
load net pc[17] -attr @rip pc[17] -port pc[17] -pin u_mux_srca d1[17] -pin u_next_pc pc[17] -pin u_pc pc[17]
load net wb_data[13] -attr @rip y[13] -pin u_mux_result y[13] -pin u_regfile rd_data[13]
load net mem_wdata[23] -attr @rip mem_wdata[23] -port mem_wdata[23] -pin u_lsu mem_wdata[23]
load net alu_a[28] -attr @rip y[28] -pin u_alu a[28] -pin u_mux_srca y[28]
load net wb_data[8] -attr @rip y[8] -pin u_mux_result y[8] -pin u_regfile rd_data[8]
load net load_data[2] -attr @rip load_data[2] -pin u_lsu load_data[2] -pin u_mux_result d1[2]
load net alu_result[30] -attr @rip result[30] -port alu_result[30] -pin u_alu result[30] -pin u_mux_result d0[30]
load net pc_next[17] -attr @rip pc_next[17] -pin u_next_pc pc_next[17] -pin u_pc pc_next[17]
load net rs1_data[16] -attr @rip rs1_data[16] -pin u_branch rs1_data[16] -pin u_mux_srca d0[16] -pin u_next_pc rs1_data[16] -pin u_regfile rs1_data[16]
load net rs2_data[18] -attr @rip rs2_data[18] -pin u_branch rs2_data[18] -pin u_lsu store_data[18] -pin u_mux_srcb d0[18] -pin u_regfile rs2_data[18]
load net rs2_data[2] -attr @rip rs2_data[2] -pin u_branch rs2_data[2] -pin u_lsu store_data[2] -pin u_mux_srcb d0[2] -pin u_regfile rs2_data[2]
load net instr_IBUF[6] -attr @rip instr[6] -port instr[6] -pin u_ctrl opcode[6] -pin u_immgen instr[6]
load net load_data[9] -attr @rip load_data[9] -pin u_lsu load_data[9] -pin u_mux_result d1[9]
load net load_data[13] -attr @rip load_data[13] -pin u_lsu load_data[13] -pin u_mux_result d1[13]
load net alu_b[29] -attr @rip y[29] -pin u_alu b[29] -pin u_mux_srcb y[29]
load net rs1_data[6] -attr @rip rs1_data[6] -pin u_branch rs1_data[6] -pin u_mux_srca d0[6] -pin u_next_pc rs1_data[6] -pin u_regfile rs1_data[6]
load net pc_next[24] -attr @rip pc_next[24] -pin u_next_pc pc_next[24] -pin u_pc pc_next[24]
load net rs1_data[30] -attr @rip rs1_data[30] -pin u_branch rs1_data[30] -pin u_mux_srca d0[30] -pin u_next_pc rs1_data[30] -pin u_regfile rs1_data[30]
load net alu_b[11] -attr @rip y[11] -pin u_alu b[11] -pin u_mux_srcb y[11]
load net alu_a[11] -attr @rip y[11] -pin u_alu a[11] -pin u_mux_srca y[11]
load net alu_a[14] -attr @rip y[14] -pin u_alu a[14] -pin u_mux_srca y[14]
load net alu_result[4] -attr @rip result[4] -port alu_result[4] -pin u_alu result[4] -pin u_mux_result d0[4]
load net mem_wdata[6] -attr @rip mem_wdata[6] -port mem_wdata[6] -pin u_lsu mem_wdata[6]
load net pc[22] -attr @rip pc[22] -port pc[22] -pin u_mux_srca d1[22] -pin u_next_pc pc[22] -pin u_pc pc[22]
load net pc_next[11] -attr @rip pc_next[11] -pin u_next_pc pc_next[11] -pin u_pc pc_next[11]
load net imm[24] -attr @rip imm_out[24] -pin u_immgen imm_out[24] -pin u_mux_srcb d1[24] -pin u_next_pc imm[24]
load net alu_a[0] -attr @rip y[0] -pin u_alu a[0] -pin u_mux_srca y[0]
load net imm[12] -attr @rip imm_out[12] -pin u_immgen imm_out[12] -pin u_mux_srcb d1[12] -pin u_next_pc imm[12]
load net pc[4] -attr @rip pc[4] -port pc[4] -pin u_mux_srca d1[4] -pin u_next_pc pc[4] -pin u_pc pc[4]
load net wb_data[11] -attr @rip y[11] -pin u_mux_result y[11] -pin u_regfile rd_data[11]
load net wb_data[28] -attr @rip y[28] -pin u_mux_result y[28] -pin u_regfile rd_data[28]
load net mem_rdata[19] -attr @rip mem_rdata[19] -port mem_rdata[19] -pin u_lsu mem_rdata[19]
load net mem_wdata[16] -attr @rip mem_wdata[16] -port mem_wdata[16] -pin u_lsu mem_wdata[16]
load net pc_plus4[6] -attr @rip pc_plus4[6] -pin u_mux_result d2[6] -pin u_next_pc pc_plus4[6]
load net rs1_data[24] -attr @rip rs1_data[24] -pin u_branch rs1_data[24] -pin u_mux_srca d0[24] -pin u_next_pc rs1_data[24] -pin u_regfile rs1_data[24]
load net imm[31] -attr @rip imm_out[31] -pin u_immgen imm_out[31] -pin u_mux_srcb d1[31] -pin u_next_pc imm[31]
load net mem_wdata[0] -attr @rip mem_wdata[0] -port mem_wdata[0] -pin u_lsu mem_wdata[0]
load net pc_plus4[17] -attr @rip pc_plus4[17] -pin u_mux_result d2[17] -pin u_next_pc pc_plus4[17]
load net rs2_data[7] -attr @rip rs2_data[7] -pin u_branch rs2_data[7] -pin u_lsu store_data[7] -pin u_mux_srcb d0[7] -pin u_regfile rs2_data[7]
load net alu_result[27] -attr @rip result[27] -port alu_result[27] -pin u_alu result[27] -pin u_mux_result d0[27]
load net instr_IBUF[15] -attr @rip instr[15] -port instr[15] -pin u_immgen instr[15] -pin u_regfile rs1_addr[0]
load net mem_wdata[29] -attr @rip mem_wdata[29] -port mem_wdata[29] -pin u_lsu mem_wdata[29]
load net instr_IBUF[1] -attr @rip instr[1] -port instr[1] -pin u_ctrl opcode[1] -pin u_immgen instr[1]
load net pc[16] -attr @rip pc[16] -port pc[16] -pin u_mux_srca d1[16] -pin u_next_pc pc[16] -pin u_pc pc[16]
load net pc_plus4[22] -attr @rip pc_plus4[22] -pin u_mux_result d2[22] -pin u_next_pc pc_plus4[22]
load net mem_wdata[22] -attr @rip mem_wdata[22] -port mem_wdata[22] -pin u_lsu mem_wdata[22]
load net alu_result[16] -attr @rip result[16] -port alu_result[16] -pin u_alu result[16] -pin u_mux_result d0[16]
load net alu_a[27] -attr @rip y[27] -pin u_alu a[27] -pin u_mux_srca y[27]
load net wb_data[14] -attr @rip y[14] -pin u_mux_result y[14] -pin u_regfile rd_data[14]
load net wb_data[7] -attr @rip y[7] -pin u_mux_result y[7] -pin u_regfile rd_data[7]
load net alu_b[26] -attr @rip y[26] -pin u_alu b[26] -pin u_mux_srcb y[26]
load net rs1_data[10] -attr @rip rs1_data[10] -pin u_branch rs1_data[10] -pin u_mux_srca d0[10] -pin u_next_pc rs1_data[10] -pin u_regfile rs1_data[10]
load net alu_ctrl[1] -attr @rip alu_ctrl[1] -pin u_alu alu_ctrl[1] -pin u_aludec alu_ctrl[1]
load net load_data[3] -attr @rip load_data[3] -pin u_lsu load_data[3] -pin u_mux_result d1[3]
load net pc_next[18] -attr @rip pc_next[18] -pin u_next_pc pc_next[18] -pin u_pc pc_next[18]
load net rs2_data[19] -attr @rip rs2_data[19] -pin u_branch rs2_data[19] -pin u_lsu store_data[19] -pin u_mux_srcb d0[19] -pin u_regfile rs2_data[19]
load net rs2_data[3] -attr @rip rs2_data[3] -pin u_branch rs2_data[3] -pin u_lsu store_data[3] -pin u_mux_srcb d0[3] -pin u_regfile rs2_data[3]
load net instr_IBUF[20] -attr @rip instr[20] -port instr[20] -pin u_immgen instr[20] -pin u_regfile rs2_addr[0]
load net pc_next[23] -attr @rip pc_next[23] -pin u_next_pc pc_next[23] -pin u_pc pc_next[23]
load net imm[9] -attr @rip imm_out[9] -pin u_immgen imm_out[9] -pin u_mux_srcb d1[9] -pin u_next_pc imm[9]
load net alu_a[10] -attr @rip y[10] -pin u_alu a[10] -pin u_mux_srca y[10]
load net load_data[14] -attr @rip load_data[14] -pin u_lsu load_data[14] -pin u_mux_result d1[14]
load net rs1_data[7] -attr @rip rs1_data[7] -pin u_branch rs1_data[7] -pin u_mux_srca d0[7] -pin u_next_pc rs1_data[7] -pin u_regfile rs1_data[7]
load net mem_rdata[0] -attr @rip mem_rdata[0] -port mem_rdata[0] -pin u_lsu mem_rdata[0]
load net pc_next[1] -attr @rip pc_next[1] -pin u_next_pc pc_next[1] -pin u_pc pc_next[1]
load net pc_next[10] -attr @rip pc_next[10] -pin u_next_pc pc_next[10] -pin u_pc pc_next[10]
load net pc_next[8] -attr @rip pc_next[8] -pin u_next_pc pc_next[8] -pin u_pc pc_next[8]
load net rs2_data[31] -attr @rip rs2_data[31] -pin u_branch rs2_data[31] -pin u_lsu store_data[31] -pin u_mux_srcb d0[31] -pin u_regfile rs2_data[31]
load net alu_a[15] -attr @rip y[15] -pin u_alu a[15] -pin u_mux_srca y[15]
load net alu_a[9] -attr @rip y[9] -pin u_alu a[9] -pin u_mux_srca y[9]
load net imm[11] -attr @rip imm_out[11] -pin u_immgen imm_out[11] -pin u_mux_srcb d1[11] -pin u_next_pc imm[11]
load net alu_b[14] -attr @rip y[14] -pin u_alu b[14] -pin u_mux_srcb y[14]
load net pc[23] -attr @rip pc[23] -port pc[23] -pin u_mux_srca d1[23] -pin u_next_pc pc[23] -pin u_pc pc[23]
load net wb_data[10] -attr @rip y[10] -pin u_mux_result y[10] -pin u_regfile rd_data[10]
load net wb_data[27] -attr @rip y[27] -pin u_mux_result y[27] -pin u_regfile rd_data[27]
load net imm[25] -attr @rip imm_out[25] -pin u_immgen imm_out[25] -pin u_mux_srcb d1[25] -pin u_next_pc imm[25]
load net mem_rdata[18] -attr @rip mem_rdata[18] -port mem_rdata[18] -pin u_lsu mem_rdata[18]
load net mem_wdata[15] -attr @rip mem_wdata[15] -port mem_wdata[15] -pin u_lsu mem_wdata[15]
load net mem_wdata[9] -attr @rip mem_wdata[9] -port mem_wdata[9] -pin u_lsu mem_wdata[9]
load net pc_plus4[16] -attr @rip pc_plus4[16] -pin u_mux_result d2[16] -pin u_next_pc pc_plus4[16]
load net instr_IBUF[14] -pin funct3[2:0]_OBUF_inst I[2] -pin instr[14:12]_IBUF_inst O[14] -pin u_aludec funct3[2] -pin u_branch funct3[2] -pin u_immgen instr[14] -pin u_lsu funct3[2]
load net load_data[10] -attr @rip load_data[10] -pin u_lsu load_data[10] -pin u_mux_result d1[10]
load net instr_IBUF[19] -attr @rip instr[19] -port instr[19] -pin u_immgen instr[19] -pin u_regfile rs1_addr[4]
load net instr_IBUF[0] -attr @rip instr[0] -port instr[0] -pin u_ctrl opcode[0] -pin u_immgen instr[0]
load net alu_op[0] -attr @rip alu_op[0] -pin u_aludec alu_op[0] -pin u_ctrl alu_op[0]
load net mem_wdata[1] -attr @rip mem_wdata[1] -port mem_wdata[1] -pin u_lsu mem_wdata[1]
load net pc[15] -attr @rip pc[15] -port pc[15] -pin u_mux_srca d1[15] -pin u_next_pc pc[15] -pin u_pc pc[15]
load net pc[7] -attr @rip pc[7] -port pc[7] -pin u_mux_srca d1[7] -pin u_next_pc pc[7] -pin u_pc pc[7]
load net mem_wdata[21] -attr @rip mem_wdata[21] -port mem_wdata[21] -pin u_lsu mem_wdata[21]
load net rs1_data[27] -attr @rip rs1_data[27] -pin u_branch rs1_data[27] -pin u_mux_srca d0[27] -pin u_next_pc rs1_data[27] -pin u_regfile rs1_data[27]
load net alu_result[6] -attr @rip result[6] -port alu_result[6] -pin u_alu result[6] -pin u_mux_result d0[6]
load net load_data[0] -attr @rip load_data[0] -pin u_lsu load_data[0] -pin u_mux_result d1[0]
load net alu_b[30] -attr @rip y[30] -pin u_alu b[30] -pin u_mux_srcb y[30]
load net alu_result[17] -attr @rip result[17] -port alu_result[17] -pin u_alu result[17] -pin u_mux_result d0[17]
load net wb_data[15] -attr @rip y[15] -pin u_mux_result y[15] -pin u_regfile rd_data[15]
load net alu_b[27] -attr @rip y[27] -pin u_alu b[27] -pin u_mux_srcb y[27]
load net mem_wdata[13] -attr @rip mem_wdata[13] -port mem_wdata[13] -pin u_lsu mem_wdata[13]
load net pc[31] -attr @rip pc[31] -port pc[31] -pin u_mux_srca d1[31] -pin u_next_pc pc[31] -pin u_pc pc[31]
load net wstrb[0] -attr @rip wstrb[0] -pin u_lsu wstrb[0] -port wstrb[0]
load net pc_next[22] -attr @rip pc_next[22] -pin u_next_pc pc_next[22] -pin u_pc pc_next[22]
load net imm[8] -attr @rip imm_out[8] -pin u_immgen imm_out[8] -pin u_mux_srcb d1[8] -pin u_next_pc imm[8]
load net alu_ctrl[2] -attr @rip alu_ctrl[2] -pin u_alu alu_ctrl[2] -pin u_aludec alu_ctrl[2]
load net pc_next[19] -attr @rip pc_next[19] -pin u_next_pc pc_next[19] -pin u_pc pc_next[19]
load net rs2_data[4] -attr @rip rs2_data[4] -pin u_branch rs2_data[4] -pin u_lsu store_data[4] -pin u_mux_srcb d0[4] -pin u_regfile rs2_data[4]
load net instr_IBUF[21] -attr @rip instr[21] -port instr[21] -pin u_immgen instr[21] -pin u_regfile rs2_addr[1]
load net load_data[29] -attr @rip load_data[29] -pin u_lsu load_data[29] -pin u_mux_result d1[29]
load net pc_next[0] -attr @rip pc_next[0] -pin u_next_pc pc_next[0] -pin u_pc pc_next[0]
load net rs1_data[1] -attr @rip rs1_data[1] -pin u_branch rs1_data[1] -pin u_mux_srca d0[1] -pin u_next_pc rs1_data[1] -pin u_regfile rs1_data[1]
load net rs2_data[30] -attr @rip rs2_data[30] -pin u_branch rs2_data[30] -pin u_lsu store_data[30] -pin u_mux_srcb d0[30] -pin u_regfile rs2_data[30]
load net imm[22] -attr @rip imm_out[22] -pin u_immgen imm_out[22] -pin u_mux_srcb d1[22] -pin u_next_pc imm[22]
load net alu_a[8] -attr @rip y[8] -pin u_alu a[8] -pin u_mux_srca y[8]
load net mem_rdata[1] -attr @rip mem_rdata[1] -port mem_rdata[1] -pin u_lsu mem_rdata[1]
load net alu_b[13] -attr @rip y[13] -pin u_alu b[13] -pin u_mux_srcb y[13]
load net pc_next[9] -attr @rip pc_next[9] -pin u_next_pc pc_next[9] -pin u_pc pc_next[9]
load net alu_a[16] -attr @rip y[16] -pin u_alu a[16] -pin u_mux_srca y[16]
load net rs2_data[24] -attr @rip rs2_data[24] -pin u_branch rs2_data[24] -pin u_lsu store_data[24] -pin u_mux_srcb d0[24] -pin u_regfile rs2_data[24]
load net jalr -pin u_ctrl jalr -pin u_next_pc jalr
netloc jalr 1 1 2 NJ 210 780
load net load_data[19] -attr @rip load_data[19] -pin u_lsu load_data[19] -pin u_mux_result d1[19]
load net mem_wdata[8] -attr @rip mem_wdata[8] -port mem_wdata[8] -pin u_lsu mem_wdata[8]
load net instr_IBUF[13] -pin funct3[2:0]_OBUF_inst I[1] -pin instr[14:12]_IBUF_inst O[13] -pin u_aludec funct3[1] -pin u_branch funct3[1] -pin u_immgen instr[13] -pin u_lsu funct3[1]
load net instr_IBUF[18] -attr @rip instr[18] -port instr[18] -pin u_immgen instr[18] -pin u_regfile rs1_addr[3]
load net imm[14] -attr @rip imm_out[14] -pin u_immgen imm_out[14] -pin u_mux_srcb d1[14] -pin u_next_pc imm[14]
load net pc[6] -attr @rip pc[6] -port pc[6] -pin u_mux_srca d1[6] -pin u_next_pc pc[6] -pin u_pc pc[6]
load net mem_wdata[20] -attr @rip mem_wdata[20] -port mem_wdata[20] -pin u_lsu mem_wdata[20]
load net rs1_data[26] -attr @rip rs1_data[26] -pin u_branch rs1_data[26] -pin u_mux_srca d0[26] -pin u_next_pc rs1_data[26] -pin u_regfile rs1_data[26]
load net pc_plus4[19] -attr @rip pc_plus4[19] -pin u_mux_result d2[19] -pin u_next_pc pc_plus4[19]
load net rs2_data[9] -attr @rip rs2_data[9] -pin u_branch rs2_data[9] -pin u_lsu store_data[9] -pin u_mux_srcb d0[9] -pin u_regfile rs2_data[9]
load net alu_result[29] -attr @rip result[29] -port alu_result[29] -pin u_alu result[29] -pin u_mux_result d0[29]
load net alu_result[5] -attr @rip result[5] -port alu_result[5] -pin u_alu result[5] -pin u_mux_result d0[5]
load net alu_b[24] -attr @rip y[24] -pin u_alu b[24] -pin u_mux_srcb y[24]
load net mem_rdata[23] -attr @rip mem_rdata[23] -port mem_rdata[23] -pin u_lsu mem_rdata[23]
load net funct3[0] -attr @rip 0 -port funct3[0] -pin funct3[2:0]_OBUF_inst O[0]
load net instr_IBUF[3] -attr @rip instr[3] -port instr[3] -pin u_ctrl opcode[3] -pin u_immgen instr[3]
load net load_data[1] -attr @rip load_data[1] -pin u_lsu load_data[1] -pin u_mux_result d1[1]
load net pc[30] -attr @rip pc[30] -port pc[30] -pin u_mux_srca d1[30] -pin u_next_pc pc[30] -pin u_pc pc[30]
load net wb_data[16] -attr @rip y[16] -pin u_mux_result y[16] -pin u_regfile rd_data[16]
load net imm[7] -attr @rip imm_out[7] -pin u_immgen imm_out[7] -pin u_mux_srcb d1[7] -pin u_next_pc imm[7]
load net mem_wdata[14] -attr @rip mem_wdata[14] -port mem_wdata[14] -pin u_lsu mem_wdata[14]
load netBundle @alu_a 32 alu_a[31] alu_a[30] alu_a[29] alu_a[28] alu_a[27] alu_a[26] alu_a[25] alu_a[24] alu_a[23] alu_a[22] alu_a[21] alu_a[20] alu_a[19] alu_a[18] alu_a[17] alu_a[16] alu_a[15] alu_a[14] alu_a[13] alu_a[12] alu_a[11] alu_a[10] alu_a[9] alu_a[8] alu_a[7] alu_a[6] alu_a[5] alu_a[4] alu_a[3] alu_a[2] alu_a[1] alu_a[0] -autobundled
netbloc @alu_a 1 6 1 2220
load netBundle @alu_ctrl 4 alu_ctrl[3] alu_ctrl[2] alu_ctrl[1] alu_ctrl[0] -autobundled
netbloc @alu_ctrl 1 6 1 2140
load netBundle @instr_IBUF,instr 32 instr_IBUF[31] instr_IBUF[30] instr_IBUF[29] instr_IBUF[28] instr_IBUF[27] instr_IBUF[26] instr_IBUF[25] instr_IBUF[24] instr_IBUF[23] instr_IBUF[22] instr_IBUF[21] instr_IBUF[20] instr_IBUF[19] instr_IBUF[18] instr_IBUF[17] instr_IBUF[16] instr_IBUF[15] instr[14] instr[13] instr[12] instr_IBUF[11] instr_IBUF[10] instr_IBUF[9] instr_IBUF[8] instr_IBUF[7] instr_IBUF[6] instr_IBUF[5] instr_IBUF[4] instr_IBUF[3] instr_IBUF[2] instr_IBUF[1] instr_IBUF[0] -autobundled
netbloc @instr_IBUF,instr 1 0 6 20 440 420 410 NJ 410 NJ 410 1500 580 1840
load netBundle @mem_rdata 32 mem_rdata[31] mem_rdata[30] mem_rdata[29] mem_rdata[28] mem_rdata[27] mem_rdata[26] mem_rdata[25] mem_rdata[24] mem_rdata[23] mem_rdata[22] mem_rdata[21] mem_rdata[20] mem_rdata[19] mem_rdata[18] mem_rdata[17] mem_rdata[16] mem_rdata[15] mem_rdata[14] mem_rdata[13] mem_rdata[12] mem_rdata[11] mem_rdata[10] mem_rdata[9] mem_rdata[8] mem_rdata[7] mem_rdata[6] mem_rdata[5] mem_rdata[4] mem_rdata[3] mem_rdata[2] mem_rdata[1] mem_rdata[0] -autobundled
netbloc @mem_rdata 1 0 7 NJ 680 NJ 680 NJ 680 NJ 680 NJ 680 NJ 680 2160J
load netBundle @alu_b 32 alu_b[31] alu_b[30] alu_b[29] alu_b[28] alu_b[27] alu_b[26] alu_b[25] alu_b[24] alu_b[23] alu_b[22] alu_b[21] alu_b[20] alu_b[19] alu_b[18] alu_b[17] alu_b[16] alu_b[15] alu_b[14] alu_b[13] alu_b[12] alu_b[11] alu_b[10] alu_b[9] alu_b[8] alu_b[7] alu_b[6] alu_b[5] alu_b[4] alu_b[3] alu_b[2] alu_b[1] alu_b[0] -autobundled
netbloc @alu_b 1 6 1 N
load netBundle @imm 32 imm[31] imm[30] imm[29] imm[28] imm[27] imm[26] imm[25] imm[24] imm[23] imm[22] imm[21] imm[20] imm[19] imm[18] imm[17] imm[16] imm[15] imm[14] imm[13] imm[12] imm[11] imm[10] imm[9] imm[8] imm[7] imm[6] imm[5] imm[4] imm[3] imm[2] imm[1] imm[0] -autobundled
netbloc @imm 1 2 4 800 470 NJ 470 NJ 470 1840J
load netBundle @imm_src 3 imm_src[2] imm_src[1] imm_src[0] -autobundled
netbloc @imm_src 1 1 1 420
load netBundle @pc_next 32 pc_next[31] pc_next[30] pc_next[29] pc_next[28] pc_next[27] pc_next[26] pc_next[25] pc_next[24] pc_next[23] pc_next[22] pc_next[21] pc_next[20] pc_next[19] pc_next[18] pc_next[17] pc_next[16] pc_next[15] pc_next[14] pc_next[13] pc_next[12] pc_next[11] pc_next[10] pc_next[9] pc_next[8] pc_next[7] pc_next[6] pc_next[5] pc_next[4] pc_next[3] pc_next[2] pc_next[1] pc_next[0] -autobundled
netbloc @pc_next 1 3 4 NJ 130 NJ 130 1780J 50 2240
load netBundle @instr_IBUF 3 instr_IBUF[14] instr_IBUF[13] instr_IBUF[12] -autobundled
netbloc @instr_IBUF 1 1 6 380 560 NJ 560 NJ 560 NJ 560 1880 460 2220
load netBundle @alu_op 2 alu_op[1] alu_op[0] -autobundled
netbloc @alu_op 1 1 5 360 540 NJ 540 NJ 540 NJ 540 NJ
load netBundle @wstrb 4 wstrb[3] wstrb[2] wstrb[1] wstrb[0] -autobundled
netbloc @wstrb 1 7 1 NJ
load netBundle @funct3 3 funct3[2] funct3[1] funct3[0] -autobundled
netbloc @funct3 1 7 1 NJ
load netBundle @alu_result 32 alu_result[31] alu_result[30] alu_result[29] alu_result[28] alu_result[27] alu_result[26] alu_result[25] alu_result[24] alu_result[23] alu_result[22] alu_result[21] alu_result[20] alu_result[19] alu_result[18] alu_result[17] alu_result[16] alu_result[15] alu_result[14] alu_result[13] alu_result[12] alu_result[11] alu_result[10] alu_result[9] alu_result[8] alu_result[7] alu_result[6] alu_result[5] alu_result[4] alu_result[3] alu_result[2] alu_result[1] alu_result[0] -autobundled
netbloc @alu_result 1 3 5 1170 510 NJ 510 1860J 440 2240 400 2560
load netBundle @result_src 2 result_src[1] result_src[0] -autobundled
netbloc @result_src 1 1 3 340J 350 NJ 350 1130
load netBundle @load_data 32 load_data[31] load_data[30] load_data[29] load_data[28] load_data[27] load_data[26] load_data[25] load_data[24] load_data[23] load_data[22] load_data[21] load_data[20] load_data[19] load_data[18] load_data[17] load_data[16] load_data[15] load_data[14] load_data[13] load_data[12] load_data[11] load_data[10] load_data[9] load_data[8] load_data[7] load_data[6] load_data[5] load_data[4] load_data[3] load_data[2] load_data[1] load_data[0] -autobundled
netbloc @load_data 1 3 5 1190 490 NJ 490 1780J 420 NJ 420 2560
load netBundle @pc_plus4 32 pc_plus4[31] pc_plus4[30] pc_plus4[29] pc_plus4[28] pc_plus4[27] pc_plus4[26] pc_plus4[25] pc_plus4[24] pc_plus4[23] pc_plus4[22] pc_plus4[21] pc_plus4[20] pc_plus4[19] pc_plus4[18] pc_plus4[17] pc_plus4[16] pc_plus4[15] pc_plus4[14] pc_plus4[13] pc_plus4[12] pc_plus4[11] pc_plus4[10] pc_plus4[9] pc_plus4[8] pc_plus4[7] pc_plus4[6] pc_plus4[5] pc_plus4[4] pc_plus4[3] pc_plus4[2] pc_plus4[1] pc_plus4[0] -autobundled
netbloc @pc_plus4 1 3 1 1130
load netBundle @rs1_data 32 rs1_data[31] rs1_data[30] rs1_data[29] rs1_data[28] rs1_data[27] rs1_data[26] rs1_data[25] rs1_data[24] rs1_data[23] rs1_data[22] rs1_data[21] rs1_data[20] rs1_data[19] rs1_data[18] rs1_data[17] rs1_data[16] rs1_data[15] rs1_data[14] rs1_data[13] rs1_data[12] rs1_data[11] rs1_data[10] rs1_data[9] rs1_data[8] rs1_data[7] rs1_data[6] rs1_data[5] rs1_data[4] rs1_data[3] rs1_data[2] rs1_data[1] rs1_data[0] -autobundled
netbloc @rs1_data 1 1 5 460 190 760 330 1150J 350 1420J 190 1800
load netBundle @mem_wdata 32 mem_wdata[31] mem_wdata[30] mem_wdata[29] mem_wdata[28] mem_wdata[27] mem_wdata[26] mem_wdata[25] mem_wdata[24] mem_wdata[23] mem_wdata[22] mem_wdata[21] mem_wdata[20] mem_wdata[19] mem_wdata[18] mem_wdata[17] mem_wdata[16] mem_wdata[15] mem_wdata[14] mem_wdata[13] mem_wdata[12] mem_wdata[11] mem_wdata[10] mem_wdata[9] mem_wdata[8] mem_wdata[7] mem_wdata[6] mem_wdata[5] mem_wdata[4] mem_wdata[3] mem_wdata[2] mem_wdata[1] mem_wdata[0] -autobundled
netbloc @mem_wdata 1 7 1 NJ
load netBundle @wb_data 32 wb_data[31] wb_data[30] wb_data[29] wb_data[28] wb_data[27] wb_data[26] wb_data[25] wb_data[24] wb_data[23] wb_data[22] wb_data[21] wb_data[20] wb_data[19] wb_data[18] wb_data[17] wb_data[16] wb_data[15] wb_data[14] wb_data[13] wb_data[12] wb_data[11] wb_data[10] wb_data[9] wb_data[8] wb_data[7] wb_data[6] wb_data[5] wb_data[4] wb_data[3] wb_data[2] wb_data[1] wb_data[0] -autobundled
netbloc @wb_data 1 4 1 1460
load netBundle @rs2_data 32 rs2_data[31] rs2_data[30] rs2_data[29] rs2_data[28] rs2_data[27] rs2_data[26] rs2_data[25] rs2_data[24] rs2_data[23] rs2_data[22] rs2_data[21] rs2_data[20] rs2_data[19] rs2_data[18] rs2_data[17] rs2_data[16] rs2_data[15] rs2_data[14] rs2_data[13] rs2_data[12] rs2_data[11] rs2_data[10] rs2_data[9] rs2_data[8] rs2_data[7] rs2_data[6] rs2_data[5] rs2_data[4] rs2_data[3] rs2_data[2] rs2_data[1] rs2_data[0] -autobundled
netbloc @rs2_data 1 1 6 480 450 NJ 450 NJ 450 NJ 450 1820 480 2180J
load netBundle @pc 32 pc[31] pc[30] pc[29] pc[28] pc[27] pc[26] pc[25] pc[24] pc[23] pc[22] pc[21] pc[20] pc[19] pc[18] pc[17] pc[16] pc[15] pc[14] pc[13] pc[12] pc[11] pc[10] pc[9] pc[8] pc[7] pc[6] pc[5] pc[4] pc[3] pc[2] pc[1] pc[0] -autobundled
netbloc @pc 1 2 6 840 230 1150J 150 NJ 150 1820 70 NJ 70 2560
levelinfo -pg 1 0 120 590 950 1290 1610 1980 2370 2580 -top 0 -bot 730
show
zoom 1.03944
scrollpos -8 -6
#
# initialize ictrl to current module rv32i_core work:rv32i_core:NOFILE
ictrl init topinfo |
ictrl layer glayer install
ictrl layer glayer config ibundle 1
ictrl layer glayer config nbundle 0
ictrl layer glayer config pbundle 0
ictrl layer glayer config cache 1
