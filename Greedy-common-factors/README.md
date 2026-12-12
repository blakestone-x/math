# Three greedy permutations with a common factor

**Proof proposals for external review · 12 December 2026**

[Paper](proof.pdf) · [Editable LaTeX](proof.tex) · [Checks](verify.py) · [Expected output](verification.txt)

| Original question | Result |
|---|---|
| In Michel Lagneau’s [A245281](https://oeis.org/A245281), successive terms share a decimal digit and a nontrivial factor. Robert Israel asked whether all integers from two occur. | Yes. More generally, require a common block of $r$ digits in base $b$. Starting at $D=\max(2,b^{r-1})$, every $v\ge D$ occurs by position $(8b^{3r+2}v^2)^3+1$. |
| In Rémy Sigrist’s [A369293](https://oeis.org/A369293), successive terms after the initial 1 have a nonconstant common polynomial factor over $\mathbb F_2$. Is this a permutation? | Yes. The same rule lists all monic polynomials over any finite field in a greedy order that prefers smaller degrees. |
| In Sigrist’s [A369294](https://oeis.org/A369294), each new term shares a polynomial factor with the term two places back and is coprime to the preceding term. Is this a permutation? | Yes, with the same extension to every finite field. For both rules, ties within each degree may be ordered arbitrarily. |

## Proofs and earlier work

For the digit problem, an omitted $v$ bounds the number of even terms. For each possible leading block, there is a small unused even multiple of a prime dividing $v$ that contains both that block and the leading block of $v$. This bounds the next term after any even term. Counting smaller even candidates then bounds every transition. For a prime predecessor, looking back one extra step gives the required estimate.

The polynomial versions use the encoding in [A091255](https://oeis.org/A091255). The classical integer precedents are [Lagarias, Rains and Sloane](https://arxiv.org/abs/math/0204011) and [Applegate, Havermann, Selcoe, Shevelev, Sloane and Zumkeller](https://arxiv.org/abs/1501.01669). The proof explicitly adapts the latter paper’s Theorem 1. Replacing a new irreducible factor by a lower-degree power of a fixed irreducible shows that every irreducible divides infinitely many terms.

## Verification

Run these commands with Python 3.10 or later and a LaTeX installation.

```sh
python3 -B verify.py | diff -u verification.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
```

The script checks each rule against the first 16 published terms, computes 2,000 terms of each sequence, and compares two methods of computing every polynomial gcd for inputs 1 through 255. It also tests 27 base and block-length combinations. The proofs are independent of these finite diagnostics. No claim of priority or formal verification is made.

A remaining question is whether the position of $v$ in A245281 admits a linear upper bound.
