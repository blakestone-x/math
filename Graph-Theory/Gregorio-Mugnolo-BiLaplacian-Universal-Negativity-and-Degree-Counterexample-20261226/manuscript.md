# Infinite graph bi-Laplacian kernels are never nonnegative: remote resolvents and quantitative transition-time divergence

26 December 2026. Full candidate answer to Gregorio–Mugnolo Remark 6.2(2), with two completed independent internal mathematical audits and priority provisional. All proofs below use only ordinary bounded self-adjoint functional calculus, positive resolvents, and finite propagation; no conjectured heat-kernel asymptotics.

## 1. Source and exact statements

Federica Gregorio and Delio Mugnolo, “Bi-Laplacians on graphs and networks”, J. Evol. Equ. 20 (2020), arXiv:1712.07370v3, https://arxiv.org/pdf/1712.07370. Remark 2.7, printed p10, defines the bounded discrete Laplacian on uniformly locally finite infinite graphs; Proposition6.1, printed p29, establishes eventual irreducibility for every finite connected graph. Remark6.2(2), printed p30, asks whether transition time may blow up when finite graphs exhaust an infinite graph. We prove the stronger universal divergence for finite bounded-degree exhaustions and the failure of every row of the infinite-graph semigroup to be globally nonnegative at every positive time. Remark6.2(1), the different claim about the minimizing degree vertex, is not addressed.

Let G=(V,E) be any connected, simple finite or countably infinite graph with degree at most D<∞, D≥1. On ℓ²(V) use the nonnegative combinatorial Laplacian L = deg−A and P_t=exp(−tL²), with real symmetric kernel P_t(x,z). Graph distance is denoted dist. Define the uniform eventual nonnegativity onset of a finite graph as
$$
T(G)=\inf\{T\ge 0: P_t(x,z)\ge 0 \forall x,z, t\ge T\}.
$$
The same lower estimates apply to eventual strict positivity onset. The source already proves finiteness of these onsets for finite connected graphs; no novelty is attributed to this.

**Theorem A.** For every connected infinite uniformly locally finite G, every vertex x and every t>0, there exists z such that P_t(x,z)<0. In particular the semigroup is never positive at any positive time, and even the orbit of each delta function never becomes globally nonnegative.

**Theorem B.** On every finite connected G of maximum degree ≤D, if a vertex x has eccentricity at least an integer R≥100, then for every
$$
0<t\le \frac{R}{1000D^2}
$$
some entry of its row P_t(x,·) is negative. Consequently T(G)≥diam(G)/(1000D²) whenever diam(G)≥100. If finite connected subgraphs G_n exhaust any infinite connected uniformly locally finite G, then their diameters tend to infinity and T(G_n)→∞. This is universal under the source bounded-degree assumption, not just one example.

**Theorem C (entire multiplier obstruction).** Let f be an entire real-on-real function such that
$$
f(-a)<\min_{0\le s\le 2D} f(s)
$$
for some a>0. Then for every x of every connected infinite graph of maximum degree ≤D, the row f(L)(x,·) has a negative entry. It follows in particular that exp(−tL^{2m}) has a negative entry in every row for every t>0 and integer m≥1. More generally this holds for exp(−t p(L)) whenever the real polynomial p satisfies p(−a)>max_{[0,2D]}p for some a>0. We do not claim a general fractional-power or odd-polyharmonic result.

## 2. Positive remote Green functions

