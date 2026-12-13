# Frozen replay summary

All invocations `--cell 0` through `--cell 23` passed on 13 December 2026:
24/24 parameter cells and 48/48 directed tangent endpoints at 300 decimal
digits. The global minimum determinant lower endpoint exceeded
`3.5255099973577132e13` at `t=280`; the maximum propagated interval width
was `1e-281`.

For the final `[640,657]` cell with base mesh 24,000, the right endpoint had
minimum pivot lower endpoint `1.6588759437294645e14`, determinant lower
endpoint `1.23518914709766896e17`, and propagated width `1e-284`.

The independent explicit-Schur replay passed the same 48 endpoints. Its
forward 65,536-band correction sum and the reverse-order checker both gave
the exact integer total `41517578042670183505794`.

