# Command Interpreter in Assembly

## Description

This project is a low-level command interpreter written in Assembly.  
It reads a program from input memory, stores it in a separate code area, validates loop brackets, initializes data memory, and executes a minimal command-based language.

The interpreter supports memory pointer movement, cell modification, input/output operations, loops, and basic runtime error handling.

## Features

- Written in Assembly
- Supports a minimal 8-command language
- Initializes data memory before execution
- Loads source code from input memory
- Checks for empty programs
- Validates matching loop brackets
- Executes commands step by step
- Handles input and output memory addresses
- Detects syntax, runtime, and overflow errors
- Uses separate areas for code, data, input, and output

## Supported Commands

| Command | Description |
|---|---|
| `>` | Move the data pointer to the right |
| `<` | Move the data pointer to the left |
| `+` | Increment the current memory cell |
| `-` | Decrement the current memory cell |
| `.` | Output the current memory cell |
| `,` | Read input into the current memory cell |
| `[` | Start a loop |
| `]` | End a loop |

## Project Structure

```text
.
├── README.md
├── LICENSE
├── .gitignore
├── src/
│   └── command_interpreter.asm
├── examples/
│   ├── hello_world.txt
│   ├── simple_increment.txt
│   └── loop_example.txt
├── docs/
│   ├── architecture.md
│   ├── command_set.md
│   └── memory_layout.md
└── tests/
    ├── valid_programs.md
    └── error_cases.md
```

## How It Works

The interpreter works in several stages:

1. **Memory initialization**  
   The data memory area is cleared before program execution.

2. **Program loading**  
   The source program is read from the input address and copied into the code memory area.

3. **Empty input check**  
   If the program contains no commands, execution stops immediately.

4. **Loop validation**  
   The interpreter checks whether all opening and closing loop brackets are balanced.

5. **Command execution**  
   The interpreter executes commands one by one and updates data memory, pointers, input, and output.

## Error Handling

The interpreter writes special values to the output address when an error occurs.

| Error Type | Output Value | Description |
|---|---:|---|
| General error | `-1` | Invalid command, incorrect loop structure, or pointer error |
| Overflow error | `-858993460` | Arithmetic or program length overflow |

## Memory Model

The interpreter uses separate memory areas for:

- source input
- output
- program code
- data cells
- command table
- pointers

More details are available in [`docs/memory_layout.md`](docs/memory_layout.md).

## Example Program

```text
+++[>+++<-]>.
```

This example uses a loop to modify another memory cell and then outputs its value.

## Documentation

- [`docs/architecture.md`](docs/architecture.md) — internal structure of the interpreter
- [`docs/command_set.md`](docs/command_set.md) — supported commands
- [`docs/memory_layout.md`](docs/memory_layout.md) — memory layout and addresses

## Author

Anton / MarAndrey77

## License

This project is licensed under the MIT License.
