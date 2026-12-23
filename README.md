# assigment2-register-analyzer
# Assignment 2: Registers, Addressing Modes, Processor Flags, and Bitwise Operations
# Kira Keller
# Group: it-2604

A. Project Overview
This project is a NASM x86-64 assembly program called register_analyzer.asm written and tested in SASM. The main goal is to see how processor registers store data, how to read values from memory using different addressing modes, how arithmetic changes processor flags, and how bitwise operations work on individual bits.

B. Register Organization

In x86-64 architecture, general-purpose registers (RAX, RBX, RCX, RDX) can be accessed in several sizes: 64-bit (RAX), 32-bit (EAX), 16-bit (AX), and 8-bit (AH and AL).

When I change a smaller part of a register like AL (8 bits) or AX (16 bits), the rest of RAX stays the same. However, when I write a value into EAX (32 bits), the CPU automatically resets the upper 32 bits of RAX to zero. This happens because x86-64 always zero-extends 32-bit results to make execution simpler and faster inside the processor.

Special-purpose registers have their own jobs:
RIP - the instruction pointer that holds the address of the next instruction to run and moves forward automatically.
RFLAGS - stores status flags like ZF, CF, SF, and OF that show what happened after math or logic instructions.
RSP - the stack pointer that points to the top of the stack.
RBP - the base pointer used to keep track of the current stack frame.
CS, DS, SS, ES - segment registers used for code, data, stack, and extra memory segments; in x86-64 programs we do not change them manually.

![RAX Initial](docs/screenshots/01_rax_init.png.png)
![AL Change](docs/screenshots/02_al_change.png.png)
![AX Change](docs/screenshots/03_ax_change.png.png)
![EAX Clear](docs/screenshots/04_eax_clear.png.png)

C. Addressing Modes

Register addressing uses two registers, for example mov rax, rbx, where rbx is the source and rax is the destination.
Immediate addressing puts a constant number directly into a register, for example mov rcx, 100 or mov rdx, 0x1234.
Direct memory addressing reads a value straight from a label, like mov rax, [numbers].
Register indirect addressing first puts the array address into rbx using lea rbx, [numbers], and then reads the value using [rbx].
Based-indexed addressing calculates the address using a base register plus an index multiplied by the element size, like [rbx + rcx*8]. Because every 64-bit integer takes 8 bytes, I multiply the index by 8.
Displacement and indexed addressing adds a fixed byte offset to the base address, such as [rbx + 8] for the second element (20) and [rbx + 32] for the fifth element (50).

![Addressing Modes](docs/screenshots/05_addressing_end.png.png)

D. Processor Flags

ZF (Zero Flag) - set to 1 when the result of an operation is zero.
CF (Carry Flag) - set to 1 when an unsigned calculation produces a carry or a borrow.
SF (Sign Flag) - copies the highest bit of the result, showing if a signed number is negative.
OF (Overflow Flag) - set to 1 when a signed calculation goes outside the allowed range.

Operation: 25 - 25 | Result: 0 | ZF: 1 | CF: 0 | SF: 0 | OF: 0
Operation: 3 - 5 (16-bit) | Result: 0xFFFE | ZF: 0 | CF: 1 | SF: 1 | OF: 0
Operation: 127 + 1 (8-bit) | Result: 0x80 | ZF: 0 | CF: 0 | SF: 1 | OF: 1

The difference between carry and overflow is about how numbers are treated. CF is for unsigned numbers, so 3 - 5 needs a borrow and sets CF to 1. OF is for signed numbers, so adding 1 to the maximum 8-bit positive number 127 turns it into -128 (0x80), which sets OF to 1.

![Zero Flag](docs/screenshots/06_flag_zf.png.png)
![Carry and Sign Flag](docs/screenshots/07_flag_cf_sf.png.png)
![Overflow Flag](docs/screenshots/08_flag_of.png.png)

E. Bitwise Operations

Using bit_a = 0x3C (0011 1100) and bit_b = 0x0F (0000 1111):

AND - compares each pair of bits and sets 1 only if both bits are 1. Result: 0x0C (0000 1100).
OR - sets 1 if at least one of the two bits is 1. Result: 0x3F (0011 1111).
XOR - sets 1 only when the two bits are different. Result: 0x33 (0011 0011).
NOT - flips every single bit from 0 to 1 and from 1 to 0. Result for bit_a: 0xC3 (1100 0011). Unlike AND, OR, and XOR, the NOT instruction does not change any processor flags.

![AND Operation](docs/screenshots/09_bitwise_and.png.png)
![OR Operation](docs/screenshots/10_bitwise_or.png.png)
![XOR Operation](docs/screenshots/11_bitwise_xor.png.png)
![NOT Operation](docs/screenshots/12_bitwise_not.png.png)


F. Instructions to Compile and Run

Open SASM configured for NASM and x64 mode. Load the file src/register_analyzer.asm. Put breakpoints right after the main instructions in each section to check registers, memory, and RFLAGS. Press F5 to run the debugger or use Build and run to execute the program.

G. Reflection

While doing this assignment, I learned how x86-64 registers share space and why writing to a 32-bit register clears the top 32 bits of its 64-bit version. I also practiced finding elements in a 64-bit array using base, index, scale, and byte offsets. Watching RFLAGS in the debugger helped me understand how the CPU detects zero results, borrows, negative signs, and signed overflows, and how bitwise operations change single bits. The hardest part was keeping operand sizes consistent and putting breakpoints immediately after each math instruction so the next command would not overwrite the flags.
