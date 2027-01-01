# Module 1 – Exploring RISC-V Architecture and GNU Development Tools

---

## **1. Learning Outcomes**

The first day introduced the RISC-V architecture and the software tools required to develop and test programs for a RISC-V processor.

By the end of these exercises, I explored the following concepts:

- Understand the relationship between an ISA and processor hardware.
- Study the architecture and design approach followed by RISC-V.
- Identify the differences between base instruction sets and optional extensions.
- Learn how GNU development tools convert C programs into target machine code.
- Perform native compilation and cross-compilation using GCC.
- Examine generated assembly instructions and executable files.
- Execute compiled RISC-V applications using the Spike simulator.
- Study binary representation of 64-bit signed and unsigned numbers.
- Verify integer boundaries through practical C programming exercises.

---

# **Module 1 – Introduction to RISC-V Architecture **

## **2. Understanding Instruction Set Architecture**

An Instruction Set Architecture (ISA) defines the set of rules that connects software instructions with processor hardware. It acts as a communication interface that allows application programs to run on a compatible processor.

The ISA describes several important processor features:

- Available registers and their organization.
- Supported instruction operations.
- Data formats and operand sizes.
- Memory access instructions.
- Branching and program-control operations.
- Exception handling and privilege levels.

The ISA defines the functionality visible to software, whereas the internal processor design determines how those operations are carried out.

## **3. Overview of RISC-V**

RISC-V is an open Instruction Set Architecture developed around Reduced Instruction Set Computer principles. Its design provides flexibility for building processors with different performance and complexity requirements.

Important characteristics include:

- **Open Architecture:** The specifications are publicly available, allowing organizations and developers to create compatible processor implementations without paying an ISA licensing fee.
- **Flexible Structure:** Its base instruction set can be extended with additional instruction groups.
- **Wide Applications:** RISC-V can be used in embedded controllers, educational platforms, and advanced computing systems.
- **Implementation Freedom:** Hardware designers can develop different processor architectures while following the same instruction-set specification.

RISC-V should be understood as an architecture specification rather than a single physical processor.

## **4. RISC-V Base Architecture and Extensions**

RISC-V uses a modular instruction structure. A processor begins with a base instruction set and can support additional extensions depending on its intended application.

For example, `RV64IMAFD` identifies a 64-bit RISC-V implementation supporting the following instruction groups.

| Extension | Description | Main Function |
|---|---|---|
| RV64I | 64-bit Integer Base | Basic arithmetic, logical and memory operations |
| M | Multiply and Divide | Integer multiplication and division |
| A | Atomic Operations | Synchronization and atomic memory access |
| F | Single Precision Floating Point | 32-bit floating-point calculations |
| D | Double Precision Floating Point | 64-bit floating-point calculations |
| C | Compressed Instructions | Smaller instruction encodings |

### **RV64I Architecture Details**

- `RV` represents the RISC-V architecture.
- `64` specifies a 64-bit integer register width.
- `I` represents the standard integer instruction set.
- The architecture contains 32 general-purpose integer registers.
- These registers are identified as `x0` to `x31`.
- Register `x0` always returns zero and cannot store another value.

### **Understanding RV64GC**

`RV64GC` is commonly used to describe a general-purpose 64-bit RISC-V configuration with the compressed instruction extension.

The letter `G` represents a standard combination of general-purpose extensions, including integer multiplication/division, atomic operations, and floating-point functionality.

## **5. Difference Between ISA and Microarchitecture**

Although these terms are related, they describe different aspects of a processor.

| Instruction Set Architecture | Microarchitecture |
|---|---|
| Defines the processor's software interface | Defines the internal processor structure |
| Specifies supported instructions | Specifies execution units and pipelines |
| Describes registers and instruction behavior | Describes caches and control mechanisms |
| Determines software compatibility | Determines implementation characteristics |
| Can be shared by different processor designs | Can vary between implementations |

A single ISA can be implemented by several processors with completely different internal organizations.

## **6. Relationship Between Software and Hardware**

Computer systems contain multiple software and hardware layers that work together to execute applications.

**Application Layer**

Contains programs used by end users, such as text editors, browsers, and other applications.

**System Software Layer**

