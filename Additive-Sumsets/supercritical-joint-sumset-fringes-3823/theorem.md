# Where the missing sums go above the collision scale

An internally audited sequel to the [critical-window theorem](../critical-window-random-lattice-law-3812/theorem.md), 18 December 2026. This describes both ends of the same random sumset. It does not claim the deterministic fringe theorem or the one-end limit mechanism as new.

## Statements

Fix \(k\ge3\), set \(d=k-1\), \(m=k-2\), and let \(A=\{a_1<\cdots<a_k\}\) be uniform among \(k\)-subsets of \([q]\). Put \(t=q^{1/m}\), \(S=qt=t^d\), \(G_q=\gcd(a_i-a_1:i>1)\), and \(p_i=(a_{i+1}-a_1)/G_q\). Write \(b=p_d\), \(B=\{0,p_1,\ldots,p_d\}\), and \(p^+=(b-p_{d-1},\ldots,b-p_1,b)\). For a primitive positive tuple \(r\), write \(E(r)=\mathbb Z_{\ge0}\setminus\sum_i r_i\mathbb Z_{\ge0}\).

**Random stabilization.** There is an integer threshold \(H(B)=O_{\mathbb P}(t)\) such that for every \(h\ge H(B)\) the two sets on the right below are disjoint subsets of the interval and
\[
 ([0,hb]\cap\mathbb Z)\setminus hB=E(p)\;\dot\cup\;(hb-E(p^+)).
\]
The threshold is an upper bound, not a limiting law for the first order of stabilization. In particular, for any integer \(h=h(q)\) with \(h/t\to\infty\), this exact identity holds with probability tending to one. Coordinates in the statement have been shifted and divided by the gcd.

**Joint profiles.** Define the finite measures
\[
 \mu_q^-=\frac1S\sum_{n\in E(p)}\delta_{n/S},\qquad
 \mu_q^+=\frac1S\sum_{n\in E(p^+)}\delta_{n/S}.
\]
These converge jointly in law in the weak topology on finite measures, jointly with \(p/q\). To describe the limit, draw independent \(X,G\) with density \(k!(1-x_d)\mathbf1_{0<x_1<\cdots<x_d<1}\) and probabilities \(1/(\zeta(d)g^d)\), respectively. Let \(V=X/G\), \(V^+=(V_d-V_{d-1},\ldots,V_d-V_1,V_d)\), and take a Haar covolume-one lattice \(M\) in \(V^\perp\), conditionally on \(V\); put \(L=\|V\|^{1/m}M\). Let
\[
 T(y_1,\ldots,y_d)=(y_{d-1},\ldots,y_1,-\textstyle\sum_i y_i).
\]
For a positive vector \(v\) and lattice \(K\subset v^\perp\) of covolume \(\|v\|\), let \(e=v/\|v\|\) and let \(F\) be a fundamental parallelepiped of \(K\). Define
\[
 \theta(v,K;u)=\frac{\operatorname{vol}_{d-1}
 \{w\in F:\ ((u/\|v\|)e+w+K)\cap\mathbb R_{\ge0}^d=\varnothing\}}
 {\|v\|}\qquad(u\ge0).
\]
The limiting measures have densities \(\theta(V,L;u)\) and \(\theta(V^+,TL;u)\). They are coupled by the same lattice, not computed from independent draws. The volumes are intrinsic Euclidean volumes; the quotient by \(\|v\|\) makes this a torus fraction. The formula is independent of \(F\).

Consequently \((|E(p)|,|E(p^+)|)/S\) tends jointly to the integrals of these densities. In the supercritical regime \(h/t\to\infty\) their sum is also the limit in law of \((hb+1-|hA|)/S\), and \(|hA|/(hq)\Longrightarrow V_d\). No convergence of unbounded moments of the random total is asserted.

## Proof of stabilization

Write \(\Lambda_r=\ker(r\cdot)\cap\mathbb Z^d\) for primitive \(r\); every integer height has an integer fiber, a translate of this lattice. The integral map \(T\) is an involution and \((p^+)^{\mathsf T}T=-p^{\mathsf T}\); hence \(\Lambda_{p^+}=T\Lambda_p\) exactly. Let \(R=\max(\rho(\Lambda_p),\rho(\Lambda_{p^+}))\), where \(\rho\) is Euclidean covering radius in the span, and put \(D=(d+\sqrt d)Rb\). 

For a height \(D\le n\le hb-D\), start with each coordinate \(R\) and increase the last by \((n-R\sum_i p_i)/b\), nonnegative since \(\sum_i p_i\le db\). This is a point of height \(n\) whose coordinate sum is at most \(h-\sqrt d\,R\). Rounding in its affine integer fiber moves it by at most \(R\); no coordinate turns negative and the coordinate sum increases by at most \(\sqrt d\,R\). The resulting representation uses at most \(h\) nonzero summands. The same construction without the upper order constraint proves that each semigroup has no gap of height \(\ge D\), using its own generators and the common upper bound \(R\).

Let \(a_*=\min(p_1,b-p_{d-1})\). If \(h>2D/a_*\), then \(hb>2D\). Below height \(D\), every semigroup representation uses at most \(n/a_*<h\) summands, so membership is exactly lower semigroup membership. At distance less than \(D\) from the top, use \(hb-hB=h(b-B)\) and the reflected argument. This proves the formula for all such \(h\).

