isa:
	1. crosscp: riscv64-linux-gnu-
	2. referenced: am/include/arch/riscv.h

platform:
	1. nemu - 8src, am/src/platform/nemu; cflags include </include
		ysyxsoc - 13src, am/src/riscv/ysyxsoc; cflags include </include
		不同linker.ld

root:
	1. general include isa & platform
	2. riscv32e-nemu - 4src, arch:rv32em_zicsr, referenced: am/src/riscv/riscv.h
		riscv32e-ysyxsoc - 5src, arch:rv32e_zicsr_zifencei
	
