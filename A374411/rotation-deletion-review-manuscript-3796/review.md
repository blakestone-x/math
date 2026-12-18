---
title: "Deletion rigidity in circular rotation permutations"
subtitle: "Sharp quadratic envelopes, irrationality exponents, and exact last collisions"
author: "Blake Stone research repository"
date: "18 December 2026 | Review draft"
geometry: "margin=0.92in"
fontsize: 11pt
toc: true
abstract: >-
  Translating surviving labels preserves their circular deletion pattern. We determine when the converse holds: an exact formula in isolated convergent windows, a sharp envelope for bounded-type rotations, and logarithmic growth exponents for arbitrary irrational slopes. For the golden slope the normalized cutoff has distinct exact lower and upper limits. The proof combines short-arc lattice coordinates with numerical rank bounds, and exhibits sharp collisions.
numbersections: true
colorlinks: true
linkcolor: blue
urlcolor: blue
---

# Introduction and results

Let \(\theta\) be irrational. List the labels \([n]=\{1,\ldots,n\}\) by their points \(\{j\theta\}\) on the oriented circle. Deleting \(k\) labels gives a cyclic order on the surviving **numerical ranks**. Equality is up to change of the starting point, not reflection. Translating all labels rotates their orbit points by a common angle and therefore preserves the circular pattern. Our question is when translation is the only way to obtain the same pattern.

Write \(R_\theta(k)\) for the least \(N\ge k+2\) from which this rigidity holds for **every** \(n\ge N\). When \(n\) is rigid, the number of circular patterns is exactly \(\binom{n-1}{k}\), by normalizing a surviving minimum to 1. Its linear counterpart is \((n-k)\binom{n-1}{k}\). Below the cutoff this number is not asserted to be monotone.

