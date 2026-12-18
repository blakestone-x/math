# The rotation deletion cutoff detects the irrationality exponent

Let \(R_\theta(k)\) be the eventual no-collision cutoff for rotation patterns from [3777](../sharp-rotation-deletion-scale-3777/theorem.md). For every irrational slope \(\theta\),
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
The sum over \(n\) points is the difference of two \(q\)-term block sums of fractional parts. This telescoping identity holds also when the two blocks overlap. A \(q\)-term block starting at \(x\) can be compared to the grid \(\{x+jp/q\}\), whose fractional-part sum is \((q-1)/2+\{qx\}\). Before reducing modulo one, the total change is \(\sum_{j=0}^{q-1}j(\theta-p/q)\), independent of \(x\). The individual shifts have the same sign and magnitude less than \(1/Q<1/q\), so at most one grid point wraps across the endpoints of the unit interval, with the same crossing direction for every start. Consequently the span of block sums is strictly less than 2 between any two starts. This proves the asserted error, a special convergent case of the classical theory of bounded-remainder intervals; see [Grepstad and Lev for Hecke–Ostrowski–Kesten context](https://arxiv.org/abs/1404.0165).

For the upper guard, if a retained gap is longer than \(\delta\), a half-open arc of length \(\delta\) can be chosen strictly inside the gap. When \(n\delta\ge k+2\), that arc contains strictly more than \(k\) points, impossible with \(k\) deletions. Apply the matching gap argument of 3777; reflected orders preserve pattern equality as well. For the lower guard the open swap arc contains fewer than \(n\delta+2\) points because it is contained in the half-open arc with the same ends. If \(n\delta\le k-q-1\), integrality gives at most \(k-q\) points, and the swap and padding of 3777 apply. If \(q=o(k)\), the bounds squeeze \(R_\theta(k)/(k/\delta)\) to 1. The determinant \(Q\delta+q\delta'=1\) and \(q/Q\to0\), with \(\delta'<1/Q\), give \(Q\delta\to1\). This proves the claimed subsequence asymptotic.

For the golden slope \(F_j/\delta=\sqrt5 F_j^2+O(1)\), so these guards can also be stated with \(O(k)\) integer-scale errors instead of the \(O(k\log k)\) discrepancy loss from generic interval counts. They do not establish a sharp leading constant for golden rotation.

## Scope and audit

This characterizes logarithmic growth of the eventual cutoff, not the individual values or the original greedy two-deletion conjecture. The exponent proof, sawtooth count and guards were independently reconstructed, with the exact collision checks living in 3777. No external review or historical priority claim.
