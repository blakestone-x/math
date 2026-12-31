# Endpoint-conditioned local-mask counting

Thirty-seven declarations formalize finite graph endpoint conditioning and assignment partition, local neighbor color sets and feature masks, finite exact convolution counting, rational min-plus witnesses, and an explicit mutually recursive tree/forest painting model with correct table counts and unique deterministic annotations. Embedding arbitrary graph/forest instances into this model, the asymptotic complexity, hardness constructions and the prior large-k algorithm branch remain prose.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set LEAN_PATH to built Mathlib libraries, then run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/BalabanMasks.olean" BalabanMasks.lean
lean -j1 CheckBalabanMasks.lean
```

Independent source and import reports agree; all 37 declarations use standard Lean axioms only.