Fix a connected graph as in the statements. The operator L is bounded self-adjoint, 0≤L≤2D I, by the usual edge energy identity. Its finite propagation property says (L^j)(u,v)=0 whenever dist(u,v)>j (the diagonal does not change the vertex). For any a>0 and source vertex y set
$$
h=(L+a I)^{-1}\delta_y.
$$
This is an ℓ² vector and is strictly positive at every vertex. For completeness, write L+aI=(a+D)I−B with B=A+(DI−deg). Then B is a symmetric nonnegative matrix, with row sum D and hence ℓ² operator norm at most D by the Schur test. Consequently
$$
h=\frac1{a+D}\sum_{j\ge 0}\bigg(\frac{B}{a+D}\bigg)^j\delta_y.
$$
All summands nonnegative, and one along any finite path from y to v is positive. Convergence is absolute in operator norm and establishes h(v)>0. The resolvent equation implies
$$
\sum_{w\sim v}h(w)=(a+\deg(v))h(v)-\delta_y(v)\le (a+\deg(v))h(v).
$$
In particular the weighted absolute row estimate is
$$
\sum_w |L(v,w)|h(w)\le (a+2D)h(v).
$$
Writing B_0=a+2D, induction gives |L^j h(v)|≤B_0^j h(v) for every j≥0, including at the source. Indeed this is immediate by the triangle inequality and the preceding row estimate; no assumption on the unweighted size of h(v) is needed.

Suppose dist(x,y)=r. Since (L+aI)h=δ_y and L commutes with its scalar shift, induction or polynomial division gives
$$
L^j h=(-a)^j h+\sum_{i=0}^{j-1}(-a)^{j-1-i}L^i\delta_y,\qquad j\ge 1.
$$
At x all terms on the right involving δ_y vanish when j≤r. Therefore
$$
\frac{L^j h(x)}{h(x)}=(-a)^j,\qquad 0\le j\le r.
$$
This is an exact identity on the finite neighborhood; no infinite positive generalized eigenfunction, boundary approximation or growth theorem is needed.

## 3. Entire multiplier theorem

Write the real entire function f(z)=Σ_{j≥0} c_j z^j. The series defining f(L) converges absolutely in operator norm since L is bounded. By the weighted estimate above, its evaluation on h at x yields
$$
\left|\frac{f(L)h(x)}{h(x)}-f(-a)\right|
\le 2\sum_{j>r}|c_j|(a+2D)^j.
\tag{1}
$$
Here the terms through order r are exactly equal; for higher orders the two absolute values are bounded by (a+2D)^j. The right side tends to zero with r since f is entire.

On the other hand, set (η=min_{[0,2D]}f). Spectral calculus gives f(L)≥ηI in the self-adjoint operator order, whether or not η is positive. Thus f(L)(x,x)≥η. If all entries in row x of f(L) were nonnegative, evaluation on the positive ℓ² vector h would satisfy
$$
f(L)h(x) =\sum_v f(L)(x,v)h(v) \ge  f(L)(x,x)h(x) \ge \eta  h(x).
\tag{2}
$$
The series is absolutely convergent by the ℓ² Cauchy–Schwarz inequality for the row of the bounded operator and h. This argument concerns entrywise positivity, not quadratic form positivity.

In an infinite connected bounded-degree graph, every finite-radius ball is finite and the eccentricity of x is infinite. Therefore choose y arbitrarily far from x and apply (1). If f(−a)<η, the upper estimate in (1) contradicts (2) for large r. This proves Theorem C. Taking f(z)=e^{−t z^{2m}}, a=4D gives f(−a)=e^{−t(4D)^{2m}}<e^{−t(2D)^{2m}}=η for every t>0. The m=1 case is Theorem A. Symmetry gives the same negative entry in each column, so P_tδ_x is never globally nonnegative at any positive time. This is consistent with possible local eventual positivity on every fixed finite set: the negative entry may move arbitrarily far as t varies.

## 4. Explicit finite graph bound