Includes the operating system and supporting runtime services. It manages resources such as memory, files, and input/output operations.

**Translation Tools**

Compilers and assemblers convert programming languages into instructions that the processor can understand.

**Hardware Layer**

Contains the processor and other physical components responsible for executing machine instructions.

The software communicates with hardware through the instruction set supported by the processor.

## **7. Program Translation and Hardware Implementation**

A C application passes through several development stages before it can execute on a target processor.

### **Software Compilation Flow**

```text
       C Source Program
              |
              v
        GNU Compiler
              |
              v
      Assembly Translation
              |
              v
        Assembler Stage
              |
              v
          Linker
              |
              v
       RISC-V Executable
              |
              v
     Spike / RISC-V CPU
```

### **Hardware Design Flow**

The physical implementation of a processor follows a different development process.

```text
       RTL Design
           |
           v
      Logic Synthesis
           |
           v
     Gate-Level Netlist
           |
           v
      Physical Design
           |
           v
       Final GDSII
           |
           v
     Fabricated Chip
```

The software compilation process generates instructions for a processor, while the RTL design process creates the hardware implementation itself.

---

# **Module 2 – Working with GNU RISC-V Development Tools (`RV-D1SK2`)**

## **8. Introduction to GNU Toolchain**

The GNU Compiler Toolchain provides the utilities required to compile, assemble, link, and inspect programs.

In this practical session, I worked with native GCC and the RISC-V cross-compilation environment.

| Development Tool | Application |
|---|---|
| GCC | Compiles programs for the host system |
| RISC-V GCC | Produces executable code for RISC-V processors |
| Assembler | Translates assembly instructions into machine code |
| Linker | Combines program sections and resolves references |
| RISC-V Objdump | Displays assembly instructions and binary information |
| Spike | Simulates the execution of a RISC-V processor |
| Proxy Kernel (`pk`) | Provides an execution environment for supported RISC-V applications |

A cross-compiler operates on one computer but generates instructions intended for another processor architecture.

## **9. Practical Exercise 1 – Calculate the Sum of Numbers**

The first programming exercise was designed to calculate the total of consecutive integers starting from 1 and ending at 100.

### **Program File: `sum1ton.c`**

```c
#include <stdio.h>

int main(void) {
    int i;
    int sum = 0;
    int n = 100;

    for (i = 1; i <= n; i++) {
        sum = sum + i;
    }

    printf("Sum of numbers from 1 to %d is %d\n", n, sum);

    return 0;
}
```

**Expected Result**

```text
Sum of numbers from 1 to 100 is 5050
```

### **Step 1 – Host Compilation**

First, the program was compiled using the native GCC compiler.

```bash
gcc sum1ton.c -o sum1ton_native
./sum1ton_native
```

This execution verifies the program's logic using the host computer.

### **Step 2 – Generate RISC-V Executable**

The following command was used to compile the source code for a 64-bit RISC-V target.

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o sum1ton.o sum1ton.c
```

**Compiler option details:**

- `-O1` enables basic optimization.
- `-mabi=lp64` selects the 64-bit integer, pointer, and long ABI convention.
- `-march=rv64i` specifies the 64-bit base integer architecture.
- `-o` specifies the generated file name.

The `.o` extension is only a filename convention. Since the command does not contain `-c`, the compiler normally produces a linked executable.

### **Step 3 – View the Generated Instructions**

To examine the instructions generated by the cross-compiler, I used:

```bash
riscv64-unknown-elf-objdump -d sum1ton.o | less
```

The following steps help locate the main function:

1. Execute the disassembly command.
2. Enter `/main` in the terminal viewer.
3. Press Enter to locate the main function.
4. Examine the assembly instructions.
5. Press `q` to close the viewer.

**Some commonly observed RISC-V instructions:**

| Instruction | Function |
|---|---|
| `addi` | Performs addition with an immediate value |
| `add` | Adds two register values |
| `li` | Loads an immediate value using a pseudo-instruction |
| `mv` | Copies a register value |
| `beq` | Branches when two registers are equal |
| `bne` | Branches when two registers are not equal |
| `jal` | Performs a jump and stores the return address |
| `ret` | Returns from a function |
| `ld` | Loads a 64-bit value from memory |
| `sd` | Stores a 64-bit value into memory |

The generated assembly may differ depending on compiler settings and optimization.

### **Step 4 – Run the Application in Spike**

After successful cross-compilation, the executable was tested using the Spike simulator.

```bash
spike pk sum1ton.o
```

**Expected Output**

```text
Sum of numbers from 1 to 100 is 5050
```

Spike provides a simulated RISC-V execution environment. The proxy kernel supports the system calls required by many example applications compiled with the RISC-V embedded toolchain.

### **Step 5 – Examine Execution in Debug Mode**

Spike also provides an interactive debugging facility.

```bash
spike -d pk sum1ton.o
```

Some useful debugger commands are:

```text
until pc 0 <main_address>
reg 0 a0
```

**Command explanation:**

- `until pc 0`: Continues execution until the specified program counter is reached on hart 0.
- `reg 0 a0`: Displays the contents of register `a0` for hart 0.
- Pressing Enter allows the program to advance one instruction at a time.

The actual address of `main` should be obtained from the disassembly output.

## **10. Practical Exercise 2 – Division of a Three-Digit Number**

The next exercise demonstrates user input, conditional checking, and floating-point division in C.

### **Program File: `divide.c`**

```c
#include <stdio.h>

