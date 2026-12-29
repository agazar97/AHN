"""Static project checks for F09.5.1a clocks, placement and I/O."""
import re
from pathlib import Path
import xml.etree.ElementTree as ET

root = Path(__file__).resolve().parents[1]
def check(cond, what):
    if not cond:
        raise SystemExit('FAIL '+what)

files = [e.get('path') for e in ET.parse(root/'AHN8_F09_8_3.gprj').findall('.//File')
         if e.get('enable') == '1']
check(len(files)==len(set(files)) and all((root/f).is_file() for f in files), 'project files')
check('rtl/ahn8_psram_pll.v' in files and 'src/gowin_rpll/gowin_rpll.v' not in files,
      'PLL source selection')
print('PASS',len(files),'distinct active project files')
def params(text):
    return dict(re.findall(r'rpll_inst\.(\w+)\s*=\s*([^,;\s]+)',text))
pll=(root/'rtl/ahn8_psram_pll.v').read_text()
cfg=params(pll)
check(cfg==params((root/'src/gowin_rpll/gowin_rpll.v').read_text()) and len(cfg)>20,
      'memory PLL parameters differ from original')
mhz=int(cfg['FCLKIN'].strip('"'))*(int(cfg['FBDIV_SEL'])+1)/(int(cfg['IDIV_SEL'])+1)
check(mhz==81 and cfg['CLKOUTD3_SRC']=='"CLKOUT"' and '.CLKOUTD3(init_clk)' in pll,
      'CLKOUTD3 source')
print('PASS',len(cfg),'matching rPLL parameters, PHY',mhz,'MHz, D3',mhz/3,'MHz')
sdc=(root/'constraints/tang9k_f0951a.sdc').read_text()
edges=re.findall(r'^create_generated_clock -name psram_init -source \[get_pins \{pll/rpll_inst/CLKOUT\}\] -edges \{([0-9 ]+)\} \[get_pins \{pll/rpll_inst/CLKOUTD3\}\]$',sdc,re.M)
check(len(edges)==1 and edges[0].split()==['2','5','8'],'D3 clock edges')
times=[(int(i)-1)*500/mhz for i in edges[0].split()]
print('PASS nominal D3 rise/fall/next rise (ns)',*(round(t,3) for t in times))
cst=(root/'constraints/tang9k_f05.cst').read_text()
check('constraints/tang9k_f05.cst' in files, 'CST not enabled')
check(re.findall(r'^INS_LOC "tmds_reset_s0" (\S+);',cst,re.M)==['R2C40'],'TMDS placement')
for cell in ('cs_memsync_3_s0','dll_rst_s0','ddr_rsti_s0'):
    check('INS_LOC "psram_instance/u_psram_sync/'+cell+'" R18C3;' in cst,cell)
print('PASS requested placement of shared TMDS reset at R2C40 and three PSRAM cells at R18C3')
check(re.findall(r'^CLOCK_LOC "([^"]+)" (\w+) = (\w+);',cst,re.M)==
      [('psram_instance/ddr_rsti','BUFG','SR')],'DDR reset primary network request')
from collections import Counter
vo=(root/'src/psram_memory_interface_hs/psram_memory_interface_hs.vo').read_text()
ports=Counter(re.findall(r'\.(\w+)\(ddr_rsti\)',vo))
check(ports=={'CLEAR':701,'RESET':39,'PRESET':10,'RESETB':2,'F':1},'DDR reset load classification')
print('PASS primary network request for exact 752 reset loads (39 DDR RESET, 2 BSRAM RESETB, 701 CLEAR, 10 PRESET)')

pins={'sd_cs_n':38,'sd_sclk':36,'sd_mosi':37,'sd_miso':39,'sd_activity':81,'pico_rx':57,'pico_tx':56,'debug_tx':17,'debug_rx':18}
used={}
for name,nums in re.findall(r'^IO_LOC "([^"]+)" ([0-9,]+);',cst,re.M):
    for pin in map(int,nums.split(',')):
        check(pin not in used, 'duplicate pin '+str(pin))
        used[pin]=name
for name,pin in pins.items():
    check(used.get(pin)==name, name+' physical location')
    check('IO_PORT "'+name+'" IO_TYPE=LVCMOS'+('18' if pin==81 else '33')+' ' in cst,name+' bank voltage')
check({'rtl/ahn8_input.v','rtl/ahn8_sd_spi.v','rtl/ahn8_sd.v'}<=set(files),'SD RTL missing')
print('PASS SD and input sources and nine non-overlapping pin assignments')
exp_pins={**{f'gpio[{i}]':p for i,p in enumerate((25,26,27,28,29,30,33,34))},
          'i2c_sda':51,'i2c_scl':53}
for name,pin in exp_pins.items():
    check(used.get(pin)==name, name+' physical location')
    check('IO_PORT "'+name+'" IO_TYPE=LVCMOS33 PULL_MODE=NONE DRIVE=4;' in cst,name+' IO settings')
top=(root/'rtl/ahn8_tang9k_f04_top.v').read_text()
check('.ENABLE_EXT_IO(1)' in top,'expansion enabled in production')
check("assign i2c_sda=i2c_low[0]?1'b0:1'bz;" in top and
      "assign i2c_scl=i2c_low[1]?1'b0:1'bz;" in top,'open drain pads')
print('PASS A25 8 GPIO and 2 I2C locations; no pin collisions, 3.3V, open-drain I2C')
check('constraints/tang9k_f0951a.sdc' in files and 'constraints/tang9k_f05.sdc' not in files,
      'direct CDC SDC selection')
for launch in ('core/engine/line_data*','core/mailbox/response_zero*'):
    target='core/mailbox/s_rsp_data*'
    check(f'set_max_delay -from [get_regs {{{launch}}}] -to [get_regs {{{target}}}] 15.000' in sdc,
          'direct CDC max delay '+launch)
    check(f'set_false_path -hold -from [get_regs {{{launch}}}] -to [get_regs {{{target}}}]' in sdc,
          'direct CDC hold exception '+launch)
check('.DIRECT_LINE(1)' in (root/'rtl/ahn8_f03_core.v').read_text(),'direct CDC core binding')
print('PASS direct CDC SDC selected, two explicit bounded data groups with hold exceptions')

for name,pin in {'spi_sck':35,'spi_mosi':40,'spi_miso':41,'spi_cs_n':42}.items():
    check(used.get(pin)==name, name+' physical location')
    check(re.search(r'IO_PORT "'+name+r'"[^;]*IO_TYPE=LVCMOS33',cst),name+' 3.3V IO')
check('rtl/ahn8_spi.v' in files and '.ENABLE_SPI(1)' in top,'SPI production enabled')
print('PASS independent expansion SPI pins, all four 3.3 V')

for name,pin in {'uart_tx':54,'uart_rx':55}.items():
    check(used.get(pin)==name, name+' physical location')
    check(re.search(r'IO_PORT "'+name+r'"[^;]*IO_TYPE=LVCMOS33',cst),name+' 3.3V IO')
check('rtl/ahn8_uart.v' in files and '.ENABLE_UART(1)' in top,'UART production enabled')
print('PASS independent expansion UART pins, both 3.3 V, no shared pins')
