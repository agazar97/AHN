; AHN-8 C relocatable module
.global c_6578
.global c_6579
.global c_657678
.global c_657679
.global c_6C696665
.global c_6D6174657269616C
.global c_637572736F72
.section .bss
c_6578:
.space 32
c_6579:
.space 32
c_657678:
.space 32
c_657679:
.space 32
c_6C696665:
.space 16
c_6D6174657269616C:
.space 16
c_637572736F72:
.space 1
.section .text
__module_init:
    RET
__frame_fault:
    HALT
    JR __frame_fault
