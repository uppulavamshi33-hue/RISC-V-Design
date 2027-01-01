# Module 2 – Application Binary Interface and RISC-V Verification

## **Contents**

1. [Introduction to ABI](#1-introduction-to-abi)
2. [Register Organization and Calling Convention](#2-register-organization-and-calling-convention)
3. [Memory Organization and Endianness](#3-memory-organization-and-endianness)
4. [RISC-V Instruction Structure](#4-risc-v-instruction-structure)
5. [Stack Management and Function Execution](#5-stack-management-and-function-execution)
6. [Processor Verification Methodology](#6-processor-verification-methodology)
7. [Practical Laboratory Exercises](#7-practical-laboratory-exercises)
8. [Conclusion](#8-conclusion)

---

## **1. Introduction to ABI**

The Application Binary Interface (ABI) establishes a common set of rules that allow compiled programs, software libraries, and operating systems to communicate correctly. It defines how different software components exchange information at the binary level.

When an application requires an operating-system service, it uses the system-call mechanism, which is governed by the applicable ABI conventions.

### **Software and Hardware Interaction**

```text
       Application Program
                |
                v
        Standard Libraries
                |
             API Rules
                |
                v
         Operating System
                |
             ABI Rules
                |
                v
       Instruction Set Architecture
                |
                v
          RTL / Processor
```

### **API, ABI and ISA**

- **API (Application Programming Interface):** Provides functions and interfaces that programmers use while writing applications. For example, `printf()` is a standard C library function.
- **ABI (Application Binary Interface):** Defines how compiled programs communicate, including register usage, function arguments, return values, and data layout.
- **ISA (Instruction Set Architecture):** Specifies the instructions supported by the processor and defines the behavior of those instructions.

### **ISA and ABI Comparison**

| ISA | ABI |
|---|---|
| Describes the processor instruction set | Defines software-to-hardware binary conventions |
| Specifies available instructions | Defines argument-passing rules |
| Defines architectural registers | Assigns standard roles to registers |
| Example: RV64I | Example: LP64 |

### **Common Data Models**

The ABI also determines the sizes of commonly used programming data types.

| Data Model | `int` | `long` | Pointer | Target |
|---|---:|---:|---:|---|
| LP64 | 32 bits | 64 bits | 64 bits | RV64 |
| ILP32 | 32 bits | 32 bits | 32 bits | RV32 |

The LP64 model is commonly used for 64-bit RISC-V applications, whereas ILP32 is used for 32-bit environments.

---

## **2. Register Organization and Calling Convention**

Registers are small storage locations available directly inside the processor. They are used to hold operands, addresses, intermediate results, and function arguments.

RISC-V provides 32 general-purpose integer registers, numbered from `x0` to `x31`.

The register width is represented by **XLEN**:

- RV32 uses 32-bit integer registers.
- RV64 uses 64-bit integer registers.

Five bits are sufficient to identify any one of the 32 registers because:

\[
2^5=32
\]

### **2.1 RISC-V Register Classification**

Each integer register has a corresponding ABI name and a specific purpose.

| Register | ABI Name | Description | Preservation |
|---|---|---|---|
| `x0` | `zero` | Constant zero register | - |
| `x1` | `ra` | Stores return address | Caller |
| `x2` | `sp` | Stack pointer | Callee |
| `x3` | `gp` | Global pointer | Unspecified |
| `x4` | `tp` | Thread pointer | Unspecified |
| `x5-x7` | `t0-t2` | Temporary storage | Caller |
| `x8` | `s0/fp` | Saved register / frame pointer | Callee |
| `x9` | `s1` | Saved register | Callee |
| `x10-x11` | `a0-a1` | Arguments and return values | Caller |
| `x12-x17` | `a2-a7` | Function arguments | Caller |
| `x18-x27` | `s2-s11` | Preserved registers | Callee |
| `x28-x31` | `t3-t6` | Temporary registers | Caller |

### **2.2 Caller-Saved and Callee-Saved Registers**

Registers are classified according to their responsibility during function execution.

**Caller-Saved Registers**

These registers may be modified by a function being called. Therefore, if the calling function needs their previous values, it must preserve them before making the call.

**Callee-Saved Registers**

When a called function modifies these registers, it must restore their original values before returning control to the calling function.

### **2.3 Passing Function Arguments**

RISC-V follows a standard convention for transferring function parameters.

- The first argument is placed in `a0`.
- The second argument is placed in `a1`.
- Additional arguments are passed through `a2` to `a7`.
- Arguments beyond the available argument registers are passed using the stack.
- Function return values are normally placed in `a0` and, when needed, `a1`.


*Reference image showing the RISC-V register arrangement and their ABI purposes. The temporary registers t0–t6 follow the caller-saved convention.*

---

## **3. Memory Organization and Endianness**

Memory stores program instructions and data that are required during processor execution. RISC-V uses a byte-addressable memory system, where each individual byte is assigned a unique address.

### **3.1 Memory Data Units**

The common memory units used in RISC-V are:

| Data Type | Bit Width | Storage Size |
|---|---:|---:|
| Byte | 8 | 1 Byte |
| Halfword | 16 | 2 Bytes |
| Word | 32 | 4 Bytes |
| Doubleword | 64 | 8 Bytes |

In RV64, a doubleword occupies eight consecutive memory addresses.

For example, consecutive doubleword locations can begin at addresses:

```text
0, 8, 16, 24, 32, ...
```

Data can be placed directly into a processor register or retrieved from memory using load instructions.

### **3.2 Understanding Little-Endian Format**

RISC-V uses little-endian byte ordering in its standard memory representation.

In this arrangement, the lowest-order byte of a value is stored at the smallest memory address.

Consider the following 64-bit hexadecimal value:

```text
0x1122334455667788
```

Its memory arrangement is:

| Address Offset | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| Stored Byte | 88 | 77 | 66 | 55 | 44 | 33 | 22 | 11 |

The byte `88` is placed at the lowest address, while `11` occupies the highest address in this eight-byte sequence.

This arrangement is called little-endian representation.

---

## **4. RISC-V Instruction Structure**

RISC-V follows a **load-store architecture**. This means that arithmetic and logical operations are performed using processor registers rather than directly accessing memory.

Data must first be loaded into registers, processed by the required instruction, and then written back to memory if necessary.

### **4.1 Example of Load, Arithmetic and Store**

```asm
ld   x8, 16(x23)    # Read a doubleword from memory
add  x8, x24, x8    # Add register values
sd   x8, 8(x23)     # Write the result to memory
```

**Instruction explanation:**

- `ld` obtains a 64-bit value from the calculated memory address.
- `add` performs an addition using two register operands.
- `sd` writes the calculated value back into memory.

### **4.2 Basic Instruction Encoding**

The standard base RISC-V instructions use a 32-bit instruction encoding, including in RV64 implementations.

Different instruction formats are designed to support different operations.

| Format | Application | Example | Instruction Fields |
|---|---|---|---|
| R-Type | Register-based arithmetic | `add` | funct7, rs2, rs1, funct3, rd, opcode |
| I-Type | Immediate operations and loads | `addi`, `ld` | imm[11:0], rs1, funct3, rd, opcode |
| S-Type | Memory store operations | `sd` | imm[11:5], rs2, rs1, funct3, imm[4:0], opcode |

### **4.3 Purpose of Instruction Fields**

- **Opcode:** A 7-bit field that identifies the instruction category.
- **rd:** A 5-bit destination register field.
- **rs1:** A 5-bit first source register field.
- **rs2:** A 5-bit second source register field.
- **funct3:** Helps identify the specific operation within an instruction group.
- **funct7:** Provides additional operation identification for certain instruction formats.
- **Immediate:** Contains a constant value encoded within the instruction.

For I-type instructions, the 12-bit signed immediate can represent values from:

\[
-2048 \text{ to } 2047
\]

The instruction format determines how the fields are arranged and interpreted by the processor.

---

## **5. Stack Management and Function Execution**

The stack is a reserved memory area used during function execution. It temporarily stores information such as return addresses, saved registers, and local variables.

RISC-V follows a downward-growing stack arrangement. This means that stack allocation moves towards lower memory addresses.

The stack pointer is maintained in register `sp`, also known as `x2`.

The standard RISC-V calling convention requires the stack pointer to remain aligned to a 16-byte boundary.

### **5.1 Function Call Example**

The following assembly code demonstrates the basic operations performed during a function call.

```asm
addi sp, sp, -16    # Reserve stack memory
sd   ra, 8(sp)      # Preserve return address
jal  ra, load       # Transfer control to load function
ld   ra, 8(sp)      # Recover saved return address
addi sp, sp, 16     # Restore stack pointer
ret                 # Return to calling function
```

### **5.2 Instruction Description**

| Instruction | Purpose |
|---|---|
| `addi` | Adjusts the stack pointer |
| `sd` | Stores the return address in memory |
| `jal` | Calls another function and records the return address |
| `ld` | Retrieves the previously stored return address |
| `ret` | Transfers execution back to the caller |

When `jal` is executed, the address of the next instruction is saved in `ra`, and execution moves to the requested function.

After the function completes, the saved return address allows the processor to continue from the correct location.

---

## **6. Processor Verification Methodology**

Verification is an important part of processor development. It checks whether the processor executes instructions according to the expected architectural behavior.

During this module, two execution environments were studied:

1. Spike instruction-set simulation.
2. RTL simulation using the PicoRV32 processor design.

Spike provides an architectural simulation environment, whereas RTL simulation evaluates the behavior of a processor described using hardware description languages.

### **6.1 Spike and RTL Simulation**

The PicoRV32 processor is a 32-bit RISC-V processor core described in Verilog.

A C or assembly program is first compiled into a RISC-V executable. It is then converted into a suitable HEX format so that the RTL testbench can load the program into the simulated processor memory.

### **6.2 Verification Workflow**

```text
       C / Assembly Program
                |
                v
        RISC-V Compiler
                |
                v
          ELF Executable
                |
                v
          Objcopy Tool
                |
                v
             HEX File
                |
                v
       PicoRV32 + Testbench
                |
                v
          Icarus Verilog
                |
                v
          VVP Simulator
                |
                v
         Execution Output
```

### **6.3 Important Files and Utilities**

| File / Software | Responsibility |
|---|---|
| `picorv32.v` | Contains the PicoRV32 processor implementation |
| `testbench.v` | Generates clock and reset signals and loads program data |
| `start.S` | Provides initial assembly instructions |
| `start.ld` | Defines startup-related linker information |
| `riscv.ld` | Specifies memory layout and linker configuration |
| `syscalls.c` | Provides low-level support for system-related functions |
| `hex8tohex32.py` | Converts byte-oriented HEX data into 32-bit words |
| `iverilog` | Compiles the Verilog design and testbench |
| `vvp` | Runs the compiled simulation |

### **6.4 Processor Configuration**

Since PicoRV32 is a 32-bit processor, the program must be generated using the RV32 architecture and corresponding ABI.

The compiler options are:

```bash
-march=rv32im -mabi=ilp32
```

Here:

- `rv32im` selects the 32-bit integer architecture with multiplication and division support.
- `ilp32` selects the 32-bit integer, long, and pointer data model.

---

## **7. Practical Laboratory Exercises**

### **Lab 1 – Connecting C Code with an Assembly Function**

The first experiment demonstrates how a C program can communicate with an assembly-language function using the RISC-V calling convention.

The main C function invokes an assembly routine named `load()`. The assembly function calculates the sum of integers from 1 through 9.


### **Register Usage Inside the Assembly Routine**

| Register | Function in the Program |
|---|---|
| `a0` | Receives the first parameter and holds the returned result |
| `a1` | Receives the second parameter, initialized to 10 |
| `a2` | Holds the loop-related value |
| `a3` | Maintains the current counter |
| `a4` | Stores the accumulated sum |

The assembly routine repeatedly adds the counter value to the running total. The counter is incremented during each iteration until the loop condition is no longer satisfied.

### **Compilation and Execution**

The C and assembly files are compiled together using the following command:

```bash
riscv64-unknown-elf-gcc -Ofast -mabi=lp64 -march=rv64i -o 1to9_custom.o 1to9_custom.c load.S
```

To execute the generated application:

```bash
spike pk 1to9_custom.o
```

**Expected Result:**

```text
Sum = 45
```

The result confirms that the assembly routine successfully performs the addition and returns the value to the C program.


### **Inspecting the Generated Machine Instructions**

The disassembly can be examined with:

```bash
riscv64-unknown-elf-objdump -d 1to9_custom.o | less
```

Inside the `main` function, the assembly listing shows the preparation of function arguments in the argument registers.

The program then uses:

```asm
jal ra, load
```

This instruction transfers execution to the assembly routine while storing the return address in `ra`.

After the function completes, the returned value is available in `a0` and can be passed to the `printf()` function.


---

### **Lab 2 – Executing the Application on PicoRV32**

The second experiment focuses on verifying program execution using the PicoRV32 RTL model.

First, navigate to the workshop laboratory directory:

```bash
cd riscv_workshop_collaterals/labs
ls -ltr
```

The `ls -ltr` command displays the available files in time order.


### **Simulation Script**

The script `rv32im.sh` automates the compilation and simulation activities.

It performs the required program compilation, HEX generation, and RTL simulation steps.

### **Running the Simulation**

The script can be executed using:

```bash
chmod 777 rv32im.sh
./rv32im.sh
```

The script was used to test different counter values and observe how the processor handled the program.

### **Simulation Results**

| Test Case | Program Output |
|---|---|
| First execution | Sum from 1 to 2 is 3 |
| Second execution | Sum from 1 to 3 is 6 |

These results demonstrate that the program produces different sums according to the selected loop limit.

The `TRAP` message appears when the processor raises its trap signal. In this test environment, it is displayed after the program output as part of the simulation termination process.



---

### **Lab 3 – Examining Generated Firmware Files**

The final exercise involves studying the memory files created during the RTL verification process.

Two firmware formats were examined:

- `firmware.hex`
- `firmware32.hex`

### **7.3.1 Byte-Oriented Firmware File**

The file `firmware.hex` contains the generated program data in byte-wise hexadecimal representation.

Lines beginning with the `@` symbol indicate the memory address where the following data should be placed.


### **7.3.2 32-Bit Firmware Representation**

The file `firmware32.hex` stores the program in 32-bit word format instead of individual bytes.

Each line represents one 32-bit word, which can be loaded into the simulated processor memory by the testbench.


Examining these files helps explain how compiled software is converted into a memory representation that can be used by an RTL-based processor simulation.

---

## **8. Conclusion**

This module provided practical exposure to the Application Binary Interface and its role in connecting software with RISC-V processor hardware.

The theoretical sessions covered register organization, function calling rules, memory addressing, byte ordering, instruction encoding, and stack operations.

The practical exercises helped demonstrate how C applications interact with assembly routines, how compiled programs can be inspected using disassembly tools, and how processor functionality can be evaluated through Spike and PicoRV32 RTL simulation.

### **Key Concepts Learned**

- Relationship between API, ABI, and ISA.
- Register naming conventions and register preservation rules.
- Function argument transfer and return-value handling.
- Little-endian memory representation.
- RISC-V load-store operations and instruction formats.
- Stack allocation and function-call execution.
- Differences between instruction-set simulation and RTL verification.

### **Practical Activities Completed**

- Developed a C program that invokes an assembly function.
- Used RISC-V registers to transfer arguments and return results.
- Compiled and executed the application using the GNU RISC-V toolchain.
- Inspected generated assembly instructions using `objdump`.
- Tested program execution through the Spike simulator.
- Ran a program on the PicoRV32 processor using the RTL simulation script.
- Compared simulation results for different loop values.
- Examined byte-oriented and 32-bit firmware HEX files.

**Overall Outcome:**

The exercises established a connection between software programming, processor instruction execution, and hardware verification. They also provided practical knowledge of how RISC-V applications are prepared and tested across different simulation environments.
