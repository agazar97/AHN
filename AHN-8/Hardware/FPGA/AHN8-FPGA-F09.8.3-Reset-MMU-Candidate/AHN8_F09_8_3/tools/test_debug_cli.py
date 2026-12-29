import binascii
import unittest
from unittest.mock import patch
from ahn8_debug import encode, response, identify, show_status, set_execution, single_step, step_status, decode_registers, show_registers, read_memory_byte, memory_range, write_memory_byte, write_register, register_write_args, query, supports_breakpoint, breakpoint_status, configure_breakpoint, show_breakpoint
from ahn8_debug import supports_reset_mmu, read_mmu, show_mmu, warm_reset
class Port:
    def __init__(self, data):
        self.data = bytearray(data)
    def read(self, n):
        out = self.data[:n]
        del self.data[:n]
        return bytes(out)
def reply(command, seq, payload):
    p = bytearray(encode(command, seq, payload))
    p[3] |= 128
    p[-2:] = binascii.crc_hqx(p[2:-2], 0xffff).to_bytes(2, "little")
    return bytes(p)
class Tests(unittest.TestCase):
    def test_reset_mmu(self):
        self.assertFalse(supports_reset_mmu(b"AHN8"+bytes([9,8,2,255,128])))
        self.assertTrue(supports_reset_mmu(b"AHN8"+bytes([9,8,3,255,128])))
        for flags in range(8):
            with patch("ahn8_debug.query",return_value=bytes([0xab,flags])) as q:
                state=read_mmu(None,9)
                self.assertEqual(state,{"bank":171,"overlay":bool(flags&1),"reset_phase":flags>>1})
                self.assertIn("0xAB",show_mmu(state))
                q.assert_called_once_with(None,0x12,9)
        for bad in (b"",b"\x00",b"\x00\x08"):
            with patch("ahn8_debug.query",return_value=bad):
                with self.assertRaises(RuntimeError):read_mmu(None,0)
        with patch("ahn8_debug.query",side_effect=[b"",b"\x11\x03",b"\x00\x04",b"\x00\x06",b"\xc1"]) as q:
            self.assertEqual(warm_reset(None,255),({"bank":0,"overlay":False,"reset_phase":3},3))
            self.assertEqual(q.call_args_list[0].args,(None,5,255,b"\x00"))
            self.assertEqual(q.call_args_list[0].kwargs,{"attempts":1})
            self.assertEqual([c.args[1] for c in q.call_args_list],[5,18,18,18,11])
        for failure in (TimeoutError(),RuntimeError()):
            with patch("ahn8_debug.query",side_effect=failure) as q:
                with self.assertRaises(RuntimeError):warm_reset(None,0)
                self.assertEqual(q.call_count,1)
        for side in ([b"",b"\x00\x00"],[b"",b"\x01\x06",b"\xc1"],[b"",b"\x00\x06",b"\x01"]):
            with patch("ahn8_debug.query",side_effect=side):
                with self.assertRaises(RuntimeError):warm_reset(None,0)
        with patch("ahn8_debug.query",side_effect=[b"",b"\x00\x02"]) as q:
            with self.assertRaises(TimeoutError):warm_reset(None,0,timeout=0)
            self.assertEqual(q.call_count,2)

    def test_breakpoint_commands(self):
        self.assertFalse(supports_breakpoint(b"AHN8"+bytes([9,5,0,255,128])))
        self.assertTrue(supports_breakpoint(b"AHN8"+bytes([9,8,2,255,128])))
        for state in (0,1,2):
            with patch("ahn8_debug.query",return_value=bytes([state,0x34,0x12])) as q:
                info=breakpoint_status(None,15)
                self.assertEqual(info,{"address":0x1234,"armed":state==1,"hit":state==2})
                q.assert_called_once_with(None,0x11,15)
                self.assertIn("0x1234",show_breakpoint(info))
        for bad in (b"",b"\x03\x34\x12",b"\x04\x34\x12"):
            with patch("ahn8_debug.query",return_value=bad):
                with self.assertRaises(RuntimeError):breakpoint_status(None,0)
        with patch("ahn8_debug.query",side_effect=[b"",b"\x01\xef\xbe"]) as q:
            self.assertTrue(configure_breakpoint(None,0xbeef,True,255)["armed"])
            self.assertEqual(q.call_args_list[0].args,(None,0x0a,255,b"\x01\xef\xbe"))
            self.assertEqual(q.call_args_list[1].args,(None,0x11,0))
        with patch("ahn8_debug.query",side_effect=[b"",b"\x00\x00\x00"]):
            self.assertFalse(configure_breakpoint(None,0,False,0)["armed"])
        with patch("ahn8_debug.query",side_effect=[b"",b"\x00\x34\x12"]):
            with self.assertRaises(RuntimeError):configure_breakpoint(None,0x1234,True,0)
        with patch("ahn8_debug.query") as q:
            for a in (-1,65536):
                with self.assertRaises(ValueError):configure_breakpoint(None,a,True,0)
            q.assert_not_called()
    def test_breakpoint_resume(self):
        # Breakpoint can be hit before the first STATUS poll.
        with patch("ahn8_debug.query",side_effect=[b"",b"\xc1",b"\x02\x34\x12"]) as q:
            status,seq=set_execution(None,False,10,allow_breakpoint=True)
            self.assertEqual((status,seq),(b"\xc1",12))
            self.assertEqual(q.call_args_list[2].args,(None,0x11,12))
        with patch("ahn8_debug.query",side_effect=[b"",b"\x01"]):
            self.assertEqual(set_execution(None,False,10,allow_breakpoint=True),(b"\x01",11))

    def test_vectors(self):
        self.assertEqual(binascii.crc_hqx(b"123456789", 0xffff), 0x29b1)
        self.assertEqual(encode(1, 0).hex(), "55aa0101000000"+binascii.crc_hqx(bytes.fromhex("0101000000"),65535).to_bytes(2,"little").hex())
        self.assertIn("F09.0.1", identify(b"AHN8"+bytes([9,0,1,3,128])))
        self.assertIn("F09.0.2", identify(b"AHN8"+bytes([9,0,2,3,128])))
        self.assertIn("guest HALT", show_status(b"\x19"))
    def test_control(self):
        self.assertIn("F09.1.0", identify(b"AHN8"+bytes([9,1,0,7,128])))
        self.assertIn("debug halted=True", show_status(b"\xc1"))
        with patch("ahn8_debug.query", side_effect=[b"", b"\x41", b"\xc1"]) as q:
            self.assertEqual(set_execution(None, True, 254), (b"\xc1", 0))
            self.assertEqual([x.args[1:] for x in q.call_args_list], [(2,254),(11,255),(11,0)])
        with patch("ahn8_debug.query", side_effect=[b"", b"\x11"]):
            self.assertEqual(set_execution(None, False, 3), (b"\x11", 4))
        with patch("ahn8_debug.query", side_effect=[b"", b"\x42"]):
            with self.assertRaises(RuntimeError):
                set_execution(None, True, 0)
        with patch("ahn8_debug.query", side_effect=[b"", b"\x41"]):
            with self.assertRaises(TimeoutError):
                set_execution(None, True, 0, timeout=0)
    def test_step(self):
        self.assertIn("F09.2.0", identify(b"AHN8"+bytes([9,2,0,15,128])))
        with patch("ahn8_debug.query", side_effect=[b"\xff\x00", b"", b"\x00\x01", b"\x00\x02", b"\xc1"]) as q:
            self.assertEqual(single_step(None, 1), (b"\xc1",4))
            self.assertEqual([x.args[1:] for x in q.call_args_list], [(12,1),(4,255),(12,2),(12,3),(11,4)])
        with patch("ahn8_debug.query", side_effect=[b"\x01\x01"]) as q:
            with self.assertRaises(RuntimeError): single_step(None, 0)
            self.assertEqual(q.call_count,1)
        with patch("ahn8_debug.query", side_effect=[b"\x01\x00", TimeoutError()]) as q:
            with self.assertRaises(TimeoutError): single_step(None, 0)
            self.assertEqual(q.call_count,2)
        with patch("ahn8_debug.query", side_effect=[b"\x01\x02", b"", b"\x02\x03"]):
            with self.assertRaises(RuntimeError): single_step(None, 0)
        with patch("ahn8_debug.query", side_effect=[b"\x01\x02", b"", b"\x03\x02"]):
            with self.assertRaises(RuntimeError): single_step(None, 0)
    def test_registers(self):
        self.assertIn("F09.3.0", identify(b"AHN8"+bytes([9,3,0,31,128])))
        data=bytes.fromhex("f01130a55a8012febc9a37e13501")
        r=decode_registers(data)
        self.assertEqual(r, {"r":[240,17,48,165,90,128,18,254],"pc":0x9abc,"sp":0xe137,"flags":21,"mode":1})
        self.assertIn("R7=FE", show_registers(data))
        self.assertIn("PC=9ABC SP=E137", show_registers(data))
        self.assertIn("Z=1 C=0 N=1 V=0 I=1", show_registers(data))
        for bad in (data[:-1], data[:-1]+b"\x00", data[:12]+b"\xb5\x01"):
            with self.assertRaises(RuntimeError):decode_registers(bad)
    def test_memory(self):
        self.assertIn("F09.4.0", identify(b"AHN8"+bytes([9,4,0,63,128])))
        with patch("ahn8_debug.query", return_value=b"\xab") as q:
            self.assertEqual(read_memory_byte(None, 0x765432, 255), 0xab)
            q.assert_called_once_with(None, 14, 255, b"\x32\x54\x76")
        for addr, count in [(-1,1),(0x800000,1),(0x7fffff,2),(0,0),(0,4097)]:
            with self.assertRaises(ValueError): memory_range(addr,count)
        with patch("ahn8_debug.query", return_value=b"") as q:
            with self.assertRaises(RuntimeError): read_memory_byte(None,0,0)
            with self.assertRaises(ValueError): read_memory_byte(None,0x800000,0)
            self.assertEqual(q.call_count,1)
    def test_write_memory(self):
        self.assertIn("F09.4.1", identify(b"AHN8"+bytes([9,4,1,127,128])))
        with patch("ahn8_debug.query", side_effect=[b"", b"\xa5"]) as q:
            self.assertEqual(write_memory_byte(None, 0x765432, 0xa5, 255), 0xa5)
            self.assertEqual(q.call_args_list[0].args, (None,15,255,b"\x32\x54\x76\xa5"))
            self.assertEqual(q.call_args_list[0].kwargs, {"attempts":1})
            self.assertEqual(q.call_args_list[1].args, (None,14,0,b"\x32\x54\x76"))
        for bad in (TimeoutError("timeout"), RuntimeError("FPGA returned status 9"), b"\x00"):
            with patch("ahn8_debug.query", side_effect=[bad]) as q:
                with self.assertRaises(RuntimeError): write_memory_byte(None,0,0x55,0)
                self.assertEqual(q.call_count,1)
        for result in (b"\x54",TimeoutError("timeout")):
            with patch("ahn8_debug.query", side_effect=[b"",result]) as q:
                with self.assertRaises(RuntimeError): write_memory_byte(None,0,0x55,0)
                self.assertEqual(q.call_count,2)
        with patch("ahn8_debug.query") as q:
            for a,v in ((-1,0),(0x800000,0),(0,-1),(0,256)):
                with self.assertRaises(ValueError): write_memory_byte(None,a,v,0)
            q.assert_not_called()
        from unittest.mock import Mock
        port=Mock()
        with patch("ahn8_debug.response", side_effect=TimeoutError()) as r:
            with self.assertRaises(TimeoutError): query(port,15,0,b"\0\0\0\0")
            self.assertEqual(port.write.call_count,1)
            self.assertEqual(r.call_count,1)
    def test_write_register(self):
        self.assertIn("F09.5.0", identify(b"AHN8"+bytes([9,5,0,255,128])))
        data=bytes.fromhex("f01130a55a8012febc9a37e13501")
        for idx,name,value in ((0,"r0",240),(7,"R7",254),(8,"PC",0x9abc),(9,"SP",0xe137),(10,"FLAGS",21)):
            with patch("ahn8_debug.query", side_effect=[b"",data]) as q:
                self.assertEqual(write_register(None,name,value,255),value)
                self.assertEqual(q.call_args_list[0].args,(None,16,255,value.to_bytes(2,"little")+bytes((idx,))))
                self.assertEqual(q.call_args_list[0].kwargs,{"attempts":1})
                self.assertEqual(q.call_args_list[1].args,(None,13,0))
        for name,value in (("R8",0),("R0",256),("PC",65536),("SP",-1),("FLAGS",32)):
            with patch("ahn8_debug.query") as q:
                with self.assertRaises(ValueError):write_register(None,name,value,0)
                q.assert_not_called()
        for result in (TimeoutError(), RuntimeError("status 8"), b"x"):
            with patch("ahn8_debug.query", side_effect=[result]) as q:
                with self.assertRaises(RuntimeError):write_register(None,"R0",0,0)
                self.assertEqual(q.call_count,1)
        for result in (data, data[:-1]+b"\x00", TimeoutError()):
            with patch("ahn8_debug.query", side_effect=[b"",result]) as q:
                with self.assertRaises(RuntimeError):write_register(None,"R0",0,0)
                self.assertEqual(q.call_count,2)
        from unittest.mock import Mock
        port=Mock()
        with patch("ahn8_debug.response", side_effect=TimeoutError()) as r:
            with self.assertRaises(TimeoutError):query(port,16,0,b"\x00\x00\x00")
            self.assertEqual(port.write.call_count,1)
    def test_sync_crc_sequence(self):
        bad = bytearray(reply(1, 7, b"\x00bad"));bad[-1]^=1
        data = b"\x01\x55"+bytes(bad)+reply(1, 6, b"\x00old")+reply(1, 7, b"\x00good")
        self.assertEqual(response(Port(data), 1, 7), b"good")
    def test_error(self):
        with self.assertRaises(RuntimeError):
            response(Port(reply(2, 1, b"\x06")), 2, 1)
    def test_timeout(self):
        with self.assertRaises(TimeoutError):
            response(Port(b""), 1, 1, timeout=.01)
if __name__=="__main__":
    unittest.main()