The embedded relation-lattice limit of [3812, Section 1](../critical-window-random-lattice-law-3812/theorem.md) gives
\[
 (p/q,\ \Lambda_p/t)\Longrightarrow(V,L).
\]
In particular \(R/t\) is tight: covering radius varies continuously in local lattice bases, for both the original and transformed lattices. Since \(V_d\) and the two limiting smallest generators are positive almost surely, \(b/a_*\) is tight too. Thus \(H(B)=\lfloor2D/a_*\rfloor+1=O_{\mathbb P}(t)\).

## Proof of the joint profiles

Use \(e_q=p/\|p\|\), \(L_q=\Lambda_p/t\), and a half-open basis parallelepiped \(F_q\) for \(L_q\). In the cylinder \(\{se_q+w:s\ge0,\ w\in F_q\}\), there is exactly one point of \(t^{-1}\mathbb Z^d\) at each height \(s=n/(t\|p\|)\) for \(n\in\mathbb Z_{\ge0}\). Indeed the integer fiber exists by primitivity, and its horizontal differences are exactly \(L_q\) after scaling. This representative gives a semigroup gap exactly when its \(L_q\)-coset misses the orthant. If it meets the orthant, the witnessing translate is itself a scaled integer point.

Fix a convergent sequence \((p/q,L_q)\to(v,K)\) with \(v\) strictly positive and \(K\) full in \(v^\perp\). In a local chart choose convergent bases for the horizontal lattices. The uncovered part of each cylinder has uniformly bounded height: at height \(s\ge \rho(L_q)\sum_i(e_q)_i\) the slice contains a point with every coordinate at least \(\rho(L_q)\), so every torus class rounds into the orthant. In the bounded-height cylinder, a witnessing orthant point has norm at most \(s/\min_i(e_q)_i\), uniformly bounded. The bases and their inverses on the horizontal planes are bounded, so only a fixed finite set of integer coordinate translates is needed to test membership along the sequence.

For a bounded continuous test \(f\), the integral against \(\mu_q^-\) is the grid sum of the uncovered indicator times \(f((\|p\|/q)s)\), weighted by \(t^{-d}\). The domain and membership boundaries lie on uniformly finitely many hyperplanes in a fixed bounded ambient ball. Grid cubes of side \(1/t\) meeting those planes have total volume \(O(1/t)\) by the slab estimate. Everywhere else the error is bounded by a constant times the modulus of continuity of \(f\) at \(O(1/t)\) on a fixed compact interval. Thus the difference from the ambient integral tends to zero. The ambient integrals converge by bounded convergence off the limiting hyperplanes. The covolume identity \(\operatorname{covol}(L_q)=\|p\|/t^m=\|p\|/q\) follows by appending a Bézout vector to a basis of \(\Lambda_p\); it gives \(\operatorname{covol}(K)=\|v\|\). Changing variables \(u=\|v\|s\) in the integral gives exactly the density in the statement. The same argument holds simultaneously on reflection, for which the exact finite lattice is \(TL_q\) and the covolume tends to \(\|v^+\|\). This sequential proof, applied to the embedded convergence (or to a Skorokhod coupling thereof), gives convergence in law of the pair of measures. The allowed test \(f=1\) gives total mass convergence, and \(S/(hq)=t/h\to0\) proves the size consequence.

## Three points and exact checks

For \(k=3\) the slice \(v\cdot y=u\) of the orthant is a segment of length \(u\|v\|/(v_1v_2)\) and the torus has circumference \(\|v\|\). Thus the two densities are \((1-u/(V_1V_2))_+\) and \((1-u/((V_2-V_1)V_2))_+\) for \(u\ge0\). The finite two-generator formula gives respective genera \((p_1-1)(b-1)/2\) and \((b-p_1-1)(b-1)/2\), with sum \((b-1)(b-2)/2\).

Run **node check-fringes.js** for an exact finite replay: 4,301 primitive tuples with 2–4 positive generators, including 211 two-generator tuples, 1,238,514 interval layers, and 117,278 gaps across the two fringes. It compares bounded-order and unlimited recurrences with an independent shortest-path Apéry calculation, including the first gap moment. An internal cold audit separately replayed 1,735 two-generator tuples through span 75 and 5,131,219 layers. These are sanity checks, not evidence for the lattice equidistribution input.

## Prior work and scope

* Nathanson's two-fringe structure and its sharp deterministic threshold are discussed in [Granville–Walker](https://arxiv.org/abs/2006.01041) and [Lev](https://arxiv.org/abs/2110.03554); [Granville–Shakan–Walker](https://arxiv.org/abs/2105.09181) extend effective structural results. The statement here is a typical sufficient order on a different, generally smaller scale, not a new worst-case bound.
* [Marklof](https://arxiv.org/abs/0902.3557) proves the Frobenius-number limit. More directly, [Marklof–Strömbergsson, Sections 5.1–5.2](https://arxiv.org/pdf/1103.3152) give limits for weighted directed circulant distances, including mean and empirical distance law. For modulus \(b\) and edge costs \(p_i\), the Apéry value \(w_r\) is the shortest directed distance from zero to residue \(r\). The gaps in that residue are \(r,r+b,\ldots,w_r-b\); in particular the genus is \(b^{-1}\sum_r w_r-(b-1)/2\). Rescaling the same arithmetic progression of gaps replaces the empirical distance law by its survival profile. Thus a one-fringe law of this kind is closely tied to their distance-law result; we do not claim it as a first marginal law. The two-end assertion here keeps a single common lattice and controls when both profiles give the actual missing sums. 
* [Singhal](https://arxiv.org/abs/2008.02963) studies genus for a random semigroup of fixed Frobenius number, a different ensemble. Targeted checks on 18 December 2026 found no explicit matching joint two-end stabilization and profile statement. This is not a priority claim or external peer review.