int main(void) {
    int num;
    float result;

    printf("Enter a three-digit number: ");
    scanf("%d", &num);

    if (num >= 100 && num <= 999) {
        result = num / 2.0f;

        printf("Result = %.2f\n", result);
    }
    else {
        printf("Please enter a valid three-digit number.\n");
    }

    return 0;
}
```

### **Native Compilation**

```bash
gcc divide.c -o divide_native
./divide_native
```

**Sample Execution**

```text
Enter a three-digit number: 456
Result = 228.00
```

### **RISC-V Compilation and Execution**

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o divide_riscv divide.c
```

Run the generated application:

```bash
spike pk divide_riscv
```

**Sample Output**

```text
Enter a three-digit number: 456
Result = 228.00
```

This exercise demonstrates how a C application can be compiled for a RISC-V target and executed using an instruction-set simulator. Floating-point software support depends on the selected compiler runtime and libraries.

---

# **Module 3 – Exploring 64-Bit Integer Representation (`RV-D1SK3`)**

## **11. Fundamentals of Binary Data Representation**

Digital processors represent information using binary digits. Each binary digit is called a bit and can contain either zero or one.

For a 64-bit RISC-V processor, the following units are important:

| Data Unit | Number of Bits |
|---|---:|
| Bit | 1 |
| Byte | 8 |
| Word | 32 |
| Doubleword | 64 |

A 64-bit value contains 64 individual binary positions, numbered from 0 to 63.

Two important terms are:

- **Least Significant Bit (LSB):** The rightmost bit, identified as bit 0.
- **Most Significant Bit (MSB):** The leftmost bit, identified as bit 63.

The position of each bit determines its contribution to the final decimal value.

## **12. Unsigned 64-Bit Number Representation (`RV_D1SK3_L1`)**

Unsigned integer representation is used when a value does not require a negative range.

All 64 bits contribute positive binary weights.

The mathematical expression is:

\[
N=\sum_{i=0}^{63}b_i \times 2^i
\]

Here, \(b_i\) represents an individual binary digit.

**Unsigned 64-bit range**

| Property | Value |
|---|---|
| Minimum | 0 |
| Maximum | \(2^{64}-1\) |
| Maximum decimal | 18446744073709551615 |
| Maximum hexadecimal | `0xFFFFFFFFFFFFFFFF` |

In C programming, the following data type can be used:

```c
unsigned long long int
```

To display its value, use:

```c
%llu
```

## **13. Signed 64-Bit Number Representation (`RV_D1SK3_L2`)**

Signed integers are capable of representing both positive and negative values.

RISC-V uses the two's-complement method for signed integer representation.

In this system, the highest-order bit represents the negative weight, while the remaining bits represent positive weights.

The mathematical representation is:

\[
N=-b_{63}\times2^{63}+\sum_{i=0}^{62}b_i\times2^i
\]

**Signed 64-bit range**