The ambient orders are the Sós permutations studied by [Bockting-Conrad, Kashina, Petersen and Tenner](https://arxiv.org/abs/2007.01132). We study a different object: equality of large deletion patterns inside one fixed orbit. There are three mechanisms:

1. Compare **numerical** ranks in two retained sets. The difference between corresponding labels has oscillation at most the deletion budget.
2. Traverse the **circular** order. A change of that difference forces a nonzero angular change between matched gaps, controlled by Diophantine separation.
3. Charge missing labels to the same subset, both in its numerical interval and in its enlarged angular gap. This additional constraint is essential to a sharp result.

In schematic form, if \(i\to j\) is an oriented edge of the common circular rank pattern,
\[
 (u_i\to u_j,\ v_i\to v_j)
 \quad\Longrightarrow\quad
 \text{matched gap difference}\equiv
 ((v_j-u_j)-(v_i-u_i))\theta\pmod 1 .
\]
Every subsequent rigidity proof uses this congruence, but the deletion charges differ. A single swap supplies sharp lower witnesses.

**Results.** For \(\theta\) of bounded type the cutoff is
\[
 R_\theta(k)=
 \max_{\substack{q\le k\\q\ {\rm a\ convergent\ denominator}}}
       \frac{k-q}{\|q\theta\|}+O_\theta(k).
\]
For the golden slope the normalized limit fails to exist: its liminf is about \(0.528\), and its limsup about \(0.559\). For any slope, the lower logarithmic growth exponent is 2 and the upper one is exactly the irrationality exponent. A separate large-jump theorem gives \(R_\theta(q)=2Q+q\) under an explicit gap condition on consecutive denominators. A short-arc lattice identity then gives the exact cutoff for every budget in an isolated convergent window. A fractional-record condition determines which of two consecutive corrections occurs. The first sections also supply an exact OEIS counterexample and classify single-deletion collisions in arbitrary cyclic permutations.

A quadratic-scale theorem does not imply a single constant; a logarithmic exponent does not imply a pointwise asymptotic; and the large-jump theorem does not cover all deletion budgets. The OEIS counterexample below is to an upper bound comparing different sequences, not to the separate greedy two-deletion conjecture.

# Recutting rotation patterns and the golden counting problem

For irrational \(\theta\), put the labels \(1,\ldots,n\) in the oriented circular order of their fractional parts \(j\theta\). Standardize a retained subset by replacing its labels by increasing numeric ranks. Count circular patterns up to rotation, not reflection. Each circle pattern of size \(m\) contributes exactly \(m\) distinct linear patterns by choosing the start. At \(\theta=(3-\sqrt5)/2\), the argsort is [OEIS A194832](https://oeis.org/A194832) and its linear pattern count \(T(n,m)\) is [A374411](https://oeis.org/A374411).

## A false inequality and an exact replacement

For every irrational slope, the circular count at size \(k+1\) is exactly the number of linear \(k\)-patterns in the single word obtained by cutting the whole ambient circle just after label 1, reading one turn, and omitting 1. Translate each retained \((k+1)\)-set so its minimum is 1: the set stays in \([n]\) and all its orbit points rotate by the same angle. Now start at that minimum, remove the initial rank 1 and decrement the other ranks. The inverse prepends 1 after increasing the ranks. This is a bijection on pattern classes.

A374411's displayed formula asserts \(T(n,k+1)/(k+1)\le {\rm A371823}(n-1,k)\), but at \(n=11,k=7\) the two sides are \(912/8=114>113\). Use the A194832 row \((8,3,11,6,1,9,4,7,2,10,5)\) and the greedy [A371822](https://oeis.org/A371822) row \((7,2,10,5,8,3,6,1,9,4)\). The exact checker enumerates the 165 circular subsets and 120 subsets of each linear word and verifies the recut class-set identity. Replacing the greedy count on the right by the unrestricted maximum [A373778](https://oeis.org/A373778) gives a valid bound at every entry, by the recut identity. This example deletes three entries in the length-ten greedy word and does not refute the separate two-deletion conjecture.

## Rotation rigidity for fixed deletion counts

Let \(m=n-k\ge2\), \(k\ge1\), \(G_n\) the maximum circular gap of the ambient orbit, and \(\Delta_k=\min_{1\le j\le2k}\|j\theta\|>0\). If \((k+1)G_n<\Delta_k\), then two \(m\)-subsets give the same circular pattern exactly when one translates to the other. The linear count is then \((n-k)\binom{n-1}{k}\). This holds eventually for each fixed \(k\) since the irrational orbit is dense and the circle compact.

Pair the two subsets by numeric rank as \(a_i,b_i\). Both lie in \([i,i+k]\), so the displacement \(d_i=b_i-a_i\) lies in \([-k,k]\). Equality of circular patterns matches the clockwise gaps. Every such gap has length at most \((k+1)G_n\), since it consists of at most \(k+1\) ambient gaps. The difference of lengths of corresponding gaps from rank \(i\) to rank \(j\) is congruent modulo one to \((d_j-d_i)\theta\); its absolute value is less than \(\Delta_k\). Thus the displacement is the same at each consecutive pair of circular ranks. Conversely translations preserve the order. Normalizing each subset to minimum 1 gives exactly \(\binom{n-1}{k}\) translate classes.

For the golden slope it suffices that \(n\ge20(k+1)^2\). Fibonacci convergent denominators have successive ratio at most 2. For successive denominators \(q\le n<q'\), the first \(q\) points have signed displacements from a uniform \(q\)-grid in an interval of width \(<1/q'\), by the continued-fraction bound on slope error \(<1/(qq')\). This width is smaller than \(1/q\), so the order of the grid is preserved and \(G_n<1/q+1/q'<4/n\). If \(b\) is the nearest integer to \(j\theta\), the product \((j\theta-b)(j\theta'-b)\), with conjugate \(\theta'=(3+\sqrt5)/2\), is a nonzero integer. Its second factor has absolute value at most \(j\sqrt5+1/2\). Hence \(\Delta_k\ge1/(2\sqrt5 k+1/2)\); the stated quadratic cutoff yields the guard.

## Sharp first three golden diagonals

The formula holds for \(k=1\) from \(n=5\), for \(k=2\) from \(n=8\), and for \(k=3\) from \(n=13\), with preceding counts \(T(4,3)=6<9\), \(T(7,5)=60<75\), and \(T(12,9)=1458<1485\).

For \(k=1\) deleting opposite extremes is a translation. For deletions \(a<b\) not both extremes, the increasing rank map from the subset missing \(b\) to the subset missing \(a\) fixes all labels outside \([a,b]\), at least one of which exists, and sends \(x\) to \(x+1\) for \(a\le x<b\). Cut at any fixed label. Equality of the linear orders makes each shifted pair occupy the same block between successive fixed labels. By chaining these pairs, \([a,b]\) occupies one such block. In that block the order of \((x,x+1)\) propagates to the next pair by applying the rank map to both labels, so the block is monotone and forces a cyclic bond of consecutive numeric labels. But any consecutive pair is in a five-label consecutive window, whose circular order is a translate of row 5, \((3,1,4,2,5)\), with no such bond. This rules out all nonextreme collisions for \(n\ge5\). The initial \(T(2,1),T(3,2),T(4,3)\) are \(1,2,6\).

For \(k=2,3\) the exact quadratic-arithmetic replay verifies \(3G_{34}<\Delta_2\) and \(4G_{55}<\Delta_3\). Monotonicity of the gaps certifies the remaining tails. Exhaustive enumeration checks \(8\le n<34\) and \(13\le n<55\), with 5,928 pairs and 340,340 triples. The exact neighbor comparisons use integer squares below the guarded safe-integer bound.

# The arbitrary circular permutation with one deletion

Let \(n\ge3\). For an arbitrary cycle on \([n]\), form the path subgraph whose edge between \(j\) and \(j+1\) is present if those labels are cyclic neighbors, and let \(B\) be its edge count. For a pair of deleted labels other than the two extremes, the deletion patterns agree exactly when every bond between the two labels is present. Deleting 1 or \(n\) gives the same pattern exactly when the cycle is a Sós order. Thus the distinct count is
\[
 n-B-\mathbf 1_{\{\text{Sós order and }B<n-1\}}.
\]

For ordinary pairs, delete \(a<b\) and cut at a label outside \([a,b]\). The common outside labels have the same ranks in the two standardized lists and delimit matching blocks. The endpoints \(a,b\) must be in the same block, since otherwise the corresponding block lengths differ. Any other nonempty block of \([a,b]\) would compare a finite set with its unit translate: the relabeling from deleting \(a\) to deleting \(b\) decrements the intervening ranks. Hence \([a,b]\) is a single block. Within it each \(x,x+1\) had positions differing by at most one, because the corresponding standardized positions coincide after one deletion each. The block is monotone. Conversely a monotone contiguous block makes both deletions agree.

For the extreme pair, relabel the cycle \(0,\ldots,N\) where \(N=n-1\). The extreme deletions agree if and only if the cyclic orders on \(0,\ldots,N-1\) and \(1,\ldots,N\) are translates as labeled orders. This condition passes to the prefix by restriction to the common middle and subtracting one. Induct on \(N\); the case \(N\le2\) is immediate. Choose a slope \(\theta\) realizing the prefix and let \(p/q<r/s\) be the neighboring Farey fractions of order \(N-1\) enclosing \(\theta\). Then \(qr-ps=1\) and \(q+s\ge N\). Put \(a=q\theta-p\) and \(b=s\theta-r+1\). These are the smallest positive and largest coordinates in the prefix. For instance, for each \(1\le j<N\), write \((j,\lfloor j\theta\rfloor)\) in the integer basis \((q,p),(s,r)\). The second coefficient is nonpositive because \(\lfloor j\theta\rfloor/j\le p/q\); the first is at least one. Then \(j\theta-\lfloor j\theta\rfloor\ge a\). Using ceilings gives the symmetric bound.

The translate condition prescribes a unique insertion gap for \(N\) in the middle \(1,\ldots,N-1\). If that gap does not contain 0 in the prefix, the slope already gives the only compatible extension. Otherwise the rotation coordinate \(u=\{N\theta\}\) satisfies \(u<a\) or \(u>b\). Suppose \(q+s>N\) and \(u<a\). Then \(x_{N-q}=1+u-a\le b\) implies \(u\le a+b-1\); it follows that \(x_{q+s-N}=a+b-u-1\) lies in \([0,a)\). Both indices are in the old middle, and irrationality excludes zero, contradicting minimality of \(a\). The other case follows by reflecting \(\theta\). Thus \(q+s=N\). At the reduced mediant of denominator \(N\), label \(N\) meets 0 and no other point collides. Irrational slopes to either side realize both possible extensions. Conversely, every Sós cycle satisfies the extreme translation condition.

By the beta-zero Farey correspondence in [Sós Permutations](https://arxiv.org/abs/2007.01132), there are \(\sum_{j=1}^{n-1}\varphi(j)\) such cycles. A uniformly sampled \(n\)-cycle has expected \(B=2\), and only the two monotone cycles have \(B=n-1\). Its expected distinct count is therefore
\[
 n-2-\frac{\sum_{j=1}^{n-1}\varphi(j)-2}{(n-1)!}.
\]

# Finite-scale bounds and the quadratic criterion

Fix any irrational slope \(\theta\). Order labels \(1,\ldots,n\) around the circle by \(\{j\theta\}\), and take circular standardized patterns up to rotation, not reversal. Let \(R_\theta(k)\) be the least \(N\ge k+2\) such that for every \(n\ge N\), two \((n-k)\)-subsets give the same circular pattern only if they translate as integer sets. This is also the eventual cutoff for the linear pattern count \((n-k)\binom{n-1}{k}\): translation always preserves the pattern, and there are exactly \(\binom{n-1}{k}\) classes after normalizing each minimum to 1. This is the rotation setting of [3771](https://github.com/blakestone-x/math/blob/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/rotation-deletion-rigidity-3771/theorem.md); for the golden slope it is [OEIS A374411](https://oeis.org/A374411).

**Theorem.** Write \(q,Q\) for consecutive sufficiently large continued-fraction denominators of \(\theta\).
* If \(q\le k<Q\), then \(R_\theta(k)\le(k+1)(q+Q)\).
* If \(q<k\), a nontranslation collision occurs at every \(n\) with \(k+2\le n\le (k-q)Q\).
* Consequently, for every irrational slope and every sufficiently large \(k\), nontranslation collisions persist at all \(k+2\le n\le\lfloor k^2/(2\sqrt2)\rfloor\). The cutoff is \(\Theta_\theta(k^2)\) exactly when the continued-fraction partial quotients of \(\theta\) are bounded. For unbounded partial quotients, \(\limsup_{k\to\infty}R_\theta(k)/k^2=\infty\); more precisely \(qQ<R_\theta(2q)\le(2q+1)(q+Q)\) whenever \(Q>2q\) and \(q\) is large.
* For \(\theta=(3-\sqrt5)/2\) and \(\phi=(1+\sqrt5)/2\),
\[
 \liminf_{k\to\infty}\frac{R_\theta(k)}{k^2}
 \ge \frac{\sqrt5\,\phi}{(1+\phi)^2},
 \qquad
 \limsup_{k\to\infty}\frac{R_\theta(k)}{k^2}\le\sqrt5 .
\]
Along \(k=2F_j\), the lower limit is at least \(\sqrt5/4\). These bounds do not identify a sharp constant or settle the separate greedy two-deletion conjecture.

## Separation and a finite block

Choose consecutive convergents \(p/q,P/Q\) with signed errors of opposite sign, smaller in magnitude at \(Q\), and let \(\delta=|q\theta-p|\), \(\delta'=|Q\theta-P|<\delta\). For every \(0<j<Q\) and integer \(h\), expand \((j,h)=a(q,p)+b(Q,P)\) in the unimodular convergent basis. If \(b=0\) then \(a\ge1\) and \(|j\theta-h|\ge\delta\). If \(b>0\), then \(a\le-1\); if \(b<0\), then \(a\ge1\). In either case the two error terms have the same sign and the first has magnitude at least \(\delta\). Thus \(\min_{1\le j\le k}\|j\theta\|=\delta\) for \(q\le k<Q\). Also \(\delta<1/Q\) by \(Q\delta+q\delta'=1\), the convergent determinant identity.

A block of \(q+Q\) consecutive labels has maximum circular gap exactly \(\delta\). Reflect the circle if needed so \(q\theta-p=\delta\) and \(Q\theta-P=-\delta'\). On the label range \(0,\ldots,q+Q-1\), advance by \(q\) modulo \(q+Q\). Each step is either \(+q\) or \(-Q\), hence has positive clockwise length \(\delta\) or \(\delta'\), respectively. Coprimality makes this one cycle; its total of \(Q\delta+q\delta'\) is one full turn. Thus it is the actual clockwise order. Translation on the circle gives the same maximum gap for every block.

## The finite upper and lower bounds

For \(n\ge(k+1)(q+Q)\), any open arc of length \(>\delta\) contains at least one ambient point from each of \(k+1\) disjoint successive full blocks. It cannot be a gap after deleting only \(k\) points. In two retained subsets with equal patterns, pair numeric ranks as \(a_i,b_i\), let \(d_i=b_i-a_i\), and note that \(a_i-i\) and \(b_i-i\) are nondecreasing in \([0,k]\). Therefore \(|d_i-d_j|\le k\). The difference between matching consecutive clockwise gap lengths (both positive and at most \(\delta\)) is congruent to \((d_j-d_i)\theta\), and has absolute value \(<\delta\). The separation proved above implies \(d_j=d_i\) for each such pair. All displacements agree, proving the upper bound.

For the lower bound, swap labels \(2\) and \(q+2\), deleting the \(q-1\) labels strictly between them and every label in the open short arc between their circle positions, along with the unused endpoint. The short arc has length \(\delta\). For large \(q\) it avoids label 1 since \(\|\theta\|>\delta\); the numeric deletion also avoids 1. The replacement has both the same numeric rank and the same circular slot among all other common labels. Both sets have minimum 1 and are distinct, so they are not translates. In any block of at most \(Q\) ambient labels, two distinct points have circular separation at least \(\delta\) by the unimodular argument, so the open arc contains at most one point from the block. The two subsets each delete the same number of labels, at most \(q+\lceil n/Q\rceil\le k\) in the asserted range. To reach exactly \(k\) deletions, keep label 1 and the respective swap endpoint in each subset and delete the same additional common labels. This is possible since \(n-k\ge2\), and preserves the pattern equality and distinct minima-normalized sets.

For all sufficiently large \(k\) choose the largest denominator \(q\le k/2\), making its successor \(Q>k/2\). Then \((k-q)Q>k^2/4\), giving a first universal lower bound. To get the stated constant, put \(a=q/k\), \(b=Q/k\). If \(b\ge1/\sqrt2\), then \((1-a)b\ge 1/(2\sqrt2)\). Otherwise \(1/2<b<1/\sqrt2\) and \(Q<k\); using the next denominator \(Q'\ge q+Q\) supplies the alternative normalized bound \((1-b)(a+b)\). The maximum of \((1-a)b\) and \((1-b)(a+b)\) is at least their intersection value \(b(1-b^2)\) (at \(a=b^2\)). This concave function has minimum \(1/(2\sqrt2)\) on \([1/2,1/\sqrt2]\). Bounded partial quotients imply \(Q=O_\theta(q)\), so the upper bound is quadratic. If ratios \(Q/q\) are unbounded along a subsequence, use \(k=2q\) and the finite bounds to obtain \(qQ<R_\theta(2q)\le(2q+1)(q+Q)\). Unbounded ratios are equivalent to unbounded partial quotients by the convergent recurrence. This proves the characterization.

## Tighter constants for the golden slope

For this slope, the Fibonacci convergent denominators satisfy \(\|F_j\theta\|=\phi^{-j}\) for \(j\ge2\), and \(F_j\phi^{-j}\to1/\sqrt5\), by the Fibonacci recurrence or Binet's formula. The orbit has uniform interval count discrepancy \(O(\log(n+2))\), including for open intervals: a consecutive block of length \(F_j\) is within \(1/F_j\) per point of a shifted regular grid, by the convergent approximation. Grid errors are confined to constant-size neighborhoods of the two endpoints, within \(O(1)\) points per block. Greedily subtracting the largest Fibonacci block at most halves the remainder, so adding the errors proves the uniform bound.

In the one-swap construction the deletion cost is at most \(q+n\delta+O(\log(n+2))\). If \(q\) and \(k-q\) are both of order \(k\), for each fixed sufficiently small \(\varepsilon>0\) this gives a collision for all \(k+2\le n\le\lfloor(\sqrt5-\varepsilon)q(k-q)\rfloor\) for large \(k\). Use the better of the consecutive denominators \(a\le k/2\le b\). For \(2a\le k\le 2b\), the normalized product \(a(k-a)/k^2\) decreases and \(b(k-b)/k^2\) increases. They cross at \(k=a+b\), so the maximum is at least \(ab/(a+b)^2\to\phi/(1+\phi)^2\). At \(k=2q\) the factor is \(1/4\).

For the upper constant, a retained gap of length \(g\) contains at most \(k\) deleted ambient points, so \(ng\le k+O(\log(n+2))\). The quadratic norm argument in 3771 gives \(\|j\theta\|\ge1/(\sqrt5 k+1/2)\) for \(1\le j\le k\). For every fixed \(\varepsilon>0\) and all sufficiently large \(k\), at every \(n\ge(\sqrt5+\varepsilon)k^2\) the gap upper bound is strictly below this separation. Indeed \(k/n\le 1/((\sqrt5+\varepsilon)k)\), and \(\log(n+2)/n\) is decreasing there and gives \(O(\log k/k^2)\). Use the rank-displacement argument again. Taking \(\varepsilon\downarrow0\) proves the stated constants.

# The irrationality exponent from deletion patterns

Let \(R_\theta(k)\) be the eventual no-collision cutoff for rotation patterns from [3777](https://github.com/blakestone-x/math/blob/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/sharp-rotation-deletion-scale-3777/theorem.md). For every irrational slope \(\theta\),
\[
 \liminf_{k\to\infty}\frac{\log R_\theta(k)}{\log k}=2,
 \qquad
 \limsup_{k\to\infty}\frac{\log R_\theta(k)}{\log k}=\mu(\theta),
\]
where \(\mu(\theta)\) is the irrationality exponent, the supremum of \(\gamma\) such that \(|\theta-u/h|<h^{-\gamma}\) for infinitely many reduced rationals \(u/h\) with \(h>0\). The equality includes \(\mu=\infty\).

There are also uniform convergent-scale guards. Let \(q,Q\) be consecutive sufficiently large convergent denominators and \(\delta=|q\theta-p|\). If \(q\le k<Q\), then
\[
 R_\theta(k)\le \left\lceil\frac{k+2}{\delta}\right\rceil.
\]
For any such \(q<k\), a nontranslation collision exists at each \(n\) with
\[
 k+2\le n\le\left\lfloor\frac{k-q-1}{\delta}\right\rfloor .
\]
In particular if \(q\le k<Q\) along any sequence with \(k\to\infty\) and \(q/k\to0\), then \(R_\theta(k)\sim kQ\). This identifies the asymptotic throughout those interior portions of exceptionally long convergent intervals, not the exact cutoff for every \(k\).

## Proof of the exponent identity

The universal quadratic lower bound in 3777 and its upper bound \(R_\theta(Q-1)\le Q(q+Q)\le2Q^2\) give the lower logarithmic exponent. Write \(\lambda=\limsup\log Q/\log q\), over consecutive denominators, so \(\lambda\ge1\). For each consecutive pair and \(q\) large the one-swap lower bound gives \(R_\theta(2q)>qQ\), even if \(Q\le2q\); the lower bound has no restriction on the position of \(2q\) among the next denominators. Thus the upper logarithmic exponent is at least \(1+\lambda\). If \(\lambda<\infty\), fix \(\varepsilon>0\) and for large \(k\) choose \(q\le k<Q\). Then \(Q\le q^{\lambda+\varepsilon}\le k^{\lambda+\varepsilon}\); the finite upper bound \((k+1)(q+Q)\) gives upper exponent at most \(1+\lambda+\varepsilon\). The case \(\lambda=\infty\) follows from the lower bound.

For completeness, the classical identity \(\mu=1+\lambda\) follows from the same convergent estimates. The convergent error \(<1/(qQ)\) gives the lower bound. For arbitrary \(h\) choose \(q\le h<Q\); the best-approximation argument in 3777 and determinant give \(\|h\theta\|\ge\delta>1/(q+Q)\). Hence \(|\theta-u/h|>1/[h(q+Q)]\), establishing the other direction for finite \(\lambda\) by the same power bound on \(Q\). The constant factor in this bound does not affect an irrationality exponent. See also [Hone and Varona, equation (3.3)](https://doi.org/10.1007/s00605-018-1244-1).

## Uniform bounded remainder at a convergent scale

Reflect the circle if needed so that \(\delta=\{q\theta\}\). A half-open interval of length \(\delta\) has count \(n\delta\) with absolute error strictly less than 2 in \(n\) consecutive orbit points, uniformly in the slope, interval, and starting point. Shift the interval to \([0,\delta)\) and use the sawtooth identity
\[
 \mathbf1_{[0,\delta)}(\{x\})-\delta=\{x-q\theta\}-\{x\}.
\]
The sum over \(n\) points is the difference of two \(q\)-term block sums of fractional parts. This telescoping identity holds also when the two blocks overlap. A \(q\)-term block starting at \(x\) can be compared to the grid \(\{x+jp/q\}\), whose fractional-part sum is \((q-1)/2+\{qx\}\). Before reducing modulo one, the total change is \(\sum_{j=0}^{q-1}j(\theta-p/q)\), independent of \(x\). The individual shifts have the same sign and magnitude less than \(1/Q<1/q\), so at most one grid point wraps across the endpoints of the unit interval, with the same crossing direction for every start. Consequently the span of block sums is strictly less than 2 between any two starts. This proves the asserted error, a special convergent case of the classical theory of bounded-remainder intervals; see [Grepstad and Lev for Hecke-Ostrowski-Kesten context](https://arxiv.org/abs/1404.0165).

For the upper guard, if a retained gap is longer than \(\delta\), a half-open arc of length \(\delta\) can be chosen strictly inside the gap. When \(n\delta\ge k+2\), that arc contains strictly more than \(k\) points, impossible with \(k\) deletions. Apply the matching gap argument of 3777; reflected orders preserve pattern equality as well. For the lower guard the open swap arc contains fewer than \(n\delta+2\) points because it is contained in the half-open arc with the same ends. If \(n\delta\le k-q-1\), integrality gives at most \(k-q\) points, and the swap and padding of 3777 apply. If \(q=o(k)\), the bounds squeeze \(R_\theta(k)/(k/\delta)\) to 1. The determinant \(Q\delta+q\delta'=1\) and \(q/Q\to0\), with \(\delta'<1/Q\), give \(Q\delta\to1\). This proves the claimed subsequence asymptotic.

For the golden slope \(F_j/\delta=\sqrt5 F_j^2+O(1)\), so these guards can also be stated with \(O(k)\) integer-scale errors instead of the \(O(k\log k)\) discrepancy loss from generic interval counts. They do not establish a sharp leading constant for golden rotation.

# Sharp bounded-type envelope

For irrational \(\theta\) order the labels \(1,\ldots,n\) around a circle by \(\{j\theta\}\). Standardize a retained set by its increasing numerical ranks and take its circular pattern up to rotation (not reversal). Let \(R_\theta(k)\) be the least \(N\ge k+2\) such that for every \(n\ge N\), two retained sets of size \(n-k\) have the same circular pattern only if they are integer translates. For the golden slope this is the cutoff for the binomial count in [A374411](https://oeis.org/A374411), as in [3771](https://github.com/blakestone-x/math/blob/9806cdde3f6d965687c03e6759ce8eb7d0950e71/A374411/rotation-deletion-rigidity-3771/theorem.md).

**Theorem.** For every irrational \(\theta\) of bounded continued-fraction type,
\[
 R_\theta(k)=M_\theta(k)+O_\theta(k),\qquad
 M_\theta(k)=\max_{1\le d\le k}\frac{k-d}{\|d\theta\|}
          =\max_{\substack{q\le k\\q\ \mathrm{a\ convergent\ denominator}}}
                \frac{k-q}{\|q\theta\|},
\]
as \(k\to\infty\). The error constant is not claimed uniform over slopes. Thus one-swap collisions are asymptotically extremal at the leading scale even when arbitrary collisions are allowed. This does not classify the collision shapes or give an exact cutoff at each \(k\).

For \(\theta=(3-\sqrt5)/2\), \(\phi=(1+\sqrt5)/2\), and the Fibonacci denominators \(F_j\),
\[
 R_\theta(k)=\sqrt5\max_{F_j\le k}F_j(k-F_j)+O(k).
\]
In particular the exact lower and upper normalized limits are
\[
 \liminf_k \frac{R_\theta(k)}{k^2}
 =\frac{\sqrt5\phi}{(1+\phi)^2}, \qquad
 \limsup_k \frac{R_\theta(k)}{k^2}
 =\frac{\sqrt5}{4}.
\]

## Inputs and the lower bound

Write \(\delta(h)=\min_{1\le j\le h}\|j\theta\|\). The unimodular best-approximation argument of [3777](https://github.com/blakestone-x/math/blob/44efce726a55924d701debd14f3a90b117c78db5/A374411/sharp-rotation-deletion-scale-3777/theorem.md) attains this minimum at the last convergent denominator \(q\le h\). Indeed bounded type also gives \(\|j\theta\|\ge c_\theta/j\) for all \(j\ge1\): when \(q\le j<Q\) for successive denominators, \(\delta(j)\ge1/(q+Q)\) by the convergent determinant and \(Q=O_\theta(q)\). Best approximation implies that taking a maximum over all \(d\) or just convergent denominators in \(M_\theta(k)\) is equivalent.

For bounded type the ambient \([n]\) orbit has count \(n|I|+O_\theta(\log(n+2))\) on every circle interval \(I\). At each convergent length \(q\), compare its orbit block to a translated regular \(q\)-grid with pointwise displacement \(<1/q\); only \(O(1)\) points can cross the endpoints of any interval. Chop off the largest convergent block repeatedly. The ratio of neighboring denominators is bounded, so each step removes at least a fixed positive fraction of the remainder. The proof uses only \(O_\theta(\log(n+2))\) blocks. Open and closed intervals differ by at most two labels.

Use also the absolute bounded-remainder estimate of [3778](https://github.com/blakestone-x/math/blob/ae46191d307994d4eb6c29da5a78e31c50c2beac/A374411/cutoff-irrationality-exponent-3778/theorem.md): a half-open circle arc of length \(\|q\theta\|\) for a convergent denominator \(q\) contains \(n\|q\theta\|+O(1)\) ambient points, with absolute error less than 2 in the orientation where \(q\theta\) has positive small error. For any open arc of that length, the error is bounded absolutely as well. Orientation is immaterial for the latter statement.

The largest denominator \(q\le k/2\) is of order \(k\), and \(\delta_q=\|q\theta\|<1/q\), so \(M_\theta(k)\gg_\theta k^2\). A maximizing denominator tends to infinity: finitely many fixed denominators contribute only \(O_\theta(k)\). With that maximizer, the swap \(2\leftrightarrow q+2\) and the bound in 3778 give a collision at \(n=\lfloor(k-q-1)/\delta_q\rfloor\), provided it is at least \(k+2\). This holds for all sufficiently large \(k\), since \(1/\delta_q=O_\theta(k)\), making the proposed \(n=M_\theta(k)-O_\theta(k)\). Hence \(R_\theta(k)\ge M_\theta(k)-O_\theta(k)\).

## Upper bound for arbitrary collisions

We may restrict to \(c k^2\le n\le C k^2\) with positive constants depending only on \(\theta\). Choose \(c\) smaller than a lower constant for \(M_\theta(k)/k^2\), so smaller \(n\) cannot threaten the desired upper bound on the last collision. The upper \(C\) comes from the finite convergent upper bound in 3777. All estimates in the rest of the proof are uniform in this \(n\)-range.

Take a nontranslation collision. Pair labels by numeric ranks as \(a_i,b_i\) for \(1\le i\le n-k\), and write \(d_i=b_i-a_i\). The sequences \(a_i-i\) and \(b_i-i\) are nondecreasing with values in \([0,k]\). Consequently
\[
 D=\max_i d_i-\min_i d_i\le k,\qquad \sum_i |d_{i+1}-d_i|\le2k.
\]
Nontranslation means \(D>0\). Because the circular patterns agree, the numeric ranks occur in the same oriented circular order in both sets. For consecutive ranks \(i,j\) in this circular order write \(g_A(i,j),g_B(i,j)\) for their positive clockwise gap lengths. Their difference satisfies
\[
 g_B(i,j)-g_A(i,j)\equiv(d_j-d_i)\theta\pmod1.
\]
Call this circular edge changed if \(d_i\ne d_j\), equivalently if its gap lengths differ.

1. **Only a bounded number of changed circular edges.** Every gap has at most \(k\) ambient points in its interior, all deleted from its set. The interval estimate implies that all gaps are \(O_\theta(1/k)\). On a changed edge, the larger gap has length at least \(\delta(k)\ge c_\theta/k\), as its difference from the smaller gap has absolute value at least \(\delta(k)\). It thus contains at least \(n c_\theta/k-O_\theta(\log(n+2))\gg_\theta k\) deleted points. For each of the two subsets its own gap interiors are disjoint. Charging a changed edge to the subset with the larger gap proves there are \(O_\theta(1)\) such edges.

2. **Only a bounded number of jumps in numeric rank.** For any pair of indices \(i,j\), traverse the common circular order from one to the other. The congruences telescope. Since only \(O_\theta(1)\) edges are changed and every gap length is \(O_\theta(1/k)\),
\[
 \|(d_i-d_j)\theta\|\le O_\theta(1/k).
\]
Bad approximability implies that each nonzero \(|d_i-d_j|\) is \(\gg_\theta k\). When the ranks are read in *numeric* order, the total variation bound \(2k\) therefore permits only \(O_\theta(1)\) nonzero consecutive jumps.

3. **A single subset pays both deletion costs.** Choose indices attaining the minimum and maximum of \(d\). If the minimum occurs earlier than the maximum, positive numeric jumps between these indices have sum at least \(D\); if the maximum is earlier, use negative jumps instead, summing magnitudes. A positive jump is at most the number of consecutive deleted numeric labels strictly between the corresponding adjacent \(b_i,b_{i+1}\), since
\[
 d_{i+1}-d_i=
 (b_{i+1}-b_i-1)-(a_{i+1}-a_i-1).
\]
Negative jumps give the same statement for \(A\). Hence one subset has at least \(D\) deletions in a union of \(O_\theta(1)\) disjoint numeric intervals, each of length at most \(k\).

The differences \(g_B-g_A\) sum to zero around the circle and are not all zero. Hence the very same subset also has a gap longer than the matching gap in the other subset. Their length difference has magnitude at least \(\delta(D)\); since the smaller gap is positive, an arc of length exactly \(\delta(D)\) fits strictly inside the larger one. Its interior deleted labels number at least \(n\delta(D)-O(1)\) by the convergent bounded-remainder estimate. The intersection of these angular deletions with the preceding numeric intervals has size \(O_\theta(1)\): within each numeric interval of length at most \(k\), all orbit points have pairwise circle distances at least \(\delta(k)\gg_\theta 1/k\), whereas the containing gap has length \(O_\theta(1/k)\). There are only \(O_\theta(1)\) intervals to count. Thus
\[
 k\ge D+n\delta(D)-O_\theta(1).
\]
Take the last convergent denominator \(q\le D\), for which \(\delta(D)=\|q\theta\|\). It follows that
\[
 n\le\frac{k-q}{\|q\theta\|}+\frac{O_\theta(1)}{\delta(D)}
 \le M_\theta(k)+O_\theta(k),
\]
using \(\delta(D)\gg_\theta1/k\). This proves the upper bound on every collision in the relevant range and hence on \(R_\theta(k)\), allowing for the final integer step.

## Golden constants

For the golden slope, \(1/\|F_j\theta\|=\phi^j=\sqrt5 F_j+O(1/F_j)\) for all sufficiently large Fibonacci denominators. Substitution incurs at most \(O(k)\) in the maximum, including the finitely many initial denominators. The concave function \(x(k-x)\) is maximized over the Fibonacci denominators by one of the consecutive denominators \(a\le k/2\le b\) bracketing \(k/2\), once \(k\) is large. On \(2a\le k\le2b\), the normalized product \(a(k-a)/k^2\) decreases, and \(b(k-b)/k^2\) increases. The maximum of these two has minimum \(ab/(a+b)^2\) at the integer \(k=a+b\). Since \(b/a\to\phi\), this gives the exact lower limit. For \(k=2F_j\) the value \(1/4\) is attained, and the parabola bound gives the exact upper limit. The limits differ, so the normalized cutoff does not converge. In fact its set of subsequential limits is the full closed interval between them: in each consecutive Fibonacci block, normalized values sample the two continuous monotone branches on a mesh of size tending to zero, and the error after dividing by k^2 is O(1/k).

## Why bounded type is needed

For a large convergent pair q,Q with Q\(\ge\)q+2, at k=q and n=Q the short swap arc has no interior ambient label by the separation of Q consecutive points. The swap costs exactly q deletions, so R\(\theta\)(q)>Q. This illustrates why the subtraction k-q in the bounded-type envelope is not a general uniform estimate when the next denominator can be much larger than q^2.

# An exact threshold at a large convergent jump

For an irrational \(\theta\), put the labels \(1,\dots,n\) around a circle by increasing \(\{j\theta\}\). Standardize a retained set by its increasing numerical ranks. Two standardized circular patterns are equal if they agree up to cyclic rotation, not reflection. Let \(R_\theta(k)\) be the least \(N\ge k+2\) such that for every \(n\ge N\), two sets of \(n-k\) labels with the same circular pattern are integer translates.

**Theorem.** Let \(q\ge 2\) and \(Q\) be successive denominators of ordinary simple continued-fraction convergents of \(\theta\), and let \(a\) be the partial quotient taking \(q\) to \(Q\). Put
\[
 L=\|q\theta\|,\qquad \ell=\|Q\theta\|,\qquad
 \delta=\min_{1\le j<q}\|j\theta\|,\qquad \mu=\max\{\ell,L-\ell\}.
\]
If \(a\ge 2\) and \((q+1)\mu\le\delta\), then
\[
 \boxed{R_\theta(q)=2Q+q.}
\]
In particular the hypotheses hold if \(a\ge q+1\). The theorem is exact at the stated convergent-index deletion budget; it is not a formula for arbitrary \(k\) and arbitrary slopes. It complements the [bounded-type envelope](https://github.com/blakestone-x/math/blob/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/sharp-bounded-type-cutoff-envelope-3779/theorem.md), where a collision at size \(Q\) illustrated the large-jump obstruction.

## Convergent geometry and the last counterexample

Reflect the circle if necessary so that the signed errors at \(q,Q\) are \(+L,-\ell\), respectively. This reflection reverses both patterns and does not affect the rigidity question. The standard best-approximation and adjacent-error identities give
\[
 0<\ell<L,\qquad \min_{1\le j<Q}\|j\theta\|=L,\qquad
 \delta=aL+\ell .
\]
The best-approximation assertion is also given by the unimodular argument in [3777](https://github.com/blakestone-x/math/blob/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/sharp-rotation-deletion-scale-3777/theorem.md). The last identity follows by applying the convergent recurrence to signed errors at the predecessor of \(q\), at \(q\), and at \(Q\), using alternation. In particular \(\delta-\ell>L\) and \(Q>q\). Since \(\mu<L\), \(a\ge q+1\) implies the displayed hypotheses.

Take \(n=2Q+q-1\). The positive open arc from the label \(Q\) to \(Q+q\) has length \(L\) and is empty. Indeed the label difference from \(Q\) ranges from \(-(Q-1)\) to \(Q+q-1\). Nonzero differences of magnitude below \(Q\) have norm at least \(L\), difference \(Q\) has negative error \(-\ell\), and \(Q+r\) for \(0<r<q\) has norm at least \(\delta-\ell>L\). Delete \(Q+1,\dots,Q+q-1\) in both sets, and delete \(Q\) in one set and \(Q+q\) in the other. The exchanged label has the same numerical rank and circular position. Both minima are 1 but the sets differ, so the collision is not a translation. Thus \(R_\theta(q)\ge2Q+q\).

## Rigidity above the exact cutoff

Fix \(n\ge2Q+q\). Every ambient label has a clockwise point at distance at most \(\mu\): use \(z+Q+q\) at distance \(L-\ell\) when \(z\le Q\), and \(z-Q\) at distance \(\ell\) otherwise. Consequently every gap of a \(q\)-deletion subset is at most \((q+1)\mu\le\delta\). Its length is positive, so the signed difference of any two retained gaps has absolute value strictly less than \(\delta\).

Suppose two retained sets have the same pattern, and pair their labels \(u_i,v_i\) by increasing numerical ranks \(i\). Each of \(u_i-i,v_i-i\) is nondecreasing and belongs to \([0,q]\), so \(d_i=v_i-u_i\) has range at most \(q\). For any ordered pair \(i,j\) adjacent clockwise in the common circular pattern, the matched gap difference modulo one is \((d_j-d_i)\theta\). Its absolute value is less than \(\delta\); hence any nonzero \(d_j-d_i\) equals \(q\) or \(-q\). If \(d\) is constant the sets are translates. Otherwise, because the circle is connected and the range is at most \(q\), \(d\) takes exactly two values at distance \(q\). Some transition also occurs between consecutive **numerical** ranks. At that transition the two sets' internal deletion counts differ by \(q\). One set, say \(U\), therefore spends all \(q\) deletions in a single consecutive numeric run, with none outside it.

At least one gap of \(U\) must be strictly larger than its match: all gaps in each set sum to 1, and a nonconstant \(d\) changes at least one gap since \(\theta\) is irrational. The difference for such a gap is exactly \(L\). Indeed the only possible nonzero change is \(\pm q\) in numeric endpoint difference, and the signed gap differences lie in \((-\delta,\delta)\subset(-1/2,1/2)\). In particular the larger gap has length \(>L\).

This gap contains an ambient deletion, since \(\mu<L\), and contains only one, say \(z\): any two deleted labels in the run differ by less than \(q\) and so are separated by circle distance at least \(\delta\), whereas two interior points of the gap have clockwise separation strictly below \(\delta\). If \(z+Q+q\) is available, the two labels \(z+Q,z+Q+q\) survive, and bracket \(z\) in an arc of length \(L\) by their signed displacements \(-\ell,L-\ell\). The reflected step gives the same conclusion if \(z-Q-q\) is available. Either would contradict a larger gap.

Thus \(n-Q-q<z\le Q+q\). As \(n\ge2Q+q\), both \(z\pm Q\) are in range; they survive. All available differences from \(z\) have magnitude \(<Q+q\). Other differences of magnitude below \(Q\) have norm at least \(L>\ell\); those of the form \(\pm(Q+r)\), \(0<r<q\), have norm at least \(\delta-\ell>L\). So the surviving gap enclosing \(z\) goes from \(z+Q\) clockwise to \(z-Q\), with ordered numeric difference \(-2Q\). The shorter matching gap has to reduce its angle by \(L\), so its ordered numeric difference is \(-2Q-q\), by the signed orientation and irrationality. But the labels \(z-Q,z+Q\) bracket the entire \(q\)-deletion run numerically. Their numerical ranks differ by \(2Q-q\), and the matching rank pair has label difference in absolute value at most \((2Q-q)+q=2Q\). This contradiction proves the upper bound.

# Exact cutoffs throughout isolated convergent windows

Let \(q,Q\) be consecutive continued-fraction convergent denominators of irrational \(\theta\), with \(2\le q\le k<Q\). Use the cutoff defined in Section 1. Put
\[
  L=\|q\theta\|,\quad \ell=\|Q\theta\|,\quad
  \delta=\min_{1\le i<q}\|i\theta\|,\quad
  \eta=\max\{\ell,L-\ell\},\quad
  \alpha=\ell/L,\quad m=k-q+2 .
\]
Assume the isolation inequality \((k+1)\eta+\lfloor k/q\rfloor L\le\delta\). For each nonzero integer \(h\), define \(J_h=hQ+\lceil h\alpha\rceil q\). Then
\[
  R_\theta(k)=M:=\max_{1\le p<m}(J_{m-p}-J_{-p}).
\]
Equivalently, put \(j=\lceil m\alpha\rceil\). If some \(1\le p<m\) satisfies \(\{p\alpha\}<\{m\alpha\}\), the answer is \(mQ+jq\); if \(\{m\alpha\}\) is a strict new minimum, the answer is \(mQ+(j-1)q\). In particular this resolves both cases even when no sufficiently large second jump occurs. There is no restriction on the ratio \(k/q\) besides \(k<Q\) and the displayed isolation. Write \(\delta=aL+\ell\), where \(a\) is the quotient from \(q\) to \(Q\). Isolation implies \(a\ge2\): otherwise \(\delta<2L\), while \(\eta\ge L/2\) and \(k\ge2\) give a left side at least \(5L/2\). Thus \(Q>2q\).

**Exact lattice window.** Orient the circle so \(q\) has signed angle \(L\) and \(Q\) signed angle \(-\ell\). The convergent determinant gives \(QL+q\ell=1\), and \(\alpha\) is irrational: a nonzero rational relation between \(\ell,L\) would give a nonzero integer multiple of the oriented slope equal to an integer. For every integer label difference \(u\), represent \(u=hQ+bq\) since \(\gcd(q,Q)=1\). Replacing \((h,b)\) by \((h+q,b-Q)\) preserves \(u\) and subtracts 1 from \(bL-h\ell\). There is therefore one representation with the latter in \([0,1)\). The strict short-arc condition on \(u\) is \(0<bL-h\ell<L\), exactly \(h\ne0,\ b=\lceil h\alpha\rceil\). Consequently the label differences in the open clockwise arc of length \(L\) are exactly the increasing sequence \(J_h\) over nonzero integers. In particular \(J_{-h}=-hQ-\lfloor h\alpha\rfloor q\) for \(h>0\), and \(J_1=Q+q\).

**Lower bound.** Select maximizing \(p\), write \(t=m-p\ge1\), and at \(n=M-1\) compare labels \(x=-J_{-p}\) and \(x+q\). They are in range since \(x\ge Q\) and \(n-x=J_t-1\ge Q+q-1\). In the short open arc from \(x\) to \(x+q\), allowed differences range from \(J_{-p}+1\) to \(J_t-1\), giving exactly \(p-1+t-1=m-2=k-q\) labels by the lattice window. None is numerically strictly between \(x\) and \(x+q\), since the latter label differences have norm at least \(\delta>L\). Remove the \(k-q\) short-arc interior labels and the \(q-1\) numeric interior labels in both subsets, and omit one of the two endpoints in either subset, opposite choices. The swapped labels have the same numeric rank and same circular position. The sums of labels differ by \(q\), but a translation by nonzero integer \(d\) would give absolute difference \((n-k)|d|>q\) because \(M\ge mQ+q\), \(m\ge2\), and \(k<Q\). Thus this is a nontranslation collision.

**Local arc count at arbitrary endpoints.** If \(n\ge M\) and label \(z+q\) is in range, every generic length-\(L\) clockwise arc starting immediately after \(z\) contains at least \(m\) ambient labels. Let \(a,b\) count available negative and positive \(J_h\) differences at \(z\), respectively. They give \(a+b\) strict interior points, and \(z+q\) enters at the simultaneous exit of \(z\). If \(a+b\le m-2\), choose \(p=a+1\ge1,\ t=m-p\ge b+1\); both \(z+J_{-p}\le0\) and \(z+J_t>n\), so \(n\le J_t-J_{-p}-1<M\), contradiction. The same argument applies backwards from label \(y\) if \(y-q\ge1\), by substituting labels \(i\mapsto n+1-i\), which changes the angle by orientation reversal and an additive constant.

**Upper bound.** At \(n\ge M\) the ambient mesh is at most \(\eta\): \(z\le Q\) has clockwise step \(Q+q\) (angle \(L-\ell\)), and \(z>Q\) has step \(-Q\) (angle \(\ell\)). In particular retained gaps are positive and at most \((k+1)\eta\). For equal circular patterns, the paired numerical-rank displacements have range at most \(k\) (difference of nondecreasing numeric-omission counts, each in \([0,k]\)). The signed difference of two adjacent matched gaps is congruent to the clockwise difference of their numerical displacements times the slope, and has absolute value strictly smaller than \((k+1)\eta\). Write any nonmultiple of \(q\) of magnitude at most \(k\) as \(aq+t\), \(0<t<q\), after taking its absolute value. Its distance modulo one is at least \(\delta-aL\ge(k+1)\eta\). Thus all circular-adjacent displacement changes are multiples of \(q\), so all rank displacements are congruent modulo \(q\). In the nonconstant case, some pair of numerically consecutive ranks differs by at least \(q\) in absolute value. One set \(U\) must spend at least \(q\) deletions in one numeric run. Designate any \(q\) consecutive labels of that run. At most one designated label can lie in any length-\(L\) arc (their pairwise numeric differences are \(<q\)), so every length-\(L\) arc fully inside a retained gap of \(U\) contains at most \(k-q+1=m-1\) ambient labels.

Some gap of \(U\) is larger than its match because gap sizes each sum to one and, by irrationality, a nonconstant displacement changes some gap. Its signed increase is \(hL\) for some integer \(1\le h\le\lfloor k/q\rfloor\): the nonzero change in endpoint label difference must be \(\pm hq\), with \(hL<\delta\le1/2\) by isolation, and all signed gap changes are in \((-1/2,1/2)\). The gap has length \(>L\). Write its clockwise endpoints \(z,y\). The preceding local count from either end forces \(z>n-q\) and \(y\le q\), so \(z>y\). All \(m-1\) labels \(z+J_{-h}\), \(1\le h\le m-1\), exist in this gap: their angles lie strictly in the first length \(L\), and numerically they lie between \(Q-q+1\) and \(z-Q\). For the lower numerical bound use
\[
 z+J_{-(m-1)}
 \ge M-q+1-(m-1)Q-\lfloor(m-1)\alpha\rfloor q
 \ge Q-q+1,
\]
since \(M\ge mQ+(\lceil m\alpha\rceil-1)q\) and \(\lfloor(m-1)\alpha\rfloor\le\lceil m\alpha\rceil-1\). Since \(Q>2q\), all \(m-1=k-q+1\) of these deleted labels are numerically strictly between \(y,z\). The numerical rank span of the endpoints in \(U\) is therefore at most \(z-y-(k-q+1)\). It is immaterial whether the designated deletion run itself fits between the two endpoints.

The smaller matching gap changes the signed angular difference by \(-hL\), so irrationality implies that its ordered label difference must be \(y-z-hq\). However the same numerical ranks in the other set have label span at most \(z-y-(k-q+1)+k=z-y+q-1<z-y+hq\), impossible. Thus no nontranslation collision occurs at any \(n\ge M\).

**Arithmetic simplification.** The normalized correction for given \(p\) is \(\lceil (m-p)\alpha\rceil+\lfloor p\alpha\rfloor=\lceil m\alpha-\{p\alpha\}\rceil\). All relevant fractional parts are different because \(\alpha\) is irrational. This gives the stated dichotomy. The case \(m=2\) gives \(M=2Q+q\) regardless of \(\alpha\), recovering the adjacent single-budget endpoint under the same isolation inequality as 3787 when k=q (our inequality has the extra +L and is thus slightly stronger).

## Two branches of the exact formula

Take \(q=2,Q=9,k=3\), all with the same continued-fraction prefix \([0;2,4]\), so \(m=3\). With following tails starting at 4, 2 or 1 and then all ones, the cutoff is respectively \(29,29,31\). The second and third examples have the same value \(\lceil3\alpha\rceil=2\); the second is a new fractional record and the third is not. These examples demonstrate genuine tail dependence and a real effect of the record test, not a rounding convention. The ordinary large-jump result in Section 7 still has a weaker condition in the special case \(k=q\). Two exact checkers accompany the isolated-window proof, one of them independently written.

# References and reproducibility

- Sarah Bockting-Conrad, Yevgenia Kashina, T. Kyle Petersen, and Bridget Eileen Tenner. [*Sós Permutations*](https://arxiv.org/abs/2007.01132), 2020 preprint.
- Sigrid Grepstad and Nir Lev. [*Sets of bounded discrepancy for multi-dimensional irrational rotation*](https://arxiv.org/abs/1404.0165), 2014 preprint. The one-dimensional convergent-scale estimate used here is proved directly in the text.
- OEIS entries [A194832](https://oeis.org/A194832), [A371822](https://oeis.org/A371822), [A371823](https://oeis.org/A371823), [A373778](https://oeis.org/A373778), and [A374411](https://oeis.org/A374411).
- Companion proof packets and exact checks: [3771](https://github.com/blakestone-x/math/tree/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/rotation-deletion-rigidity-3771), [3775](https://github.com/blakestone-x/math/tree/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/circular-one-deletion-classification-3775), [3777](https://github.com/blakestone-x/math/tree/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/sharp-rotation-deletion-scale-3777), [3778](https://github.com/blakestone-x/math/tree/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/cutoff-irrationality-exponent-3778), [3779](https://github.com/blakestone-x/math/tree/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/sharp-bounded-type-cutoff-envelope-3779), [3787](https://github.com/blakestone-x/math/tree/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/exact-large-jump-cutoff-3787). The isolated-window proof and independent exact checks are available in [3794](https://github.com/blakestone-x/math/blob/dd2d889a30201e09409c2e39b623ae02cf6040cc/A374411/exact-isolated-convergent-window-3794/theorem.md). The arbitrary-cycle check exhausts sizes 3 through 9; the large-jump check exhausts three rigid sizes for four quadratic slopes after testing their last collision. These checks are not hypotheses of the infinite claims.

The arguments were independently reconstructed and checked within the project. This is an AI-assisted repository review draft, not an external submission, peer review, formal certification, or assertion of priority. The December 18, 2026 related-text review did not identify these specific cutoff formulas in the cited ambient-order or discrepancy literature.
