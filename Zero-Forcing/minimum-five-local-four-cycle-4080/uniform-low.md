# The ordinary path bound through 40.9% at unrestricted minimum degree five

**Theorem.** For every finite simple graph \(G\) of minimum degree at least five, the ordinary path comparison holds at each integer \(k\le409n/1000\). The previous uniform range through \(349n/1000\) is supplied by [4055](https://github.com/blakestone-x/math/blob/6270c51e61cbb4765ba1d0f764623725174378e8/Zero-Forcing/bipartite-minimum-degree-five-4055/theorem.md); it remains a premise only below that band. There is no triangle, four-cycle, factor, maximum-degree, or connectedness restriction. This is not an all-ranks result.

Take a uniform \(\ell\)-subset \(S\), and delete from \(S\) every vertex originally carrying a certificate, meaning a blue vertex with at most one white neighbor. All remaining blue vertices have at least two white neighbors, so every \(k\)-subset of the remaining set \(T\) fails. For any fixed \(k\)-set, containment in \(T\) implies containment in \(S\), of probability \(\binom{\ell}{k}/\binom nk\). Thus, by the same real-binomial Jensen argument in the companion minimum-degree-five proof,
\[
 F_k\ \ge\ \binom nk \binom{\mathbb E|T|}{k}/\binom{\ell}{k},
\]
when the mean is at least \(k-1\). Counting **all** \(k\)-subsets of \(T\) instead of choosing one is the quantitative improvement.

Set \(\ell=\lfloor .535n\rfloor\) for \(n\ge150\) and \(t=\ell/n\). The chance of a certificate decreases with degree by nested neighbor sets. At degree five it is
\[
 \frac{(\ell)_5}{(n)_5}\left[5-4t+\frac{20(1-t)}{n-5}\right].
\]
Keeping just the sharper \(i=4\) factor in the falling-factorial ratio bounds it above by \(t^5[1-4(1-t)/(t(n-4))]\). Multiplication with the bracket above gives at most \(a_5(t)=t^5(5-4t)\), because
\[
 \frac{4(5-4t)}{t(n-4)}\ge \frac{20}{n-5}.
\]
The latter is equivalent to \(t\le5(n-5)/(9n-40)\), which follows from \(t\le.535\) and \(n\ge150\) (the right-hand bound increases with \(n\)). Consequently \(\mathbb E|T|\ge(t-a_5(t))n>.4094n\): \(t\ge.535-1/150\), \(a_5'(t)=t^4(25-24t)\) increases up to .535 and is still less than one there, and substitution at the bottom endpoint gives the strict rational margin.

Use the product-integral comparison in the companion proof with \(m=.4094\), \(L=.535\), \(r=k/n\in[.349,.409]\). The log comparison to the path is at least \(n[E(r)+mH(r/m)-LH(r/L)]-\log[L/(L-r)]\). The checker proves all 60 one-thousandth intervals have bracket greater than .019 by outward rational logarithms and monotonicity as in that proof. And \(L/(L-.409)<5\), so the endpoint correction is less than \(2\). For \(n\ge150\) the resulting lower bound is positive.

For \(6\le n<150\), the exact certificate probability at degree five equals
\[
 [5\binom{\ell}{5}(n-\ell)+6\binom{\ell}{6}]/[6\binom n6].
\]
Run `node uniform-check.cjs`. The standalone checker tries all admissible \(\ell\)'s and verifies the cross-multiplied degree-five Jensen product for every remaining pair \(.349\le k/n\le .409\): 667 passes, no graph enumeration. No positive order below six can have minimum degree five.

The proof and certificate were independently checked, including the favorable finite-population factor and all exact residual comparisons. Earlier uniform-superset deletion was used in 4052 and 4055, but it counted one chosen subset and used a Markov bound. The stronger Jensen counting here preserves the exact uniform inclusion probability and exploits the negative finite-population correction. Related prior: [Curtis et al.](https://arxiv.org/abs/2208.12899) and [Boyer et al.](https://arxiv.org/abs/1801.08910). No historical priority or full-conjecture claim.