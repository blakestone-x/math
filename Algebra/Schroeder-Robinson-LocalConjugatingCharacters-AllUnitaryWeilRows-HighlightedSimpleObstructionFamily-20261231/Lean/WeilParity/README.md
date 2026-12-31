# Weil parity arithmetic

Thirty-seven theorems formalize exact characteristic-two core recurrences, parity convolution and exponential coefficient domination, scalar Fourier row positivity and finite paired-divisor compensation. The representation-theoretic parametrization and derivation of the log coefficients remain prose.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set LEAN_PATH to the built Mathlib library paths and run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/WeilParity.olean" WeilParity.lean
lean -j1 CheckWeilParity.lean
```

The source and independent import reports are identical, all standard axioms only.
