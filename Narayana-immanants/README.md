# Type B Narayana Hankel immanants

**12 December 2026 · AI-assisted proof proposal, external review pending**

[Seven-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Independent finite checks](verify.py) · [Expected output](verification.txt)

Set $W_n(t)=\sum_{j=0}^n\binom{n}{j}^2t^j$ and $H_{ij}=W_{i+j}(t)$ for nonnegative indices. Take any square matrix $M$ selected from $H$ in increasing row and column order. Repetitions are allowed. For every irreducible character $\chi^\lambda$ of the symmetric group on those slots, the proposed theorem gives the coefficientwise inequalities

$$
\operatorname{Imm}_\lambda(M) \succeq \chi^\lambda(e)\det M \succeq 0.
$$

For strictly increasing selections this implies [Li, Li, Yang and Zhang, Conjecture 5.1](https://doi.org/10.1016/j.aam.2022.102374). Their paper proves the determinant result by a network with signed weights. [Fang's 11 December preprint](https://hexagonmath.org/2612.01171v1) reports irreducible nonnegativity through order four, a determinant comparison for the hook $(2,1^{k-2})$ in every order, and formulas for extreme coefficients. We do not claim the known determinant result or those special cases as new. A search for subsequent work on this conjecture and on tridiagonal Kazhdan–Lusztig immanants did not locate an earlier all-orders answer. Priority remains unverified.

## Why the argument works

The character sum keeps track of a permutation of the selected slots. Expand the corresponding group algebra element in the Kazhdan–Lusztig basis. Products of these basis elements have nonnegative structure constants. Repeated labels arise naturally when one expands a matrix product and sorts its intermediate indices.

The key step is [Lemma 2 on page 4](proof.pdf). For a tridiagonal matrix, each relevant basis coefficient factors as an off-diagonal monomial times nested principal minors. The proof checks a quantum matrix normalization where the exponent for inserting a single off-diagonal factor depends only on the row and column sums. This allows arbitrary repetitions.

Theorem 3 transfers positivity from tridiagonal matrices to their output and Hankel matrices. Corollary 4 varies the first diagonal entry to $a+bt$ and the first down step to $ct$, leaving the other level, up and down steps at $1+t,1,t$. Coefficientwise positivity for all irreducible immanants is equivalent to

$$
a\ge0,\qquad b\ge0,\qquad 0\le c\le a+b.
$$

The original problem is $(a,b,c)=(1,1,2)$. The boundary case $c=a+b$ includes both families in Theorem 4.3 of the source paper.

## Dependencies to review

* [Haiman, Lemma 1.1 and (8.12)](https://math.berkeley.edu/~mhaiman/ftp/heckeimm/jams1.pdf) give the character and multiplication inequalities used on page 2.
* [Skandera and Lambright, (33), (47), (52)](https://dmtcs.episciences.org/articles/2703/download) supply the double-coset duality for repeated indices. The conversion between the two bar conventions is on page 3.
* [Zhang, Theorem 3.2 and Proposition 3.6](https://arxiv.org/pdf/math/0510288) supply the canonical-basis characterization and determinant identity. For nonmonotone diagonal exponents one deletes zero rows and columns at every stage, preserving index order.

The manuscript invokes these results. It contains no formal verification of them. A critical check is that the factor $v^{c_{i+1}-r_i}$ on page 4 remains the same for every surviving term, including terms that already contain the inserted variable.

## Reproduce the checks

From this directory with Python 3.9 or later, run

```sh
python3 verify.py > actual.txt
diff -u verification.txt actual.txt
```

The verifier uses the standard library. It builds the Kazhdan–Lusztig columns by Hecke multiplication and elimination. It then expands the proposed formula in independent commuting entries of a generic tridiagonal matrix and compares with the permutation definition. The test covers **972,816 permutation coefficients** from 5,661 pairs of weakly increasing lists.

| Generic matrix | List lengths | List pairs | Permutation coefficients |
|---|---|---:|---:|
| $4\times4$ | 1 through 5 | 4,877 | 408,336 |
| $3\times3$ | 6 | 784 | 564,480 |

For three selections at each order through six it also computes the Hankel entries directly from binomial squares. It checks the Kazhdan–Lusztig coordinates by triangular elimination and evaluates each irreducible character independently by Jacobi–Trudi. These finite checks test the conventions and examples. The proposed all-orders proof is mathematical.

Build the manuscript using `tectonic proof.tex`. No data files are required.

## What remains

A signed network proving total nonnegativity alone does not supply an immanant comparison, and considering only distinct indices would leave a gap at matrix multiplication. A natural extension is to classify wider bands for which coefficientwise nonnegative minors imply coefficientwise nonnegative Kazhdan–Lusztig immanants. The argument on page 4 only strips the outer diagonals, so it does not settle that question.
