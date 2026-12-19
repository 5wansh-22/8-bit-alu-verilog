# 8-bit Verilog ALU

A combinational ALU with two 8-bit operands, a 4-bit selector and four status flags. All 1,048,576 binary input combinations passed the [self-checking simulation](verification.txt).

## Operation map

| Selector | Operation | Carry |
|---|---|---|
| 0000 / 0001 | A + B / A − B | Carry out / borrow |
| 0010 / 0011 | Increment / decrement A | Carry out / borrow |
| 0100 / 0101 / 0110 | AND / OR / XOR | 0 |
| 0111 | Complement A | 0 |
| 1000 / 1001 / 1010 | NAND / NOR / XNOR | 0 |
| 1011 | Shift A left by one | A[7] |
| 1100 / 1101 | Logical / arithmetic right shift by one | A[0] |
| 1110 / 1111 | A equals B / A greater than B (unsigned) | 0 |

Zero indicates an all-zero result. Sign copies bit 7. Overflow indicates a signed arithmetic result outside −128 through 127 and stays low for other operations.

## Reproduce the checks

Run with Icarus Verilog from the repository root.

~~~sh
iverilog -s alu_verify -o verify.out alu.v alu_verify.v
vvp verify.out
~~~

The checker compares the result and all four flags against an integer reference for each input. A useful test is A = 255. Logical right shift yields 127, while arithmetic right shift retains the sign bit and yields 255. Both shifts set Carry.

For an interactive trace, use GTKWave.

~~~sh
iverilog -s alu_tb -o alu.out alu.v alu_tb.v
vvp alu.out
gtkwave alu.vcd
~~~
## Simulation Waveforms

The following GTKWave simulation demonstrates all 16 ALU
operations along with Zero, Sign, Carry and Overflow flags.
<img width="1920" height="1200" alt="image" src="https://github.com/user-attachments/assets/de3273ef-6fb3-4425-be24-506ed5f4a562" />

