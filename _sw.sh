if [ "$1" = "nemu" ]; then
	echo "nemu:
	1. ebreak->NEMUTRAP,用s.pc
	2. ecall ->isa_raise_intr(./system/intr.c),行为:写mcause/mepc,跳转(返回)mtvec
	3. mret, 跳转/返回mepc
	4. local-include/reg.h对CSR的定义;
	5. R(0)<-0"

elif [ "$1" = "am" ]; then
	echo "am:
	1. am/include/arch/riscv.h: Context顺序,cse
	2. 	NEMU设备地址：
			SERIAL_PORT     0xa00003f8
			KBD_ADDR        0xa0000060
			RTC_ADDR        0xa0000048
			VGACTL_ADDR  	0xa0000100
			FB_ADDR         0xa1000000

		YSYXOSC设备地址：
			UART_BASE		0x10000000
			KBD_BASE		0x10011000
			CLINT_BASE		0x02000000
			FB_BASE			0x21000000

	3. trap.S: CONTEXT_SIZE, OFFSET顺序cse, 出入栈; mv a0 sp/mv sp a0顺序
	4. cte.c: irq中mepc+4和c_switch顺序; cte_init中mtvec指向; kcontext中mepc/gpr[10]传参
	5. trm.c: heap地址空间, init_uart(LCR,8303), putch/getch(LSR, 2001);_trm_init->init_uart?
	6. linker.ld: ENTRY, mem-size/address, >/AT >"

elif [ "$1" = "klib" ]; then
	echo "klib:
	1. stdio.c: va_start, va_arg, va_end
	2. stdlib.c: addr起始地址, 地址检查"
fi


