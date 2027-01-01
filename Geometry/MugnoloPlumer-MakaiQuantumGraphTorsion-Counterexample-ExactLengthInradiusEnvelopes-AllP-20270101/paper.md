# The exact lower torsion envelope of finite metric graphs at fixed length and inradius

Blake Stone — January 1, 2027

## Abstract

We determine the exact sharp minimum of the edgewise \(p\)-torsion integral of a finite connected metric graph with prescribed total length \(L\) and Dirichlet inradius \(R\), for every \(1<p<\infty\). The minimum is an explicit reciprocal-integer layer optimization, attained by a finite pumpkin chain; we characterize all lower equality graphs and derive the sharp positive universal lower constant proportional to \(R^{p/(p-1)+1}\), independent of vertex count. For comparison we include an alternate distance-layer flux proof of the already known sharp upper envelope of Xu (single Dirichlet leaf) and Schubr (arbitrary Dirichlet sets), including their previously established failure of the graph Makai upper-bound analogy. The contribution here is the complementary exact lower envelope, its rigidity, and the universal lower constant.

## 1. Statement and previous work

D. Mugnolo and M. Plümer, *On torsional rigidity and ground-state energy of compact quantum graphs*, Calculus of Variations and Partial Differential Equations 62, article 27 (2023), first published 9 November 2022, DOI [10.1007/s00526-022-02363-9](https://link.springer.com/article/10.1007/s00526-022-02363-9), develop sharp torsion inequalities for compact metric graphs. In Remark 4.7(1) they ask about the following proposed graph analogue of a classical Makai bound:
\[
T(\mathcal G;D)<4|\mathcal G|\,\operatorname{Inr}(\mathcal G;D)^2.
\tag{1}
\]
Their inradius is the supremum of the metric distance to the nonempty Dirichlet vertex set, and their graph assumptions allow Neumann leaves; in particular (1) is proposed in the same class in which the examples below lie. Their Theorem 4.6 proves the sharp length-only bound \(T\le |\mathcal G|^3/3\), whereas their Proposition 4.4 gives an inradius lower bound that depends on the number of non-Dirichlet vertices. Their Lemma 4.3 uses a reduction to chains of parallel-edge bundles (pumpkin chains). Their Remark 5.2(1) also proves the upper bound \(T<R|\mathcal G|^2\). We credit all these antecedents. The present exact lower optimization uses a distance-layer mechanism and sharp reciprocal-integer minimization.

**Direct prior on the upper side.** S. Schubr, *Sharp length–inradius bounds and heat-content stability on compact metric graphs*, Luminary Research Archive LO-2026-0163, edition 27, 25 December 2026, DOI [10.5281/zenodo.25646396](https://research.luminaryoddities.org/LO-2026-0163/v/27), [actual PDF](https://research.luminaryoddities.org/LO-2026-0163/v/27/files/sharp_length_inradius_bounds_heat_content_stability_compact_metric_graphs_ed27.pdf), Theorem 2.2, Proposition 2.3 and Corollary 2.4, proves the full sharp upper bound in (6), its nonattainment, the equal-arm broom approximation, and the failure of (1), including the absence of any finite universal coefficient. Schubr explicitly credits the earlier one-Dirichlet-leaf upper bound to Z. Xu, *Root-radius bounds and stability for p-torsion on compact metric graphs*, Zenodo, 3 November 2026, DOI [10.5281/zenodo.23918482](https://doi.org/10.5281/zenodo.23918482). The Xu citation and its exact stated scope are reported by Schubr's introduction and Theorem 2.2; the original Xu file was not directly retrieved in our check. Schubr's full theorem and proof were checked directly. No priority claim is made here for the upper bound or the Makai counterexample. Section 3 gives an alternate proof using the shortest-path flux of all source points rather than a single maximum-to-boundary path. The exact lower envelope and its equality classification are the subject of Sections 4–6.

The nonlinear \(p\)-torsion problem and its sharp length-only and Kohler–Jobin inequalities have also been studied in S. Özcan, *On the p-torsional rigidity of compact metric graphs: A sharp Kohler–Jobin inequality*, Journal of New Theory 57 (2026), 104–129, published 30 December 2026, DOI [10.53570/jnt.2035019](https://dergipark.org.tr/en/pub/jnt/article/2035019), direct paper https://dergipark.org.tr/en/download/article-file/6419254. Özcan uses the normalization \(T_p=(\int u_p)^{p-1}\). We work with the unpowered integral \(U_p=\int u_p\); thus her normalization is \(U_p^{p-1}\). In particular, the present theorem's length-only special case agrees with the previous Saint-Venant theorem, not a new result at that level.

Let \(G\) be a finite compact connected metric graph with positive finite edge lengths and at least one edge. Let \(D\ne\varnothing\) be a set of designated Dirichlet vertices. We allow arbitrary \(D\) in the proofs; all extremal constructions can be chosen with Dirichlet vertices of degree one, as in Assumption 2.1 of Mugnolo–Plümer and in Özcan. At all other vertices we impose the natural continuity and Kirchhoff flux conditions, counting incident ends of a loop twice. Write \(ds\) for edge length measure,
\[
L=|G|,\qquad \rho(x)=d_G(x,D),\qquad R=\max_{x\in G}\rho(x).
\]
Thus \(0<R\le L<\infty\).

For \(1<p<\infty\) let \(q=p/(p-1)>1\). In the continuous edgewise Sobolev space \(W^{1,p}_D(G)\) with zero values on \(D\), the \(p\)-torsion function \(u_p\) is the unique weak solution of
\[
-(|u_p'|^{p-2}u_p')'=1
\quad\text{on edges}
\]
with the above vertex conditions. Put \(U_p(G;D)=\int_G u_p\,ds\). For \(p=2\), \(U_p=T\).

For \(k=1,2,\dots\) define the numbers
\[
b_0=0,\qquad b_k=
\left(
\frac{k^{-q}-(k+1)^{-q}}{k^{-1}-(k+1)^{-1}}
\right)^{-1/q}.
\tag{2}
\]
They are strictly increasing to infinity. Given \(\ell>0\) define the reciprocal-integer step function on \(m>0\)
\[
s_\ell(m)=\frac1k
\quad\text{if}\quad
\ell^{1/q}b_{k-1}<m<\ell^{1/q}b_k.
\tag{3}
\]
Values at the isolated endpoints are immaterial. For \(0<R<L\), choose the unique \(\ell=\ell(L,R,q)>0\) such that
\[
\int_0^L s_\ell(m)\,dm=R.
\tag{4}
\]
When \(L=R\), take \(s\equiv1\) on \((0,L)\). Define
\[
\mathcal I_q(L,R)=
\begin{cases}
\displaystyle\int_0^L m^q s_\ell(m)^q\,dm,&R<L,\\[4pt]
\displaystyle L^{q+1}/(q+1),&R=L.
\end{cases}
\quad
\mathcal S_q=\sum_{k=1}^\infty\frac{b_k}{k(k+1)}.
\tag{5}
\]

**Theorem A (exact lower envelope, with the Xu–Schubr upper envelope for comparison).** Every graph above satisfies
\[
\boxed{\quad
\mathcal I_q(L,R)\le U_p(G;D)\le
\frac{L^{q+1}-(L-R)^{q+1}}{q+1}.
\quad}
\tag{6}
\]
Both bounds are sharp for each pair \((L,R)\) with \(0<R\le L\), even when all Dirichlet vertices have degree one. The lower bound is a minimum attained by a finite pumpkin chain (with a split Dirichlet endpoint when necessary). For \(L>R\), the upper bound is a supremum not attained by any finite graph. At \(L=R\), the graph is necessarily an interval with only one Dirichlet endpoint and both bounds are attained.

Furthermore, for every finite graph,
\[
\boxed{\quad U_p(G;D)>\frac{R^{q+1}}{(q+1)\mathcal S_q^q}.\quad}
\tag{7}
\]
This is a sharp universal lower constant for given inradius alone. More precisely, \(\mathcal I_q(L,R)\) decreases to the right side of (7) as \(L/R\to\infty\) with \(R\) fixed.

The lower equality graphs have an exact characterization by distance multiplicities and normalized vertex flux balance, given in Section 5.

**Comparison B (the known Makai failure and classical envelopes).** When \(p=2\), the upper bound in (6) is
\[
U_2(G;D)\le RL^2-R^2L+\frac{R^3}{3}.
\tag{8}
\]
As already established by Schubr, the proposed (1) is false even on trees; the following unit-edge example illustrates the same known obstruction. A tree formed by a unit stem from its Dirichlet endpoint to a branching vertex and 16 further unit edges ending at Neumann leaves has length \(L=17\), inradius \(R=2\), and
\[
T=277+\frac23>272=4LR^2.
\tag{9}
\]
In fact \(T/(LR^2)\) has no universal finite upper bound. The exact universal lower constant in (7) is
\[
\frac{1}{3\mathcal S_2^2},
\qquad
\mathcal S_2=\sum_{k=1}^\infty
\frac1{\sqrt{k(k+1)(2k+1)}},
\tag{10}
\]
approximately \(0.168436\), multiplying \(R^3\) in the bound. This improves the vertex-dependent inradius estimate of Mugnolo–Plümer to an optimal graph-independent inequality.

## 2. Distance coordinates and variational torsion

We first give the basic one-dimensional decomposition, including cycles and multiple Dirichlet vertices. If an edge has length \(a\), endpoints \(v,w\), and coordinate \(x\in[0,a]\) measured from \(v\), then
\[
\rho(x)=\min(\rho(v)+x,\ \rho(w)+a-x).
\tag{11}
\]
This follows because the path from any interior point to \(D\) exits the edge at one end. It is valid also for loops, whose two ends may have the same vertex. Split edges at the possible interior maximum where the two affine expressions meet. After this finite subdivision, \(\rho\) is affine of slope \(+1\) or \(-1\) on each open subedge. Orient each subedge in the direction of increasing \(\rho\).

Let \(N(t)\) be the number of points in a regular level \(\{\rho=t\}\) for \(0<t<R\); regular levels exclude the finitely many subdivision vertex distances. Then \(N\) is a finite positive integer step function. Positivity holds because a shortest path from a point with \(\rho=R\) to any closest Dirichlet vertex traverses every intermediate distance. Direct change of variables along the oriented subedges gives
\[
\int_G g(\rho(x))\,ds=\int_0^R g(t)N(t)\,dt
\tag{12}
\]
for all nonnegative measurable \(g\), and similarly for functions of either sign when integrable. In particular, if
\[
M(t)=|\{\rho>t\}|=\int_t^R N(a)\,da,
\tag{13}
\]
then
\[
M(0)=L,\quad M(R)=0,\quad -M'=N\ge1 \text{ a.e.},\qquad
M(t)\le L-t.
\tag{14}
\]

The variational torsion formula follows directly from the weak equation:
\[
U_p=\int_G |u_p'|^p\,ds
=\sup_{f\in W^{1,p}_D(G),\,f\ne0}
\frac{|\int_G f\,ds|^q}
{\left(\int_G |f'|^p\,ds\right)^{q/p}}.
\tag{15}
\]
For completeness, the Dirichlet condition and integration along shortest paths give \(\|f\|_\infty\le R^{1/q}\|f'\|_p\). The direct method and strict convexity therefore give a unique minimizer of \(\int|f'|^p/p-\int f\), which solves the weak equation; testing with the negative part proves that it is nonnegative. Testing with \(u_p\) gives the first identity in (15). For any \(f\) the weak equation and Hölder give \(|\int f|\le (\int |u_p'|^p)^{1/q}\|f'\|_p\), with equality at \(f=u_p\). This proves the second identity and does not require a priori differentiability at vertices. Equivalently,
\[
U_p=\sup_f\left[q\int_G f\,ds-\frac{q}{p}\int_G|f'|^p\,ds\right],
\tag{16}
\]
where the unique maximizer is \(u_p\). Indeed the scalar multiples in (15) optimize to (16), or this follows by strict convexity and testing the weak equation.

For nonnegative \(f(x)=F(\rho(x))\) with \(F(0)=0\), the distance coarea (12) gives
\[
\int_G f\,ds=\int_0^R F'(t)M(t)\,dt,\qquad
\int_G |f'|^p\,ds=\int_0^R |F'(t)|^pN(t)\,dt.
\tag{17}
\]
The first formula is obtained by Fubini or integration by parts; the boundary terms vanish at both endpoints. Choosing the bounded nonnegative derivative
\[
F'(t)=\left(\frac{M(t)}{N(t)}\right)^{q-1}
\tag{18}
\]
makes both integrals in (17) equal
\[
J(N)=\int_0^R M(t)^qN(t)^{1-q}\,dt.
\tag{19}
\]
Thus (15) or (16) proves \(U_p\ge J(N)\).

## 3. Alternate shortest-path-flux proof of the Xu–Schubr upper envelope

For every point \(x\) choose a shortest path to one of its closest Dirichlet vertices. This can be done measurably: after the subdivision used in (11), choose downhill continuation on each descending subedge, and at each vertex with \(\rho>0\) choose once and for all one incident subedge on a shortest downhill path. Every continuation strictly decreases \(\rho\) until reaching \(D\). A vertex with positive distance has such a continuation by existence of a shortest path on a finite graph. Hence there are no cycles in a chosen path, and the path is specified by a finite piecewise-affine selection. This description gives a Borel choice for all interior edge points; vertices themselves have length measure zero.

Reverse each chosen path, so it is directed from \(D\) toward \(x\), with distance increasing at unit speed. For a point \(y\) in an oriented subedge define \(Q(y)\) to be the length of the set of points \(x\) whose chosen path contains \(y\). The function \(Q\) is measurable and lies between 0 and \(L\). For each regular distance \(t\), every \(x\) with \(\rho(x)>t\) traverses exactly one point of the level. Therefore
\[
\sum_{y:\rho(y)=t} Q(y)=M(t).
\tag{20}
\]
The possible endpoints with \(\rho(x)=t\) have zero length measure, so they do not affect this identity. By integrating \(f'\) along these paths and exchanging integrals,
\[
\int_G f\,ds=\int_G Q(y) f'_{\uparrow}(y)\,ds(y)
\tag{21}
\]
for every continuous edgewise Sobolev function vanishing on \(D\). Here \(f'_{\uparrow}\) denotes derivative in the oriented uphill coordinate. The absolute integrability needed for Fubini follows from \(Q\le L\) and \(f'\in L^p(G)\subset L^1(G)\).

Applying Hölder to (21) and using (15),
\[
U_p\le\int_G Q^q\,ds
=\int_0^R \sum_{\rho(y)=t} Q(y)^q\,dt
\le\int_0^R M(t)^q\,dt
\le\int_0^R (L-t)^q\,dt.
\tag{22}
\]
The second inequality uses nonnegative \(Q\), (20), and \(q>1\); the last uses (14). This is the upper bound of (6). Nothing in this argument assumes that \(G\) is a tree.

When \(L>R\), the last inequality is strict. Indeed \(\int_0^R(N-1)=L-R>0\). The absolutely continuous nondecreasing function \(E(t)=\int_0^t(N-1)\) therefore has \(E(t)>0\) for a set of \(t<R\) of positive measure. On that set \(M(t)=L-t-E(t)<L-t\). If \(L=R\), a shortest path of length \(R\) from a farthest point to \(D\) already exhausts the total length. A shortest path is simple, and any other edge or off-path edge portion would contribute positive length. Connectivity and positivity of edge lengths therefore make the graph itself an interval, up to its harmless subdivisions. The Dirichlet set consists exactly of one endpoint because otherwise the farthest-point distance would be less than \(L\). Its torsion indeed satisfies equality in (22).

To show sharpness for every \(L>R\), select an integer \(n\) large enough for
\[
\varepsilon=(L-R)/(n-1)<R.
\]
Construct a tree with a stem of length \(R-\varepsilon\) from its sole Dirichlet leaf to a branching vertex and \(n\) terminal Neumann edges of length \(\varepsilon\). The total length is \(R+(n-1)\varepsilon=L\), the inradius is \(R\), and the edgewise torsion flux is the downstream length on each edge. More explicitly, on the stem at distance \(t\) this flux is \(L-t\); on each terminal edge at coordinate \(x\in[0,\varepsilon]\) from the branching vertex it is \(\varepsilon-x\). The function obtained by integrating the \((q-1)\)-st power of this flux outward from the Dirichlet vertex is continuous, satisfies the edge equation, flux balance at the branching vertex, and zero flux at each terminal leaf. Hence it is \(u_p\). Testing with \(u_p\) or integrating the powers gives
\[
U_p=\int_0^{R-\varepsilon}(L-t)^q\,dt+
 \frac{n\varepsilon^{q+1}}{q+1}.
\tag{23}
\]
As \(n\to\infty\), \(\varepsilon\to0\) and \(n\varepsilon^{q+1}\to0\), proving the asserted exact supremum. For \(p=2\), take a unit stem and \(n\) unit terminal edges. Then \(L=n+1\), \(R=2\), and (23) gives \(T=n^2+4n/3+1/3\). This proves (9) at \(n=16\), and as \(n\to\infty\) the ratio \(T/(LR^2)\) diverges. In particular no fixed replacement coefficient for 4 is possible in (1).

## 4. The exact integer-layer minimum

Because \(M\) is strictly decreasing and piecewise affine with slope \(-N\), we can reparameterize the lower bound (19) using the remaining length \(m=M(t)\). Put \(s(m)=1/N(t(m))\), where \(t(m)\) is the inverse. Then
\[
s(m)\in\{1,1/2,1/3,\dots\},\quad
\int_0^L s(m)\,dm=R,\qquad
J(N)=\int_0^L m^q s(m)^q\,dm.
\tag{24}
\]
This change of variables is exact. In particular it is important not to replace the integer multiplicity by an arbitrary positive real density when seeking the sharp answer.

We minimize the last integral over all measurable reciprocal-integer functions obeying the middle constraint, which includes all graph multiplicities. Let \(\ell>0\). At a fixed \(m>0\), the scalar objective
\[
m^q s^q-\ell s
\tag{25}
\]
is strictly convex as a function of positive real \(s\). Compare its values at adjacent admissible points \(s=1/k\) and \(s=1/(k+1)\). The two are equal precisely when
\[
m^q\left(k^{-q}-(k+1)^{-q}\right)
=\ell\left(k^{-1}-(k+1)^{-1}\right),
\]
or \(m=\ell^{1/q}b_k\), with \(b_k\) as in (2). The secant slopes of \(s\mapsto s^q\) strictly decrease along consecutive intervals as \(k\) increases; hence \(b_k\) strictly increases. From the mean-value theorem the corresponding slope is between \(q(k+1)^{1-q}\) and \(qk^{1-q}\), so \(b_k\to\infty\). For every \(m>0\) the minimizing admissible value of (25) is given by (3). Indeed the pairwise adjacent differences change sign exactly once as \(k\) increases, and the infimum is not at the accumulation value \(s=0\), since for sufficiently small positive \(s\) the objective is negative. Outside the thresholds the discrete minimizer is unique.

As \(\ell\downarrow0\), \(s_\ell(m)\to0\) for every \(m>0\), and as \(\ell\to\infty\) it tends to 1. For a fixed positive \(\ell_0\), the function \(s_\ell\) converges pointwise to \(s_{\ell_0}\) as \(\ell\to\ell_0\) outside the countable thresholds, so its integral over \([0,L]\) is continuous by dominated convergence. It is monotonically increasing in \(\ell\), strictly increasing until the integral first reaches \(L\): for two distinct scale parameters with the first threshold of the smaller one below \(L\), a positive interval immediately beyond that smaller threshold has its value raised to 1 by the larger one. Thus when \(R<L\), (4) has a unique solution in \(0<\ell<(L/b_1)^q\). For \(R=L\), the only admissible function equals 1 almost everywhere.

For \(R<L\), integrate the pointwise inequality
\[
m^q s(m)^q-\ell s(m)
\ge m^q s_\ell(m)^q-\ell s_\ell(m).
\]
The integrals of the linear terms cancel under the common constraint. Thus the optimal value of (24) is exactly \(\mathcal I_q(L,R)\), and equality in this optimization holds if and only if \(s=s_\ell\) almost everywhere. This proves the first inequality of (6).

To realize the minimizer, define the distance from the Dirichlet layer, strictly increasing as remaining length decreases, by
\[
t(m)=\int_m^L s_\ell(y)\,dy,
\]
which runs from \(t(L)=0\) to \(t(0)=R\). Each nonzero interval of constancy of \(s_\ell\) gives a distance interval of positive length with integer layer multiplicity \(N=1/s_\ell\). Only finitely many intervals occur because \(L<\infty\), \(\ell>0\), and \(b_k\to\infty\). Realize consecutive distance intervals by bundles of \(N\) parallel equal-length edges, joined at a common vertex at each successive level. The very first bundle can end at separate distinct Dirichlet leaves at its initial end rather than at a common initial vertex. This modification makes every Dirichlet vertex degree one without changing any distance coordinate or flux calculation. If desired, all parallel edges can be individually subdivided by degree-two vertices to produce an ordinary simple combinatorial graph with the same metric structure.

Every point at layer \(t\) has distance \(t\) to \(D\): there is a downhill path of length \(t\), and any path to \(D\) has length at least \(t\), since the constructed distance coordinate is globally 1-Lipschitz. The total length is exactly \(L\) by (24). On the graph define \(u(x)=F(\rho(x))\) by (18), with \(F(0)=0\). On a bundle the uphill flux is \(F'^{\,p-1}=M/N\), with derivative \(-1\) within each distance interval because \(M'=-N\). At each join the total incoming flux and total outgoing flux are both \(M\) at that level. At the terminal end the flux tends to zero. This verifies the nonlinear equation and Kirchhoff conditions; hence \(u=u_p\). Its integral is (19), equal to \(\mathcal I_q(L,R)\). This proves sharp attainment in the original source class for every pair \((L,R)\).

## 5. Exact lower equality characterization

The construction just given is one convenient minimizer. Other graphs can have the same lower equality, and all of them admit a precise description.

Use the subdivision of (11), and further split each edge at every distance at which a vertex or subdividing point occurs anywhere in the graph. Thus all changes of \(N\) occur at subdivision vertex levels, and an edge crossing such a level has a degree-two subdivision vertex at that level. For each internal vertex \(v\) of distance \(0<t<R\), let \(d_-(v)\) be the number of incident edge ends pointing to smaller distance and \(d_+(v)\) those pointing to larger distance. Write \(N_-(t)\), \(N_+(t)\) for the constant multiplicities on intervals just below and above \(t\), respectively. The vertex condition
\[
\frac{d_-(v)}{N_-(t)}=\frac{d_+(v)}{N_+(t)}
\tag{26}
\]
is invariant under harmless subdivisions. Conditions at \(t=R\) are automatic for radial torsion, because \(M(R)=0\).

An arbitrary graph has \(U_p=\mathcal I_q(L,R)\) if and only if:

1. its reciprocal-integer multiplicity in the \(m=M(t)\) coordinate is the function \(s_\ell\) from (3)–(4), or is 1 if \(L=R\);
2. (26) holds at every subdivided vertex of distance \(0<t<R\).

Indeed equality in the lower bound \(U_p\ge J(N)\) means that the radial trial (18) attains the maximum of (16); by strict convexity this is equivalent to that trial being the unique torsion solution. On every oriented subedge between consecutive subdivision levels the trial flux \(M/N\) has derivative \(-1\). At every interior vertex the Kirchhoff flux condition is exactly
\[
M(t)\frac{d_-(v)}{N_-(t)}
=M(t)\frac{d_+(v)}{N_+(t)}.
\]
Because \(M(t)>0\) for \(t<R\), this is (26). The trial already vanishes at \(D\) and the terminal flux vanishes. Thus (26) is necessary and sufficient for the trial to solve the weak equation. Equality in \(J(N)\ge\mathcal I_q\) is precisely the first stated condition by the uniqueness in the pointwise scalar optimization. This proves the characterization.

At any genuine jump of the optimal multiplicity in the increasing distance direction, it drops from an integer \(k\) to \(k-1\). Since these are coprime, (26) implies that all \(k\) incoming ends and \(k-1\) outgoing ends are incident at a single joining vertex: for a vertex meeting these layers, the possible positive pair \((d_-,d_+)\) is an integer multiple of \((k,k-1)\), and the global totals are \(k\), \(k-1\). A nonzero pair cannot have only one of its entries zero. Between prescribed jump levels, condition (26) says that every vertex has as many incoming ends as outgoing ends; balanced internal joining or separating of edges is allowed. This explains why an equality graph need not have the literal combinatorial form of a single pumpkin chain, while its distance-layer geometry is fully determined.

## 6. Sharp inradius-only constant

The thresholds admit the estimates
\[
q^{-1/q} k^{(q-1)/q}\le b_k
\le q^{-1/q}(k+1)^{(q-1)/q},
\tag{27}
\]
by the mean-value theorem applied to \(s^q\) between \(1/(k+1)\) and \(1/k\). Consequently \(\mathcal S_q\) in (5) is finite and strictly positive.

For scale \(\ell=1\), direct summation of the constant intervals in (3) gives
\[
\int_0^\infty s_1(m)\,dm
=\sum_{k\ge1}\frac{b_k-b_{k-1}}{k}
=\sum_{k\ge1}\frac{b_k}{k(k+1)}
=\mathcal S_q.
\tag{28}
\]
The telescoping endpoint \(b_n/n\to0\) follows from (27). Similarly,
\[
\begin{aligned}
\int_0^\infty m^q s_1(m)^q\,dm
&=\frac1{q+1}\sum_{k\ge1}
  \frac{b_k^{q+1}-b_{k-1}^{q+1}}{k^q}\\
&=\frac1{q+1}\sum_{k\ge1}
 b_k^{q+1}\big(k^{-q}-(k+1)^{-q}\big)\\
&=\frac1{q+1}\sum_{k\ge1}
 b_k\big(k^{-1}-(k+1)^{-1}\big)
=\frac{\mathcal S_q}{q+1}.
\end{aligned}
\tag{29}
\]
In the second line the endpoint \(b_n^{q+1}/n^q\to0\), again by (27), since its exponent is \(-1/q\). In the third line we used (2). Thus, after scaling,
\[
\int_0^\infty s_\ell(m)\,dm=\ell^{1/q}\mathcal S_q,\qquad
\int_0^\infty m^q s_\ell(m)^q\,dm
=\ell^{(q+1)/q}\frac{\mathcal S_q}{q+1}.
\tag{30}
\]

Fix \(R>0\) and set \(\ell_*=(R/\mathcal S_q)^q\). Then \(s_{\ell_*}\) has total integral \(R\) on \([0,\infty)\). Extend any finite-graph competitor \(s\) from (24) by zero on \((L,\infty)\). The pointwise minimizing property of (25) also holds against \(s=0\) (the value of the minimizer is negative at every finite \(m>0\)). Integrating it on \([0,\infty)\) now proves the strict bound
\[
\int_0^L m^q s(m)^q\,dm
>
\int_0^\infty m^q s_{\ell_*}(m)^q\,dm
=\frac{R^{q+1}}{(q+1)\mathcal S_q^q}.
\tag{31}
\]
The strict inequality follows because the pointwise gap is strictly positive on the entire tail \(m>L\). The terms are integrable by (30), so cancellation of the linear terms is legitimate. Together with \(U_p\ge J(N)\) this proves (7).

To see sharpness in (7), fix \(R\) and let \(L\to\infty\). For each \(L>R\) let \(\ell_L\) be chosen by (4). The integral of \(s_\ell\) over finite intervals increases to the integral over the half-line; hence \(\ell_L>\ell_*\), and \(\ell_L\) is nonincreasing as \(L\) increases. For any \(\ell>\ell_*\), (30) implies that for large enough \(L\), \(\int_0^L s_\ell>R\); thus \(\ell_L<\ell\) for such \(L\). It follows that \(\ell_L\downarrow\ell_*\). The graph lower energies \(\mathcal I_q(L,R)\) are nonincreasing in \(L\): extend an optimal finite reciprocal-integer competitor by zero temporarily, and use the pointwise optimum for the larger interval with the enlarged admissible set including zero. Its pointwise minimizer is still the positive \(s_\ell\), so allowing zero does not change the finite optimum. Alternatively, this is direct from the same Lagrange inequality. Dominated convergence now gives
\[
\lim_{L\to\infty}\mathcal I_q(L,R)
=\int_0^\infty m^q s_{\ell_*}(m)^q\,dm.
\]
To justify the domination, for \(L\ge L_0>R\) use \(s_{\ell_L}\le s_{\ell_{L_0}}\) pointwise off thresholds and (30); convergence holds at almost every \(m>0\). Each finite lower value is attained by an explicit finite graph, so the limiting expression is the sharp universal constant.

For \(q=2\), (2) simplifies to \(b_k=\sqrt{k(k+1)/(2k+1)}\), yielding (10). The optional decimal can be checked from the bounds
\[
\frac{1}{\sqrt{2}(k+1)^{3/2}}
\le\frac1{\sqrt{k(k+1)(2k+1)}}
\le\frac1{\sqrt{2}k^{3/2}}
\]
and elementary integral comparison for the tail. No numerical computation is needed for any sharpness assertion.

## 7. Scope and consequences

As proved by Schubr, the original inequality (1) fails in its stated class of finite connected compact metric graphs with a nonempty set of Dirichlet leaves; its dependence on \(LR^2\) cannot be repaired by a larger universal numerical constant. The prior sharp upper replacement is (8). The new contribution of (5)–(6) is the complementary exact minimum with explicit extremal graphs, its full equality characterization, and the sharp unrestricted inradius lower constant (10), without any topological or vertex-count assumption. For nonlinear \(p\), all of these statements apply to the unpowered torsion integral \(U_p\); raising both sides of (6) and (7) to \(p-1\) gives their exact forms in Özcan's normalization. The length-only Saint-Venant case and the nonlinear torsion framework are credited to the previous papers above. The lower theorem complements the vertex-dependent inradius bound in Mugnolo–Plümer Proposition 4.4 and the already resolved upper question in their Remark 4.7(1). We do not claim priority for that upper question or to settle any unrelated Euclidean-domain Makai inequality.


**Source and proof checks.** The exact upper overlap was identified in the final literature comparison. The revised presentation credits Schubr's actual Theorem 2.2, Proposition 2.3, Corollary 2.4 and the antecedent by Xu. No matching reciprocal-integer lower optimization, universal graph-independent sharp lower constant, or associated equality classification was found in the checked Schubr full text or targeted current literature. The proof of the lower theorem and the independent flux argument were reconstructed in three mathematical reviews. The previous version's novelty wording for the upper side is superseded by this explicit attribution.
