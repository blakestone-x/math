# The uniform parity obstruction in Lean

**27 December 2026** · [Source](Parity.lean) · [Build script](check.sh) · [Recorded output](receipt.txt) · [Mathematical argument](../lower.tex)

For any finite type of bits and any partition into disjoint finite blocks, `Composition.blocks` takes a real function within ε of c times the product of the block parities. It proves that every finite real linear combination of parity characters on proper subsets of the bits differs from that function by at least c−ε at some point. The scalar constants need no positivity assumption.

The proof establishes cancellation using a single flipped bit per term and the bijection of the full cube under that flip. `Composition.uniform_gap` even allows a sum of arbitrary functions each insensitive to at least one bit.

In the paper a polynomial of degree less than the number of bits has the required form because squares of sign coordinates equal one. The conversion from ordinary algebraic polynomials, construction of the disjoint sets, Taylor approximation of the phase and the quantitative degree estimates are written arguments. No analytic upper bound is asserted to have a Lean proof.

Use Lean 4.37.1 and a built mathlib4 clone at commit `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`. Run in this directory.

```sh
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
```

The script copies the source to a fresh temporary directory, treats warnings as errors and checks nine axiom reports. The final theorem uses propext, Classical.choice and Quot.sound.
