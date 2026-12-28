# Sharp operator perturbation bounds on every compact Euclidean spectrum

**28 December 2026 · proposed proof for specialist review**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Literature search](reviews/planar-prior.md) · [Independent internal reviews](reviews/README.md) · [Exact checks](verify.py) · [Partial Lean proof](formal/README.md) · [Continuation](HANDOFF.md)

## The question

A measuring rule can change by at most the distance between two inputs and still amplify a small change when applied to matrices. This happens because a change of eigenvectors can affect many scales together. How much amplification is possible if someone else chooses **every spectral point** and we can only rotate the eigenvectors?

Let $E$ be any compact set of positive diameter in a fixed $\mathbb R^d$. At scale $h$ count the largest number $P(E,h)$ of points separated by at least $h$. Our proposed answer for the largest output change, up to positive constants depending only on $d$, is

$$h\left(1+\log\min\{N,P(E,h)\}\right).$$

* One real 1-Lipschitz function on $\mathbb R^d$, chosen from $E$, works for every $0<h\le\operatorname{diam} E$, every $N\ge2$ including infinity and **every** commuting bounded selfadjoint tuple with joint spectrum exactly $E$. One may conjugate the tuple by a unitary $U$ with $\operatorname{rank}(U-I)\le N$, moving each coordinate by at most $h$ in operator norm.
* The same order holds for pairs of commuting tuples of size $N$ with each joint spectrum contained in $E$. Commutation is internal to each tuple. The upper bound works for all scalar 1-Lipschitz functions and can use the smaller of the two spectral packing numbers.
* For $d=2$ this gives ordinary perturbations of normal operators. In particular one cannot reduce the logarithmic exponent by requiring a thin or irregular planar spectrum while retaining the same packing number.
* The same function gives the sharp supremum of the Schatten $p$ norm commutator ratio for $2\le p\le\infty$ and finite-rank skew-adjoint generators of rank at most $N$. The order is $\min\{p,1+\log\min(N,|E|)\}$. The generator can vary. The [earlier real-spectrum result](../README.md) also ensures monotonicity and handles the dual range on the line.

## What is different from known results

[Aleksandrov and Peller, Theorem 3.14.1](https://arxiv.org/abs/1611.01593v1) proved that a closed planar set on which every Lipschitz function is operator Lipschitz must be finite. A sparse subsequence suffices there. The claim here is quantitative on **every** finite set, including the least favorable arrangement of a given size. [Their Theorem 5.9 on normal operators](https://arxiv.org/abs/1108.4637v1) concerns unrestricted commutators. Even complex conjugation on a disk exhibits a logarithmic loss for those tests, while preserving ordinary distances exactly.

The [upper bound](upper.tex) applies the [Caspers–Sukochev–Zanin weak type theorem](https://doi.org/10.5802/aif.3195) to a rank-one dual test. We credit that input and the [Mendel–Naor skeleton theorem](https://arxiv.org/abs/1112.3416v2). The main contribution proposed here is the lower bound. It requires the **same** skew generator to have small commutators with every coordinate. We know of no earlier uniform lower estimate with these quantifiers. The search was incomplete.

## How the proof works

1. [Extract a hierarchy](reduction.tex) retaining a fixed fraction of the logarithm of the set size. We include an elementary proof of the needed consequence of metric skeleton theory. A weighted count of smaller children quantifies how much branching survives an equal-mass pruning.
2. [Branching](binary.tex) gives one part of the logarithm. At each split replace one row in the direction of the separating vector. A quadratic invariant keeps all coordinate commutators under control even as directions change.
3. [Long paths](paths.tex) give the other part. A compressed Hilbert transform measures entropy exactly. Using one preferred coordinate on each local family leaves small violations of the row conditions in other directions. A recursion with positive matrices controls the accumulated cost of correcting these means, including when the matrices are singular or have different eigenvectors. The corrections leave the scalar test unchanged.
4. [Fit all scales](scales.tex) by clamping between distance cones. Fourier division bounds each generator by the inverse separation. Thus later edits cost only a bounded additive error on earlier tests. [Schatten extension](schatten.tex) uses the same tests with a cardinality cutoff.

## Verification

Run from this directory with Python 3.12, SymPy 1.14, TeX Live and the pinned Lean environment described [here](formal/README.md).

~~~bash
set -o pipefail
python3 -B verify.py | diff -u checks.txt -
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
out=$(mktemp -d)
latexmk -pdf -halt-on-error -outdir="$out" paper.tex
diff -u <(pdftotext -layout paper.pdf -) <(pdftotext -layout "$out/paper.pdf" -)
~~~

The [exact rational tests](checks.txt) exercise centering, first moments, 17 overlapping correction terms on 64 leaves, action on every input in both coordinates, the order of noncommuting factors, and the martingale and terminal-leaf energy estimates. They use synthetic data for those identities and a discrete skew matrix for the centering check. The eight Lean results verify supporting inequalities. Neither test suite certifies the full proof.
