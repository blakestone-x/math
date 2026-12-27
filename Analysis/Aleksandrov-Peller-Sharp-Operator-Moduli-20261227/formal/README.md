# Formal scope and reproduction

**27 December 2026** · [Source](Binary.lean) · [Recorded output](receipt.txt) · [Build](check.sh) · [Written argument](../tree.tex)

This is an unconditional Lean proof of the finite test for the Lipschitz logarithm in every binary depth n. It uses recursive ordered pairs of a bit and a smaller leaf. The definition of av averages the two halves at each step, so the matrix acts with uniform probability on the leaves. The depth-zero leaf has one point.

* The coordinate loc is the number with the given binary digits after the radix point in base 32. The coordinate val alternates the signs of the same digits, starting with a plus sign. It is twice the function in the direct logarithmic example.
* sep proves separation of distinct locations by at least half of 32 to the power −n. lip proves the bound two on absolute divided differences, with zero quotient on equal entries under Lean conventions.
* K denotes the kernel with entries scaled by the number of leaves. Between the two halves its entries are one. Within a half the kernel is negative twice the previous kernel minus one. This is the root projection difference followed by the opposite signs on both descendant trees. symm checks symmetry.
* T is the action of K by averaging against the second variable. energy proves its output has mean zero and its mean square is the input mean square minus the square of the input mean. contraction follows.
* row_lower gives the lower bound n/4 even after first adding a constant in [0,1] to the kernel, before multiplying by the divided differences. This stronger induction absorbs the offset from restricting a kernel to a half. binary_test combines the contraction estimate and the row lower bound with offset zero.

The formal proof uses real scalar matrices. The complex contraction estimate follows on paper by applying the same norm identity to real and imaginary parts. No part of the matrix exponential, continuous extension, passage to the operator modulus, arbitrary weights, higher differences or other sections is claimed as formally verified.

Use Lean 4.37.1 with a built mathlib4 checkout at commit 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf. In this directory run

```sh
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
```

The script checks the revision, copies the source into a new temporary directory, compiles with warnings as errors and checks nine axiom reports. All nine list only propext, Classical.choice and Quot.sound. The receipt records the source hash and exact version.
