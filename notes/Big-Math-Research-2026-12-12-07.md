# Big Math Research checkpoint 07

**12 December 2026 · proposed proofs and exact checks · external review pending**

This checkpoint records four complete answers in their stated scope, one sharp asymptotic finite-parameter result, and one partial theorem. Every item was checked by a separate GPT-6.3 Astra/xhigh agent after the first draft. These are public proof proposals, not claims of community acceptance or priority.

## A monotonicity question has a negative answer

For the greedy \(B_h\)-set, let \(\gamma_k(h)\) be the \(k\)-th positive term. Nathanson and O'Bryant asked whether \(\gamma_k(h)<\gamma_k(h+1)\) always holds. It does not.

\[
\gamma_7(245)=14{,}981{,}306{,}408{,}989
>14{,}962{,}890{,}868{,}513=\gamma_7(246).
\]

The decrease is \(18{,}415{,}540{,}476\). The [paper](../Greedy-Bh/seventh/proof.pdf) also gives a proposed complete classification. Decreases occur exactly when

\[
h\ge245,\qquad h\bmod30\in\{1,5,11,15,21\},\qquad h\notin\{255,275\}.
\]

The seventh term is a degree-six quasipolynomial from \(h=92\), with least eventual period 300. A direct signed-sum search proves the first reversal without using the formula. The all-orders proof has a 300-ray exact certificate. Two fresh Python audits, an instrumented C++ replay, and the original independent generator agree. See the [project guide](../Greedy-Bh/seventh/README.md) and [audit](../Greedy-Bh/seventh/audit/rays.md).

Primary sources are Nathanson and O'Bryant's 2024 Journal of Integer Sequences paper and O'Bryant's 2025 Electronic Journal of Combinatorics paper, DOI [10.37236/12977](https://doi.org/10.37236/12977).

## A387094 is a permutation of the positive integers

Rémy Sigrist's alternating EKG-type sequence chooses a least larger peak and then a least smaller valley under gcd constraints. The [proposed proof](../A387094/proof.pdf) shows that every positive integer occurs exactly once. More generally, after any finite initial used set containing 1 and a current valley greater than 1, every prime divides infinitely many future peaks and every initially unused positive integer occurs.

The proof first forces all even values. If a prime appeared in only finitely many peaks, prime-gap descent makes almost all mixed products unavailable. Peaks would then have density zero. A fixed arithmetic progression of even valleys forces linearly many peaks, a contradiction. The argument uses the prime number theorem only for a fixed relative prime gap.

Two original implementations reproduce Sigrist's 10,001 published terms byte for byte. A hostile review added a third bit-set implementation, verified the OEIS PARI source checksum, and tested 11,264 finite starts. See the [proof and sources](../A387094/README.md) and [independent review](../A387094/audit/review.md).

## Exact second and third tree extremizers

Let \(\mathcal A(T)\) be total transmission irregularity, equivalently the hitting-time asymmetry index on a tree. For every \(n\ge9\), the largest value below the path is attained by attaching one leaf at a center of \(P_{n-1}\). The [second-place paper](../Tree-transmission/irregularity/proof.pdf) gives exact simultaneous lower gaps for every sorted transmission-tail difference \(D_k\), handles the end fork separately, and records the small-order ties.

For every \(n\ge15\), the unique third-largest value is attained by moving that leaf one step outward. With \(m=\lfloor n/2\rfloor\), its tripod arms are

\[
(1,m-2,n-m).
\]

The [third-place paper](../Tree-transmission/third/proof.pdf) proves a simultaneous \(D_k\) comparison from \(n=16\). Direct enumeration covers 81,134 trees through order 17, and two independent branch recurrences cover the finite range before the analytic argument starts. The stronger simultaneous statement fails at \(n=15\), although the third-place classification already holds there. See the [project guide](../Tree-transmission/third/README.md).

The source invariant and open path comparison are from Tamura, Palacios and Petojević, [arXiv:2612.03860](https://arxiv.org/abs/2612.03860). Searches found no earlier second- or third-place classification, but priority is not asserted.

## Type B Narayana Hankel immanants

Li, Li, Yang and Zhang asked whether every irreducible immanant of every minor of the type B Narayana Hankel matrix is coefficientwise nonnegative. The [proposed proof](../Narayana-immanants/proof.pdf) proves the stronger inequality

\[
\operatorname{Imm}_\lambda M\succeq \chi^\lambda(e)\det M\succeq0
\]

for weak row and column index lists, including repetitions. The key factorization evaluates dual-canonical-basis elements on a tridiagonal matrix as an off-diagonal monomial times nested principal minors. Kazhdan-Lusztig positivity survives the production-matrix factorization of the Hankel matrix. A three-parameter extension is sharp.

The independent review checked the quantum straightening convention, repeated-index normalization, product order, prepended-row identity, production moments, and character evaluations. It found no fatal gap. Symbolic checks cover 972,816 coefficients in the main verifier plus separate quantum and character tests. See the [guide](../Narayana-immanants/README.md) and [referee package](../Narayana-immanants/review/README.md).

The precise source is Li, Li, Yang and Zhang, *Advances in Applied Mathematics* 139 (2022), 102374, Conjecture 5.1, DOI [10.1016/j.aam.2022.102374](https://doi.org/10.1016/j.aam.2022.102374).

## Erdős #614 at fifteen vertices

For [Erdős Problem 614](https://www.erdosproblems.com/614), let $f(n,13)$ be the minimum number of edges in an $n$-vertex graph in which every fifteen vertices induce maximum degree at least 13. Equivalently,

\[
g(n)=\binom n2-f(n,13)
\]

is the largest number of edges in an $n$-vertex graph with no fifteen vertices inducing minimum degree at least two. The [proposed proof](../Erdos-614-fifteen-vertices/proof.pdf) gives

\[
g(n)\sim(n/2)^{6/5},\qquad g(n)\le(n/2)^{6/5}+O(n).
\]

Benson's generalized-hexagon construction shows that the upper error cannot be $o(n)$ and gives limsup linear coefficient at least $2/5$. The exact coefficient and exact finite values remain open. An independent reviewer reconstructed an explicit uniform linear constant, checked the path-overlap charging and source reductions, and reproduced all 208 overlap tests. This resolves the leading asymptotic for this fixed parameter, not Erdős #614 for every $k$. See the [verification guide](../Erdos-614-fifteen-vertices/README.md) and [review](../Erdos-614-fifteen-vertices/audit/review.md).

## Fixed-cut ultra-log-concavity

For Shankar's descent polynomial in the 321-avoiding three-row lattice-word class, the [fixed-cut theorem](../Shankar-lattice-words/log-concavity/cuts/cut.pdf) proposes that every cut fiber is ultra-log-concave. The proof identifies a lattice-path matroid and applies Lorentzian basis-polynomial theory to it and its dual. Exact word recursion agrees through \(k=20\).

This does **not** solve Shankar's Conjecture 9.3, which asks for log-concavity after summing the cut fibers. A plausible adjacent-fiber closure inequality fails already at \(k=8\), giving a useful negative finding and a sharper next target.

## Sharp next questions

1. Obtain an external expert review of the four complete answers and the representation-theoretic normalization in the Narayana proof.
2. Determine the optimal linear coefficient for Erdős #614 at \(k=13\).
3. Decide whether the fixed-cut Lorentzian measures can be coupled strongly enough to preserve log-concavity after summation.
4. Determine the fourth-largest total transmission irregularity and the eighth greedy \(B_h\) term.

No external submission or correspondence was made in this run.
