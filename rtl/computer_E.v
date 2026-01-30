// verilog_out version 6.89.1
// options:  veriloggen -EE computer_E.IFF
// bdlpars options:  -EE -info_base_name cpars ../../computer.cpp
// bdltran options:  -EE -c2000 -s -Zresource_fcnt=GENERATE -Zresource_mcnt=GENERATE -Zdup_reset=YES -Zfolding_sharing=inter_stage -EE -lb /proj/cad/cwb-6.1/packages/cycloneV.BLIB -lfl /proj/cad/cwb-6.1/packages/cycloneV.FLIB +lfl /proj/cad/cwb-6.1/packages/cycloneV-float.FLIB +lfl computer-auto.FLIB +lfl computer-amacro-auto.FLIB -lfc computer-auto.FCNT +lfc computer-amacro-auto.FCNT -lml computer-auto.MLIB -lmc computer-auto.MCNT computer.IFF 
// timestamp_0: 20260122152609_53085_43539
// timestamp_5: 20260122152613_53132_04052
// timestamp_9: 20260122152615_53132_52966
// timestamp_C: 20260122152615_53132_62000
// timestamp_E: 20260122152615_53132_25973
// timestamp_V: 20260122152617_53170_41651

module computer_E ( imem_arg_MEMB16W65536_auto_re1 ,imem_arg_MEMB16W65536_RA1 ,imem_arg_MEMB16W65536_RD1 ,
	dmem_arg_MEMB16W65536_auto_re1 ,dmem_arg_MEMB16W65536_RA1 ,dmem_arg_MEMB16W65536_RD1 ,
	dmem_arg_MEMB16W65536_WA2 ,dmem_arg_MEMB16W65536_WD2 ,dmem_arg_MEMB16W65536_WE2 ,
	computer_ret_digits_a00 ,computer_ret_digits_a01 ,computer_ret_digits_a02 ,
	computer_ret_digits_a03 ,computer_ret_halt ,CLOCK ,RESET );
output		imem_arg_MEMB16W65536_auto_re1 ;
output	[15:0]	imem_arg_MEMB16W65536_RA1 ;
input	[15:0]	imem_arg_MEMB16W65536_RD1 ;
output		dmem_arg_MEMB16W65536_auto_re1 ;
output	[15:0]	dmem_arg_MEMB16W65536_RA1 ;
input	[15:0]	dmem_arg_MEMB16W65536_RD1 ;
output	[15:0]	dmem_arg_MEMB16W65536_WA2 ;
output	[15:0]	dmem_arg_MEMB16W65536_WD2 ;
output		dmem_arg_MEMB16W65536_WE2 ;
output	[7:0]	computer_ret_digits_a00 ;	// line#=../../computer.cpp:159,195
output	[7:0]	computer_ret_digits_a01 ;	// line#=../../computer.cpp:159,195
output	[7:0]	computer_ret_digits_a02 ;	// line#=../../computer.cpp:159,195
output	[7:0]	computer_ret_digits_a03 ;	// line#=../../computer.cpp:159,195
output		computer_ret_halt ;	// line#=../../computer.cpp:160,195
input		CLOCK ;
input		RESET ;
wire		ST1_01d ;
wire		ST1_02d ;
wire		ST1_03d ;
wire		ST1_04d ;
wire		ST1_05d ;
wire		ST1_06d ;
wire		FF_res ;	// line#=../../computer.cpp:160,204
wire		JF_02 ;
wire		JF_03 ;

computer_fsm INST_fsm ( .CLOCK(CLOCK) ,.RESET(RESET) ,.ST1_06d(ST1_06d) ,.ST1_05d(ST1_05d) ,
	.ST1_04d(ST1_04d) ,.ST1_03d(ST1_03d) ,.ST1_02d(ST1_02d) ,.ST1_01d(ST1_01d) ,
	.FF_res(FF_res) ,.JF_02(JF_02) ,.JF_03(JF_03) );
computer_dat INST_dat ( .imem_arg_MEMB16W65536_auto_re1(imem_arg_MEMB16W65536_auto_re1) ,
	.imem_arg_MEMB16W65536_RA1(imem_arg_MEMB16W65536_RA1) ,.imem_arg_MEMB16W65536_RD1(imem_arg_MEMB16W65536_RD1) ,
	.dmem_arg_MEMB16W65536_auto_re1(dmem_arg_MEMB16W65536_auto_re1) ,.dmem_arg_MEMB16W65536_RA1(dmem_arg_MEMB16W65536_RA1) ,
	.dmem_arg_MEMB16W65536_RD1(dmem_arg_MEMB16W65536_RD1) ,.dmem_arg_MEMB16W65536_WA2(dmem_arg_MEMB16W65536_WA2) ,
	.dmem_arg_MEMB16W65536_WD2(dmem_arg_MEMB16W65536_WD2) ,.dmem_arg_MEMB16W65536_WE2(dmem_arg_MEMB16W65536_WE2) ,
	.computer_ret_digits_a00(computer_ret_digits_a00) ,.computer_ret_digits_a01(computer_ret_digits_a01) ,
	.computer_ret_digits_a02(computer_ret_digits_a02) ,.computer_ret_digits_a03(computer_ret_digits_a03) ,
	.computer_ret_halt(computer_ret_halt) ,.CLOCK(CLOCK) ,.RESET(RESET) ,.ST1_06d(ST1_06d) ,
	.ST1_05d(ST1_05d) ,.ST1_04d(ST1_04d) ,.ST1_03d(ST1_03d) ,.ST1_02d(ST1_02d) ,
	.ST1_01d(ST1_01d) ,.FF_res_port(FF_res) ,.JF_02(JF_02) ,.JF_03(JF_03) );

endmodule

module computer_fsm ( CLOCK ,RESET ,ST1_06d ,ST1_05d ,ST1_04d ,ST1_03d ,ST1_02d ,
	ST1_01d ,FF_res ,JF_02 ,JF_03 );
input		CLOCK ;
input		RESET ;
output		ST1_06d ;
output		ST1_05d ;
output		ST1_04d ;
output		ST1_03d ;
output		ST1_02d ;
output		ST1_01d ;
input		FF_res ;	// line#=../../computer.cpp:160,204
input		JF_02 ;
input		JF_03 ;
reg	[2:0]	B01_streg ;

parameter	ST1_01 = 3'h0 ;
parameter	ST1_02 = 3'h1 ;
parameter	ST1_03 = 3'h2 ;
parameter	ST1_04 = 3'h3 ;
parameter	ST1_05 = 3'h4 ;
parameter	ST1_06 = 3'h5 ;

