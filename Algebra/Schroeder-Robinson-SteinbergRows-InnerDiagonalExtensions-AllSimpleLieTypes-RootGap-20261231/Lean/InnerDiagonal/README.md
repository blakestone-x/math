# Inner-diagonal root-gap arithmetic

Forty-three Lean declarations formalize finite classical root-gap partitions, exceptional B/C cases and normalized absolute mass inequalities, ADE rank component counts and the determinant index obstruction, and conditional small A6/Tits class weights. The algebraic group structure, class counts and character table data remain cited mathematical inputs.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set LEAN_PATH to the built Mathlib library paths and run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/InnerDiagonal.olean" InnerDiagonal.lean
lean -j1 CheckInnerDiagonal.lean
```

Both independent logs agree and use standard Lean axioms only.
