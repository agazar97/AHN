namespace Ahn8.Compiler;

internal sealed partial class Generator
{
    private void Runtime(string text)
    {
        foreach (string row in text.Split('\n')) Raw(row.TrimEnd());
    }

    private const string Multiply = """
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
        """;

    private const string Divide = """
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
        """;
}
