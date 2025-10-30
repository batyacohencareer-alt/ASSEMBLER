# Two-Pass Assembler with Macro Preprocessor

[![Language](https://img.shields.io/badge/language-C%20%28C90%29-blue.svg)](https://en.wikipedia.org/wiki/ANSI_C)
[![Standard](https://img.shields.io/badge/standard-C90-green.svg)](https://en.wikipedia.org/wiki/ANSI_C)
[![License](https://img.shields.io/badge/license-MIT-yellow.svg)](LICENSE)
...

## Project Overview

This is a **complete two-pass assembler** written in **C (C90 standard)** that translates assembly code into machine code for a custom 10-bit architecture. The project includes a **pre-assembler** for macro expansion, full symbol table management, support for multiple addressing modes, and generation of standard output files (`.ob`, `.ent`, `.ext`).

The assembler follows the classic **two-pass algorithm**:

1. **First Pass** – Scans the code to:
   - Build the **symbol table** (labels, `.extern`, `.entry`)
   - Encode instructions and data
   - Track memory counters (`IC`, `DC`)

2. **Second Pass** – Resolves all references:
   - Replaces labels with addresses
   - Handles `.entry` and `.extern`
   - Generates final encoded output

A **pre-assembler** runs first to expand `mcro`/`mcroend` definitions and replace macro calls with their content.

---

## Key Features

| Feature | Description |
|-------|-----------|
| **Macro Expansion** | `mcro NAME ... mcroend` → replaced on use |
| **Two-Pass Assembly** | Full symbol resolution and encoding |
| **Symbol Table** | Supports `CODE`, `DATA`, `EXTERNAL`, `.entry` |
| **Addressing Modes** | `#imm`, `label`, `label[r1][r2]`, `r0-r7` |
| **Directives** | `.data`, `.string`, `.mat`, `.entry`, `.extern` |
| **Output Files** | `.ob` (object code), `.ent` (entries), `.ext` (externals) |
| **Error Handling** | Syntax, line length, undefined symbols, memory |

---

## How It Works

### 1. Pre-Assembler (`preAssembler.c`)
- Reads `.as` file
- Stores macro definitions in a dynamic table
- Replaces macro calls with stored content
- Outputs expanded `.am` file

### 2. First Pass (`firstPass.c`)
- Builds symbol table
- Encodes instructions and data into linked lists
- Calculates final `IC` and `DC`

### 3. Second Pass (`secondPass.c`)
- Resolves label references
- Handles `.entry` and `.extern`
- Writes final machine code

---

## Example

### Input: `example.as`
```asm
mcro ADD_REG
    add r1, r2
mcroend

MAIN:   mov r3, LENGTH
LOOP:   ADD_REG
        dec K
        jmp LOOP
K:      .data 5
LENGTH: .data 10
        .extern EXT_SYM
