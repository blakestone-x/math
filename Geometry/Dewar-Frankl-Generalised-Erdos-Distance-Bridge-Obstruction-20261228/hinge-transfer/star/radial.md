# Necessary radial concentration in a counterexample to the star bound

**Proposed deduction for review.** This combines [orientation](orientation.md), [the bounded-degree curve argument](algebraic-carriers.md) and [the conditional all-tree theorem](all-trees.md), with their dependencies. It uses the new fact that *any* fixed logarithmic saving in a list covering almost every length occurrence is enough. There is no initial arithmetic or curve-cover assumption here.

Let $L=\log(2n)$. Suppose on some fixed positive fraction $S$ of the planar set $P$ we can retain a reversal-stable family of segments missing only $O(n^2/L^\gamma)$ ordered pairs of $S$, for some $\gamma>0$. Write $a_s(x)$ for the retained number of outgoing arms of length $s$ at $x$. Consider two sufficient conditions with fixed $\epsilon>0$.

1. For every pin in $S$, $\sum_s a_s(x)^2\ll n L^{3/2-\epsilon}$.
2. For every pin in $S$, $\sum_s a_s(x)^2\ll n L^{3-\epsilon}$, and except for at most $n/L^{12}$ nonidentity isometries, every nonidentity isometry has $O(n/L^{3/2})$ matches on $S$. Count isometries of both orientations.

Either suffices for the proposed lower bound $N_\star(P)\gg n^3/L^{3/2}$. Under a matching upper bound it also gives the bounded-box conclusion. In particular in the first test it suffices that the **total** number of ordered isosceles triples with distinguished apex in a subset of positive density, all vertices in that subset, is $O(n^2L^{3/2-\epsilon})$. Indeed add the $O(n^2)$ diagonal triples and retain at least half the pins by Markov, restricting both endpoints to those pins.

## Proof

Assume a matching upper bound. In test 2 first remove $O(n/\sqrt L)$ points by [the curve estimate §7](algebraic-carriers.md). Every remaining conic or line contains $O(n^{7/9})$ points. This does not change the density condition or increase any of the counts. Use $B=C n/L^{3/2}$ with $C$ sufficiently large in [orientation (2)](orientation.md), and take $e\le n/L^{12}$ in that formula. In both tests use the current size in place of $n$, absorbing fixed factors in the bounds and, when necessary, allowing an absolute multiple in the bound on $e$.

Let $U$ consist of the retained ordered arms at lengths of retained multiplicity $\le n L^\xi$ in the current set, where
$$
                0<\xi<\min(\epsilon/20,1/100).
$$
The normalized energy $q$ in the orientation estimate is at most $L^\xi$. Thus $L^{4/3}q^{5/3}\le L^{4/3+5\xi/3}$. In test 1, with $R=\max_x\sum_s a_s(x)^2/n$, we have $Rq\ll L^{3/2-\epsilon+\xi}$. In test 2 the three other terms in (2) are bounded by
$$
 O\left(
 L^{3/2-\epsilon+\xi}
 +L^{3/2-\epsilon/2+3\xi/2}
 + n^{-1/2}L^{6+\xi/2}
 + L^{(3-5\epsilon+\xi)/2}
 \right).
$$
Every exponent relevant after absorbing the $n^{-1/2}$ term is strictly less than $3/2$. In either case the orientation bound implies $|U|\ll n^2 L^{-c}$ for some $c>0$ (the empty family requires no estimate). The other retained lengths number at most $n/L^\xi$. Restoring the missing pairs gives the short-list condition with any exponent at most $\min(c,\gamma,\xi)$. The conclusion follows.

## Consequence for arbitrary sets

Along a sequence with $N_\star=o(n^3/L^{3/2})$, for any fixed $\epsilon,\gamma>0$ and any fixed positive-density subset, the fraction of pins there with at least $n/L^{5/6-\epsilon}$ radii must vanish, by the star projection in [all trees §4](all-trees.md). Also, after **any** symmetric deletion of $O(n^2/L^\gamma)$ pairs within such a subset, the sum of squared radial multiplicities over its pins divided by $n^2 L^{3/2-\epsilon}$ must tend to infinity for $0<\epsilon<3/2$. Otherwise test 1 applies on a further fixed fraction by averaging. In particular, for $0<\beta<3/2$, the number of ordered arms whose radius occurs more than $L^{3/2-\beta}$ times at their starting pin must exceed every fixed multiple of $n^2/L^\gamma$ eventually. To see this, delete such arms and their reversals and use $\sum_s a_s(x)^2\le nL^{3/2-\beta}$.

The individual pin and isosceles restrictions leave a gap. For example an upper bound on the *sum* of pin counts is compatible with large radial second moments. No contradiction for arbitrary sets follows from these tests so far.
