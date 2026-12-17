# my_octave

A command-line matrix calculator in C, inspired by GNU Octave. It keeps a dynamically
allocated list of matrices and runs operations on them, with all arithmetic done modulo 10007.
Memory is managed by hand and the program runs leak-free under Valgrind.

## Build and run

```bash
make build
./my_octave < input.txt
```

## Commands

| Command | Arguments | Effect |
|---|---|---|
| `L` | `m n` + elements | load an `m x n` matrix at the end of the list |
| `D` | `i` | print the dimensions of matrix `i` |
| `P` | `i` | print matrix `i` |
| `C` | `i` + row and column indices | crop matrix `i` to the selected rows and columns |
| `M` | `i j` | multiply matrices `i` and `j` and append the result |
| `O` | - | sort all matrices by the sum of their elements |
| `T` | `i` | transpose matrix `i` in place |
| `R` | `i p` | raise matrix `i` to the power `p` in O(log p) multiplications |
| `F` | `i` | free matrix `i` and remove it from the list |
| `Q` | - | free all memory and exit |

## Example

Input:
```
L
2 2
1 2
3 4
M 0 0
P 1
R 0 3
P 0
D 1
Q
```

Output:
```
7 10
15 22
37 54
81 118
2 2
```

## Implementation notes

- Matrices are stored as an `int ***` list, with their dimensions kept in separate `rows` and `columns` arrays.
- Matrix exponentiation uses exponentiation by squaring.
- Every allocation is checked and released, including on `F` and `Q`.