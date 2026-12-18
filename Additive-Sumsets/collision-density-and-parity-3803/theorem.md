# Collision density for random integer sumsets and an exact parity obstruction

This provides a formula and a negative answer to eventual monotonicity in [Awan, Miller, Nguyen, Senger and Wong, Question 2](https://arxiv.org/html/2611.07303v2#S5.SS2). Independently cold audited. No external review or priority claim.

## Question 2: positive rational limit, not eventually monotone

**Prior attribution (18 December 2026).** [Shin, Theorem 11.6 and Corollary 11.14](https://arxiv.org/html/2609.01690v1) already give the fixed-order section-volume constant from the aggregate relation counts. The first part below independently derives that constant. The parity obstruction to eventual monotonicity and the exact periodic decision procedure are separate contributions.

Let \(h\ge2,\ k\ge3\) be fixed, and \(N(q)\) count the \(k\)-subsets of \([q]\) that are not \(B_h\), i.e. two different weak \(k\)-compositions of \(h\) yield the same sum. Let \(P=\{x:0<x_1<\cdots<x_k<1\}\) and let \(\mathcal D\) be the primitive integer vectors up to sign with \(\sum_i d_i=0,\ 1\le\sum_i d_i^+\le h\) and \(d^\perp\cap P\ne\varnothing\). Then
\[
 \lim_{q\to\infty}\frac{qN(q)}{\binom qk}
 = k!\sum_{d\in\mathcal D}
 \frac{\operatorname{vol}_{k-1}(d^\perp\cap P)}{\|d\|_2}.
\]
The limit is finite positive and rational. To prove it, cancel the common summands from any collision and replace the resulting vector by its primitive multiple; conversely every relation of this degree pads to a collision. Distinct vectors in \(\mathcal D\) define distinct hyperplanes, whose pair intersections contain \(O(q^{k-2})\) points in the box by solving for two coordinates. A section meeting \(P\) has full relative dimension; counting its lattice points in \(qP\) gives a leading term equal to the displayed section volume divided by the covolume \(\|d\|_2\) (the primitive normal ensures this), with \(O(q^{k-2})\) boundary error by fixed lattice fundamental cells. Replacing the upper strict inequality by \(\le q\) only costs \(O(q^{k-2})\), since any \(d^\perp\) in the sum meets the interior and is not the top face. Relations that do not meet \(P\) can never appear on strictly increasing positive tuples even with last coordinate \(q\): scaling the tuple by \(1/(q+1)\) puts it in \(P\). A rational polytope's normalized volume is rational by triangulation in a rational lattice basis. Positivity follows already from the hyperplane \(2x_2=x_1+x_3\).

For \((h,k)=(2,4)\), the resulting convergent sequence is not eventually monotone. The five relations listed in Question 2 correspond, on positive consecutive gaps \(x,y,z\), to the three pair-equalities and two sum-equalities \(x=y+z\) and \(z=x+y\). In the equalities' union, the three pairwise intersections and the triple intersection are the same all-equal triple. The two sum cases are disjoint; each intersects only the equality of its two smaller gaps, at span \(4t\) for \(t\ge1\). A fixed span \(s\) has \(q-s\) placements. The exact generating function is therefore
\[
 \sum_{q\ge0}N(q)t^q=
 \frac{t}{(1-t)^2}\left[
 \frac{3t^3}{(1-t)(1-t^2)}
 +\frac{2t^4}{(1-t^2)^2}
 -\frac{2t^3}{1-t^3}-\frac{2t^4}{1-t^4}\right].
\]
At \(t=1\) the first two polar terms are \(2(1-t)^{-4}-(101/12)(1-t)^{-3}\); at \(t=-1\) its double term is \(-\frac18(1+t)^{-2}\), and all other roots of unity contribute at most simple poles. Hence
\(N(q)=q^3/3-53q^2/24+(C-(-1)^q/8)q+O(1)\) for a constant \(C\). In particular \(f(q)=qN(q)/\binom q4=8-5/q+(D-3(-1)^q)/q^2+O(q^{-3})\), so \(f(q+1)-f(q)=(5+6(-1)^q)/q^2+O(q^{-3})\). The signs eventually alternate: the answer is negative even to eventual monotonicity. The limit 8 itself was already calculated in the source.


## Exact periodic decision procedure

For every fixed (h,k), N(q) is an exact quasipolynomial. Apply finite inclusion-exclusion to the relation hyperplanes within the ordered simplex with strict lower and adjacent inequalities and inclusive top. Each intersection is counted by taking its closed rational section and excluding the disallowed facets by inclusion-exclusion, even if an intersection lies in one of those facets. Each term is an Ehrhart quasipolynomial. Their periods have a computable common multiple from their vertices. On each residue modulo this period, multiply the difference of consecutive f values by the two positive binomial denominators. The result is a fixed polynomial in q, whose eventual sign is determined by its leading nonzero term (or identically zero). Thus the eventual sign pattern of all increments is periodic and decidable for each fixed (h,k), even though monotonicity does not hold in general.

Run [the exact finite replay](check.cjs) with Node.js to compare inclusion-exclusion with direct counting through q=35. It is not used for the infinite proofs. Related-text comparison dated 18 December 2026. Gadagkar's [aiXiv preprint](https://aixiv.online/abs/2612.03488) addresses the separate multiplicity problem in Question 4; we make no novelty claim for its independent rediscovery.