| Property | Value |
|---|---|
| Minimum | \(-2^{63}\) |
| Maximum | \(2^{63}-1\) |
| Minimum decimal | -9223372036854775808 |
| Maximum decimal | 9223372036854775807 |
| Minimum hexadecimal pattern | `0x8000000000000000` |
| Maximum hexadecimal pattern | `0x7FFFFFFFFFFFFFFF` |

C provides the following commonly used type:

```c
long long int
```

Its corresponding output format specifier is:

```c
%lld
```

## **14. Working Principle of Two's Complement**

Two's complement is the standard representation used for signed integers in RISC-V.

The negative equivalent of a positive binary number can be obtained through these operations:

1. Write the binary representation of the positive number.
2. Reverse all binary digits, changing zeros into ones and ones into zeros.
3. Add one to the resulting binary number.

This approach makes arithmetic operations more convenient because addition and subtraction can use the same fundamental binary arithmetic hardware.

---

# **Module 4 – Practical Verification of 64-Bit Integer Limits (`RV_D1SK3_L3`)**

## **15. Practical Exercise 1 – Determine the Unsigned Integer Maximum**

This program uses the standard C library to obtain the largest value supported by the `unsigned long long` data type.

### **Program File: `unsigned64.c`**

```c
#include <stdio.h>
#include <limits.h>

int main(void) {

    unsigned long long int max = ULLONG_MAX;

    printf("Highest number represented by unsigned long long int is %llu\n", max);

    return 0;
}
```

**Expected Output**

```text
Highest number represented by unsigned long long int is 18446744073709551615
```

The `ULLONG_MAX` constant is defined in the `<limits.h>` header and provides the maximum value of the unsigned long long data type.

## **16. Practical Exercise 2 – Determine Signed Integer Boundaries**

This program identifies the maximum and minimum values supported by the signed `long long` data type.

### **Program File: `signed64.c`**

```c
#include <stdio.h>
#include <limits.h>

int main(void) {

    long long int max = LLONG_MAX;
    long long int min = LLONG_MIN;

    printf("Highest number represented by long long int is %lld\n", max);

    printf("Lowest number represented by long long int is %lld\n", min);

    return 0;
}
```

**Expected Output**

```text
Highest number represented by long long int is 9223372036854775807
Lowest number represented by long long int is -9223372036854775808
```

These results apply to systems where the `long long` data type is 64 bits.

## **17. Building and Testing the Integer Programs**

The integer-limit programs were prepared for both the native system and the RISC-V target.

### **Native GCC Commands**

Compile and execute the unsigned integer program:

```bash
gcc unsigned64.c -o unsigned64_native
./unsigned64_native
```

Compile and execute the signed integer program:

```bash
gcc signed64.c -o signed64_native
./signed64_native
```

### **RISC-V Cross-Compilation**

Generate the RISC-V executable files:

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o unsigned64_riscv unsigned64.c
```

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o signed64_riscv signed64.c
```

### **Execution Using Spike**

```bash
spike pk unsigned64_riscv
```

```bash
spike pk signed64_riscv
```

The simulator should display the same integer boundary values as the native execution, assuming the required target runtime libraries are available.

## **18. Observations on 64-Bit Signed and Unsigned Values**

The signed and unsigned integer types use the same number of bits but interpret their binary patterns differently.

Consider the following two hexadecimal values:

**Largest positive signed value**

```text
0x7FFFFFFFFFFFFFFF
```

This represents:

```text
9223372036854775807
```

**Smallest negative signed value**

```text
0x8000000000000000
```

This represents:

```text
-9223372036854775808
```

The difference comes from the interpretation of the most significant bit.

### **Important Programming Considerations**

- Use `<limits.h>` to obtain integer limits instead of calculating them through floating-point functions.
- The `pow()` function returns a floating-point result and may lose precision when working with very large integer values.
- Signed integer overflow in C produces undefined behavior.
- Unsigned integer arithmetic follows modulo \(2^N\) rules for an N-bit unsigned type.
- Always select a suitable data type and format specifier when displaying large integer values.

---

# **19. GNU Toolchain Command Summary**

The following table contains the commands used throughout the practical session.

