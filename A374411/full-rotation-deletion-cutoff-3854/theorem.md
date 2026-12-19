# Exact deletion cutoff for every irrational rotation

December 19, 2026 UTC. Independently cold-audited. Fix an irrational slope \(\theta\) and a positive integer \(k\). Draw the labels \(1,\ldots,n\) at their rotation angles \(j\theta\bmod1\). Delete \(k\) labels and read the surviving numeric ranks in circular angle order, identifying cyclic shifts. Write \(R_\theta(k)\) for the least eventual cutoff from which equality of two such circular rank patterns forces the surviving label sets to be integer translates. Then
\[
 \boxed{R_\theta(k)=
     \max_{\substack{d\le k\\d\ \text{a convergent denominator}}} M_d(k).}
\]
Here replace \(\theta\) by its fractional part or its negative so \(0<\theta<1/2\), which preserves the cutoff. Use the strictly increasing ordinary continued-fraction denominators beginning with \(d=1\); their errors are nearest-integer errors. With \(S\) the successor of \(d\), set
\[
 \alpha_d=\|S\theta\|/\|d\theta\|,\quad m=k-d+2,\quad
 J_j=jS+d\lceil j\alpha_d\rceil,\qquad
 M_d=\max_{1\le j<m}(J_{m-j}-J_{-j}).
\]
There is an actual nontranslate collision at \(M-1\) for \(M=\max M_d\), and none thereafter. Equivalently \(M\) is the exact eventual onset of the full \(\binom{n-1}{k}\) classes: each translate class has exactly one representative with minimum label 1. The result is for a fixed irrational rotation, not the separate maximization over circular permutations in [OEIS A374411](https://oeis.org/A374411).

## Inputs and the previously missing corridor

Let \(q\) be the largest convergent denominator at most \(k\), \(Q\) its successor and, when \(q\ge2\), \(p\) its predecessor. The [denominator-wise lemma of 3810](../exact-two-convergent-rotation-cutoff-3810/theorem.md) gives the swap at \(M_d-1\) for every \(d\ge2\) with \(d\le k\), even when \(k\ge S\). It also rules out a matched collision at \(n\ge M_d\) if, in one subset, there are both a consecutive numeric deletion run of size at least \(d\) and a retained gap that exceeds its match by a positive integer multiple of \(\|d\theta\|\). Both statements include \(d=1\) by the [denominator-one extension of 3839](../complete-first-window-rotation-cutoff-3839/theorem.md). In particular all eligible \(M_d\)'s are lower bounds. For \(q\ge2,\ q\le k<q+p\), 3839 already supplies an upper bound that is the maximum of at most three eligible scales. This proves the displayed formula in that range.

Suppose instead \(q+p\le k<Q=aq+p\), so \(a\ge2\). We prove \(R_\theta(k)=\max(M_q,M_p)\) here without an occupancy gate. Take two matching subsets at \(n\ge\max(M_q,M_p)\) and let \(e\) denote displacement of a matched rank (label in one minus label in the other). It has range at most \(k\). In numeric-rank order, any displacement jump \(E\) yields a run of \(|E|\) consecutive omitted labels in the subset whose numeric increment was larger. By the [jump lemma in 3845](../wide-and-two-charge-rotation-windows-3845/theorem.md), each numeric jump satisfies \(|E|\le q\). Write \(L=\|q\theta\|\), \(L'=\|Q\theta\|\), \(D=k-q\), and \(H=H_n(L)\) for the minimum occupancy on generic length-\(L\) arcs. Then \(H\ge D+1\) by 3845.

Now in the common *circular* order use the signed actual gap difference, not a nearest-integer convention. Orient so the errors at \(q,Q\) are \(L,-L'\). For each circular displacement increment express \(E=iq+jQ\) with actual error \(iL-jL'\) by the unimodular basis of convergent pairs (as in [3848](../general-charge-budget-cutoff-3848/theorem.md)). Nonzero \(E\) has \(0<|E|\le k<Q\), so \(i\ne0\) and \(i,j\) have opposite signs if both nonzero. The larger gap, whose subset is determined by the sign of \(i\), has length strictly greater than \(|i|L+|j|L'\) and contains \(|i|\) disjoint generic \(L\)-arcs of deleted ambient labels. Different matching gaps of a subset are disjoint. Thus each of the total positive and negative \(i\)-budgets is at most \(\lfloor k/H\rfloor<Q\). Cyclic closure and coprimality force both coefficient sums to vanish. Write \(c\) for the common positive/negative budget. A nontranslation has \(c\ge1\) (an unchanged displacement across all matched ranks is a translation). Accumulate coefficient labels \(I,J\) along the circle, with each matched rank's displacement equal to the base displacement plus \(Iq+JQ\). The range of \(I\) is at most \(c\).

For each nonzero numeric jump, combine its run of \(|E|\le q\) omitted labels with all \(c\) charged arcs from **that same subset**. At most one run label is in each arc by best approximation below \(q\). The arcs are pairwise disjoint within that subset. Consequently
\[
 |E|+cH-c\le k,\qquad |E|\le B_0:=q-(c-1)D.
\]
The coefficient-label differences of consecutive *numeric* ranks satisfy \(E=\Delta I\,q+\Delta J\,Q\), even though the labels were formed in circular order.

* If \(c=1\), a differing \(J\) would force a numeric jump at least \(Q-q>q\); hence \(J\) is constant on all ranks. All displacements are congruent modulo \(q\), and every actual circular gap excess is a multiple of \(L\). A nonzero numeric jump provides a run of \(q\) or more in one subset. That same subset has a positive gap excess because the differences are nontrivial and sum to zero. The \(q\)-endpoint lemma excludes it.
* If \(c=2\), \(|E|\le q-D<q\) and \(|\Delta I|\le2\) give \(|\Delta J|\le1\). For \(a\ge3\) a nonzero \(\Delta J\) would give \(|E|\ge Q-2q\ge q+p>q\). For \(a=2\) the only possibility with \(|E|<q\), when \(\Delta J\ne0\), is \(\Delta I=-2\Delta J\): the next closest cancellation leaves at least \(q+p\). If \(\Delta J=0\), also \(\Delta I=0\).
* If \(c\ge3\), use \(Q>aq,\ D\ge p\) to obtain
\[
 |\Delta J|\le(cq+|E|)/Q < (c+1)/a\le c-1,\quad
 |\Delta J|p < (c-1)D\le q-|E|.
\]
But \(E=(\Delta I+a\Delta J)q+\Delta J\,p\) would have \(|E|\ge q-|\Delta J|p\) if \(\Delta I+a\Delta J\ne0\), a contradiction.

Zero numeric jumps pose no extra issue: they have \(q\Delta I+Q\Delta J=0\), with \(|\Delta I|\le c<Q\), so both labels agree. For \(c\ge2\), \(I+aJ\) is therefore constant on all ranks, also in circular order. Numeric displacements are congruent modulo \(p\), and all actual signed circular gap changes are multiples of \(aL+L'=\|p\theta\|\). A nontranslation gives a run of at least \(p\) in one subset, and that subset has a strictly positive gap excess since the nonzero changes sum to zero. The \(p\)-endpoint lemma rules it out. This proves the claimed upper bound in the residual corridor.

## The first denominator

If \(1\le k<Q\) with \(Q\ge3\), take \(q=1\). The occupancy assertion \(H_{M_1}(L)\ge k\) follows from the same short-arc formula, with \(m=k+1\) and \(M_1>J_{m-1}\); the denominator-one step and endpoint are as in 3839. The jump proof applies verbatim for \(q=1\) (a run of two consecutive labels overlaps a generic arc at most once). The signed charge proof gives \(c\le1\) and \(Q-1>1\), so the \(c=1\) argument yields \(R=M_1\).

For \(Q=2\) necessarily \(k=1,\ 1/3<L=\theta<1/2\). The displayed formula has \(m=2,\ J_1=3,\ J_{-1}=-2\) and \(M_1=5\). At \(n=4\) deleting label 2 versus label 3 gives a nontranslate collision (the two labels share a circular slot after the other is removed, and their numeric ranks match). At \(n=5\) shift the orbit to \(0,\ldots,4\); its circular order starts \(0,3L-1,L,4L-1,2L\) in angles. The gaps are \(A,B,A,B,B\), where \(A=3L-1,\ B=1-2L\); the largest angular gap after one deletion is \(\max(L,2B)<1-L\). At higher \(n\) this bound persists by nesting, since any open arc containing at most one ambient interior point has length no greater than the largest two-step gap in the five-point subset. A nonzero matched displacement increment is \(\pm1\) and can have actual absolute gap difference only \(L\) or \(1-L\); the latter is now impossible. Each subset has a positive excess if displacement is nonconstant, and the deleted singleton gives its numeric run. The denominator-one endpoint still applies, so \(R=5\).

In every upper-bound case the upper scale is an eligible scale or the maximum of a subset of eligible scales, while every eligible scale has the verified lower construction. This proves the global formula. In the first window consult 3839 for the up-to-three local candidates; beyond it just \(q,p\) suffice.

## Exact checks and credit

Run **node check-cutoff.cjs**. The carry inequality is tested independently with integers, and the last-size swaps are replayed in an exact quadratic field. The fixture \([0;20,4,100,1,1,\ldots]\) with \(k=22\) has \(M_q=344,\ M_p=466,\ H_{466}(L)=5\); the nontranslate at 465 lies outside the earlier occupancy gates, and using only the last convergent fails. A targeted literature check found the adjacent circular-permutation OEIS question, not the fixed-rotation formula; no priority claim is made. The definitive upper bounds are the proofs, not the replays.
