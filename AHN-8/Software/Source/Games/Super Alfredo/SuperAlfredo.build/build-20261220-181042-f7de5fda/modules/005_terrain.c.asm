; AHN-8 C relocatable module
.global c_67726F756E645F726F77
.global c_7465727261696E
.global c_636F696E5F74696C65
.global c_70697473
.global c_706C6174666F726D73
.global c_68656967687473
.extern c_6C6576656C
.extern c_636F6C6C6563746564
.extern c_62726F6B656E
.section .bss
c_70697473:
.space 36
c_706C6174666F726D73:
.space 48
c_68656967687473:
.space 48
.section .text
__module_init:
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0015
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+0],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0016
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+1],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x002D
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+2],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x002E
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+3],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x004D
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+4],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x004E
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+5],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0011
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+6],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0012
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+7],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0026
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+8],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0027
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+9],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0041
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+10],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0042
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+11],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0019
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+12],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x001A
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+13],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0034
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+14],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0035
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+15],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0058
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+16],R0
; C terrain.c:3  {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
    LDI16 RP0,0x0059
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+17],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0013
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+18],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0014
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+19],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x002F
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+20],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0030
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+21],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0053
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+22],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0054
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+23],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0018
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+24],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0019
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+25],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0037
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+26],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0038
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+27],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x005A
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+28],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x005B
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+29],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x001C
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+30],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x001D
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+31],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x003C
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+32],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x003D
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+33],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0061
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+34],R0
; C terrain.c:4  {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
    LDI16 RP0,0x0062
; C terrain.c:2  const uint8_t pits[6][6]={
    LDI R1,0
    ST [c_70697473+35],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0008
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+0],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0010
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+1],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0020
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+2],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0028
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+3],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0038
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+4],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0048
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+5],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0058
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+6],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0068
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+7],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0008
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+8],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0018
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+9],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0020
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+10],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0030
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+11],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0038
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+12],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0050
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+13],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0060
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+14],R0
; C terrain.c:6  {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
    LDI16 RP0,0x0068
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+15],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0008
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+16],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0010
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+17],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0028
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+18],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0030
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+19],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0040
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+20],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0048
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+21],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0060
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+22],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0068
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+23],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0008
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+24],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0010
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+25],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0020
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+26],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0030
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+27],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0040
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+28],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0050
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+29],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0060
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+30],R0
; C terrain.c:7  {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
    LDI16 RP0,0x0068
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+31],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0008
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+32],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0010
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+33],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0020
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+34],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0028
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+35],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0040
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+36],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0048
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+37],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0060
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+38],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0068
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+39],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0008
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+40],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0010
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+41],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0020
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+42],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0028
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+43],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0038
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+44],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0048
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+45],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0058
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+46],R0
; C terrain.c:8  {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
    LDI16 RP0,0x0068
; C terrain.c:5  const uint8_t platforms[6][8]={
    LDI R1,0
    ST [c_706C6174666F726D73+47],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0015
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+0],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0011
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+1],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0013
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+2],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x000F
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+3],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0014
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+4],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0011
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+5],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x000E
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+6],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0014
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+7],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0013
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+8],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x000F
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+9],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0014
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+10],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0011
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+11],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x000E
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+12],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0013
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+13],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0010
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+14],R0
; C terrain.c:10  {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
    LDI16 RP0,0x0015
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+15],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0015
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+16],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0012
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+17],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x000E
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+18],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0013
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+19],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0010
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+20],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0014
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+21],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x000F
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+22],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0012
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+23],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0015
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+24],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0012
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+25],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0010
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+26],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0014
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+27],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0010
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+28],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0011
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+29],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x000E
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+30],R0
; C terrain.c:11  {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
    LDI16 RP0,0x0014
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+31],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0014
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+32],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0011
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+33],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0013
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+34],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x000F
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+35],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0014
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+36],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0010
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+37],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0012
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+38],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x000F
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+39],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0012
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+40],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x000E
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+41],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0011
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+42],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0015
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+43],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x000F
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+44],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0012
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+45],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x000E
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+46],R0
; C terrain.c:12  {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
    LDI16 RP0,0x0014
; C terrain.c:9  const uint8_t heights[6][8]={
    LDI R1,0
    ST [c_68656967687473+47],R0
    RET

c_67726F756E645F726F77:
; C game.h:17  uint8_t ground_row(uint16_t x);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
L_4:
L_5:
; C terrain.c:13  uint8_t ground_row(uint16_t x){uint8_t i,r;if(x>=120)return 26;for(i=0;i<6;i++)if(x==pits[level][i])return 30;r=(level%3
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0078
    CMP16 RP0,RP1
    BLO L_6
; relaxed conditional jump
    LDI16 RP0,0x001A
    LDI R1,0
    JMP L_1
L_6:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_9:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BGE L_11
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,c_70697473
    LD R2,[c_6C6576656C]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_12
; relaxed conditional jump
    LDI16 RP0,0x001E
    LDI R1,0
    JMP L_1
L_12:
L_10:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_9
L_11:
L_8:
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP0,RP2
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI R1,0
    STXI [RP3+3],R0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO L_16
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0024
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_17
L_16:
    LDI16 RP0,0
L_17:
    OR R0,R1
    BEQ L_14
; relaxed conditional jump
    LDI16 RP0,0x0017
    LDI R1,0
    JMP L_1
L_14:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0024
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0028
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_21
L_20:
    LDI16 RP0,0
L_21:
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDI16 RP0,0x0018
    LDI R1,0
    JMP L_1
L_18:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0032
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO L_24
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0038
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_25
L_24:
    LDI16 RP0,0
L_25:
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x0018
    LDI R1,0
    JMP L_1
L_22:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0054
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO L_28
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x005E
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,0
L_29:
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0x0016
    LDI R1,0
    JR L_1
L_26:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x005E
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0064
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_33
L_32:
    LDI16 RP0,0
L_33:
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LDI16 RP0,0x0018
    LDI R1,0
    JR L_1
L_30:
    LDI16 RP0,0x001A
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_7465727261696E:
; C game.h:18  uint8_t terrain(uint16_t x,uint8_t y);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_35:
L_37:
L_38:
L_39:
; C terrain.c:15  uint8_t terrain(uint16_t x,uint8_t y){uint8_t i,a,h;if(y>=ground_row(x))return 1;for(i=0;i<8;i++){a=platforms[level][i];
    LDXI R0,[RP3+2]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_67726F756E645F726F77
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_40
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JMP L_34
L_40:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_43:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_45
    LDI16 RP0,c_706C6174666F726D73
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,c_68656967687473
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDXI R2,[RP3+5]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_51
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+4]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,0
L_52:
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_50
L_49:
    LDI16 RP0,0
L_50:
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    JMP L_34
L_47:
    LDXI R0,[RP3+2]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0003
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_57
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_58
L_57:
    LDI16 RP0,0
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDI16 RP0,c_62726F6B656E
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_56
L_55:
    LDI16 RP0,0
L_56:
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LDI16 RP0,0x0007
    LDI R1,0
    JR L_34
L_53:
L_46:
L_44:
    LDXI R0,[RP3+3]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    MOV16 RP0,RP2
    JMP L_43
L_45:
L_42:
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_34
L_36:
    LDI16 RP0,0
L_34:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_636F696E5F74696C65:
; C game.h:19  uint8_t coin_tile(uint16_t x,uint8_t y);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_60:
L_62:
; C terrain.c:14  uint8_t coin_tile(uint16_t x,uint8_t y){uint8_t i;for(i=0;i<8;i++){if(x==platforms[level][i]+2&&y==heights[level][i]-1&&
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_64:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_66
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,c_706C6174666F726D73
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_72
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_68656967687473
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_73
L_72:
    LDI16 RP0,0
L_73:
    OR R0,R1
    BEQ L_70
; relaxed conditional jump
    LDI16 RP0,c_636F6C6C6563746564
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_71
L_70:
    LDI16 RP0,0
L_71:
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_59
L_68:
L_67:
L_65:
    LDXI R0,[RP3+3]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    MOV16 RP0,RP2
    JMP L_64
L_66:
L_63:
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_59
L_61:
    LDI16 RP0,0
L_59:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
; 16-bit shift and add. Return low product in RP0.
__mul:
    LDI16 RP2,0
__mul_loop:
    SHR R3
    RCR R2
    BCC __mul_next
    ADD16 RP2,RP0
__mul_next:
    ADD16 RP0,RP0
    TEST R3,R3
    BNE __mul_loop
    TEST R2,R2
    BNE __mul_loop
    MOV16 RP0,RP2
    RET
; Unsigned restoring division, with a sign wrapper.
; RP0 = quotient, RP2 = remainder. R7 bit 0 negates the quotient.
; Bit 1 negates the remainder, which follows the dividend's sign.
__sdiv:
    PUSH16 RP3
    LDI R7,0
    TEST R1,R1
    BPL __div_rhs
    NOT R0
    NOT R1
    INC16 RP0
    LDI R7,3
__div_rhs:
    TEST R3,R3
    BPL __div_run
    NOT R2
    NOT R3
    INC16 RP1
    XORI R7,1
    JR __div_run
__udiv:
    PUSH16 RP3
    LDI R7,0
__div_run:
    MOV R6,R2
    OR R6,R3
    BEQ __div_zero
    LDI R6,16
    LDI16 RP2,0
__div_loop:
    ADD16 RP0,RP0
    ADC16 RP2,RP2
    CMP16 RP2,RP1
    BLO __div_next
    SUB16 RP2,RP1
    INC16 RP0
__div_next:
    DEC R6
    BNE __div_loop
    SHR R7
    BCC __div_sign_r
    NOT R0
    NOT R1
    INC16 RP0
__div_sign_r:
    SHR R7
    BCC __div_done
    NOT R4
    NOT R5
    INC16 RP2
__div_done:
    POP16 RP3
    RET
__div_zero:
    HALT
    JR __div_zero
