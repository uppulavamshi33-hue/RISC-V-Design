# **Assignment : Student-ID-Based Pipelined Arithmetic Using TL-Verilog**

## **1. Introduction**

This assignment focuses on designing and implementing a personalized pipelined arithmetic circuit using TL-Verilog in the Makerchip platform.

The arithmetic operation, pipeline depth and valid-control condition are selected based on the student's ID. The design is simulated to observe the propagation of arithmetic data and valid signals through the pipeline stages.

## **2. Student Details**

| Parameter | Value |
|---|---|
| Student ID | 10463 |
| Design Language | TL-Verilog |
| Simulation Platform | Makerchip |
| Pipeline Architecture | Four-stage pipeline |
| Arithmetic Operation | Y = (A - B) × C |

## **3. Operand Calculation**

The arithmetic operands are derived from the five-digit Student ID: **10463**.

- **A = First two digits = 10**
- **B = Middle digit = 4**
- **C = Last two digits = 63**
- **D = Sum of all digits = 1 + 0 + 4 + 6 + 3 = 14**

### **Operand Summary**

| Operand | Calculated Value |
|---|---:|
| A | 10 |
| B | 4 |
| C | 63 |
| D | 14 |

## **4. Selection of Arithmetic Operation**

According to the assignment instructions, the last digit of the Student ID determines the arithmetic operation.

The last digit of Student ID 10463 is **3**.

Therefore, the assigned arithmetic operation is:

**Y = (A - B) × C**

Substituting the operand values:

Y = (10 - 4) × 63

Y = 6 × 63

**Expected Output: Y = 378**

## **5. Pipeline Depth Selection**

The second-last digit of the Student ID is **6**.

According to the assignment rules, digits 6, 7, 8 and 9 require a four-stage pipeline.

Therefore, the design uses **four pipeline stages**.

### **Pipeline Stage Distribution**

| Stage | Operation | Result |
|---|---|---:|
| Stage 1 | Subtraction (A - B) | 6 |
| Stage 2 | Multiplication (6 × C) | 378 |
| Stage 3 | Transfer intermediate result | 378 |
| Stage 4 | Generate final output Y | 378 |

## **6. Valid-Control Condition**

The first digit of Student ID 10463 is **1**.

According to the assignment instructions, digits 0, 1 and 2 require input data to be accepted every cycle.

Therefore, the valid-control condition is:

**Accept input data every cycle.**

The valid signal propagates through all four pipeline stages and indicates when the output is meaningful.

The output is considered valid when:

`valid_out = 1`

## **7. TL-Verilog Implementation**

The design is implemented using TL-Verilog in Makerchip.

### **Complete Source Code**

<img width="1918" height="963" alt="Screenshot 2027-01-01 205942" src="https://github.com/user-attachments/assets/d6aa25aa-22b0-47a6-a875-07cea664db07" />
<img width="1916" height="966" alt="Screenshot 2027-01-01 210007" src="https://github.com/user-attachments/assets/66ee03ef-3970-4323-badc-b744ea68641b" />

## **8. Working Principle of the Pipeline**

The arithmetic circuit is divided into four stages to distribute the computation.

**Stage 1 – Subtraction**

The input operands A and B are used to perform subtraction.

A - B = 10 - 4 = 6

**Stage 2 – Multiplication**

The subtraction result is multiplied by operand C.

6 × 63 = 378

**Stage 3 – Intermediate Result**

The multiplication result is transferred to the next pipeline stage without changing its value.

**Stage 4 – Final Output**

The final result is assigned to output Y when the valid signal is high.

Y = 378

## **9. Expected Simulation Results**

The following table shows the expected signal values in the Makerchip waveform.

| Signal | Hexadecimal Value | Decimal Value |
|---|---:|---:|
| A | 0A | 10 |
| B | 04 | 4 |
| C | 3F | 63 |
| D | 0E | 14 |
| difference | 06 | 6 |
| product | 17A | 378 |
| stage3_result | 17A | 378 |
| Y | 17A | 378 |

**Note:** Makerchip displays some signal values in hexadecimal format. Therefore, `17A` represents 378 in decimal.

## **10. Valid Signal Propagation**

The valid signal travels through the pipeline stages along with the arithmetic data.

The propagation sequence is:

```text
valid_s1
   |
   v
valid_s2
   |
   v
valid_s3
   |
   v
valid_out
```

When the pipeline receives valid input data, the valid signal moves through the successive stages.

After the pipeline fills, the output is available every cycle because the assigned valid-control condition accepts input every cycle.

## **11. Waveform Analysis**

The Makerchip waveform is used to observe the input operands, intermediate arithmetic results, final output and valid signals.
<img width="1911" height="911" alt="Screenshot 2027-01-01 205905" src="https://github.com/user-attachments/assets/562c6fde-af69-445a-8d6f-ed36baf0438c" />

The simulation shows:

- Input operands A, B, C and D.
- Subtraction result of 6.
- Multiplication result of 378.
- Intermediate pipeline result of 378.
- Final output Y of 378.
- Valid-signal propagation through the pipeline.

The waveform output `17A` corresponds to the expected decimal result of 378.

## **12. Advantages of Pipelining**

1. Divides complex arithmetic operations into smaller stages.
2. Improves the ability to process multiple input transactions.
3. Allows arithmetic operations to be distributed across pipeline stages.
4. Provides systematic data and valid-signal propagation.
5. Makes the design easier to understand and verify.

## **13. Conclusion**

The student-ID-based pipelined arithmetic circuit was designed using TL-Verilog and simulated using the Makerchip platform.

Based on Student ID 10463, the assigned arithmetic operation is `(A - B) × C`, the required pipeline depth is four stages, and the valid-control condition accepts input data every cycle.

The calculated arithmetic result is:

**Y = (10 - 4) × 63 = 378**

The simulation waveform displays the expected final result, demonstrating the arithmetic operation and propagation of data through the pipeline.

**Final Result: 378 (Decimal) = 17A (Hexadecimal)**
