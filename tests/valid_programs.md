# Valid Programs

This file contains examples of valid programs for the command interpreter.

## Empty Program

Input:

```text

```

Expected behavior:

```text
Program terminates without error.
```

## Simple Increment

Input:

```text
+++++.
```

Expected behavior:

```text
The first memory cell is incremented five times and then output.
```

## Simple Loop

Input:

```text
+++[>+++<-]>.
```

Expected behavior:

```text
The program uses a loop to modify another memory cell and then outputs it.
```

## Pointer Movement

Input:

```text
++>+++<+.
```

Expected behavior:

```text
The program modifies two memory cells, returns to the first one, and outputs it.
```