Take x of eccentricity at least R≥100. Choose y with dist(x,y)=r≥R and the positive resolvent above for a=4D. With B_0=6D, applying (1) to f(z)=e^{−t z²} gives
$$
\left|\frac{P_t h(x)}{h(x)}-e^{-16D^2t}\right|
\le 2\sum_{j\ge J}\frac{(36D^2t)^j}{j!},
\qquad J=\lfloor R/2\rfloor+1\ge R/2.
\tag{3}
$$
The inequality uses only distances and survives every possible boundary and graph structure. On the spectral side (η=e^{-4D²t}). Set
$$
\tau=\frac{R}{1000D^2},\quad u=36D^2\tau=36R/1000.
$$
For 0<t≤τ the tail of (3) is bounded by (t/τ)^J times its bound at τ. Since u/J≤72/1000<1/2, successive terms of the latter tail beyond J decrease by a ratio at most 1/2. Use J!≥(J/e)^J to obtain
$$
2\sum_{j\ge J}\frac{u^j}{j!}\le 4\left(\frac{e u}{J}\right)^J
\le 4(72e/1000)^{R/2}<4(1/4)^{R/2}.
\tag{4}
$$
The last strict inequality uses e<3. Meanwhile, by concavity of 1−e^{-s} and 0<t≤τ,
$$
e^{-4D^2 t}-e^{-16D^2t}
=e^{-4D^2t}(1-e^{-12D^2t})
\ge \frac{t}{\tau}e^{-4D^2\tau}(1-e^{-12D^2\tau}).
\tag{5}
$$
At R≥100, the last product (without t/τ) is at least e^{-R/250}/2, since 12D²τ=0.012R≥1.2 and e^{1.2}>2. For R≥100 we have 4(1/4)^{R/2}=4·2^{-R}<e^{-R/250}/2 (e.g. log2>1/2 yields an immediate elementary bound). Since J≥1, (t/τ)^J≤t/τ, so (3)–(5) show the difference between P_t h(x)/h(x) and e^{-16D²t} is strictly smaller than e^{-4D²t}−e^{-16D²t}. This contradicts (2) at every 0<t≤τ if the row were nonnegative. Thus Theorem B holds, not merely nonpositivity at one late test time. No sharp constant or optimal growth rate claim is made.

For the higher even power p=2m the same proof works with J=⌊R/p⌋+1, B_0^p=(6D)^p, τ=R/[100p(6D)^p]. Then u/J≤1/100, tail≤4(e/100)^{R/p}. Spectral gap between diagonal lower and negative-axis scalar is e^{−(2D)^p τ}(1−e^{−[(4D)^p−(2D)^p]τ}); for fixed p its second factor tends to1 and first factor decays exponentially at rate 1/[100p3^p], far smaller than tail exponent log(100/e)/p. The same concavity reduction works for all 0<t≤τ. Thus for each fixed p and all sufficiently large R (depending only on p) an analogous bound holds uniformly in D.

## 5. Exhaustion and exact relation to source question

If G_n is any finite connected subgraph exhaustion of an infinite connected uniformly locally finite graph G, then all degrees are uniformly bounded by D. Its diameter goes to infinity: choose vertices x,y in G at arbitrarily large distance, eventually both appear in G_n (for nested exhaustion), and distances in a subgraph are no smaller than in G. Hence the finite graph lower bound gives T(G_n)≥diam(G_n)/(1000D²)→∞, even without invoking local convergence of the semigroups. If the sequence is specified only by eventual inclusion of every finite set, the same argument applies. This fully answers the source Remark6.2(2) for the stated uniformly locally finite connected setting. Boundary conditions represented by the usual combinatorial Laplacian on the finite subgraph are precisely the source graph model. No claim is made for arbitrary scaled operators, unbounded-degree graph Laplacians, metric-graph fourth derivatives, or the distinct Remark6.2(1).

## 6. Prior scope

Direct source arXiv:1712.07370 Remark2.7, Proposition6.1, Remark6.2(2) verified. Conventional exact source/author/question and current web searches, including indexed aiXiv and TrueTuring source queries, did not return a matching universal infinite graph row obstruction or diameter transition bound. Live project source-ID search returned zero. Standard M-matrix resolvent positivity and finite propagation/analytic matrix-function locality are classical and fully proved as needed here; no originality is attributed to these tools. Related Daners–Glück–Mui, “Local uniform convergence and eventual positivity of solutions to biharmonic heat equations”, arXiv:2111.02753, concerns local eventual positivity on Euclidean spaces/cylinders, not global positivity on every infinite combinatorial graph. Becker–Gregorio–Mugnolo work on metric graph polyharmonic semigroups has different operators. No external peer acceptance or settled priority is claimed.
