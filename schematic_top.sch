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
module new rv32i_top work:rv32i_top:NOFILE -nosplit
load symbol rv32i_core work:rv32i_core:NOFILE HIERBOX pin clk input.left pin mem_read output.right pin mem_write output.right pin rst input.left pinBus alu_result output.right [31:0] pinBus funct3 output.right [2:0] pinBus instr input.left [31:0] pinBus mem_rdata input.left [31:0] pinBus mem_wdata output.right [31:0] pinBus pc output.right [31:0] pinBus wstrb output.right [3:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol dmem work:dmem:NOFILE HIERBOX pin clk input.left pin mem_write input.left pinBus addr input.left [31:0] pinBus rdata output.right [31:0] pinBus wdata input.left [31:0] pinBus wstrb input.left [3:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol imem work:imem:NOFILE HIERBOX pinBus addr input.left [31:0] pinBus instr output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load port rst input -pg 1 -y 350
load port clk input -pg 1 -y 150
load inst u_core rv32i_core work:rv32i_core:NOFILE -autohide -attr @cell(#000000) rv32i_core -pinAttr mem_read @attr n/c -pinBusAttr alu_result @name alu_result[31:0] -pinBusAttr funct3 @name funct3[2:0] -pinBusAttr funct3 @attr n/c -pinBusAttr instr @name instr[31:0] -pinBusAttr mem_rdata @name mem_rdata[31:0] -pinBusAttr mem_wdata @name mem_wdata[31:0] -pinBusAttr pc @name pc[31:0] -pinBusAttr wstrb @name wstrb[3:0] -pg 1 -lvl 2 -y 200
load inst u_imem imem work:imem:NOFILE -autohide -attr @cell(#000000) imem -pinBusAttr addr @name addr[31:0] -pinBusAttr instr @name instr[31:0] -pg 1 -lvl 1 -y 80
load inst u_dmem dmem work:dmem:NOFILE -autohide -attr @cell(#000000) dmem -pinBusAttr addr @name addr[31:0] -pinBusAttr rdata @name rdata[31:0] -pinBusAttr wdata @name wdata[31:0] -pinBusAttr wstrb @name wstrb[3:0] -pg 1 -lvl 1 -y 220
load net alu_result[23] -attr @rip alu_result[23] -pin u_core alu_result[23] -pin u_dmem addr[23]
load net pc[0] -attr @rip pc[0] -pin u_core pc[0] -pin u_imem addr[0]
load net instr[29] -attr @rip instr[29] -pin u_core instr[29] -pin u_imem instr[29]
load net instr[12] -attr @rip instr[12] -pin u_core instr[12] -pin u_imem instr[12]
load net alu_result[12] -attr @rip alu_result[12] -pin u_core alu_result[12] -pin u_dmem addr[12]
load net mem_wdata[15] -attr @rip mem_wdata[15] -pin u_core mem_wdata[15] -pin u_dmem wdata[15]
load net mem_wdata[6] -attr @rip mem_wdata[6] -pin u_core mem_wdata[6] -pin u_dmem wdata[6]
load net instr[30] -attr @rip instr[30] -pin u_core instr[30] -pin u_imem instr[30]
load net alu_result[3] -attr @rip alu_result[3] -pin u_core alu_result[3] -pin u_dmem addr[3]
load net mem_rdata[14] -attr @rip rdata[14] -pin u_core mem_rdata[14] -pin u_dmem rdata[14]
load net mem_rdata[28] -attr @rip rdata[28] -pin u_core mem_rdata[28] -pin u_dmem rdata[28]
load net alu_result[15] -attr @rip alu_result[15] -pin u_core alu_result[15] -pin u_dmem addr[15]
load net mem_rdata[11] -attr @rip rdata[11] -pin u_core mem_rdata[11] -pin u_dmem rdata[11]
load net mem_rdata[23] -attr @rip rdata[23] -pin u_core mem_rdata[23] -pin u_dmem rdata[23]
load net mem_rdata[7] -attr @rip rdata[7] -pin u_core mem_rdata[7] -pin u_dmem rdata[7]
load net pc[22] -attr @rip pc[22] -pin u_core pc[22] -pin u_imem addr[22]
load net pc[27] -attr @rip pc[27] -pin u_core pc[27] -pin u_imem addr[27]
load net instr[26] -attr @rip instr[26] -pin u_core instr[26] -pin u_imem instr[26]
load net mem_rdata[2] -attr @rip rdata[2] -pin u_core mem_rdata[2] -pin u_dmem rdata[2]
load net mem_rdata[30] -attr @rip rdata[30] -pin u_core mem_rdata[30] -pin u_dmem rdata[30]
load net mem_wdata[1] -attr @rip mem_wdata[1] -pin u_core mem_wdata[1] -pin u_dmem wdata[1]
load net pc[18] -attr @rip pc[18] -pin u_core pc[18] -pin u_imem addr[18]
load net instr[16] -attr @rip instr[16] -pin u_core instr[16] -pin u_imem instr[16]
load net mem_wdata[23] -attr @rip mem_wdata[23] -pin u_core mem_wdata[23] -pin u_dmem wdata[23]
load net mem_wdata[24] -attr @rip mem_wdata[24] -pin u_core mem_wdata[24] -pin u_dmem wdata[24]
load net mem_wdata[29] -attr @rip mem_wdata[29] -pin u_core mem_wdata[29] -pin u_dmem wdata[29]
load net pc[7] -attr @rip pc[7] -pin u_core pc[7] -pin u_imem addr[7]
load net instr[23] -attr @rip instr[23] -pin u_core instr[23] -pin u_imem instr[23]
load net pc[15] -attr @rip pc[15] -pin u_core pc[15] -pin u_imem addr[15]
load net mem_rdata[22] -attr @rip rdata[22] -pin u_core mem_rdata[22] -pin u_dmem rdata[22]
load net mem_wdata[20] -attr @rip mem_wdata[20] -pin u_core mem_wdata[20] -pin u_dmem wdata[20]
load net mem_wdata[14] -attr @rip mem_wdata[14] -pin u_core mem_wdata[14] -pin u_dmem wdata[14]
load net wstrb[0] -attr @rip wstrb[0] -pin u_core wstrb[0] -pin u_dmem wstrb[0]
load net wstrb[3] -attr @rip wstrb[3] -pin u_core wstrb[3] -pin u_dmem wstrb[3]
load net alu_result[8] -attr @rip alu_result[8] -pin u_core alu_result[8] -pin u_dmem addr[8]
load net alu_result[31] -attr @rip alu_result[31] -pin u_core alu_result[31] -pin u_dmem addr[31]
load net instr[8] -attr @rip instr[8] -pin u_core instr[8] -pin u_imem instr[8]
load net instr[15] -attr @rip instr[15] -pin u_core instr[15] -pin u_imem instr[15]
load net pc[12] -attr @rip pc[12] -pin u_core pc[12] -pin u_imem addr[12]
load net instr[10] -attr @rip instr[10] -pin u_core instr[10] -pin u_imem instr[10]
load net alu_result[21] -attr @rip alu_result[21] -pin u_core alu_result[21] -pin u_dmem addr[21]
load net instr[5] -attr @rip instr[5] -pin u_core instr[5] -pin u_imem instr[5]
load net alu_result[28] -attr @rip alu_result[28] -pin u_core alu_result[28] -pin u_dmem addr[28]
load net instr[22] -attr @rip instr[22] -pin u_core instr[22] -pin u_imem instr[22]
load net alu_result[1] -attr @rip alu_result[1] -pin u_core alu_result[1] -pin u_dmem addr[1]
load net clk -port clk -pin u_core clk -pin u_dmem clk
netloc clk 1 0 2 20 150 330J
load net mem_rdata[12] -attr @rip rdata[12] -pin u_core mem_rdata[12] -pin u_dmem rdata[12]
load net pc[31] -attr @rip pc[31] -pin u_core pc[31] -pin u_imem addr[31]
load net pc[8] -attr @rip pc[8] -pin u_core pc[8] -pin u_imem addr[8]
load net instr[4] -attr @rip instr[4] -pin u_core instr[4] -pin u_imem instr[4]
load net alu_result[18] -attr @rip alu_result[18] -pin u_core alu_result[18] -pin u_dmem addr[18]
load net mem_rdata[19] -attr @rip rdata[19] -pin u_core mem_rdata[19] -pin u_dmem rdata[19]
load net mem_rdata[5] -attr @rip rdata[5] -pin u_core mem_rdata[5] -pin u_dmem rdata[5]
load net mem_wdata[30] -attr @rip mem_wdata[30] -pin u_core mem_wdata[30] -pin u_dmem wdata[30]
load net pc[20] -attr @rip pc[20] -pin u_core pc[20] -pin u_imem addr[20]
load net pc[25] -attr @rip pc[25] -pin u_core pc[25] -pin u_imem addr[25]
load net mem_rdata[0] -attr @rip rdata[0] -pin u_core mem_rdata[0] -pin u_dmem rdata[0]
load net mem_wdata[27] -attr @rip mem_wdata[27] -pin u_core mem_wdata[27] -pin u_dmem wdata[27]
load net mem_wdata[4] -attr @rip mem_wdata[4] -pin u_core mem_wdata[4] -pin u_dmem wdata[4]
load net mem_wdata[17] -attr @rip mem_wdata[17] -pin u_core mem_wdata[17] -pin u_dmem wdata[17]
load net pc[5] -attr @rip pc[5] -pin u_core pc[5] -pin u_imem addr[5]
load net wstrb[1] -attr @rip wstrb[1] -pin u_core wstrb[1] -pin u_dmem wstrb[1]
load net mem_rdata[25] -attr @rip rdata[25] -pin u_core mem_rdata[25] -pin u_dmem rdata[25]
load net alu_result[11] -attr @rip alu_result[11] -pin u_core alu_result[11] -pin u_dmem addr[11]
load net instr[28] -attr @rip instr[28] -pin u_core instr[28] -pin u_imem instr[28]
load net alu_result[9] -attr @rip alu_result[9] -pin u_core alu_result[9] -pin u_dmem addr[9]
load net instr[18] -attr @rip instr[18] -pin u_core instr[18] -pin u_imem instr[18]
load net alu_result[29] -attr @rip alu_result[29] -pin u_core alu_result[29] -pin u_dmem addr[29]
load net pc[1] -attr @rip pc[1] -pin u_core pc[1] -pin u_imem addr[1]
load net alu_result[6] -attr @rip alu_result[6] -pin u_core alu_result[6] -pin u_dmem addr[6]
load net mem_rdata[10] -attr @rip rdata[10] -pin u_core mem_rdata[10] -pin u_dmem rdata[10]
load net instr[25] -attr @rip instr[25] -pin u_core instr[25] -pin u_imem instr[25]
load net alu_result[26] -attr @rip alu_result[26] -pin u_core alu_result[26] -pin u_dmem addr[26]
load net alu_result[4] -attr @rip alu_result[4] -pin u_core alu_result[4] -pin u_dmem addr[4]
load net pc[17] -attr @rip pc[17] -pin u_core pc[17] -pin u_imem addr[17]
load net pc[28] -attr @rip pc[28] -pin u_core pc[28] -pin u_imem addr[28]
load net rst -port rst -pin u_core rst
netloc rst 1 0 2 NJ 350 370J
load net alu_result[16] -attr @rip alu_result[16] -pin u_core alu_result[16] -pin u_dmem addr[16]
load net mem_rdata[24] -attr @rip rdata[24] -pin u_core mem_rdata[24] -pin u_dmem rdata[24]
load net mem_rdata[8] -attr @rip rdata[8] -pin u_core mem_rdata[8] -pin u_dmem rdata[8]
load net mem_wdata[22] -attr @rip mem_wdata[22] -pin u_core mem_wdata[22] -pin u_dmem wdata[22]
load net mem_wdata[9] -attr @rip mem_wdata[9] -pin u_core mem_wdata[9] -pin u_dmem wdata[9]
load net pc[23] -attr @rip pc[23] -pin u_core pc[23] -pin u_imem addr[23]
load net pc[6] -attr @rip pc[6] -pin u_core pc[6] -pin u_imem addr[6]
load net mem_rdata[17] -attr @rip rdata[17] -pin u_core mem_rdata[17] -pin u_dmem rdata[17]
load net mem_rdata[3] -attr @rip rdata[3] -pin u_core mem_rdata[3] -pin u_dmem rdata[3]
load net mem_wdata[11] -attr @rip mem_wdata[11] -pin u_core mem_wdata[11] -pin u_dmem wdata[11]
load net instr[17] -attr @rip instr[17] -pin u_core instr[17] -pin u_imem instr[17]
load net mem_wdata[25] -attr @rip mem_wdata[25] -pin u_core mem_wdata[25] -pin u_dmem wdata[25]
load net mem_wdata[2] -attr @rip mem_wdata[2] -pin u_core mem_wdata[2] -pin u_dmem wdata[2]
load net pc[14] -attr @rip pc[14] -pin u_core pc[14] -pin u_imem addr[14]
load net pc[3] -attr @rip pc[3] -pin u_core pc[3] -pin u_imem addr[3]
load net alu_result[7] -attr @rip alu_result[7] -pin u_core alu_result[7] -pin u_dmem addr[7]
load net alu_result[30] -attr @rip alu_result[30] -pin u_core alu_result[30] -pin u_dmem addr[30]
load net instr[7] -attr @rip instr[7] -pin u_core instr[7] -pin u_imem instr[7]
load net pc[11] -attr @rip pc[11] -pin u_core pc[11] -pin u_imem addr[11]
load net instr[1] -attr @rip instr[1] -pin u_core instr[1] -pin u_imem instr[1]
load net mem_write -pin u_core mem_write -pin u_dmem mem_write
netloc mem_write 1 0 3 60 30 NJ 30 750
load net alu_result[27] -attr @rip alu_result[27] -pin u_core alu_result[27] -pin u_dmem addr[27]
load net mem_wdata[10] -attr @rip mem_wdata[10] -pin u_core mem_wdata[10] -pin u_dmem wdata[10]
load net mem_wdata[19] -attr @rip mem_wdata[19] -pin u_core mem_wdata[19] -pin u_dmem wdata[19]
load net pc[30] -attr @rip pc[30] -pin u_core pc[30] -pin u_imem addr[30]
load net alu_result[22] -attr @rip alu_result[22] -pin u_core alu_result[22] -pin u_dmem addr[22]
load net mem_rdata[18] -attr @rip rdata[18] -pin u_core mem_rdata[18] -pin u_dmem rdata[18]
load net alu_result[2] -attr @rip alu_result[2] -pin u_core alu_result[2] -pin u_dmem addr[2]
load net alu_result[24] -attr @rip alu_result[24] -pin u_core alu_result[24] -pin u_dmem addr[24]
load net mem_rdata[27] -attr @rip rdata[27] -pin u_core mem_rdata[27] -pin u_dmem rdata[27]
load net alu_result[19] -attr @rip alu_result[19] -pin u_core alu_result[19] -pin u_dmem addr[19]
load net instr[13] -attr @rip instr[13] -pin u_core instr[13] -pin u_imem instr[13]
load net alu_result[13] -attr @rip alu_result[13] -pin u_core alu_result[13] -pin u_dmem addr[13]
load net alu_result[14] -attr @rip alu_result[14] -pin u_core alu_result[14] -pin u_dmem addr[14]
load net mem_rdata[6] -attr @rip rdata[6] -pin u_core mem_rdata[6] -pin u_dmem rdata[6]
load net mem_wdata[16] -attr @rip mem_wdata[16] -pin u_core mem_wdata[16] -pin u_dmem wdata[16]
load net mem_wdata[31] -attr @rip mem_wdata[31] -pin u_core mem_wdata[31] -pin u_dmem wdata[31]
load net mem_wdata[7] -attr @rip mem_wdata[7] -pin u_core mem_wdata[7] -pin u_dmem wdata[7]
load net pc[10] -attr @rip pc[10] -pin u_core pc[10] -pin u_imem addr[10]
load net pc[21] -attr @rip pc[21] -pin u_core pc[21] -pin u_imem addr[21]
load net pc[26] -attr @rip pc[26] -pin u_core pc[26] -pin u_imem addr[26]
load net pc[4] -attr @rip pc[4] -pin u_core pc[4] -pin u_imem addr[4]
load net instr[31] -attr @rip instr[31] -pin u_core instr[31] -pin u_imem instr[31]
load net instr[0] -attr @rip instr[0] -pin u_core instr[0] -pin u_imem instr[0]
load net mem_rdata[15] -attr @rip rdata[15] -pin u_core mem_rdata[15] -pin u_dmem rdata[15]
load net mem_rdata[1] -attr @rip rdata[1] -pin u_core mem_rdata[1] -pin u_dmem rdata[1]
load net mem_wdata[0] -attr @rip mem_wdata[0] -pin u_core mem_wdata[0] -pin u_dmem wdata[0]
load net mem_wdata[5] -attr @rip mem_wdata[5] -pin u_core mem_wdata[5] -pin u_dmem wdata[5]
load net alu_result[10] -attr @rip alu_result[10] -pin u_core alu_result[10] -pin u_dmem addr[10]
load net instr[27] -attr @rip instr[27] -pin u_core instr[27] -pin u_imem instr[27]
load net mem_wdata[28] -attr @rip mem_wdata[28] -pin u_core mem_wdata[28] -pin u_dmem wdata[28]
load net pc[19] -attr @rip pc[19] -pin u_core pc[19] -pin u_imem addr[19]
load net mem_rdata[26] -attr @rip rdata[26] -pin u_core mem_rdata[26] -pin u_dmem rdata[26]
load net mem_rdata[31] -attr @rip rdata[31] -pin u_core mem_rdata[31] -pin u_dmem rdata[31]
load net alu_result[5] -attr @rip alu_result[5] -pin u_core alu_result[5] -pin u_dmem addr[5]
load net mem_rdata[21] -attr @rip rdata[21] -pin u_core mem_rdata[21] -pin u_dmem rdata[21]
load net instr[24] -attr @rip instr[24] -pin u_core instr[24] -pin u_imem instr[24]
load net alu_result[25] -attr @rip alu_result[25] -pin u_core alu_result[25] -pin u_dmem addr[25]
load net instr[19] -attr @rip instr[19] -pin u_core instr[19] -pin u_imem instr[19]
load net mem_wdata[13] -attr @rip mem_wdata[13] -pin u_core mem_wdata[13] -pin u_dmem wdata[13]
load net pc[16] -attr @rip pc[16] -pin u_core pc[16] -pin u_imem addr[16]
load net instr[14] -attr @rip instr[14] -pin u_core instr[14] -pin u_imem instr[14]
load net mem_wdata[21] -attr @rip mem_wdata[21] -pin u_core mem_wdata[21] -pin u_dmem wdata[21]
load net mem_wdata[8] -attr @rip mem_wdata[8] -pin u_core mem_wdata[8] -pin u_dmem wdata[8]
load net alu_result[20] -attr @rip alu_result[20] -pin u_core alu_result[20] -pin u_dmem addr[20]
load net instr[9] -attr @rip instr[9] -pin u_core instr[9] -pin u_imem instr[9]
load net alu_result[0] -attr @rip alu_result[0] -pin u_core alu_result[0] -pin u_dmem addr[0]
load net mem_rdata[16] -attr @rip rdata[16] -pin u_core mem_rdata[16] -pin u_dmem rdata[16]
load net mem_rdata[20] -attr @rip rdata[20] -pin u_core mem_rdata[20] -pin u_dmem rdata[20]
load net pc[29] -attr @rip pc[29] -pin u_core pc[29] -pin u_imem addr[29]
load net instr[21] -attr @rip instr[21] -pin u_core instr[21] -pin u_imem instr[21]
load net alu_result[17] -attr @rip alu_result[17] -pin u_core alu_result[17] -pin u_dmem addr[17]
load net mem_rdata[9] -attr @rip rdata[9] -pin u_core mem_rdata[9] -pin u_dmem rdata[9]
load net pc[13] -attr @rip pc[13] -pin u_core pc[13] -pin u_imem addr[13]
load net instr[11] -attr @rip instr[11] -pin u_core instr[11] -pin u_imem instr[11]
load net instr[3] -attr @rip instr[3] -pin u_core instr[3] -pin u_imem instr[3]
load net mem_rdata[29] -attr @rip rdata[29] -pin u_core mem_rdata[29] -pin u_dmem rdata[29]
load net mem_rdata[4] -attr @rip rdata[4] -pin u_core mem_rdata[4] -pin u_dmem rdata[4]
load net mem_wdata[12] -attr @rip mem_wdata[12] -pin u_core mem_wdata[12] -pin u_dmem wdata[12]
load net pc[24] -attr @rip pc[24] -pin u_core pc[24] -pin u_imem addr[24]
load net pc[2] -attr @rip pc[2] -pin u_core pc[2] -pin u_imem addr[2]
load net instr[6] -attr @rip instr[6] -pin u_core instr[6] -pin u_imem instr[6]
load net mem_rdata[13] -attr @rip rdata[13] -pin u_core mem_rdata[13] -pin u_dmem rdata[13]
load net mem_wdata[26] -attr @rip mem_wdata[26] -pin u_core mem_wdata[26] -pin u_dmem wdata[26]
load net mem_wdata[3] -attr @rip mem_wdata[3] -pin u_core mem_wdata[3] -pin u_dmem wdata[3]
load net pc[9] -attr @rip pc[9] -pin u_core pc[9] -pin u_imem addr[9]
load net instr[20] -attr @rip instr[20] -pin u_core instr[20] -pin u_imem instr[20]
load net instr[2] -attr @rip instr[2] -pin u_core instr[2] -pin u_imem instr[2]
load net mem_wdata[18] -attr @rip mem_wdata[18] -pin u_core mem_wdata[18] -pin u_dmem wdata[18]
load net wstrb[2] -attr @rip wstrb[2] -pin u_core wstrb[2] -pin u_dmem wstrb[2]
load netBundle @mem_rdata 32 mem_rdata[31] mem_rdata[30] mem_rdata[29] mem_rdata[28] mem_rdata[27] mem_rdata[26] mem_rdata[25] mem_rdata[24] mem_rdata[23] mem_rdata[22] mem_rdata[21] mem_rdata[20] mem_rdata[19] mem_rdata[18] mem_rdata[17] mem_rdata[16] mem_rdata[15] mem_rdata[14] mem_rdata[13] mem_rdata[12] mem_rdata[11] mem_rdata[10] mem_rdata[9] mem_rdata[8] mem_rdata[7] mem_rdata[6] mem_rdata[5] mem_rdata[4] mem_rdata[3] mem_rdata[2] mem_rdata[1] mem_rdata[0] -autobundled
netbloc @mem_rdata 1 1 1 330
load netBundle @wstrb 4 wstrb[3] wstrb[2] wstrb[1] wstrb[0] -autobundled
netbloc @wstrb 1 0 3 80 370 NJ 370 690
load netBundle @alu_result 32 alu_result[31] alu_result[30] alu_result[29] alu_result[28] alu_result[27] alu_result[26] alu_result[25] alu_result[24] alu_result[23] alu_result[22] alu_result[21] alu_result[20] alu_result[19] alu_result[18] alu_result[17] alu_result[16] alu_result[15] alu_result[14] alu_result[13] alu_result[12] alu_result[11] alu_result[10] alu_result[9] alu_result[8] alu_result[7] alu_result[6] alu_result[5] alu_result[4] alu_result[3] alu_result[2] alu_result[1] alu_result[0] -autobundled
netbloc @alu_result 1 0 3 40 10 NJ 10 710
load netBundle @mem_wdata 32 mem_wdata[31] mem_wdata[30] mem_wdata[29] mem_wdata[28] mem_wdata[27] mem_wdata[26] mem_wdata[25] mem_wdata[24] mem_wdata[23] mem_wdata[22] mem_wdata[21] mem_wdata[20] mem_wdata[19] mem_wdata[18] mem_wdata[17] mem_wdata[16] mem_wdata[15] mem_wdata[14] mem_wdata[13] mem_wdata[12] mem_wdata[11] mem_wdata[10] mem_wdata[9] mem_wdata[8] mem_wdata[7] mem_wdata[6] mem_wdata[5] mem_wdata[4] mem_wdata[3] mem_wdata[2] mem_wdata[1] mem_wdata[0] -autobundled
netbloc @mem_wdata 1 0 3 80 170 350J 150 690
load netBundle @instr 32 instr[31] instr[30] instr[29] instr[28] instr[27] instr[26] instr[25] instr[24] instr[23] instr[22] instr[21] instr[20] instr[19] instr[18] instr[17] instr[16] instr[15] instr[14] instr[13] instr[12] instr[11] instr[10] instr[9] instr[8] instr[7] instr[6] instr[5] instr[4] instr[3] instr[2] instr[1] instr[0] -autobundled
netbloc @instr 1 1 1 370J
load netBundle @pc 32 pc[31] pc[30] pc[29] pc[28] pc[27] pc[26] pc[25] pc[24] pc[23] pc[22] pc[21] pc[20] pc[19] pc[18] pc[17] pc[16] pc[15] pc[14] pc[13] pc[12] pc[11] pc[10] pc[9] pc[8] pc[7] pc[6] pc[5] pc[4] pc[3] pc[2] pc[1] pc[0] -autobundled
netbloc @pc 1 0 3 80 130 NJ 130 730
levelinfo -pg 1 0 180 500 770 -top 0 -bot 380
show
fullfit
#
# initialize ictrl to current module rv32i_top work:rv32i_top:NOFILE
ictrl init topinfo |
ictrl layer glayer install
ictrl layer glayer config ibundle 1
ictrl layer glayer config nbundle 0
ictrl layer glayer config pbundle 0
ictrl layer glayer config cache 1
