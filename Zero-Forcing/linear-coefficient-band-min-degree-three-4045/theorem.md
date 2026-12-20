# A linear range of path-extremal coefficients at minimum degree three

Let \(z(G;k)\) count the size-\(k\) ordinary zero-forcing sets of a finite simple graph \(G\). For every \(n\)-vertex graph of minimum degree at least three, 
\[
 1\le k\le n/12 \quad\Longrightarrow\quad z(G;k)<z(P_n;k).
\]
There is no maximum-degree or connectedness restriction. Moreover for \(n\ge80{,}000\) the same comparison holds for every \(k\le n/10\). In particular the [minimum-degree-three reduction](../degree-two-reduction-fifth-sixth-coefficients-4043/theorem.md) confines any smallest-order counterexample to [Boyer et al.'s conjecture](https://arxiv.org/abs/1801.08910) to connected graphs and to a coefficient with \(n/12<k\le \lfloor n/2\rfloor-2\). The conjecture is not settled on that interval.

**Proof.** Set \(r=k/n\), \(x=k^2/n\). A uniformly random \(k\)-set contains a specified \(d\)-set with probability at most \(r^d\). At a degree-\(d\) vertex a possible first action implies that one of the \(d\) certificates consisting of the vertex and all but one neighbor is contained. Since \(d r^d\le3r^3\) for \(d\ge3\), the usual first-actor union bound gives forcing probability at most \(3nr^3=3rx\). The path failed fraction is
\[
 \binom{n-k-1}{k}/\binom nk=
 \prod_{i=0}^{k-1}\left(1-\frac{k+1}{n-i}\right)<e^{-x}.
\]
If \(x\le7/2\), its forcing fraction is greater than \(1-e^{-x}\ge x/4\): the ratio to \(x\) decreases, and at \(7/2\) it is greater than \(1/4\) since \(e^{7/2}>8\). This settles the case \(3rx\le x/4\).

For \(x\ge7/2\) sample vertices independently with probability \(p=3r/2\le1/8\). The event \(A\) of avoiding every first-actor certificate is decreasing under adding blue vertices. Each individual avoidance event is decreasing, so Harris's inequality in product measure gives
\[
 \Pr_p(A)\ \ge\ \prod_{v\in V(G)}(1-p^{d(v)})^{d(v)}
 \ \ge\ \exp\!\left(-\frac{3np^3}{1-p^3}\right)
 \ \ge\ \exp\!\left(-\frac{432}{511}x\right) > e^{-6x/7}.
\]
The second inequality uses \(-\log(1-y)\le y/(1-y)\) and \(d p^d\le3p^3\). In particular this avoidance event, not stalledness itself, is the event to which monotonicity is applied.

Let \(q_k\) be avoidance probability on the uniform \(k\)-slice and \(X\) the Bernoulli sample size. Uniform slices couple monotonically by a random permutation. Therefore \(\Pr_p(A)\le q_k+\Pr(X<k)\). The binomial relative-entropy Chernoff bound gives
\[
 \Pr(X<k)\le e^{-nD(r\Vert 3r/2)}
 \le e^{-(1/2-\log(3/2))k}\le e^{-17x/15}.
\]
Here \((1-r)\log((1-r)/(1-3r/2))\ge r/2\) by integrating \((1-r)/(1-t)\) over \(r\le t\le3r/2\). Also \(\log(3/2)=2\sum_{j\ge0}(1/5)^{2j+1}/(2j+1)\le73/180\), by bounding denominators in the tail below by three. Use \(k\ge12x\).

The resulting \(q_k> e^{-6x/7}-e^{-17x/15}>e^{-x}\) since \(e^{x/7}-e^{-2x/15}>1\) for \(x\ge7/2\). At the endpoint this follows from \(e^{1/2}\ge79/48\) and \(e^{-7/15}\le450/709\), by the finite exponential series. An avoiding \(k\)-set cannot make even a first force and is proper, proving the strict comparison. Finally, a connected minimum-degree-three graph has an even cycle by the longest-path endpoint argument, and [Ufferman–Swanson, Theorem 1](https://arxiv.org/abs/2202.03821) supplies a failed set of size at least \(\lceil n/2\rceil\). Its \(k\)-subsets give the path count when \(k\ge\lfloor n/2\rfloor-1\), proving the asserted upper endpoint on a failing coefficient. \(\square\)

**What this changes.** [Curtis et al., Proposition 1.6](https://arxiv.org/abs/2208.12899) obtain a degree-dependent sublinear range when minimum degree is a fixed constant, and an all-coefficients result when minimum degree is sufficiently large. The comparison above is linear even at minimum degree three. Its new step is positive correlation for avoiding first-actor certificates followed by a return to fixed-size samples. The bound restricts the smallest possible counterexample, not all connected graphs with lower-degree vertices at the same \(k/n\); the same-\(k\) minor in 4043 can leave the proved density range. A separate cold audit checked the correlation, Chernoff transfer, constants and low/high density endpoints. No priority or external review claim.

## Refined constants for large orders

Suppose \(n\ge80{,}000\) and \(r\le1/10\). If \(x\le20\), then \(r\le1/\sqrt{4000}<1/63\). The first-actor bound \(3rx<x/21\le x/(1+x)\) is below the path's forcing fraction \(1-e^{-x}\). Otherwise take the same \(p=3r/2\); now \(p^3<1/250\). Harris's lower bound on certificate avoidance is at least \(\exp(-10.2rx)\), since \((81/8)(250/249)<10.2\). In the Chernoff bound use
\[
 (1-r)\log((1-r)/(1-3r/2))\ge r/2+r^2/8
\]
by integrating the lower bound \(1+(t-r)\) on \((1-r)/(1-t)\). Together with \(\log(3/2)<13/32\) (seven alternating Taylor terms suffice), this gives \(nD(r\Vert3r/2)\ge(17/16)x\). The path failed fraction is at most \(\exp(-(1+r)x)\): expand \(\log(1-u)\le-u-u^2/2\) and use \(1/(n-i)\ge1/n+i/n^2\). The first-order denominator correction and quadratic term add at least \(k^2(k+1)/n^2\) to \(k(k+1)/n\). The two gaps relative to the certificate exponent \(10.2rx\) are therefore at least \(17/400\) and \(2/25\), respectively. For \(x\ge20\), their exponentials sum to at most \(e^{-0.85}+e^{-1.6}\le20/37+5/13<1\). Thus the certificate-free fraction on the \(k\)-slice again exceeds the path failed fraction. The same minimum-order obstruction consequence excludes \(k\le n/10\) when the counterexample order is at least \(80{,}000\).
