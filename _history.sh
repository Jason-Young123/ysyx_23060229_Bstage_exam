env-1: 	am/scripts/platform/nemu.mk: -defsym=_pmem_start地址
hw-1: 	miniXbar, service_for_IFU与service_for_LSU优先级
sw-1: 	am/src/riscv/nemu/trap.S: addi sp, sp, CONTEXT_SIZE

env-2:	nemu/scripts/native.mk少一行include
hw-2:	LSU, awsize全为010
sw-2:	nemu/src/isa/riscv32/inst.c: ecall实现


others:
1. am/scripts/platform/riscv32e-ysyxsoc: -march
2. am/src/riscv/nemu/cte.c: irq_handler中EVENT类型顺序
3. Register, 0寄存器写入


final:
env-3:	am/scripts/platform/ysyxsoc.mk: IMAGE由.bin改为了.elf文件
hw-3:	miniXbar, Initial态rmem_quest_LSU到来后仍为IFU服务
sw-3:	nemu/src/memory/paddr.c, pmem_read中地址未做guest_to_host转化
