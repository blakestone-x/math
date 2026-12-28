# Integer thresholds for the variance theorem

28 December 2026 · [Statement](../intro.tex) · [Replay](check.sh) · [Receipt](receipt.txt)

## Exact scope

In [VarianceCases.lean](VarianceCases.lean), `critical D k` implements the three branches of $b(D,k)$ using the natural square root and ceiling division. For $D\ge9$, $k\ge3$, set $m=D-1$. The predicate `covered D k s` means that for every integer $2\le r\le\min(k,s)$ at least one of the following holds.

* $r(2s-r)<D$.
* $r<k$ and at least one of $s<k$ with $rs\le m$ or $rs+s-r\le m$.
* $r=s$ and either $r<k$ with $r^2-r\le m\le r^2-2$, or $r=k$ with $m=k^2-2$.

These are the numerical hypotheses of the [basic and cross lemmas](../descent.tex) and the [boundary lemma](../boundary.tex). Theorem `Variance.covered_iff` proves, for every natural $s$,

$$\text{covered}(D,k,s)\quad\Longleftrightarrow\quad s<b(D,k).$$

For each $D,k$, `uncovered_rank` gives a single admissible rank failing all three tests for every $s\ge b(D,k)$. In ambient dimension $n$, `dimension_iff` converts the cutoff to $n>Dk-b(D,k)$. Natural subtraction takes $s=0$ for $n>Dk$, so the rank test is then vacuous.

Theorem `construction_cases` proves that at $s=b(D,k)$ one of the three numerical regimes in [the constructions](../constructions.tex) applies. With $h=\lfloor\sqrt D\rfloor$, the two complete cases use $(r,a)=(k,2k)$ for $k\le h$ or $(h,h)$ for $k>h$. Both satisfy

$$r^2\le D,\qquad r\le s,\qquad
s-r=\left\lceil\frac{D-r^2}{a}\right\rceil,\qquad
s-r\le D-r^2\le a(s-r).$$

The transition has $k=h+1=s\ge4$, $k(k-1)<D\le k^2-2$ and $3\le k^2-m\le k$.

[VarianceSizes.lean](VarianceSizes.lean) verifies the equation counts, builds lists of nonempty group sizes with the required total and capacity, and checks the clique formula and the bound leaving the last two vertices isolated. It checks the test pair counts, the space needed for both [restriction and regularity](../coexistence.tex), and the summand sizes for $n\le D(k-1)$. Theorem `index_budget` verifies the integer step of the [index bound](../topology.tex). Removing $ak$ dimensions leaves the three tests valid at all admissible ranks exactly when $a<\lceil(n-(Dk-b))/k\rceil$ in the descent range.

All results are unbounded integer statements. The matrix lemmas, covariance and separation arguments, existence of codes and local minima, Hessian and topological conclusions, and the numerical matrix certificate remain outside the Lean proofs. Failure of the three numerical tests alone does not imply a local minimum.

## Replay

Use Lean 4.37.1 with a built mathlib4 checkout at commit `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`. Run in this directory on Linux with Bash and GNU coreutils.

```sh
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
```

The script checks versions, hashes the two sources, compiles them in a fresh temporary directory with warnings as errors and compares the axiom reports to the public theorem list. All 23 reports list only `propext`, `Classical.choice` and `Quot.sound`. The receipt records both SHA-256 hashes and the full tool versions.
