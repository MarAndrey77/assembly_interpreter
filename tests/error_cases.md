# Error Cases

This file contains examples of invalid programs and expected interpreter behavior.

## Unmatched Opening Bracket

Input:

```text
++[>+
```

Expected output:

```text
-1
```

Reason:

```text
The opening bracket does not have a matching closing bracket.
```

## Unmatched Closing Bracket

Input:

```text
++>+]
```

Expected output:

```text
-1
```

Reason:

```text
The closing bracket does not have a matching opening bracket.
```

## Invalid Command

Input:

```text
++a+.
```

Expected output:

```text
-1
```

Reason:

```text
The command `a` is not part of the supported command set.
```

## Program Length Overflow

Input:

```text
A program longer than the allowed command limit.
```

Expected output:

```text
-858993460
```

Reason:

```text
The source program exceeds the maximum supported length.
```

## Pointer Out of Bounds

Input:

```text
<
```

Expected output:

```text
-1
```

Reason:

```text
The data pointer attempts to move before the start of data memory.
```