| Operation | Terminal Command |
|---|---|
| Compile using host GCC | `gcc sum1ton.c -o sum1ton_native` |
| Execute native program | `./sum1ton_native` |
| Cross-compile for RV64 | `riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o sum1ton.o sum1ton.c` |
| Inspect executable | `riscv64-unknown-elf-objdump -d sum1ton.o \| less` |
| Locate main function | `/main` |
| Execute through Spike | `spike pk sum1ton.o` |
| Start debugging | `spike -d pk sum1ton.o` |

---

# **20. Practical Work and Screenshot Evidence**

The following screenshots document the development environment, compilation activities, instruction inspection, and integer representation exercises performed during the first day.

### **Understanding ISA and Hardware Design Stages**

<img width="1920" height="1080" alt="Screenshot 2026-12-08 174721" src="https://github.com/user-attachments/assets/f7af2bd0-6299-4194-88b0-ae9081ec5657" />

### **Developing divide and environment**

<img width="907" height="612" alt="Screenshot 2027-01-01 183727" src="https://github.com/user-attachments/assets/500ab8bf-febf-4a5f-927e-6196d7e0c2db" />

### **Software Layers and Hardware Organization**

<img width="1920" height="1080" alt="Screenshot 2026-12-08 173734" src="https://github.com/user-attachments/assets/61ce4951-1387-4fa5-8080-2244172885d2" />

### **C Source Code and Generated RISC-V Assembly**

<img width="1920" height="1080" alt="Screenshot 2026-12-08 174831" src="https://github.com/user-attachments/assets/86b43706-070f-4146-8f19-145cd7d42d01" />

### **Compiler and Assembler Operation**

<img width="1920" height="1080" alt="Screenshot 2026-12-08 174819" src="https://github.com/user-attachments/assets/2b48d801-64da-4146-9c75-2ace745f6d86" />

### **Inspection of Instructions Inside the Main Function**

<img width="1917" height="997" alt="Screenshot 2026-12-08 182519" src="https://github.com/user-attachments/assets/d3fcecd1-3eb1-4c70-9954-f0f74c7273ec" />

### **Cross-Compilation of the Sum Application**

<img width="1920" height="1080" alt="Screenshot 2026-12-08 182620" src="https://github.com/user-attachments/assets/c5a96b49-bbd7-402f-8df0-62942e66a289" />

### **Additional RISC-V Disassembly Results**

<img width="1581" height="756" alt="Screenshot 2026-12-08 182604" src="https://github.com/user-attachments/assets/feec9a56-f8bb-4787-b348-15b6381d43e2" />

### **Comparison of Signed and Unsigned Integer Ranges**

<img width="1920" height="1080" alt="Screenshot 2026-12-09 195134" src="https://github.com/user-attachments/assets/1b9c6ab9-a995-48f7-9269-7a84dba13abf" />

### **Visualization of 64-Bit Data Representation**

<img width="1920" height="1080" alt="Screenshot 2026-12-09 192937" src="https://github.com/user-attachments/assets/6aa0bcd2-c984-48bf-9daf-41c67e729259" />


---

# **21. Module 1 – Final Learning Summary**

The first day provided an introduction to the RISC-V instruction architecture and the tools used to develop and execute programs for it.

The important takeaways from the practical work are:

1. An ISA establishes the instruction-level interface between software and processor hardware.
2. RISC-V provides an open and extensible architecture suitable for different processor implementations.
3. The GNU cross-compilation environment generates machine code for a selected RISC-V architecture.
4. The `objdump` utility helps examine the instructions generated by the compiler.
5. Spike provides a simulation environment for testing RISC-V executable programs.
6. Unsigned 64-bit integers support values between zero and \(2^{64}-1\).
7. Signed 64-bit integers use two's-complement representation and support values from \(-2^{63}\) to \(2^{63}-1\).
8. C programming exercises helped verify the practical behavior of integer data types and their limits.

**Conclusion:**

Through the Module 1 exercises, I gained an understanding of the RISC-V architecture, the GNU compiler workflow, instruction-level program inspection, and 64-bit integer representation. These activities established the basic knowledge required for exploring RISC-V instructions and processor execution in the upcoming sessions.

