---
title: "Planar edge-reinforced first returns: sharp local and alternating-difference power laws at every initial weight"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

The companion all-weight planar localization and first-return theorem gives \(n^{-1/2}\) survival decay up to logarithmic factors for every finite initial weight of linearly edge-reinforced random walk on \(\mathbb Z^2\). Combining that new two-sided bound with the killed reversible spectral measure (a classical method already used in the repository's earlier one-dimensional and small-weight return results) identifies the logarithmic power exponent of the local first-return probabilities and every fixed order alternating difference. The even-time point probabilities have exponent \(-3/2\); the alternating differences of order \(j\) have exponents \(-3/2-j\) for the point probabilities and \(-1/2-j\) for survival. All are bounded above and below by these powers times logarithmic factors and are nonnegative and nonincreasing. The proof is a short spectral consequence of the main theorem and the prior spectral method, not a separate localization mechanism.

## 1. Statements and input

Let \(X_k\) be the linearly edge-reinforced nearest-neighbor walk on \(\mathbb Z^2\), started at \(o\), with constant finite initial edge weight \(a>0\) and unit reinforcement at each traversal. Denote its first return by \(T=\inf\{k\ge1:X_k=o\}\). This time is even, and it is finite almost surely. Define, for integers \(m\ge1\),
\[
S_m=\mathbb P_o(T\ge2m),\qquad f_m=\mathbb P_o(T=2m),
\qquad \Delta g_m=g_{m+1}-g_m.
\]
The companion [1, Theorem 3, (4) and (4a)] establishes for each fixed \(a>0\) the mixture of positive recurrent reversible chains and constants \(c,C>0\), \(b<\infty\) such that for all large \(m\),
\[
c\,m^{-1/2}(1+\log m)^{-b}
\le S_m\le C\,m^{-1/2}(1+\log m)^2 .
\tag{1}
\]
In particular the companion answers the planar all-weight localization question in Basu–Dhar–Kozma–Velusamy [2, Remark 2] and supplies the additional lower return-tail bound. We do not reprove or re-claim the companion theorem here.

**Theorem.** For every \(a>0\), every fixed integer \(j\ge0\), and for some finite \(B_{a,j}\) and positive constants depending on \(a,j\), as \(m\to\infty\),
\[
c_{a,j}m^{-1/2-j}(1+\log m)^{-B_{a,j}}
\le (-1)^j\Delta^j S_m
\le C_{a,j}m^{-1/2-j}(1+\log m)^2 ,
\tag{2}
\]
\[
c'_{a,j}m^{-3/2-j}(1+\log m)^{-B'_{a,j}}
\le (-1)^j\Delta^j f_m
\le C'_{a,j}m^{-3/2-j}(1+\log m)^2 .
\tag{3}
\]
Each of these alternating-difference sequences is nonnegative and nonincreasing for all \(m\ge1\). Consequently their logarithmic power exponents are respectively \(-1/2-j\) and \(-3/2-j\); specifically,
\[
\lim_{m\to\infty}\frac{\log \mathbb P_o(T=2m)}{\log m}=-\frac32 .
\tag{4}
\]
The annealed moment \(\mathbb E_o T^p\) is finite for \(0<p<1/2\) and infinite for \(p>1/2\), in particular the annealed first-return mean is infinite despite positive recurrence of almost every quenched mixing chain. No claim at the critical moment \(p=1/2\), no exact asymptotic coefficient, and no precise logarithmic prefactor is made.

## 2. Positive spectral measure for the first-return law

Use the infinite-volume mixing law from [1]. Conditional on its realization, let \(p(x,y)\) be the transition kernel of the positive recurrent reversible chain and \(\pi\) its finite positive stationary weights, either normalized or not. Let \(D=\mathbb Z^2\setminus\{o\}\) and \(K\) the killed kernel on \(D\), so paths are killed when they hit \(o\). On \(\ell^2(D,\pi)\), \(K\) is a selfadjoint contraction: it is the compression of the full reversible Markov contraction. The latter is a contraction by Jensen's inequality and stationarity, and is selfadjoint by detailed balance. Define \(g(x)=p(x,o)\) on \(D\), supported on the four neighbors of \(o\) and thus in the Hilbert space.

The quenched first-return probability at time \(2m\) is
\[
\sum_{x,y\in D}p(o,x)K^{2m-2}(x,y)p(y,o)
=\frac1{\pi(o)}\langle g,K^{2m-2}g\rangle_\pi .
\tag{5}
\]
The equality is detailed balance, and the formula includes \(m=1\) with \(K^0=I\). By the spectral theorem and the change of variable \(t=\lambda^2\) for \(\lambda\in[-1,1]\), there is a finite positive measure \(\mu^\pi\) on \([0,1]\) with
\[
\mathbb P_o^\pi(T=2m)=\int_0^1 t^{m-1}\,\mu^\pi(dt).
\]
Quenched recurrence and bipartite parity imply \(\sum_{m\ge1}\mathbb P_o^\pi(T=2m)=1\). Tonelli yields
\(\int_{[0,1]}(1-t)^{-1}\mu^\pi(dt)=1\);
in particular the atom at one is absent. Thus
\(\nu^\pi(dt)=(1-t)^{-1}\mu^\pi(dt)\)
is a probability measure on \([0,1)\), and
\[
\mathbb P_o^\pi(T\ge2m)=\int_{[0,1)}t^{m-1}\nu^\pi(dt).
\]
Averaging these measures over the environment gives a probability measure \(\nu\) on \([0,1)\) such that
\[
S_m=\int_{[0,1)}t^{m-1}\nu(dt),
\qquad
f_m=\int_{[0,1)}t^{m-1}(1-t)\nu(dt).
\tag{6}
\]
The averaging is legitimate since the moments of the spectral measures are measurable functions of the transition kernel by (5); bounded continuous tests follow from polynomial approximation on \([0,1]\), and measurable tests by a monotone class argument. The same conclusions follow by first averaging \(\mu^\pi\) and then using Tonelli. At \(m=1\) the power \(t^0\) is one even at zero.

