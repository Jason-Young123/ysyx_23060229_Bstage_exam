if [ "$1" = "Macro" ]; then
	echo "Macro/Predef:
	1. pc_reset
	2. SELECT_SLAVE/CHECK_XBAR/CHECK_CLINT
	3. 6个CSR顺序,8种type顺序"

elif [ "$1" = "Register" ]; then
	echo "Register:
	1. wen & |waddr,避免Reg0写入"

elif [ "$1" = "CSRegister" ]; then
	echo "CSRegister:
	1. 305: mtvec; 341: mepc
	2. wen[7](General Write)和wen[6](mcause Write)"

elif [ "$1" = "icache" ]; then
	echo "icache:
	1.block_size = 8, inst_num = 2(M), block_num = 4(N);
	valid/tag pieces = 4, data pieces = 8;
	2. index(0-3) for valid/tag
	3. n = 2*index + offset/4(0 or 1) (0-7) for data"

elif [ "$1" = "alu" ]; then
	echo "alu:
	1.arith right shift"

elif [ "$1" = "IFU" ]; then
	echo "IFU:
	1. index和offset在!wen时均取pc
	2. hit与wrong_pred的判定, rmem_quest判定(2S+~hit)
	3. arlen = 1, arsize = 010, arid = 1, araddr % 8
	4. 接收数据状态下rlast与tmp_offset行为(+4,赋值inst), rresp, rid = arid等4判据
	5. pc最终更新行为(j or 4),末态下chech_assert置1
	6. validToIDU判定(1S+~wp)"

elif [ "$1" = "IDU" ]; then
	echo "IDU:
	1. 3个移位指令/CSR指令的imm no-sext
	2. mret, csr = MEPC; ecall, csr = MTVEC
	3. halt态下的fc_disenable = 1;等待lu_c后sq_lu = 0
	4. 末态下的all reset"

elif [ "$1" = "EXU" ]; then
	echo "EXU:
	1. typ[4]与imm, src2顺序
	2. scomp_out计算, overflow涉及两次src1[31]
	3. ecall的dest_csreg为MEPC
	4. pc_jump计算(实际上是否跳转? to pc_i/pc_4/src1_i/srccs?); 
		尤其是Jump_B/J内的顺序; check_quest置位"

elif [ "$1" = "LSU" ]; then
	echo "LSU:
	1. slice切片是否正确
	2. arsize(typ[3:1]), arid = 2
	3. awsize(分typ), awid = 3, wdata是否预先移位, wstrb是否预先移位(typ), wlast = 1
	4. 各类型下wen_reg/wen_csreg取值; ecall写mepc
	5. Wait_Rvalid态rlast; wdata根据不同情况取slice/sext
	6. rresp/bresp, rid = arid/bid = awid, rd判据x4, wt判据x3(少wlast)
	7. rmem_quest判定(2S)"

elif [ "$1" = "CLINT" ]; then
	echo "CLINT:
	1. rlast = 1, rresp = 0"

elif [ "$1" = "miniXbar" ]; then
	echo "miniXbar:
	1. FSM优先级
	2. up->down, CHECK_SLAVE; down->up, SELECT_SLAVE"

elif [ "$1" = "ForwardingCtl" ]; then
	echo "ForwardingCtl:
	1. 4个判据(=, !=0, RegWrite, !dis); cached和origin顺序;
		少2个(=, CSRegWrite)"
	
elif [ "$1" = "StallingCtl" ]; then
	echo "StallingCtl:
	1. 转移1判定(sq_lu, pc!=);
	2. 转移2判定(pre_ld), 同时lu_c = 1"

elif [ "$1" = "Integration" ]; then
	echo "Integration:
	1. RegWrite x 4, CSRegWrite x 1"
fi
