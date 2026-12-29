from pathlib import Path
import re
r=Path(__file__).resolve().parents[1]
def read(n):return (r/n).read_text()
m=read('rtl/ahn8_mmu.v')
for a in range(65536):
 assert ((a>>3)==0x1f60)==(0xfb00<=a<=0xfb07)
assert "ENABLE_UART&&req_addr[15:3]==13'h1F60" in m
assert '.commit(local_commit&&region==UART)' in m
assert '.read_capture(state==CAPTURE&&region==UART&&!write_latched)' in m
assert '{8{(region==UART)}} & ~uart_rdata' in m
assert 'UART=14' in m and 'SPI=13' in m
for n in ('ahn8_mmu','ahn8_memory_system','ahn8_f03_core'):
 s=read('rtl/'+n+'.v');assert 'ENABLE_UART=0' in s
 assert 'input wire uart_rx, output wire uart_tx' in s
for n in ('ahn8_memory_system','ahn8_f03_core','ahn8_tang9k_f04_top'):
 s=read('rtl/'+n+'.v');assert '.uart_rx(uart_rx),.uart_tx(uart_tx)' in s
 assert ('.ENABLE_UART(1)' if n.endswith('_top') else '.ENABLE_UART(ENABLE_UART)') in s
u=read('rtl/ahn8_uart.v')
assert 'rx_meta<=rx;rx_sync<=rx_meta;' in u
assert 'wire pop=commit&&!write&&addr==5&&pop_capture;' in u
assert 'if(read_capture&&addr==5)pop_capture<=rx_full;' in u
assert len(re.findall(r'always @\(posedge clk\)',u))==1
assert not re.search(r'posedge (?!clk)',u)
assert 'wire [53:0] dsp_a={13\'b0,rx_count,1\'b0,tx_count};' in u
assert 'wire [53:0] dsp_b={13\'b0,20\'hfffff,1\'b0,20\'hfffff};' in u
# Guard isolation proof: each 20-bit lane sum is at most 2^21-2.
# Its carry occupies only its own guard bit, never the next lane.
M=(1<<20)-1
for n in range(1<<20):
 assert (n+M)&M==(n-1)&M
 assert n+M<1<<21
print('PASS 65536-address decode, enable cascade, commit/capture, CDC structure, 1048576 decrement values and lane carry isolation')
