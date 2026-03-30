# 🔧 16-bit ALU with Flags (Verilog)

## 📌 Overview

This project implements a **16-bit Arithmetic Logic Unit (ALU)** using Verilog HDL.
It performs arithmetic and logical operations based on a 3-bit select input and generates status flags.

---

## ⚙️ Features

* 16-bit operands (`A`, `B`)
* 8 ALU operations using 3-bit select
* Status flags: Zero, Carry, Sign, Overflow
* Fully combinational design

---

## 🧠 Operations Table

| Select (`sel`) | Operation | Description |
| -------------- | --------- | ----------- |
| 000            | ADD       | A + B       |
| 001            | SUB       | A - B       |
| 010            | AND       | A & B       |
| 011            | OR        | A | B       |
| 100            | XOR       | A ^ B       |
| 101            | NOT       | ~A          |
| 110            | SHL       | A << 1      |
| 111            | SHR       | A >> 1      |

---

## 🚩 Flags Description

* **Z (Zero Flag)**
  Set when result is `0`

* **C (Carry Flag)**
  Set during addition (carry) and subtraction (borrow)

* **S (Sign Flag)**
  Indicates MSB of result (1 → negative)

* **V (Overflow Flag)**
  Set when signed overflow occurs:

  * ADD: Same sign inputs → different sign output
  * SUB: Different sign inputs → incorrect sign output

---

## 🏗️ Module Description

```verilog
module alu_16(
    input  [15:0] A, B,
    input  [2:0] sel,
    output reg [15:0] Y,
    output Z, C, S, V
);
```

---

## 🧪 Design Highlights

* Uses a **17-bit temporary register (`temp`)** to capture carry
* Separate handling of:

  * Carry flag
  * Overflow flag
* Efficient combinational logic using `always @(*)`

---

## ⚠️ Important Notes / Improvements

* Carry flag is only meaningful for **ADD and SUB**
* For shift operations, carry is not captured (can be improved)
* Subtraction borrow handling may vary depending on convention

---

## 🚀 Possible Enhancements

* Add **carry-out for shift operations**
* Add **multiply/divide**
* Add **rotate operations**
* Convert into **parameterized ALU (N-bit)**

---

## 📂 Project Structure

```
📁 16-bit-ALU
 ┣ 📄 alu_16.v
 ┣ 📄 alu_tb.v
 ┣ 📄 README.md
```



## 💡 Applications

* Processor design
* Digital systems
* VLSI learning projects

---

## ✨ Author

**Y.Saadwin Anjan**