assign	ST1_01d = ( ( B01_streg == ST1_01 ) ? 1'h1 : 1'h0 ) ;
assign	ST1_02d = ( ( B01_streg == ST1_02 ) ? 1'h1 : 1'h0 ) ;
assign	ST1_03d = ( ( B01_streg == ST1_03 ) ? 1'h1 : 1'h0 ) ;
assign	ST1_04d = ( ( B01_streg == ST1_04 ) ? 1'h1 : 1'h0 ) ;
assign	ST1_05d = ( ( B01_streg == ST1_05 ) ? 1'h1 : 1'h0 ) ;
assign	ST1_06d = ( ( B01_streg == ST1_06 ) ? 1'h1 : 1'h0 ) ;
always @ ( posedge CLOCK or posedge RESET )
	if ( RESET )
		B01_streg <= ST1_01 ;
	else
		case ( B01_streg )
		ST1_01 :
			B01_streg <= ST1_02 ;
		ST1_02 :
			if ( ( FF_res != 1'h0 ) )
				B01_streg <= ST1_01 ;
			else
				B01_streg <= ST1_03 ;
		ST1_03 :
			B01_streg <= ST1_04 ;
		ST1_04 :
			if ( ( JF_02 != 1'h0 ) )
				B01_streg <= ST1_02 ;
			else
				B01_streg <= ST1_05 ;
		ST1_05 :
			if ( ( JF_03 != 1'h0 ) )
				B01_streg <= ST1_02 ;
			else
				B01_streg <= ST1_06 ;
		ST1_06 :
			B01_streg <= ST1_05 ;
		default :
			B01_streg <= ST1_01 ;
		endcase

endmodule

module computer_dat ( imem_arg_MEMB16W65536_auto_re1 ,imem_arg_MEMB16W65536_RA1 ,
	imem_arg_MEMB16W65536_RD1 ,dmem_arg_MEMB16W65536_auto_re1 ,dmem_arg_MEMB16W65536_RA1 ,
	dmem_arg_MEMB16W65536_RD1 ,dmem_arg_MEMB16W65536_WA2 ,dmem_arg_MEMB16W65536_WD2 ,
	dmem_arg_MEMB16W65536_WE2 ,computer_ret_digits_a00 ,computer_ret_digits_a01 ,
	computer_ret_digits_a02 ,computer_ret_digits_a03 ,computer_ret_halt ,CLOCK ,
	RESET ,ST1_06d ,ST1_05d ,ST1_04d ,ST1_03d ,ST1_02d ,ST1_01d ,FF_res_port ,
	JF_02 ,JF_03 );
output		imem_arg_MEMB16W65536_auto_re1 ;
output	[15:0]	imem_arg_MEMB16W65536_RA1 ;
input	[15:0]	imem_arg_MEMB16W65536_RD1 ;
output		dmem_arg_MEMB16W65536_auto_re1 ;
output	[15:0]	dmem_arg_MEMB16W65536_RA1 ;
input	[15:0]	dmem_arg_MEMB16W65536_RD1 ;
output	[15:0]	dmem_arg_MEMB16W65536_WA2 ;
output	[15:0]	dmem_arg_MEMB16W65536_WD2 ;
output		dmem_arg_MEMB16W65536_WE2 ;
output	[7:0]	computer_ret_digits_a00 ;	// line#=../../computer.cpp:159,195
output	[7:0]	computer_ret_digits_a01 ;	// line#=../../computer.cpp:159,195
output	[7:0]	computer_ret_digits_a02 ;	// line#=../../computer.cpp:159,195
output	[7:0]	computer_ret_digits_a03 ;	// line#=../../computer.cpp:159,195
output		computer_ret_halt ;	// line#=../../computer.cpp:160,195
input		CLOCK ;
input		RESET ;
input		ST1_06d ;
input		ST1_05d ;
input		ST1_04d ;
input		ST1_03d ;
input		ST1_02d ;
input		ST1_01d ;
output		FF_res_port ;	// line#=../../computer.cpp:160,204
output		JF_02 ;
output		JF_03 ;
wire		M_164 ;
wire		M_163 ;
wire		M_162 ;
wire		M_160 ;
wire		M_159 ;
wire		M_158 ;
wire		M_157 ;
wire		M_156 ;
wire		M_155 ;
wire		M_154 ;
wire		M_153 ;
wire		M_152 ;
wire		M_151 ;
wire		M_150 ;
wire		M_149 ;
wire		M_148 ;
wire		M_147 ;
wire		M_146 ;
wire		M_145 ;
wire		M_144 ;
wire		M_143 ;
wire		M_142 ;
wire		M_141 ;
wire		M_140 ;
wire		M_139 ;
wire		M_138 ;
wire		M_137 ;
wire		M_136 ;
wire		M_135 ;
wire		M_134 ;
wire		M_132 ;
wire		M_131 ;
wire		M_130 ;
wire		M_129 ;
wire		U_105 ;
wire		U_104 ;
wire		U_84 ;
wire		C_03 ;
wire		C_02 ;
wire		C_01 ;
wire		U_72 ;
wire		U_71 ;
wire		U_70 ;
wire		U_69 ;
wire		U_68 ;
wire		U_67 ;
wire		U_65 ;
wire		U_64 ;
wire		U_63 ;
wire		U_62 ;
wire		U_61 ;
wire		U_60 ;
wire		U_20 ;
wire		U_12 ;
wire		U_11 ;
wire		U_10 ;
wire		U_09 ;
wire		U_08 ;
wire		U_06 ;
wire		U_05 ;
wire		U_02 ;
wire	[16:0]	add20u_19_181i2 ;
wire	[16:0]	add20u_19_181i1 ;
wire	[17:0]	add20u_19_181ot ;
wire	[17:0]	add20u_19_191i2 ;
wire	[17:0]	add20u_19_191i1 ;
wire	[18:0]	add20u_19_191ot ;
wire	[3:0]	SEVEN_SEG_TABLE4i1 ;
wire	[7:0]	SEVEN_SEG_TABLE4ot ;
wire	[3:0]	SEVEN_SEG_TABLE3i1 ;
wire	[7:0]	SEVEN_SEG_TABLE3ot ;
wire	[3:0]	SEVEN_SEG_TABLE2i1 ;
wire	[7:0]	SEVEN_SEG_TABLE2ot ;
wire	[3:0]	SEVEN_SEG_TABLE1i1 ;
wire	[7:0]	SEVEN_SEG_TABLE1ot ;
wire	[15:0]	incr16u1i1 ;
wire	[15:0]	incr16u1ot ;
wire	[8:0]	incr12u_91i1 ;
wire	[8:0]	incr12u_91ot ;
wire	[8:0]	lop12u_11i2 ;
wire	[8:0]	lop12u_11i1 ;
wire		lop12u_11ot ;
wire	[4:0]	rsft16u1i2 ;
wire	[15:0]	rsft16u1i1 ;
wire	[15:0]	rsft16u1ot ;
wire	[15:0]	mul16u1i1 ;
wire	[31:0]	mul16u1ot ;
wire	[15:0]	sub16u1i1 ;
wire	[16:0]	sub16u1ot ;
wire	[18:0]	add20u_191ot ;
wire		add16s1i3 ;
wire	[15:0]	add16s1ot ;
wire	[16:0]	add16u2ot ;
wire	[16:0]	add16u1ot ;
wire	[3:0]	add4u1i2 ;
wire	[3:0]	add4u1i1 ;
wire	[4:0]	add4u1ot ;
wire	[2:0]	add3u2i2 ;
wire	[2:0]	add3u2i1 ;
wire	[3:0]	add3u2ot ;
wire	[2:0]	add3u1i2 ;
wire	[2:0]	add3u1i1 ;
wire	[3:0]	add3u1ot ;
wire		add2u4i3 ;
wire	[1:0]	add2u4i2 ;
wire		add2u4i1 ;
wire	[2:0]	add2u4ot ;
wire		add2u3i3 ;
wire	[1:0]	add2u3i2 ;
wire		add2u3i1 ;
wire	[2:0]	add2u3ot ;
wire		add2u2i3 ;
wire	[1:0]	add2u2i2 ;
wire		add2u2i1 ;
wire	[2:0]	add2u2ot ;
wire		add2u1i3 ;
wire	[1:0]	add2u1i2 ;
wire		add2u1i1 ;
wire	[2:0]	add2u1ot ;
wire		add1u4i2 ;
wire		add1u4i1 ;
wire	[1:0]	add1u4ot ;
wire		add1u3i2 ;
wire		add1u3i1 ;
wire	[1:0]	add1u3ot ;
wire		add1u2i2 ;
wire		add1u2i1 ;
wire	[1:0]	add1u2ot ;
wire		add1u1i2 ;
wire		add1u1i1 ;
wire	[1:0]	add1u1ot ;
wire		JF_03 ;
wire		JF_02 ;
wire		regs_WE3 ;
wire	[15:0]	regs_RD2 ;
wire	[15:0]	regs_RD1 ;
wire		RG_buffer_en ;
wire		RG_buffer_1_en ;
wire		RG_buffer_2_en ;
wire		RG_buffer_3_en ;
wire		RG_buffer_4_en ;
wire		RG_buffer_5_en ;
wire		RG_buffer_6_en ;
wire		RG_val_en ;
wire		RG_addr2_en ;
wire		RG_AVE8_LIMIT_en ;
wire		RG_FLAGS_en ;
wire		RG_14_en ;
wire		RG_16_en ;
wire		RG_17_en ;
wire		RG_PC_en ;
wire		RG_dest_en ;
wire		computer_ret_digits_a00_r_en ;
wire		computer_ret_digits_a01_r_en ;
wire		computer_ret_digits_a02_r_en ;
wire		computer_ret_digits_a03_r_en ;
wire		computer_ret_halt_r_en ;
wire		RG_addr1_PC_en ;
wire		RG_result_en ;
wire		RG_i_en ;
wire		RG_15_en ;
wire		FF_overflow_en ;
wire		RG_19_en ;
wire		RG_res_en ;
wire		RG_res_1_en ;
wire		RG_res_2_en ;
wire		RG_res_3_en ;
wire		FF_res_en ;
wire		RG_33_en ;
reg	[15:0]	RG_buffer ;	// line#=../../computer.cpp:18
reg	[15:0]	RG_buffer_1 ;	// line#=../../computer.cpp:18
reg	[15:0]	RG_buffer_2 ;	// line#=../../computer.cpp:18
reg	[15:0]	RG_buffer_3 ;	// line#=../../computer.cpp:18
reg	[15:0]	RG_buffer_4 ;	// line#=../../computer.cpp:18
reg	[15:0]	RG_buffer_5 ;	// line#=../../computer.cpp:18
reg	[15:0]	RG_buffer_6 ;	// line#=../../computer.cpp:18
reg	[15:0]	RG_addr1_PC ;	// line#=../../computer.cpp:20,230
reg	[15:0]	RG_val ;	// line#=../../computer.cpp:35
reg	[15:0]	RG_addr2 ;	// line#=../../computer.cpp:319
reg	[15:0]	RG_result ;	// line#=../../computer.cpp:320
reg	[8:0]	RG_AVE8_LIMIT ;	// line#=../../computer.cpp:19
reg	[8:0]	RG_i ;	// line#=../../computer.cpp:322
reg	[3:0]	RG_FLAGS ;	// line#=../../computer.cpp:21
reg	RG_14 ;
reg	RG_15 ;
reg	RG_16 ;
reg	RG_17 ;
reg	FF_overflow ;	// line#=../../computer.cpp:35
reg	RG_19 ;
reg	[7:0]	RG_res ;	// line#=../../computer.cpp:159,204
reg	[7:0]	RG_res_1 ;	// line#=../../computer.cpp:159,204
reg	[7:0]	RG_res_2 ;	// line#=../../computer.cpp:159,204
reg	[7:0]	RG_res_3 ;	// line#=../../computer.cpp:159,204
reg	FF_res ;	// line#=../../computer.cpp:160,204
reg	[31:0]	RG_r1_r2 ;	// line#=../../computer.cpp:263,273
reg	[15:0]	RG_PC ;	// line#=../../computer.cpp:20
reg	[15:0]	RG_instr ;	// line#=../../computer.cpp:207
reg	[16:0]	RG_r ;	// line#=../../computer.cpp:253
reg	[15:0]	RG_30 ;
reg	[2:0]	RG_src1 ;	// line#=../../computer.cpp:216
reg	[2:0]	RG_dest ;	// line#=../../computer.cpp:215
reg	RG_33 ;
reg	RG_34 ;
reg	[17:0]	RG_35 ;
reg	[7:0]	computer_ret_digits_a00_r ;	// line#=../../computer.cpp:159,195
reg	[7:0]	computer_ret_digits_a01_r ;	// line#=../../computer.cpp:159,195
reg	[7:0]	computer_ret_digits_a02_r ;	// line#=../../computer.cpp:159,195
reg	[7:0]	computer_ret_digits_a03_r ;	// line#=../../computer.cpp:159,195
reg	computer_ret_halt_r ;	// line#=../../computer.cpp:160,195
reg	[6:0]	M_168 ;
reg	[6:0]	M_167 ;
reg	[6:0]	M_166 ;
reg	[6:0]	M_165 ;
reg	[15:0]	RG_addr1_PC_t ;
reg	RG_addr1_PC_t_c1 ;
reg	RG_addr1_PC_t_c2 ;
reg	[15:0]	RG_result_t ;
reg	[8:0]	RG_i_t ;
reg	RG_15_t ;
reg	FF_overflow_t ;
reg	RG_19_t ;
reg	[7:0]	RG_res_t ;
reg	[7:0]	RG_res_1_t ;
reg	[7:0]	RG_res_2_t ;
reg	[7:0]	RG_res_3_t ;
reg	FF_res_t ;
reg	FF_res_t_c1 ;
reg	[31:0]	RG_r1_r2_t ;
reg	[15:0]	RG_instr_t ;
reg	RG_instr_t_c1 ;
reg	RG_33_t ;
reg	RG_33_t_c1 ;
reg	RG_34_t ;
reg	[15:0]	mul16u1i2 ;
reg	mul16u1i2_c1 ;
reg	B_05_t13 ;
reg	B_05_t13_c1 ;
reg	B_04_t12 ;
reg	B_04_t12_c1 ;
reg	B_03_t11 ;
reg	B_03_t11_c1 ;
reg	B_02_t10 ;
reg	B_02_t10_c1 ;
reg	[15:0]	val_2_t5 ;
reg	take_t1 ;
reg	take_t1_c1 ;
reg	take_t1_c2 ;
reg	take_t1_c3 ;
reg	overflow_1_t ;
reg	overflow_1_t_c1 ;
reg	overflow_1_t_c2 ;
reg	B_01_t ;
reg	B_01_t_c1 ;
reg	B_01_t_c2 ;
reg	[15:0]	add16u1i1 ;
reg	[15:0]	add16u1i2 ;
reg	add16u1i2_c1 ;
reg	add16u1i2_c2 ;
reg	[15:0]	add16u2i1 ;
reg	[15:0]	add16u2i2 ;
reg	[15:0]	add16s1i1 ;
reg	[9:0]	add16s1i2 ;
reg	[18:0]	add20u_191i1 ;
reg	[15:0]	add20u_191i2 ;
reg	[15:0]	sub16u1i2 ;
reg	sub16u1i2_c1 ;
reg	sub16u1i2_c2 ;
reg	[16:0]	M_126 ;
reg	[16:0]	M_127 ;
reg	[15:0]	dmem_arg_MEMB16W65536_RA1 ;
reg	[2:0]	regs_RA1 ;
reg	regs_RA1_c1 ;
reg	regs_RA1_c2 ;
reg	regs_RA1_c3 ;
reg	[2:0]	regs_RA2 ;
reg	regs_RA2_c1 ;
reg	regs_RA2_c2 ;
reg	[6:0]	TR_01 ;
reg	[15:0]	regs_WD3 ;
reg	regs_WD3_c1 ;
reg	regs_WD3_c2 ;

computer_add20u_19_18 INST_add20u_19_18_1 ( .i1(add20u_19_181i1) ,.i2(add20u_19_181i2) ,
	.o1(add20u_19_181ot) );	// line#=../../computer.cpp:68
computer_add20u_19_19 INST_add20u_19_19_1 ( .i1(add20u_19_191i1) ,.i2(add20u_19_191i2) ,
	.o1(add20u_19_191ot) );	// line#=../../computer.cpp:64,68
always @ ( SEVEN_SEG_TABLE1i1 )	// line#=../../computer.cpp:178,188,235
	case ( SEVEN_SEG_TABLE1i1 )
	4'h0 :
		M_168 = 7'h40 ;	// line#=../../computer.cpp:138
	4'h1 :
		M_168 = 7'h79 ;	// line#=../../computer.cpp:138
	4'h2 :
		M_168 = 7'h24 ;	// line#=../../computer.cpp:138
	4'h3 :
		M_168 = 7'h30 ;	// line#=../../computer.cpp:138
	4'h4 :
		M_168 = 7'h19 ;	// line#=../../computer.cpp:138
	4'h5 :
		M_168 = 7'h12 ;	// line#=../../computer.cpp:138
	4'h6 :
		M_168 = 7'h02 ;	// line#=../../computer.cpp:138
	4'h7 :
		M_168 = 7'h78 ;	// line#=../../computer.cpp:138
	4'h8 :
		M_168 = 7'h00 ;	// line#=../../computer.cpp:138
	4'h9 :
		M_168 = 7'h10 ;	// line#=../../computer.cpp:138
	4'ha :
		M_168 = 7'h08 ;	// line#=../../computer.cpp:138
	4'hb :
		M_168 = 7'h03 ;	// line#=../../computer.cpp:138
	4'hc :
		M_168 = 7'h46 ;	// line#=../../computer.cpp:138
	4'hd :
		M_168 = 7'h21 ;	// line#=../../computer.cpp:138
	4'he :
		M_168 = 7'h06 ;	// line#=../../computer.cpp:138
	4'hf :
		M_168 = 7'h0e ;	// line#=../../computer.cpp:138
	default :
		M_168 = 7'hx ;
	endcase
assign	SEVEN_SEG_TABLE1ot = { 1'h1 , M_168 } ;	// line#=../../computer.cpp:178,188,235
always @ ( SEVEN_SEG_TABLE2i1 )	// line#=../../computer.cpp:179,187,236
	case ( SEVEN_SEG_TABLE2i1 )
	4'h0 :
		M_167 = 7'h40 ;	// line#=../../computer.cpp:138
	4'h1 :
		M_167 = 7'h79 ;	// line#=../../computer.cpp:138
	4'h2 :
		M_167 = 7'h24 ;	// line#=../../computer.cpp:138
	4'h3 :
		M_167 = 7'h30 ;	// line#=../../computer.cpp:138
	4'h4 :
		M_167 = 7'h19 ;	// line#=../../computer.cpp:138
	4'h5 :
		M_167 = 7'h12 ;	// line#=../../computer.cpp:138
	4'h6 :
		M_167 = 7'h02 ;	// line#=../../computer.cpp:138
	4'h7 :
		M_167 = 7'h78 ;	// line#=../../computer.cpp:138
	4'h8 :
		M_167 = 7'h00 ;	// line#=../../computer.cpp:138
	4'h9 :
		M_167 = 7'h10 ;	// line#=../../computer.cpp:138
	4'ha :
		M_167 = 7'h08 ;	// line#=../../computer.cpp:138
	4'hb :
		M_167 = 7'h03 ;	// line#=../../computer.cpp:138
	4'hc :
		M_167 = 7'h46 ;	// line#=../../computer.cpp:138
	4'hd :
		M_167 = 7'h21 ;	// line#=../../computer.cpp:138
	4'he :
		M_167 = 7'h06 ;	// line#=../../computer.cpp:138
	4'hf :
		M_167 = 7'h0e ;	// line#=../../computer.cpp:138
	default :
		M_167 = 7'hx ;
	endcase
assign	SEVEN_SEG_TABLE2ot = { 1'h1 , M_167 } ;	// line#=../../computer.cpp:179,187,236
always @ ( SEVEN_SEG_TABLE3i1 )	// line#=../../computer.cpp:180,186,237
	case ( SEVEN_SEG_TABLE3i1 )
	4'h0 :
		M_166 = 7'h40 ;	// line#=../../computer.cpp:138
	4'h1 :
		M_166 = 7'h79 ;	// line#=../../computer.cpp:138
	4'h2 :
		M_166 = 7'h24 ;	// line#=../../computer.cpp:138
	4'h3 :
		M_166 = 7'h30 ;	// line#=../../computer.cpp:138
	4'h4 :
		M_166 = 7'h19 ;	// line#=../../computer.cpp:138
	4'h5 :
		M_166 = 7'h12 ;	// line#=../../computer.cpp:138
	4'h6 :
		M_166 = 7'h02 ;	// line#=../../computer.cpp:138
	4'h7 :
		M_166 = 7'h78 ;	// line#=../../computer.cpp:138
	4'h8 :
		M_166 = 7'h00 ;	// line#=../../computer.cpp:138
	4'h9 :
		M_166 = 7'h10 ;	// line#=../../computer.cpp:138
	4'ha :
		M_166 = 7'h08 ;	// line#=../../computer.cpp:138
	4'hb :
		M_166 = 7'h03 ;	// line#=../../computer.cpp:138
	4'hc :
		M_166 = 7'h46 ;	// line#=../../computer.cpp:138
	4'hd :
		M_166 = 7'h21 ;	// line#=../../computer.cpp:138
	4'he :
		M_166 = 7'h06 ;	// line#=../../computer.cpp:138
	4'hf :
		M_166 = 7'h0e ;	// line#=../../computer.cpp:138
	default :
		M_166 = 7'hx ;
	endcase
assign	SEVEN_SEG_TABLE3ot = { 1'h1 , M_166 } ;	// line#=../../computer.cpp:180,186,237
always @ ( SEVEN_SEG_TABLE4i1 )	// line#=../../computer.cpp:181,185,238
	case ( SEVEN_SEG_TABLE4i1 )
	4'h0 :
		M_165 = 7'h40 ;	// line#=../../computer.cpp:138
	4'h1 :
		M_165 = 7'h79 ;	// line#=../../computer.cpp:138
	4'h2 :
		M_165 = 7'h24 ;	// line#=../../computer.cpp:138
	4'h3 :
		M_165 = 7'h30 ;	// line#=../../computer.cpp:138
	4'h4 :
		M_165 = 7'h19 ;	// line#=../../computer.cpp:138
	4'h5 :
		M_165 = 7'h12 ;	// line#=../../computer.cpp:138
	4'h6 :
		M_165 = 7'h02 ;	// line#=../../computer.cpp:138
	4'h7 :
		M_165 = 7'h78 ;	// line#=../../computer.cpp:138
	4'h8 :
		M_165 = 7'h00 ;	// line#=../../computer.cpp:138
	4'h9 :
		M_165 = 7'h10 ;	// line#=../../computer.cpp:138
	4'ha :
		M_165 = 7'h08 ;	// line#=../../computer.cpp:138
	4'hb :
		M_165 = 7'h03 ;	// line#=../../computer.cpp:138
	4'hc :
		M_165 = 7'h46 ;	// line#=../../computer.cpp:138
	4'hd :
		M_165 = 7'h21 ;	// line#=../../computer.cpp:138
	4'he :
		M_165 = 7'h06 ;	// line#=../../computer.cpp:138
	4'hf :
		M_165 = 7'h0e ;	// line#=../../computer.cpp:138
	default :
		M_165 = 7'hx ;
	endcase
assign	SEVEN_SEG_TABLE4ot = { 1'h1 , M_165 } ;	// line#=../../computer.cpp:181,185,238
computer_incr16u INST_incr16u_1 ( .i1(incr16u1i1) ,.o1(incr16u1ot) );	// line#=../../computer.cpp:220
computer_incr12u_9 INST_incr12u_9_1 ( .i1(incr12u_91i1) ,.o1(incr12u_91ot) );	// line#=../../computer.cpp:322
computer_lop12u_1 INST_lop12u_1_1 ( .i1(lop12u_11i1) ,.i2(lop12u_11i2) ,.o1(lop12u_11ot) );	// line#=../../computer.cpp:322
computer_rsft16u INST_rsft16u_1 ( .i1(rsft16u1i1) ,.i2(rsft16u1i2) ,.o1(rsft16u1ot) );	// line#=../../computer.cpp:288,289,290
computer_mul16u INST_mul16u_1 ( .i1(mul16u1i1) ,.i2(mul16u1i2) ,.o1(mul16u1ot) );	// line#=../../computer.cpp:269,273
computer_sub16u INST_sub16u_1 ( .i1(sub16u1i1) ,.i2(sub16u1i2) ,.o1(sub16u1ot) );	// line#=../../computer.cpp:259,263,279
											// ,283
computer_add20u_19 INST_add20u_19_1 ( .i1(add20u_191i1) ,.i2(add20u_191i2) ,.o1(add20u_191ot) );	// line#=../../computer.cpp:57,64,68
computer_add16s INST_add16s_1 ( .i1(add16s1i1) ,.i2(add16s1i2) ,.i3(add16s1i3) ,
	.o1(add16s1ot) );	// line#=../../computer.cpp:220,305,323
computer_add16u INST_add16u_1 ( .i1(add16u1i1) ,.i2(add16u1i2) ,.o1(add16u1ot) );	// line#=../../computer.cpp:68,249,253
computer_add16u INST_add16u_2 ( .i1(add16u2i1) ,.i2(add16u2i2) ,.o1(add16u2ot) );	// line#=../../computer.cpp:57,64,68
computer_add4u INST_add4u_1 ( .i1(add4u1i1) ,.i2(add4u1i2) ,.o1(add4u1ot) );	// line#=../../computer.cpp:44
computer_add3u INST_add3u_1 ( .i1(add3u1i1) ,.i2(add3u1i2) ,.o1(add3u1ot) );	// line#=../../computer.cpp:44
computer_add3u INST_add3u_2 ( .i1(add3u2i1) ,.i2(add3u2i2) ,.o1(add3u2ot) );	// line#=../../computer.cpp:44
computer_add2u INST_add2u_1 ( .i1(add2u1i1) ,.i2(add2u1i2) ,.i3(add2u1i3) ,.o1(add2u1ot) );	// line#=../../computer.cpp:44
computer_add2u INST_add2u_2 ( .i1(add2u2i1) ,.i2(add2u2i2) ,.i3(add2u2i3) ,.o1(add2u2ot) );	// line#=../../computer.cpp:44
computer_add2u INST_add2u_3 ( .i1(add2u3i1) ,.i2(add2u3i2) ,.i3(add2u3i3) ,.o1(add2u3ot) );	// line#=../../computer.cpp:44
computer_add2u INST_add2u_4 ( .i1(add2u4i1) ,.i2(add2u4i2) ,.i3(add2u4i3) ,.o1(add2u4ot) );	// line#=../../computer.cpp:44
computer_add1u INST_add1u_1 ( .i1(add1u1i1) ,.i2(add1u1i2) ,.o1(add1u1ot) );	// line#=../../computer.cpp:44
computer_add1u INST_add1u_2 ( .i1(add1u2i1) ,.i2(add1u2i2) ,.o1(add1u2ot) );	// line#=../../computer.cpp:44
computer_add1u INST_add1u_3 ( .i1(add1u3i1) ,.i2(add1u3i2) ,.o1(add1u3ot) );	// line#=../../computer.cpp:44
computer_add1u INST_add1u_4 ( .i1(add1u4i1) ,.i2(add1u4i2) ,.o1(add1u4ot) );	// line#=../../computer.cpp:44
assign	computer_ret_digits_a00 = computer_ret_digits_a00_r ;	// line#=../../computer.cpp:159,195
assign	computer_ret_digits_a01 = computer_ret_digits_a01_r ;	// line#=../../computer.cpp:159,195
assign	computer_ret_digits_a02 = computer_ret_digits_a02_r ;	// line#=../../computer.cpp:159,195
assign	computer_ret_digits_a03 = computer_ret_digits_a03_r ;	// line#=../../computer.cpp:159,195
assign	computer_ret_halt = computer_ret_halt_r ;	// line#=../../computer.cpp:160,195
always @ ( posedge CLOCK )	// line#=../../computer.cpp:249,253
	RG_r <= add16u1ot ;
always @ ( posedge CLOCK )	// line#=../../computer.cpp:207,214,223
	RG_30 <= { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ;
always @ ( posedge CLOCK )	// line#=../../computer.cpp:207,216
	RG_src1 <= imem_arg_MEMB16W65536_RD1 [8:6] ;
always @ ( posedge CLOCK )	// line#=../../computer.cpp:57,64,68
	RG_35 <= add20u_191ot [17:0] ;
assign	add2u1i2 = add1u2ot ;	// line#=../../computer.cpp:44
assign	add2u2i2 = add1u3ot ;	// line#=../../computer.cpp:44
assign	add2u3i2 = add1u4ot ;	// line#=../../computer.cpp:44
assign	add2u4i2 = add1u1ot ;	// line#=../../computer.cpp:44
assign	add3u1i1 = add2u3ot ;	// line#=../../computer.cpp:44
assign	add3u1i2 = add2u2ot ;	// line#=../../computer.cpp:44
assign	add3u2i1 = add2u1ot ;	// line#=../../computer.cpp:44
assign	add3u2i2 = add2u4ot ;	// line#=../../computer.cpp:44
assign	add4u1i1 = add3u1ot ;	// line#=../../computer.cpp:44
assign	add4u1i2 = add3u2ot ;	// line#=../../computer.cpp:44
assign	mul16u1i1 = regs_RD1 ;	// line#=../../computer.cpp:269,273
assign	rsft16u1i1 = regs_RD1 ;	// line#=../../computer.cpp:288,289,290
assign	rsft16u1i2 = { |imem_arg_MEMB16W65536_RD1 [5:4] , imem_arg_MEMB16W65536_RD1 [3:0] } ;	// line#=../../computer.cpp:207,288,289
												// ,290
assign	lop12u_11i1 = RG_i ;	// line#=../../computer.cpp:322
assign	lop12u_11i2 = RG_AVE8_LIMIT ;	// line#=../../computer.cpp:322
assign	incr12u_91i1 = RG_i ;	// line#=../../computer.cpp:322
assign	incr16u1i1 = RG_addr1_PC ;	// line#=../../computer.cpp:220
assign	SEVEN_SEG_TABLE1i1 = regs_RD1 [3:0] ;	// line#=../../computer.cpp:178,188,231
						// ,235
assign	SEVEN_SEG_TABLE2i1 = regs_RD1 [7:4] ;	// line#=../../computer.cpp:179,187,231
						// ,236
assign	SEVEN_SEG_TABLE3i1 = regs_RD1 [11:8] ;	// line#=../../computer.cpp:180,186,231
						// ,237
assign	SEVEN_SEG_TABLE4i1 = regs_RD1 [15:12] ;	// line#=../../computer.cpp:181,185,231
						// ,238
assign	add20u_19_191i1 = RG_35 ;	// line#=../../computer.cpp:64,68
assign	add20u_19_191i2 = add20u_19_181ot ;	// line#=../../computer.cpp:64,68
assign	add20u_19_181i1 = add16u1ot ;	// line#=../../computer.cpp:68
assign	add20u_19_181i2 = add16u2ot ;	// line#=../../computer.cpp:68
computer_MEM_regs regs ( .RA1(regs_RA1) ,.RD1(regs_RD1) ,.RA2(regs_RA2) ,.RD2(regs_RD2) ,
	.WA3(RG_dest) ,.WD3(regs_WD3) ,.WE3(regs_WE3) ,.WCLK3(CLOCK) );	// line#=../../computer.cpp:17
assign	dmem_arg_MEMB16W65536_WD2 = regs_RD1 ;	// line#=../../computer.cpp:231,240
assign	dmem_arg_MEMB16W65536_WA2 = RG_addr1_PC ;	// line#=../../computer.cpp:240
assign	imem_arg_MEMB16W65536_RA1 = RG_addr1_PC ;	// line#=../../computer.cpp:207
assign	U_02 = ( ST1_02d & FF_res ) ;	// line#=../../computer.cpp:206
assign	U_05 = ( ST1_03d & M_129 ) ;	// line#=../../computer.cpp:207,214,223
assign	U_06 = ( ST1_03d & M_131 ) ;	// line#=../../computer.cpp:207,214,223
assign	U_08 = ( ST1_03d & M_135 ) ;	// line#=../../computer.cpp:207,214,223
assign	U_09 = ( ST1_03d & M_145 ) ;	// line#=../../computer.cpp:207,214,223
assign	U_10 = ( ST1_03d & M_149 ) ;	// line#=../../computer.cpp:207,214,223
assign	U_11 = ( ST1_03d & M_143 ) ;	// line#=../../computer.cpp:207,214,223
assign	U_12 = ( ST1_03d & M_141 ) ;	// line#=../../computer.cpp:207,214,223
assign	M_129 = ~|{ 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ;	// line#=../../computer.cpp:207,214,223
assign	M_131 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h0001 ) ;	// line#=../../computer.cpp:207,214,223
assign	M_135 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h0003 ) ;	// line#=../../computer.cpp:207,214,223
assign	M_137 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h000c ) ;	// line#=../../computer.cpp:207,214,223
assign	M_139 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h000f ) ;	// line#=../../computer.cpp:207,214,223
assign	M_141 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h0007 ) ;	// line#=../../computer.cpp:207,214,223
assign	M_143 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h0006 ) ;	// line#=../../computer.cpp:207,214,223
assign	M_145 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h0004 ) ;	// line#=../../computer.cpp:207,214,223
assign	M_147 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h0008 ) ;	// line#=../../computer.cpp:207,214,223
assign	M_149 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h0005 ) ;	// line#=../../computer.cpp:207,214,223
assign	M_151 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h000a ) ;	// line#=../../computer.cpp:207,214,223
assign	M_153 = ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 16'h000b ) ;	// line#=../../computer.cpp:207,214,223
assign	U_20 = ( U_08 & ( ~imem_arg_MEMB16W65536_RD1 [5] ) ) ;	// line#=../../computer.cpp:207,251
assign	U_60 = ( ST1_04d & M_130 ) ;	// line#=../../computer.cpp:223
assign	U_61 = ( ST1_04d & M_132 ) ;	// line#=../../computer.cpp:223
assign	U_62 = ( ST1_04d & M_134 ) ;	// line#=../../computer.cpp:223
assign	U_63 = ( ST1_04d & M_136 ) ;	// line#=../../computer.cpp:223
assign	U_64 = ( ST1_04d & M_146 ) ;	// line#=../../computer.cpp:223
assign	U_65 = ( ST1_04d & M_150 ) ;	// line#=../../computer.cpp:223
assign	U_67 = ( ST1_04d & M_142 ) ;	// line#=../../computer.cpp:223
assign	U_68 = ( ST1_04d & M_148 ) ;	// line#=../../computer.cpp:223
assign	U_69 = ( ST1_04d & M_152 ) ;	// line#=../../computer.cpp:223
assign	U_70 = ( ST1_04d & M_154 ) ;	// line#=../../computer.cpp:223
assign	U_71 = ( ST1_04d & M_138 ) ;	// line#=../../computer.cpp:223
assign	U_72 = ( ST1_04d & M_140 ) ;	// line#=../../computer.cpp:223
assign	M_130 = ~|RG_30 ;	// line#=../../computer.cpp:223
assign	M_132 = ~|( RG_30 ^ 16'h0001 ) ;	// line#=../../computer.cpp:223
assign	M_134 = ~|( RG_30 ^ 16'h0002 ) ;	// line#=../../computer.cpp:223
assign	M_136 = ~|( RG_30 ^ 16'h0003 ) ;	// line#=../../computer.cpp:223
assign	M_138 = ~|( RG_30 ^ 16'h000c ) ;	// line#=../../computer.cpp:223
assign	M_140 = ~|( RG_30 ^ 16'h000f ) ;	// line#=../../computer.cpp:223
assign	M_142 = ~|( RG_30 ^ 16'h0007 ) ;	// line#=../../computer.cpp:223
assign	M_144 = ~|( RG_30 ^ 16'h0006 ) ;	// line#=../../computer.cpp:223
assign	M_146 = ~|( RG_30 ^ 16'h0004 ) ;	// line#=../../computer.cpp:223
assign	M_148 = ~|( RG_30 ^ 16'h0008 ) ;	// line#=../../computer.cpp:223
assign	M_150 = ~|( RG_30 ^ 16'h0005 ) ;	// line#=../../computer.cpp:223
assign	M_152 = ~|( RG_30 ^ 16'h000a ) ;	// line#=../../computer.cpp:223
assign	M_154 = ~|( RG_30 ^ 16'h000b ) ;	// line#=../../computer.cpp:223
assign	C_01 = ~|RG_instr [11:9] ;	// line#=../../computer.cpp:215,295,301
assign	C_02 = ~|{ RG_instr [11:10] , ~RG_instr [9] } ;	// line#=../../computer.cpp:215,295,302
assign	C_03 = ~|{ RG_instr [11] , ~RG_instr [10] , RG_instr [9] } ;	// line#=../../computer.cpp:215,295,303
assign	U_84 = ( U_68 & take_t1 ) ;	// line#=../../computer.cpp:305
assign	U_104 = ( ST1_05d & lop12u_11ot ) ;	// line#=../../computer.cpp:322
assign	U_105 = ( ST1_05d & ( ~lop12u_11ot ) ) ;	// line#=../../computer.cpp:322
assign	RG_buffer_en = ST1_06d ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:61,323
	if ( RESET )
		RG_buffer <= 16'h0000 ;
	else if ( RG_buffer_en )
		RG_buffer <= dmem_arg_MEMB16W65536_RD1 ;
assign	RG_buffer_1_en = ST1_06d ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:57
	if ( RESET )
		RG_buffer_1 <= 16'h0000 ;
	else if ( RG_buffer_1_en )
		RG_buffer_1 <= RG_buffer ;
assign	RG_buffer_2_en = ST1_06d ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:57
	if ( RESET )
		RG_buffer_2 <= 16'h0000 ;
	else if ( RG_buffer_2_en )
		RG_buffer_2 <= RG_buffer_1 ;
assign	RG_buffer_3_en = ST1_06d ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:57
	if ( RESET )
		RG_buffer_3 <= 16'h0000 ;
	else if ( RG_buffer_3_en )
		RG_buffer_3 <= RG_buffer_2 ;
assign	RG_buffer_4_en = ST1_06d ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:57
	if ( RESET )
		RG_buffer_4 <= 16'h0000 ;
	else if ( RG_buffer_4_en )
		RG_buffer_4 <= RG_buffer_3 ;
assign	RG_buffer_5_en = ST1_06d ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:57
	if ( RESET )
		RG_buffer_5 <= 16'h0000 ;
	else if ( RG_buffer_5_en )
		RG_buffer_5 <= RG_buffer_4 ;
assign	RG_buffer_6_en = ST1_06d ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:57
	if ( RESET )
		RG_buffer_6 <= 16'h0000 ;
	else if ( RG_buffer_6_en )
		RG_buffer_6 <= RG_buffer_5 ;
always @ ( U_84 or add16s1ot or M_159 or U_72 or U_71 or U_70 or U_69 or take_t1 or 
	U_68 or U_67 or M_144 or U_65 or U_64 or U_63 or U_62 or U_61 or U_60 or 
	ST1_04d or RG_PC or U_06 or regs_RD1 )	// line#=../../computer.cpp:223
	begin
	RG_addr1_PC_t_c1 = ( ST1_04d & ( ( ( ( ( ( ( ( ( ( ( ( ( U_60 | U_61 ) | 
		U_62 ) | U_63 ) | U_64 ) | U_65 ) | ( ST1_04d & M_144 ) ) | U_67 ) | 
		( U_68 & ( ~take_t1 ) ) ) | U_69 ) | U_70 ) | U_71 ) | U_72 ) | ( 
		ST1_04d & M_159 ) ) ) ;	// line#=../../computer.cpp:220
	RG_addr1_PC_t_c2 = ( ST1_04d & U_84 ) ;	// line#=../../computer.cpp:220,305
	case ( { U_06 , RG_addr1_PC_t_c1 , RG_addr1_PC_t_c2 } )
	3'b100 :
		RG_addr1_PC_t = regs_RD1 ;	// line#=../../computer.cpp:230
	3'b010 :
		RG_addr1_PC_t = RG_PC ;	// line#=../../computer.cpp:220
	3'b001 :
		RG_addr1_PC_t = add16s1ot ;	// line#=../../computer.cpp:220,305
	default :
		RG_addr1_PC_t = 16'hx ;
	endcase
	end
assign	RG_addr1_PC_en = ( U_06 | RG_addr1_PC_t_c1 | RG_addr1_PC_t_c2 ) ;	// line#=../../computer.cpp:223
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:223
	if ( RESET )
		RG_addr1_PC <= 16'h0000 ;
	else if ( RG_addr1_PC_en )
		RG_addr1_PC <= RG_addr1_PC_t ;	// line#=../../computer.cpp:220,223,230
						// ,305
assign	RG_val_en = ST1_03d ;
always @ ( posedge CLOCK or posedge RESET )
	if ( RESET )
		RG_val <= 16'h0000 ;
	else if ( RG_val_en )
		RG_val <= val_2_t5 ;
assign	RG_addr2_en = M_155 ;
always @ ( posedge CLOCK )	// line#=../../computer.cpp:319
	if ( RG_addr2_en )
		RG_addr2 <= regs_RD1 ;
assign	M_155 = ( ST1_04d & U_70 ) ;
always @ ( ST1_06d or add20u_191ot or M_155 )
	case ( { M_155 , ST1_06d } )
	2'b10 :
		RG_result_t = 16'h0000 ;	// line#=../../computer.cpp:320
	2'b01 :
		RG_result_t = add20u_191ot [18:3] ;	// line#=../../computer.cpp:68,72,75,324
	default :
		RG_result_t = 16'hx ;
	endcase
assign	RG_result_en = ( M_155 | ST1_06d ) ;
always @ ( posedge CLOCK )
	if ( RG_result_en )
		RG_result <= RG_result_t ;	// line#=../../computer.cpp:68,72,75,320
						// ,324
assign	RG_AVE8_LIMIT_en = ( ST1_04d & U_71 ) ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:333,339
	if ( RESET )
		RG_AVE8_LIMIT <= 9'h001 ;
	else if ( RG_AVE8_LIMIT_en )
		RG_AVE8_LIMIT <= RG_instr [8:0] ;
always @ ( ST1_06d or incr12u_91ot or M_155 )
	case ( { M_155 , ST1_06d } )
	2'b10 :
		RG_i_t = 9'h000 ;	// line#=../../computer.cpp:322
	2'b01 :
		RG_i_t = incr12u_91ot ;	// line#=../../computer.cpp:322
	default :
		RG_i_t = 9'hx ;
	endcase
assign	RG_i_en = ( M_155 | ST1_06d ) ;
always @ ( posedge CLOCK )
	if ( RG_i_en )
		RG_i <= RG_i_t ;	// line#=../../computer.cpp:322
assign	RG_FLAGS_en = ( ST1_04d & RG_34 ) ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:36,37,38,39
						// ,46
	if ( RESET )
		RG_FLAGS <= 4'h0 ;
	else if ( RG_FLAGS_en )
		RG_FLAGS <= { ~RG_15 , overflow_1_t , RG_val [15] , ~|RG_val } ;
assign	RG_14_en = ST1_03d ;
always @ ( posedge CLOCK )
	if ( RG_14_en )
		RG_14 <= B_05_t13 ;
always @ ( ST1_05d or RG_33 or ST1_04d or RG_19 or ST1_03d or add4u1ot )
	case ( { ST1_03d , ST1_04d , ST1_05d } )
	3'b100 :
		RG_15_t = add4u1ot [0] ;	// line#=../../computer.cpp:44,46
	3'b010 :
		RG_15_t = RG_19 ;
	3'b001 :
		RG_15_t = RG_33 ;
	default :
		RG_15_t = 1'hx ;
	endcase
assign	RG_15_en = ( ST1_03d | ST1_04d | ST1_05d ) ;
always @ ( posedge CLOCK )
	if ( RG_15_en )
		RG_15 <= RG_15_t ;	// line#=../../computer.cpp:44,46
assign	RG_16_en = ST1_03d ;
always @ ( posedge CLOCK )
	if ( RG_16_en )
		RG_16 <= B_03_t11 ;
assign	RG_17_en = ST1_03d ;
always @ ( posedge CLOCK )
	if ( RG_17_en )
		RG_17 <= B_02_t10 ;
always @ ( ST1_04d or overflow_1_t or U_11 or M_126 )
	case ( { U_11 , ST1_04d } )
	2'b10 :
		FF_overflow_t = M_126 [16] ;	// line#=../../computer.cpp:279,283,284
	2'b01 :
		FF_overflow_t = overflow_1_t ;
	default :
		FF_overflow_t = 1'hx ;
	endcase
assign	FF_overflow_en = ( U_11 | ST1_04d ) ;
always @ ( posedge CLOCK or posedge RESET )
	if ( RESET )
		FF_overflow <= 1'h0 ;
	else if ( FF_overflow_en )
		FF_overflow <= FF_overflow_t ;	// line#=../../computer.cpp:279,283,284
always @ ( ST1_04d or B_01_t or ST1_03d or B_04_t12 )
	case ( { ST1_03d , ST1_04d } )
	2'b10 :
		RG_19_t = B_04_t12 ;
	2'b01 :
		RG_19_t = B_01_t ;
	default :
		RG_19_t = 1'hx ;
	endcase
assign	RG_19_en = ( ST1_03d | ST1_04d ) ;
always @ ( posedge CLOCK )
	if ( RG_19_en )
		RG_19 <= RG_19_t ;
always @ ( M_156 or SEVEN_SEG_TABLE1ot or ST1_01d )
	case ( { ST1_01d , M_156 } )
	2'b10 :
		RG_res_t = 8'hff ;
	2'b01 :
		RG_res_t = SEVEN_SEG_TABLE1ot ;	// line#=../../computer.cpp:178,188,235
	default :
		RG_res_t = 8'hx ;
	endcase
assign	RG_res_en = ( ST1_01d | M_156 ) ;
always @ ( posedge CLOCK )
	if ( RG_res_en )
		RG_res <= RG_res_t ;	// line#=../../computer.cpp:178,188,235
assign	M_156 = ( ST1_04d & ( U_61 & RG_33 ) ) ;	// line#=../../computer.cpp:233
always @ ( M_156 or SEVEN_SEG_TABLE2ot or ST1_01d )
	case ( { ST1_01d , M_156 } )
	2'b10 :
		RG_res_1_t = 8'hff ;
	2'b01 :
		RG_res_1_t = SEVEN_SEG_TABLE2ot ;	// line#=../../computer.cpp:179,187,236
	default :
		RG_res_1_t = 8'hx ;
	endcase
assign	RG_res_1_en = ( ST1_01d | M_156 ) ;
always @ ( posedge CLOCK )
	if ( RG_res_1_en )
		RG_res_1 <= RG_res_1_t ;	// line#=../../computer.cpp:179,187,236
always @ ( M_156 or SEVEN_SEG_TABLE3ot or ST1_01d )
	case ( { ST1_01d , M_156 } )
	2'b10 :
		RG_res_2_t = 8'hff ;
	2'b01 :
		RG_res_2_t = SEVEN_SEG_TABLE3ot ;	// line#=../../computer.cpp:180,186,237
	default :
		RG_res_2_t = 8'hx ;
	endcase
assign	RG_res_2_en = ( ST1_01d | M_156 ) ;
always @ ( posedge CLOCK )
	if ( RG_res_2_en )
		RG_res_2 <= RG_res_2_t ;	// line#=../../computer.cpp:180,186,237
always @ ( M_156 or SEVEN_SEG_TABLE4ot or ST1_01d )
	case ( { ST1_01d , M_156 } )
	2'b10 :
		RG_res_3_t = 8'hff ;
	2'b01 :
		RG_res_3_t = SEVEN_SEG_TABLE4ot ;	// line#=../../computer.cpp:181,185,238
	default :
		RG_res_3_t = 8'hx ;
	endcase
assign	RG_res_3_en = ( ST1_01d | M_156 ) ;
always @ ( posedge CLOCK )
	if ( RG_res_3_en )
		RG_res_3 <= RG_res_3_t ;	// line#=../../computer.cpp:181,185,238
always @ ( RG_instr or U_72 or ST1_04d or ST1_01d )	// line#=../../computer.cpp:343
	begin
	FF_res_t_c1 = ( ST1_04d & ( U_72 & ( ~|( ~RG_instr ) ) ) ) ;	// line#=../../computer.cpp:344
	case ( { ST1_01d , FF_res_t_c1 } )
	2'b10 :
		FF_res_t = 1'h0 ;
	2'b01 :
		FF_res_t = 1'h1 ;	// line#=../../computer.cpp:344
	default :
		FF_res_t = 1'hx ;
	endcase
	end
assign	FF_res_en = ( ST1_01d | FF_res_t_c1 ) ;	// line#=../../computer.cpp:343
always @ ( posedge CLOCK )	// line#=../../computer.cpp:343
	if ( FF_res_en )
		FF_res <= FF_res_t ;	// line#=../../computer.cpp:343,344
assign	FF_res_port = FF_res ;
always @ ( M_149 or mul16u1ot or M_145 or M_127 )
	case ( { M_145 , M_149 } )
	2'b10 :
		RG_r1_r2_t = { M_127 [16] , M_127 [16] , M_127 [16] , M_127 [16] , 
		M_127 [16] , M_127 [16] , M_127 [16] , M_127 [16] , M_127 [16] , 
		M_127 [16] , M_127 [16] , M_127 [16] , M_127 [16] , M_127 [16] , 
		M_127 [16] , M_127 } ;	// line#=../../computer.cpp:259,263
	2'b01 :
		RG_r1_r2_t = mul16u1ot ;	// line#=../../computer.cpp:269,273
	default :
		RG_r1_r2_t = 32'hx ;
	endcase
always @ ( posedge CLOCK )
	RG_r1_r2 <= RG_r1_r2_t ;	// line#=../../computer.cpp:259,263,269
					// ,273
assign	RG_PC_en = ST1_02d ;
always @ ( posedge CLOCK )	// line#=../../computer.cpp:220
	if ( RG_PC_en )
		RG_PC <= incr16u1ot ;
always @ ( M_141 or rsft16u1ot or M_139 or M_137 or M_151 or M_147 or imem_arg_MEMB16W65536_RD1 )
	begin
	RG_instr_t_c1 = ( ( ( M_147 | M_151 ) | M_137 ) | M_139 ) ;	// line#=../../computer.cpp:207
	case ( { RG_instr_t_c1 , M_141 } )
	2'b10 :
		RG_instr_t = imem_arg_MEMB16W65536_RD1 ;	// line#=../../computer.cpp:207
	2'b01 :
		RG_instr_t = rsft16u1ot ;	// line#=../../computer.cpp:288,289,290
	default :
		RG_instr_t = 16'hx ;
	endcase
	end
always @ ( posedge CLOCK )
	RG_instr <= RG_instr_t ;	// line#=../../computer.cpp:207,288,289
					// ,290
assign	RG_dest_en = ST1_03d ;
always @ ( posedge CLOCK )	// line#=../../computer.cpp:207,215
	if ( RG_dest_en )
		RG_dest <= imem_arg_MEMB16W65536_RD1 [11:9] ;
always @ ( ST1_04d or U_12 or U_11 or U_10 or U_09 or U_08 or RG_19 or U_06 or regs_RD1 )
	begin
	RG_33_t_c1 = ( ( ( ( ( U_08 | U_09 ) | U_10 ) | U_11 ) | U_12 ) | ST1_04d ) ;
	case ( { U_06 , RG_33_t_c1 } )
	2'b10 :
		RG_33_t = ~|{ ~regs_RD1 [15:8] , regs_RD1 [7:0] } ;	// line#=../../computer.cpp:230,233
	2'b01 :
		RG_33_t = RG_19 ;
	default :
		RG_33_t = 1'hx ;
	endcase
	end
assign	RG_33_en = ( U_06 | RG_33_t_c1 ) ;
always @ ( posedge CLOCK )
	if ( RG_33_en )
		RG_33 <= RG_33_t ;	// line#=../../computer.cpp:230,233
always @ ( ST1_05d or lop12u_11ot or ST1_03d or B_02_t10 or B_03_t11 or B_04_t12 or 
	B_05_t13 or M_135 )
	case ( { ST1_03d , ST1_05d } )
	2'b10 :
		RG_34_t = ( ( ( ( M_135 | B_05_t13 ) | B_04_t12 ) | B_03_t11 ) | 
		B_02_t10 ) ;
	2'b01 :
		RG_34_t = lop12u_11ot ;	// line#=../../computer.cpp:322
	default :
		RG_34_t = 1'hx ;
	endcase
always @ ( posedge CLOCK )
	RG_34 <= RG_34_t ;	// line#=../../computer.cpp:322
always @ ( regs_RD2 or imem_arg_MEMB16W65536_RD1 )	// line#=../../computer.cpp:207,269,271
							// ,273
	begin
	mul16u1i2_c1 = ~imem_arg_MEMB16W65536_RD1 [5] ;	// line#=../../computer.cpp:272
	case ( { imem_arg_MEMB16W65536_RD1 [5] , mul16u1i2_c1 } )
	2'b10 :
		mul16u1i2 = { 11'h000 , imem_arg_MEMB16W65536_RD1 [4:0] } ;	// line#=../../computer.cpp:207,271
	2'b01 :
		mul16u1i2 = regs_RD2 ;	// line#=../../computer.cpp:272
	default :
		mul16u1i2 = 16'hx ;
	endcase
	end
assign	M_157 = ~( ( ( ( ( ( ( ( ( ( M_158 | M_135 ) | M_145 ) | M_149 ) | M_143 ) | 
	M_141 ) | M_147 ) | M_151 ) | M_153 ) | M_137 ) | M_139 ) ;	// line#=../../computer.cpp:207,214,223
assign	M_158 = ( ( M_129 | M_131 ) | ( ~|( { 12'h000 , imem_arg_MEMB16W65536_RD1 [15:12] } ^ 
	16'h0002 ) ) ) ;	// line#=../../computer.cpp:207,214,223
always @ ( M_145 or M_135 or RG_14 or M_157 or M_139 or M_137 or M_153 or M_151 or 
	M_147 or M_141 or M_143 or M_149 or M_158 )
	begin
	B_05_t13_c1 = ( ( ( ( ( ( ( ( ( M_158 | M_149 ) | M_143 ) | M_141 ) | M_147 ) | 
		M_151 ) | M_153 ) | M_137 ) | M_139 ) | M_157 ) ;
	case ( { B_05_t13_c1 , M_135 , M_145 } )
	3'b100 :
		B_05_t13 = 1'h0 ;
	3'b010 :
		B_05_t13 = RG_14 ;
	3'b001 :
		B_05_t13 = 1'h1 ;
	default :
		B_05_t13 = 1'hx ;
	endcase
	end
always @ ( M_149 or M_162 or RG_15 or M_157 or M_139 or M_137 or M_153 or M_151 or 
	M_147 or M_141 or M_143 or M_158 )
	begin
	B_04_t12_c1 = ( ( ( ( ( ( ( ( M_158 | M_143 ) | M_141 ) | M_147 ) | M_151 ) | 
		M_153 ) | M_137 ) | M_139 ) | M_157 ) ;
	case ( { B_04_t12_c1 , M_162 , M_149 } )
	3'b100 :
		B_04_t12 = 1'h0 ;
	3'b010 :
		B_04_t12 = RG_15 ;
	3'b001 :
		B_04_t12 = 1'h1 ;
	default :
		B_04_t12 = 1'hx ;
	endcase
	end
assign	M_162 = ( M_135 | M_145 ) ;
always @ ( M_143 or M_164 or RG_16 or M_157 or M_139 or M_137 or M_153 or M_151 or 
	M_147 or M_141 or M_158 )
	begin
	B_03_t11_c1 = ( ( ( ( ( ( ( M_158 | M_141 ) | M_147 ) | M_151 ) | M_153 ) | 
		M_137 ) | M_139 ) | M_157 ) ;
	case ( { B_03_t11_c1 , M_164 , M_143 } )
	3'b100 :
		B_03_t11 = 1'h0 ;
	3'b010 :
		B_03_t11 = RG_16 ;
	3'b001 :
		B_03_t11 = 1'h1 ;
	default :
		B_03_t11 = 1'hx ;
	endcase
	end
assign	M_164 = ( M_162 | M_149 ) ;
always @ ( M_141 or M_143 or M_164 or RG_17 or M_163 )
	begin
	B_02_t10_c1 = ( M_164 | M_143 ) ;
	case ( { M_163 , B_02_t10_c1 , M_141 } )
	3'b100 :
		B_02_t10 = 1'h0 ;
	3'b010 :
		B_02_t10 = RG_17 ;
	3'b001 :
		B_02_t10 = 1'h1 ;
	default :
		B_02_t10 = 1'hx ;
	endcase
	end
assign	M_163 = ( ( ( ( ( ( M_158 | M_147 ) | M_151 ) | M_153 ) | M_137 ) | M_139 ) | 
	M_157 ) ;
always @ ( M_141 or rsft16u1ot or M_143 or M_126 or M_149 or mul16u1ot or M_145 or 
	M_127 or M_135 or add16u1ot or M_163 or RG_val )
	case ( { M_163 , M_135 , M_145 , M_149 , M_143 , M_141 } )
	6'b100000 :
		val_2_t5 = RG_val ;
	6'b010000 :
		val_2_t5 = add16u1ot [15:0] ;	// line#=../../computer.cpp:249,253,254
						// ,255
	6'b001000 :
		val_2_t5 = M_127 [15:0] ;	// line#=../../computer.cpp:259,263,264
						// ,265
	6'b000100 :
		val_2_t5 = mul16u1ot [15:0] ;	// line#=../../computer.cpp:269,273,274
						// ,275
	6'b000010 :
		val_2_t5 = M_126 [15:0] ;	// line#=../../computer.cpp:279,283,284
	6'b000001 :
		val_2_t5 = rsft16u1ot ;	// line#=../../computer.cpp:288,289,290
					// ,291
	default :
		val_2_t5 = 16'hx ;
	endcase
assign	add1u4i1 = val_2_t5 [2] ;	// line#=../../computer.cpp:44
assign	add1u4i2 = val_2_t5 [3] ;	// line#=../../computer.cpp:44
assign	add2u3i1 = val_2_t5 [0] ;	// line#=../../computer.cpp:44
assign	add2u3i3 = val_2_t5 [1] ;	// line#=../../computer.cpp:44
assign	add1u3i1 = val_2_t5 [6] ;	// line#=../../computer.cpp:44
assign	add1u3i2 = val_2_t5 [7] ;	// line#=../../computer.cpp:44
assign	add2u2i1 = val_2_t5 [4] ;	// line#=../../computer.cpp:44
assign	add2u2i3 = val_2_t5 [5] ;	// line#=../../computer.cpp:44
assign	add1u2i1 = val_2_t5 [10] ;	// line#=../../computer.cpp:44
assign	add1u2i2 = val_2_t5 [11] ;	// line#=../../computer.cpp:44
assign	add2u1i1 = val_2_t5 [8] ;	// line#=../../computer.cpp:44
assign	add2u1i3 = val_2_t5 [9] ;	// line#=../../computer.cpp:44
assign	add1u1i1 = val_2_t5 [14] ;	// line#=../../computer.cpp:44
assign	add1u1i2 = val_2_t5 [15] ;	// line#=../../computer.cpp:44
assign	add2u4i1 = val_2_t5 [12] ;	// line#=../../computer.cpp:44
assign	add2u4i3 = val_2_t5 [13] ;	// line#=../../computer.cpp:44
always @ ( C_03 or C_02 or RG_FLAGS or C_01 )	// line#=../../computer.cpp:301,302,303
	begin
	take_t1_c1 = ( ( ~C_01 ) & C_02 ) ;	// line#=../../computer.cpp:302
	take_t1_c2 = ( ( ( ~C_01 ) & ( ~C_02 ) ) & C_03 ) ;	// line#=../../computer.cpp:303
	take_t1_c3 = ( ( ( ~C_01 ) & ( ~C_02 ) ) & ( ~C_03 ) ) ;	// line#=../../computer.cpp:300
	case ( { C_01 , take_t1_c1 , take_t1_c2 , take_t1_c3 } )
	4'b1000 :
		take_t1 = 1'h1 ;	// line#=../../computer.cpp:301
	4'b0100 :
		take_t1 = RG_FLAGS [0] ;	// line#=../../computer.cpp:302
	4'b0010 :
		take_t1 = ~RG_FLAGS [0] ;	// line#=../../computer.cpp:303
	4'b0001 :
		take_t1 = 1'h0 ;	// line#=../../computer.cpp:300
	default :
		take_t1 = 1'hx ;
	endcase
	end
assign	M_159 = ~( ( ( ( ( ( ( ( ( ( M_160 | M_136 ) | M_146 ) | M_150 ) | M_144 ) | 
	M_142 ) | M_148 ) | M_152 ) | M_154 ) | M_138 ) | M_140 ) ;	// line#=../../computer.cpp:223
assign	M_160 = ( ( M_130 | M_132 ) | M_134 ) ;	// line#=../../computer.cpp:223
always @ ( M_142 or M_150 or M_146 or RG_r1_r2 or M_136 or RG_r or M_159 or M_140 or 
	M_138 or M_154 or M_152 or M_148 or M_144 or M_160 or FF_overflow )
	begin
	overflow_1_t_c1 = ( ( ( ( ( ( ( M_160 | M_144 ) | M_148 ) | M_152 ) | M_154 ) | 
		M_138 ) | M_140 ) | M_159 ) ;	// line#=../../computer.cpp:284
	overflow_1_t_c2 = ( M_146 | M_150 ) ;	// line#=../../computer.cpp:265,275
	case ( { overflow_1_t_c1 , M_136 , overflow_1_t_c2 , M_142 } )
	4'b1000 :
		overflow_1_t = FF_overflow ;	// line#=../../computer.cpp:284
	4'b0100 :
		overflow_1_t = RG_r [16] ;	// line#=../../computer.cpp:255
	4'b0010 :
		overflow_1_t = |RG_r1_r2 [31:16] ;	// line#=../../computer.cpp:265,275
	4'b0001 :
		overflow_1_t = 1'h0 ;	// line#=../../computer.cpp:291
	default :
		overflow_1_t = 1'hx ;
	endcase
	end
always @ ( M_154 or M_142 or M_144 or M_150 or M_146 or M_136 or RG_33 or M_159 or 
	M_140 or M_138 or M_152 or M_148 or M_160 )
	begin
	B_01_t_c1 = ( ( ( ( ( M_160 | M_148 ) | M_152 ) | M_138 ) | M_140 ) | M_159 ) ;
	B_01_t_c2 = ( ( ( ( M_136 | M_146 ) | M_150 ) | M_144 ) | M_142 ) ;
	case ( { B_01_t_c1 , B_01_t_c2 , M_154 } )
	3'b100 :
		B_01_t = 1'h0 ;
	3'b010 :
		B_01_t = RG_33 ;
	3'b001 :
		B_01_t = 1'h1 ;
	default :
		B_01_t = 1'hx ;
	endcase
	end
assign	JF_02 = ( RG_34 | ( ( ~RG_34 ) & ( ~B_01_t ) ) ) ;
assign	JF_03 = ~lop12u_11ot ;
assign	computer_ret_digits_a00_r_en = U_02 ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:353
	if ( RESET )
		computer_ret_digits_a00_r <= 8'h00 ;
	else if ( computer_ret_digits_a00_r_en )
		computer_ret_digits_a00_r <= RG_res ;
assign	computer_ret_digits_a01_r_en = U_02 ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:353
	if ( RESET )
		computer_ret_digits_a01_r <= 8'h00 ;
	else if ( computer_ret_digits_a01_r_en )
		computer_ret_digits_a01_r <= RG_res_1 ;
assign	computer_ret_digits_a02_r_en = U_02 ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:353
	if ( RESET )
		computer_ret_digits_a02_r <= 8'h00 ;
	else if ( computer_ret_digits_a02_r_en )
		computer_ret_digits_a02_r <= RG_res_2 ;
assign	computer_ret_digits_a03_r_en = U_02 ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:353
	if ( RESET )
		computer_ret_digits_a03_r <= 8'h00 ;
	else if ( computer_ret_digits_a03_r_en )
		computer_ret_digits_a03_r <= RG_res_3 ;
assign	computer_ret_halt_r_en = U_02 ;
always @ ( posedge CLOCK or posedge RESET )	// line#=../../computer.cpp:353
	if ( RESET )
		computer_ret_halt_r <= 1'h0 ;
	else if ( computer_ret_halt_r_en )
		computer_ret_halt_r <= 1'h1 ;
always @ ( ST1_06d or RG_buffer_2 or U_08 or regs_RD2 )
	case ( { U_08 , ST1_06d } )
	2'b10 :
		add16u1i1 = regs_RD2 ;	// line#=../../computer.cpp:249,253
	2'b01 :
		add16u1i1 = RG_buffer_2 ;	// line#=../../computer.cpp:68
	default :
		add16u1i1 = 16'hx ;
	endcase
always @ ( ST1_06d or RG_buffer_3 or U_20 or regs_RD1 or U_08 or imem_arg_MEMB16W65536_RD1 )
	begin
	add16u1i2_c1 = ( U_08 & ( U_08 & imem_arg_MEMB16W65536_RD1 [5] ) ) ;	// line#=../../computer.cpp:207,251
	add16u1i2_c2 = ( U_08 & U_20 ) ;	// line#=../../computer.cpp:252
	case ( { add16u1i2_c1 , add16u1i2_c2 , ST1_06d } )
	3'b100 :
		add16u1i2 = { 11'h000 , imem_arg_MEMB16W65536_RD1 [4:0] } ;	// line#=../../computer.cpp:207,251
	3'b010 :
		add16u1i2 = regs_RD1 ;	// line#=../../computer.cpp:252
	3'b001 :
		add16u1i2 = RG_buffer_3 ;	// line#=../../computer.cpp:68
	default :
		add16u1i2 = 16'hx ;
	endcase
	end
always @ ( ST1_06d or RG_buffer_4 or U_104 or RG_buffer )
	case ( { U_104 , ST1_06d } )
	2'b10 :
		add16u2i1 = RG_buffer ;	// line#=../../computer.cpp:57,64,68
	2'b01 :
		add16u2i1 = RG_buffer_4 ;	// line#=../../computer.cpp:68
	default :
		add16u2i1 = 16'hx ;
	endcase
always @ ( ST1_06d or RG_buffer_5 or U_104 or RG_buffer_1 )
	case ( { U_104 , ST1_06d } )
	2'b10 :
		add16u2i2 = RG_buffer_1 ;	// line#=../../computer.cpp:57,64,68
	2'b01 :
		add16u2i2 = RG_buffer_5 ;	// line#=../../computer.cpp:68
	default :
		add16u2i2 = 16'hx ;
	endcase
always @ ( U_104 or RG_addr2 or U_84 or RG_addr1_PC )
	case ( { U_84 , U_104 } )
	2'b10 :
		add16s1i1 = RG_addr1_PC ;	// line#=../../computer.cpp:220,305
	2'b01 :
		add16s1i1 = RG_addr2 ;	// line#=../../computer.cpp:323
	default :
		add16s1i1 = 16'hx ;
	endcase
always @ ( U_104 or RG_i or U_84 or RG_instr )
	case ( { U_84 , U_104 } )
	2'b10 :
		add16s1i2 = { RG_instr [8] , RG_instr [8:0] } ;	// line#=../../computer.cpp:220,298,305
	2'b01 :
		add16s1i2 = { 1'h0 , RG_i } ;	// line#=../../computer.cpp:323
	default :
		add16s1i2 = 10'hx ;
	endcase
assign	add16s1i3 = U_84 ;	// line#=../../computer.cpp:220,305,323
always @ ( U_104 or add16u2ot or ST1_06d or add20u_19_191ot )
	case ( { ST1_06d , U_104 } )
	2'b10 :
		add20u_191i1 = add20u_19_191ot ;	// line#=../../computer.cpp:64,68
	2'b01 :
		add20u_191i1 = { 2'h0 , add16u2ot } ;	// line#=../../computer.cpp:57,64,68
	default :
		add20u_191i1 = 19'hx ;
	endcase
always @ ( U_104 or RG_buffer_6 or ST1_06d or dmem_arg_MEMB16W65536_RD1 )
	case ( { ST1_06d , U_104 } )
	2'b10 :
		add20u_191i2 = dmem_arg_MEMB16W65536_RD1 ;	// line#=../../computer.cpp:68,323
	2'b01 :
		add20u_191i2 = RG_buffer_6 ;	// line#=../../computer.cpp:57,64,68
	default :
		add20u_191i2 = 16'hx ;
	endcase
assign	sub16u1i1 = regs_RD2 ;	// line#=../../computer.cpp:259,263,279
				// ,283
always @ ( regs_RD1 or M_145 or M_143 or imem_arg_MEMB16W65536_RD1 )
	begin
	sub16u1i2_c1 = ( ( M_143 & ( M_143 & imem_arg_MEMB16W65536_RD1 [5] ) ) | 
		( M_145 & ( M_145 & imem_arg_MEMB16W65536_RD1 [5] ) ) ) ;	// line#=../../computer.cpp:207,261,281
	sub16u1i2_c2 = ( ( M_143 & ( M_143 & ( ~imem_arg_MEMB16W65536_RD1 [5] ) ) ) | 
		( M_145 & ( M_145 & ( ~imem_arg_MEMB16W65536_RD1 [5] ) ) ) ) ;	// line#=../../computer.cpp:262,282
	case ( { sub16u1i2_c1 , sub16u1i2_c2 } )
	2'b10 :
		sub16u1i2 = { 11'h000 , imem_arg_MEMB16W65536_RD1 [4:0] } ;	// line#=../../computer.cpp:207,261,281
	2'b01 :
		sub16u1i2 = regs_RD1 ;	// line#=../../computer.cpp:262,282
	default :
		sub16u1i2 = 16'hx ;
	endcase
	end
always @ ( U_11 or sub16u1ot )
	case ( { U_11 } )
	1'b1 :
		M_126 = sub16u1ot ;	// line#=../../computer.cpp:279,283
	1'b0 :
		M_126 = 17'h00000 ;
	default :
		M_126 = 17'hx ;
	endcase
always @ ( U_09 or sub16u1ot )
	case ( { U_09 } )
	1'b1 :
		M_127 = sub16u1ot ;	// line#=../../computer.cpp:259,263
	1'b0 :
		M_127 = 17'h00000 ;
	default :
		M_127 = 17'hx ;
	endcase
always @ ( U_104 or add16s1ot or U_05 or regs_RD1 )
	case ( { U_05 , U_104 } )
	2'b10 :
		dmem_arg_MEMB16W65536_RA1 = regs_RD1 ;	// line#=../../computer.cpp:225,226
	2'b01 :
		dmem_arg_MEMB16W65536_RA1 = add16s1ot ;	// line#=../../computer.cpp:323
	default :
		dmem_arg_MEMB16W65536_RA1 = 16'hx ;
	endcase
assign	dmem_arg_MEMB16W65536_auto_re1 = ( U_05 | U_104 ) ;	// line#=../../computer.cpp:226,323
assign	dmem_arg_MEMB16W65536_WE2 = ( U_61 & ( ~RG_33 ) ) ;	// line#=../../computer.cpp:233,240
assign	imem_arg_MEMB16W65536_auto_re1 = ( ST1_02d & ( ~FF_res ) ) ;	// line#=../../computer.cpp:206,207
always @ ( U_62 or U_61 or U_70 or RG_src1 or U_06 or U_20 or U_09 or U_11 or U_05 or 
	U_10 or U_12 or imem_arg_MEMB16W65536_RD1 )	// line#=../../computer.cpp:207,261,281
	begin
	regs_RA1_c1 = ( ( U_12 | U_10 ) | U_05 ) ;	// line#=../../computer.cpp:207,216
	regs_RA1_c2 = ( ( ( U_11 & ( ~imem_arg_MEMB16W65536_RD1 [5] ) ) | ( U_09 & ( 
		~imem_arg_MEMB16W65536_RD1 [5] ) ) ) | U_20 ) ;	// line#=../../computer.cpp:207
	regs_RA1_c3 = ( ( U_70 | U_61 ) | U_62 ) ;	// line#=../../computer.cpp:245
	case ( { regs_RA1_c1 , regs_RA1_c2 , U_06 , regs_RA1_c3 } )
	4'b1000 :
		regs_RA1 = imem_arg_MEMB16W65536_RD1 [8:6] ;	// line#=../../computer.cpp:207,216
	4'b0100 :
		regs_RA1 = imem_arg_MEMB16W65536_RD1 [2:0] ;	// line#=../../computer.cpp:207
	4'b0010 :
		regs_RA1 = imem_arg_MEMB16W65536_RD1 [11:9] ;	// line#=../../computer.cpp:207,215
	4'b0001 :
		regs_RA1 = RG_src1 ;	// line#=../../computer.cpp:245
	default :
		regs_RA1 = 3'hx ;
	endcase
	end
always @ ( M_149 or M_135 or M_145 or M_143 or imem_arg_MEMB16W65536_RD1 )
	begin
	regs_RA2_c1 = ( ( M_143 | M_145 ) | M_135 ) ;	// line#=../../computer.cpp:207,216
	regs_RA2_c2 = ( M_149 & ( ~imem_arg_MEMB16W65536_RD1 [5] ) ) ;	// line#=../../computer.cpp:207
	case ( { regs_RA2_c1 , regs_RA2_c2 } )
	2'b10 :
		regs_RA2 = imem_arg_MEMB16W65536_RD1 [8:6] ;	// line#=../../computer.cpp:207,216
	2'b01 :
		regs_RA2 = imem_arg_MEMB16W65536_RD1 [2:0] ;	// line#=../../computer.cpp:207
	default :
		regs_RA2 = 3'hx ;
	endcase
	end
always @ ( M_142 or M_152 or RG_instr )
	case ( { M_152 , M_142 } )
	2'b10 :
		TR_01 = { RG_instr [8] , RG_instr [8] , RG_instr [8] , RG_instr [8] , 
		RG_instr [8] , RG_instr [8] , RG_instr [8] } ;	// line#=../../computer.cpp:311,312
	2'b01 :
		TR_01 = RG_instr [15:9] ;	// line#=../../computer.cpp:290
	default :
		TR_01 = 7'hx ;
	endcase
always @ ( U_105 or RG_result or U_63 or RG_r or U_64 or U_65 or RG_r1_r2 or U_67 or 
	U_69 or RG_instr or TR_01 or U_62 or regs_RD1 or U_60 or dmem_arg_MEMB16W65536_RD1 )
	begin
	regs_WD3_c1 = ( U_69 | U_67 ) ;	// line#=../../computer.cpp:290,312
	regs_WD3_c2 = ( U_65 | U_64 ) ;	// line#=../../computer.cpp:264,274
	case ( { U_60 , U_62 , regs_WD3_c1 , regs_WD3_c2 , U_63 , U_105 } )
	6'b100000 :
		regs_WD3 = dmem_arg_MEMB16W65536_RD1 ;	// line#=../../computer.cpp:226
	6'b010000 :
		regs_WD3 = regs_RD1 ;	// line#=../../computer.cpp:245
	6'b001000 :
		regs_WD3 = { TR_01 , RG_instr [8:0] } ;	// line#=../../computer.cpp:290,312
	6'b000100 :
		regs_WD3 = RG_r1_r2 [15:0] ;	// line#=../../computer.cpp:264,274
	6'b000010 :
		regs_WD3 = RG_r [15:0] ;	// line#=../../computer.cpp:254
	6'b000001 :
		regs_WD3 = RG_result ;	// line#=../../computer.cpp:326
	default :
		regs_WD3 = 16'hx ;
	endcase
	end
assign	regs_WE3 = ( ( ( ( ( ( ( U_60 | U_62 ) | U_69 ) | U_67 ) | U_65 ) | U_64 ) | 
	U_63 ) | U_105 ) ;

endmodule

module computer_add20u_19_18 ( i1 ,i2 ,o1 );
input	[16:0]	i1 ;
input	[16:0]	i2 ;
output	[17:0]	o1 ;

assign	o1 = ( { 1'h0 , i1 } + { 1'h0 , i2 } ) ;

endmodule

module computer_add20u_19_19 ( i1 ,i2 ,o1 );
input	[17:0]	i1 ;
input	[17:0]	i2 ;
output	[18:0]	o1 ;

assign	o1 = ( { 1'h0 , i1 } + { 1'h0 , i2 } ) ;

endmodule

module computer_incr16u ( i1 ,o1 );
input	[15:0]	i1 ;
output	[15:0]	o1 ;

assign	o1 = ( i1 + 1'h1 ) ;

endmodule

module computer_incr12u_9 ( i1 ,o1 );
input	[8:0]	i1 ;
output	[8:0]	o1 ;

assign	o1 = ( i1 + 1'h1 ) ;

endmodule

module computer_lop12u_1 ( i1 ,i2 ,o1 );
input	[8:0]	i1 ;
input	[8:0]	i2 ;
output		o1 ;
wire		M_01 ;

assign	M_01 = ( i1 < i2 ) ;
assign	o1 = M_01 ;

endmodule

module computer_rsft16u ( i1 ,i2 ,o1 );
input	[15:0]	i1 ;
input	[4:0]	i2 ;
output	[15:0]	o1 ;

assign	o1 = ( i1 >> { 11'h000 , i2 } ) ;

endmodule

module computer_mul16u ( i1 ,i2 ,o1 );
input	[15:0]	i1 ;
input	[15:0]	i2 ;
output	[31:0]	o1 ;

assign	o1 = ( i1 * i2 ) ;

endmodule

module computer_sub16u ( i1 ,i2 ,o1 );
input	[15:0]	i1 ;
input	[15:0]	i2 ;
output	[16:0]	o1 ;

assign	o1 = ( { 1'h0 , i1 } - { 1'h0 , i2 } ) ;

endmodule

module computer_add20u_19 ( i1 ,i2 ,o1 );
input	[18:0]	i1 ;
input	[15:0]	i2 ;
output	[18:0]	o1 ;

assign	o1 = ( i1 + { 3'h0 , i2 } ) ;

endmodule

module computer_add16s ( i1 ,i2 ,i3 ,o1 );
input	[15:0]	i1 ;
input	[9:0]	i2 ;
input		i3 ;
output	[15:0]	o1 ;

assign	o1 = ( i1 + { { 6{ i2 [9] } } , i2 } + { 15'h0000 , i3 } ) ;

endmodule

module computer_add16u ( i1 ,i2 ,o1 );
input	[15:0]	i1 ;
input	[15:0]	i2 ;
output	[16:0]	o1 ;

assign	o1 = ( { 1'h0 , i1 } + { 1'h0 , i2 } ) ;

endmodule

module computer_add4u ( i1 ,i2 ,o1 );
input	[3:0]	i1 ;
input	[3:0]	i2 ;
output	[4:0]	o1 ;

assign	o1 = ( { 1'h0 , i1 } + { 1'h0 , i2 } ) ;

endmodule

module computer_add3u ( i1 ,i2 ,o1 );
input	[2:0]	i1 ;
input	[2:0]	i2 ;
output	[3:0]	o1 ;

assign	o1 = ( { 1'h0 , i1 } + { 1'h0 , i2 } ) ;

endmodule

module computer_add2u ( i1 ,i2 ,i3 ,o1 );
input		i1 ;
input	[1:0]	i2 ;
input		i3 ;
output	[2:0]	o1 ;

assign	o1 = ( { 2'h0 , i1 } + { 1'h0 , i2 } + { 2'h0 , i3 } ) ;

endmodule

module computer_add1u ( i1 ,i2 ,o1 );
input		i1 ;
input		i2 ;
output	[1:0]	o1 ;

assign	o1 = ( { 1'h0 , i1 } + { 1'h0 , i2 } ) ;

endmodule

module computer_MEM_regs ( RA1 ,RD1 ,RA2 ,RD2 ,WA3 ,WD3 ,WE3 ,WCLK3 );
input	[2:0]	RA1 ;
output	[15:0]	RD1 ;
input	[2:0]	RA2 ;
output	[15:0]	RD2 ;
input	[2:0]	WA3 ;
input	[15:0]	WD3 ;
input		WE3 ;
input		WCLK3 ;

computer_MEM_regs_sub INST_MEM_regs_sub_1 ( .RD1(RD1) ,.WE3(WE3) ,.WD3(WD3) ,.RA1(RA1) ,
	.WA3(WA3) ,.WCLK3(WCLK3) );
computer_MEM_regs_sub INST_MEM_regs_sub_2 ( .RD1(RD2) ,.WE3(WE3) ,.WD3(WD3) ,.RA1(RA2) ,
	.WA3(WA3) ,.WCLK3(WCLK3) );

endmodule

module computer_MEM_regs_sub ( RD1 ,WE3 ,WD3 ,RA1 ,WA3 ,WCLK3 );
output	[15:0]	RD1 ;
input		WE3 ;
input	[15:0]	WD3 ;
input	[2:0]	RA1 ;
input	[2:0]	WA3 ;
input		WCLK3 ;
(* ramstyle = "no_rw_check, mlab" *)
reg	[15:0]	regs_r	[0:7] ;

initial begin
	regs_r[0] = 16'h0000;
	regs_r[1] = 16'h0000;
	regs_r[2] = 16'h0000;
	regs_r[3] = 16'h0000;
	regs_r[4] = 16'h0000;
	regs_r[5] = 16'h0000;
	regs_r[6] = 16'h0000;
	regs_r[7] = 16'h0000;
end

assign	RD1 = regs_r[RA1] ;

always @ ( posedge WCLK3 )
	begin
	if ( WE3 )
		regs_r [WA3] = WD3 ;
	end

endmodule

module MEMB16W655362 ( RA1 ,RD1 ,RCLK1 ,WA2 ,WD2 ,WE2 ,WCLK2 );
input	[15:0]	RA1 ;
output	[15:0]	RD1 ;
input		RCLK1 ;
input	[15:0]	WA2 ;
input	[15:0]	WD2 ;
input		WE2 ;
input		WCLK2 ;

endmodule

module MEMB16W655361 ( RA1 ,RD1 ,RCLK1 ,WA2 ,WD2 ,WE2 ,WCLK2 );
input	[15:0]	RA1 ;
output	[15:0]	RD1 ;
input		RCLK1 ;
input	[15:0]	WA2 ;
input	[15:0]	WD2 ;
input		WE2 ;
input		WCLK2 ;

endmodule