In particular the classical alternating-difference identities are
\[
D_{j,m}:=(-1)^j\Delta^j S_m
=\int_{[0,1)}t^{m-1}(1-t)^j\nu(dt),\qquad
(-1)^j\Delta^j f_m=D_{j+1,m}.
\tag{7}
\]
They immediately give positivity and monotonicity in \(m\). This killed spectral argument is already present in [3] and [4]; it does not depend on the special \(H^{2|2}\) model once the reversible mixing representation is established.

## 3. Transferring both survival bounds to all finite differences

For the upper bound fix \(j\ge0\) and \(m\ge4\). Put \(r_m=\lfloor m/2\rfloor\ge1\). Since \(\log t\le -(1-t)\) on \(0<t\le1\), for \(0\le t<1\),
\[
t^{m-r_m}(1-t)^j\le C_j m^{-j}.
\]
For \(j>0\) this is the elementary maximum of \(v^j e^{-(m-r_m)v}\) over \(v\ge0\); for \(j=0\) take \(C_0=1\). Integrating (7) gives \(D_{j,m}\le C_j m^{-j} S_{r_m}\). The upper bound in (1) proves the upper half of (2).

For the lower bound choose any fixed real \(D>2(b+2)\) and let \(N=\lceil m(1+\log m)^D\rceil\). On the small-\((1-t)\) interval \(t\ge1-1/N\),
\[
t^{m-1}\le (1-1/N)^{-N} t^{N-1}\le4t^{N-1},
\]
using \(N\ge2\). Hence its contribution to \(S_m\) is at most \(4S_N\). From (1) and \(D/2>b+2\),
\[
S_N\le C' m^{-1/2}(1+\log m)^{2-D/2}=o(S_m),
\]
where the last comparison uses the lower bound in (1). For all sufficiently large \(m\) at least half of \(S_m\) is therefore contributed by \(t<1-1/N\). On that set \((1-t)^j\ge N^{-j}\). Equation (7) thus gives
\[
D_{j,m}\ge\frac12 N^{-j} S_m
\ge c_j m^{-j-1/2}(1+\log m)^{-b-Dj}.
\tag{8}
\]
This proves (2) with \(B_{a,j}=b+Dj\). Applying it with \(j+1\) and the second identity in (7) proves (3) with \(B'_{a,j}=b+D(j+1)\). Each logarithmic power is fixed as \(m\to\infty\), so taking logarithms and dividing by \(\log m\) gives the exact power exponents and (4).

Finally for any \(p>0\), the moment of a nonnegative variable is
\(\mathbb E T^p=p\int_0^\infty t^{p-1}\mathbb P(T>t)\,dt\).
The tail inequalities (1), together with integer rounding and the parity of \(T\), show integrability for \(p<1/2\) and divergence for \(p>1/2\). This proves the moment conclusion, without making any endpoint assertion.

## 4. Scope and antecedents

The source [2] establishes the survival power in one dimension and a small-initial-weight upper bound in higher dimensions, with the full planar all-weight problem stated conjecturally in Remark 2. The new localization and matching planar lower survival power appear in [1]. The killed reversible spectral representation and alternating-difference technique are explicitly credited to prior work [3,4], where one-dimensional exact equivalents and small-initial-weight upper bounds were already given. The present short companion records the additional *all-weight planar* local power exponents and two-sided logarithmic estimates that follow from the new main theorem. No claim is made of a new generic spectral identity or a new proof of localization.

## References

[1] B. Stone, *Planar edge-reinforced walk at every finite initial weight: exponential localization and positive recurrent mixing chains*, January 1, 2027, Theorem 3. Exact manuscript SHA-256 a99c13bb24ce0405f0788c5c3ad6c97d108fd81b69d767d55f41b9b3184ecc0d.

[2] R. Basu, A. Dhar, G. Kozma and P. Velusamy, *On the First Return Time of the Linearly Edge Reinforced Random Walk*, arXiv:2612.47168v1, December 29, 2026, https://arxiv.org/abs/2612.47168v1, Theorems 1–2 and Remark 2.

[3] B. Stone, *Exact first-return law for one-dimensional linearly edge-reinforced random walk*, December 30, 2026, https://github.com/blakestone-x/math/tree/0bdb4c43a50a8b7e8fdc19a174669861fb36b126/Probability/Kelvin-BasuDharKozmaVelusamy-LERRW-Exact-First-Return-20261230.

[4] B. Stone, *Volume-adaptive first-return bounds for edge-reinforced random walks*, December 30, 2026, https://github.com/blakestone-x/math/tree/0bdb4c43a50a8b7e8fdc19a174669861fb36b126/Probability/Kelvin-BasuDharKozmaVelusamy-LERRW-Adaptive-Volume-Return-Bounds-20261230.
