# Operator and trace class Lipschitz functions on the plane

**28 December 2026 · proposed solutions for specialist review**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Prior work](reviews/plane-classes-prior.md) · [Independent internal reviews](reviews/README.md) · [Reproducible checks](verify.py) · [Partial Lean proofs](formal/README.md) · [Continuation](HANDOFF.md)

## Two different meanings of a small change

For matrices, the operator norm measures the largest stretch in any one direction. The trace norm adds up the stretches along all singular directions. Applying a function to a normal matrix changes its eigenvalues and keeps its eigenvectors. For real spectra the functions with a uniform Lipschitz bound in these two norms coincide. What happens when eigenvalues can move in the plane?

In [§4, page 7 of their 2024 preprint](https://arxiv.org/pdf/2402.09843v1#page=7), Aleksandrov and Peller describe the coincidence question as unresolved. We propose a **strict inclusion** on the plane and on a closed disk. The comparison concerns ordinary differences $f(A)-f(B)$ for bounded normal operators with $A-B$ in the stated class. The operators need not commute.

* [The counterexample](plane-classes.tex) is a real compactly supported $C^1$ function. It satisfies $\|f(A)-f(B)\|_p\le C\|A-B\|_p$ with a single constant for every Schatten norm $1\le p\le2$. Its operator norm ratios are unbounded even for unitarily equivalent normal matrices with spectra in **any** disk about zero. Read the [variation lemma](rotating.tex) and then §10 for a proof independent of the general packing theorem.
* [The other direction](reverse.tex) holds on every closed planar set with the same constant. If $f$ is operator Lipschitz, each sum of the largest $k$ singular values of the output is bounded by that constant times the corresponding input sum for compact perturbations.
* [An exact characterization](symbols.tex) gives necessity in [Aleksandrov–Peller, Theorem 3.4.1](https://arxiv.org/abs/1611.01593v1). Two symmetric Borel Schur multipliers factor the difference through $z-w$ and $\bar z-\bar w$. The optimal joint bound equals the operator Lipschitz constant. The proof gives explicit conditions on the sums of squares of the factors.
* [Compact normals and finite matrices](compact.tex) answer the other questions in §4. A continuous scalar function preserves trace class differences of all compact normals exactly when it has a uniform trace norm estimate for finite matrices with spectra in some disk about zero. This is equivalent to trace class Lipschitzness on that disk. A local operator norm requirement would exclude the example.
* [Finite tests for Gohberg–Krein ideals](ideals.tex) cover the minimal and maximal ideals of every symmetric norming function. This addresses [Kissin, Potapov, Shulman and Sukochev, Problem 5.10 in the author manuscript](https://repository.londonmet.ac.uk/10510/1/Operator%20Lipsch%20Func%20Revision%20of%20Submission%20NEWVAR%20without%20showkeys.pdf) affirmatively for arbitrary sets with the finite-dimensional convention of Kissin and Shulman, Remark 2.1(iv). For sets containing zero, padding by zero suffices. Requiring both operators to be compact on a fixed infinite-dimensional space gives empty tests if zero is excluded. [Kissin and Shulman, 2005, Theorem 3.5](https://doi.org/10.1017/S0013091503000178) is a precedent for the operator norm test and for testing pairs within an ideal.
* [Quantitative separation](growth.tex) realizes every power $\beta\in(0,1/6]$ of $\min(p,1+\log N)$ as the growth of a single example's best Schatten $p$ estimate for $N$ by $N$ matrices, $p\ge2$. [The quotient](quotient.tex) by the closure of operator Lipschitz functions in the trace Lipschitz norm, modulo constants, contains a complemented copy of $\ell^\infty/c_0$. The closure is proper and uncomplemented.

The counterexample arranges eigenvalues in increasingly small pairs of disks. One matrix rotation makes changes at all depths add up in operator norm. In trace norm, a perturbation that keeps most of its size after cutting it into smaller diagonal blocks must have almost the same polar factor before and after cutting. Cycling the directions of the pairs forces the different depths to compete for this one factor. A separate estimate pays for spectral points that leave the disks. This last step makes the bound valid **throughout the plane**.

These are written proofs under review. No external referee, priority determination or full formal certification is claimed. In particular, the known equality for unrestricted commutator estimates in [Aleksandrov–Peller §3.6](https://arxiv.org/abs/1611.01593v1) uses a different hypothesis. See [the comparison and search limitations](reviews/plane-reverse-review.md).

## Sharp operator perturbation bounds on every compact Euclidean spectrum

The second problem optimizes over scalar functions subject to a Lipschitz bound. It uses a separate choice of function from the counterexample above.

A measuring rule can change by at most the distance between two inputs and still amplify a small change when applied to matrices. This happens because a change of eigenvectors can affect many scales together. How much amplification is possible if someone else chooses **every spectral point** and we can only rotate the eigenvectors?

Let $E$ be any compact set of positive diameter in a fixed $\mathbb R^d$. At scale $h$ count the largest number $P(E,h)$ of points separated by at least $h$. Our proposed answer for the largest output change, up to positive constants depending only on $d$, is

$$h\left(1+\log\min\{N,P(E,h)\}\right).$$

* One real 1-Lipschitz function on $\mathbb R^d$, chosen from $E$, works for every $0<h\le\operatorname{diam} E$, every $N\ge2$ including infinity and **every** commuting bounded selfadjoint tuple with joint spectrum exactly $E$. One may conjugate the tuple by a unitary $U$ with $\operatorname{rank}(U-I)\le N$, moving each coordinate by at most $h$ in operator norm.
* The same order holds for pairs of commuting tuples of size $N$ with each joint spectrum contained in $E$. Commutation is internal to each tuple. The upper bound works for all scalar 1-Lipschitz functions and can use the smaller of the two spectral packing numbers.
* For $d=2$ this gives ordinary perturbations of normal operators. In particular one cannot reduce the logarithmic exponent by requiring a thin or irregular planar spectrum while retaining the same packing number.
* The same function gives the sharp supremum of the Schatten $p$ norm commutator ratio for $2\le p\le\infty$ and finite-rank skew-adjoint generators of rank at most $N$. The order is $\min\{p,1+\log\min(N,|E|)\}$. The generator can vary. The [earlier real-spectrum result](../README.md) also ensures monotonicity and handles the dual range on the line.

### What is different from known results

[Aleksandrov and Peller, Theorem 3.14.1](https://arxiv.org/abs/1611.01593v1) proved that a closed planar set on which every Lipschitz function is operator Lipschitz must be finite. A sparse subsequence suffices there. The claim here is quantitative on **every** finite set, including the least favorable arrangement of a given size. [Their Theorem 5.9 on normal operators](https://arxiv.org/abs/1108.4637v1) concerns unrestricted commutators. Even complex conjugation on a disk exhibits a logarithmic loss for those tests, while preserving ordinary distances exactly.

The [upper bound](upper.tex) applies the [Caspers–Sukochev–Zanin weak type theorem](https://doi.org/10.5802/aif.3195) to a rank-one dual test. We credit that input and the [Mendel–Naor skeleton theorem](https://arxiv.org/abs/1112.3416v2). The main contribution proposed here is the lower bound. It requires the **same** skew generator to have small commutators with every coordinate. We know of no earlier uniform lower estimate with these quantifiers. The search was incomplete.

### How the proof works

1. [Extract a hierarchy](reduction.tex) retaining a fixed fraction of the logarithm of the set size. We include an elementary proof of the needed consequence of metric skeleton theory. A weighted count of smaller children quantifies how much branching survives an equal-mass pruning.
2. [Branching](binary.tex) gives one part of the logarithm. At each split replace one row in the direction of the separating vector. A quadratic invariant keeps all coordinate commutators under control even as directions change.
3. [Long paths](paths.tex) give the other part. A compressed Hilbert transform measures entropy exactly. Using one preferred coordinate on each local family leaves small violations of the row conditions in other directions. A recursion with positive matrices controls the accumulated cost of correcting these means, including when the matrices are singular or have different eigenvectors. The corrections leave the scalar test unchanged.
4. [Fit all scales](scales.tex) by clamping between distance cones. Fourier division bounds each generator by the inverse separation. Thus later edits cost only a bounded additive error on earlier tests. [Schatten extension](schatten.tex) uses the same tests with a cardinality cutoff.

### Dependence on the norm

[Below two](trace-lower.tex), every infinite compact spectrum allows one function giving sharp rank-dependent commutator ratios simultaneously in all Schatten norms. For [finite spectra](rotating.tex) the smallest possible trace norm amplification over planar sets of $n$ points is between $c\sqrt{\log n}$ and $C(\log n)^{5/6}$. For [prescribed perturbation size](budgets.tex) the packing scale becomes $h/N^{1/p}$. On [perfect spectra](profiles.tex) the optimal trace amplification can exhibit every packing logarithm power between $5/6$ and $1$, even with arbitrarily small bi-Lipschitz distortion between the examples.

## Verification

Run from this directory with Python 3.12, SymPy 1.14, NumPy 2.3.5, TeX Live and the pinned Lean environment described [here](formal/README.md).

~~~bash
set -o pipefail
python3 -B verify.py | diff -u checks.txt -
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
out=$(mktemp -d)
latexmk -pdf -halt-on-error -outdir="$out" paper.tex
diff -u <(pdftotext -layout paper.pdf -) <(pdftotext -layout "$out/paper.pdf" -)
~~~

The [exact rational tests](checks.txt) exercise centering, first moments, 17 overlapping correction terms on 64 leaves, action on every input in both coordinates, the order of noncommuting factors, and the martingale and terminal-leaf energy estimates. They use synthetic data for those identities and a discrete skew matrix for the centering check. Additional exact checks cover 23,376 ordered pairs in the disk construction and the Haar tests at depths 1 through 6. The remaining 25 polar, 16 tensor and 900 supplementary polar tests use floating point arithmetic. The fifteen Lean results verify supporting inequalities, including the corrected $\epsilon/p$ polar normalization. The scripts do not certify the full proof.

## Follow-up on the trace exponent · 28 December 2026

A [Walsh construction](reviews/lower-cycle.md) with a [concave majorant proof](reviews/lower-cycle-bellman.md) gives a trace ratio at least $c h^{2/3}$ on every complete lacunary binary planar tree of height $h$ with one arbitrary direction per level and consecutive scale ratios at most $10^{-3}/h$. The scalar argument has a [matching minimax upper bound](reviews/bellman-review.md). The upper bound covers the martingale model. The full matrix variation bound, and the extremum over all planar configurations, remain open. See the [continuation](HANDOFF.md) and the [harmonic extension results](../../Harmonic/README.md).
