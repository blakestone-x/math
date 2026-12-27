# Formal scope and reproduction

**27 December 2026** · [Source](Binary.lean) · [Recorded output](receipt.txt) · [Build](check.sh) · [Written argument](../tree.tex)

## The formal theorem

[LogScale.lean](LogScale.lean) ends with **Separated.sharp_log_lower**. Its only parameters are existential or universal quantifiers. There are no hypotheses on unspecified estimates or external mathematical results. For one function $g$ on the line, with Lipschitz constant at most one and zero for $|t|\ge 1/2$, every positive integer $N$ and every $0<h\le1$, there exist two real vectors $a,b$ of length $N$ with entries in $[-1,1]$ and an invertible real linear map $U$ preserving sums of squares. Define $D(a)$ by coordinate multiplication, and let $L=h(1+\log\min(N,1/h))/4096$. The exact tests proved are

$$\sum_i |((U D(a) U^{-1}-D(b))v)_i|^2\le h^2\sum_i|v_i|^2\quad\text{for all }v,$$

$$\sum_i |((U D(g\circ a) U^{-1}-D(g\circ b))v)_i|^2\ge L^2\sum_i|v_i|^2\quad\text{for some }v\text{ with }\sum_i|v_i|^2>0.$$

These are finite real coordinate statements. Orthogonal diagonalization identifies the expressions with a pair of real symmetric matrices and the result of applying the same scalar function to them. The input bound also holds for complex vectors by summing the real and imaginary estimates. The output vector is already real. The spectral calculus interpretation, complexification, the known logarithmic upper bound, other moduli and the other sections of the paper are outside this formalization.

## Proof structure

[Binary.lean](Binary.lean) verifies the finite test in every binary depth n. It uses recursive ordered pairs of a bit and a smaller leaf. The definition of av averages the two halves at each step, so the matrix acts with uniform probability on the leaves. The depth-zero leaf has one point.

* The coordinate loc is the number with the given binary digits after the radix point in base 32. The coordinate val alternates the signs of the same digits, starting with a plus sign. It is twice the function in the direct logarithmic example.
* sep proves separation of distinct locations by at least half of 32 to the power −n. lip proves the bound two on absolute divided differences, with zero quotient on equal entries under Lean conventions.
* K denotes the kernel with entries scaled by the number of leaves. Between the two halves its entries are one. Within a half the kernel is negative twice the previous kernel minus one. This is the root projection difference followed by the opposite signs on both descendant trees. symm checks symmetry.
* T is the action of K by averaging against the second variable. energy proves its output has mean zero and its mean square is the input mean square minus the square of the input mean. contraction follows.
* row_lower gives the lower bound n/4 even after first adding a constant in [0,1] to the kernel, before multiplying by the divided differences. This stronger induction absorbs the offset from restricting a kernel to a half. binary_test combines the contraction estimate and the row lower bound with offset zero.

[Extension.lean](Extension.lean) pads finite digit strings with zeroes. It verifies Lipschitz consistency across all depths including the prescribed zero values outside the support, and extends the data by an infimum of cones.

[MatrixTest.lean](MatrixTest.lean) constructs a skew operator W by dividing the kernel times $h/4$ by differences of locations, with diagonal entries zero. Its norm is at most one for $h\le64^{-n}$. The Cayley rotation is orthogonal, and an exact identity in the theorem cayley bounds both conjugated differences. The vector for the output test is the image of the constant vector under $I+W$. The theorem logarithmic_example combines these results at depth n.

[LogScale.lean](LogScale.lean) chooses depth from dimension and distance, handles depth zero with a single digit and pads both matrices by identical zero blocks, including the scalar case. The final theorem uses ordinary sums in exactly N coordinates, with no normalization convention left implicit.

## Reproduction

Use Lean 4.37.1 with a built mathlib4 checkout at commit 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf. In this directory run

```sh
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
```

The script checks the revision, copies all four sources into a new temporary directory, compiles with warnings as errors and checks twenty axiom reports. All twenty list only propext, Classical.choice and Quot.sound. The receipt records the source hashes and exact version.
