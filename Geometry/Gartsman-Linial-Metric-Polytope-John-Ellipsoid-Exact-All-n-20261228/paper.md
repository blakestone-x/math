# Full exact all-n resolution of Gartsman–Linial optimal inner John inflation: one scalar root, balanced cuts are the only farthest metrics

Two independent internal mathematical/source audits passed; priority provisional. This supersedes the earlier same-day eventual-n theorem by a strictly stronger result for every single n≥3, with an exact scalar formula and no finite exceptions or computational case split. Preserve prior frozen packet as separate provenance, do not count two source problems. No external edits.

## 1. Primary source and exact claim

Raziel Gartsman and Nati Linial, On the Löwner-John Ellipsoids of the Metric Polytope, Discrete Comput Geom 74 (2025), 271–285, DOI10.1007/s00454-024-00703-4, published 19 Nov 2024, https://link.springer.com/article/10.1007/s00454-024-00703-4 . §3.1 Theorem1.3 gives lower 0.99n+o(n) from balanced cut and upper 1.22n+o(n); Remark published HTML lines404–406 explicitly asks if balanced-cut lower suffices on entire M_n, and §4 final bullet lines463 asks exact factor. Also arXiv:2305.02113v1 physical pp13–14 and final section, https://arxiv.org/pdf/2305.02113 . Source exact ellipsoid parameter optimization and eigenvalues are prior (Theorems1.3,3.2, Lemma3.3), balanced-cut lower witness and algebraic leading constant prior. New proof is sharp global maximization across ALL metrics, exact finite n formula and complete extremizer orbit, simplifying source parameter problem to one unique scalar root. Model their M_n=metric cone∩[0,1]^N, semimetrics allowed (not alternative perimeter-constrained switching-invariant metric polytope). Their distinct cut-polytope John ellipsoid question is NOT solved; relates to 1992 Deza et al Conj3.3 insphere radius. No priority claim beyond exact new scope.

Direct conventional exact source ID/authors/inflation/balanced-cut search returned source and copies, no exact subsequent proof; live repository broad exact source/title/authors code query yielded zero. Published still has open final bullet. Pith notes separate outer-ellipsoid formalization, not this result. Priority provisional; independent gate requested.

## 2. Theorem (all n≥3)

Let N=n(n−1)/2. For i=1,2,3 put
\[
h_1=1,\quad h_2=n-1,\quad h_3=N-n,\qquad
r_1=1,\quad r_2=\frac{2(n-1)}{n-2},\quad r_3=\frac{3n-4}{n-2}.
\]
Here h_3=0 for n=3. Define t as the unique root in (0,1) of
\[
\boxed{\sum_{i=1}^3\frac{h_i}{1+t(r_i-1)}=\frac{Nt}{1-t}.} \tag{1}
\]
If β_n denotes smallest dilation of John ellipsoid about its own center containing M_n, then
\[
\boxed{\beta_n^2=
\frac{N(1-t)^2+(3t-1)\lfloor n^2/4\rfloor}{t(1-t)}.} \tag{2}
\]
All farthest metrics from the John center in the John ellipsoid's gauge are exactly balanced cut semimetrics d_ij=1 if i,j in different parts of sizes floor(n/2),ceil(n/2), zero otherwise. All n≥3, not just eventual, no missing parity. As n→∞,
\[
\beta_n/n\longrightarrow 3^{3/4}\sqrt{5+\sqrt3}/6,
\]
the prior source lower value now exact limit.

We derive (1) and exact shape at the same time: center δ1=(1−t)1; squared semiaxis on each nonzero W_i below is
\[
\boxed{q_i=\frac{t(1-t)}{1+t(r_i-1)}.} \tag{3}
\]

## 3. Source invariant spaces and exact scalar parameter

The source proves by symmetric group action and uniqueness of John ellipsoid that its center is δ1, A positive definite symmetric with eigenvalues λ_i on centered decomposition W1 constants, W2 vectors u_i+u_j with Σu_i=0, W3 orthogonal complement. Dimensions h_i as above. For n3 W3 absent. For clarity this follows also from invariant matrix entries only depending on identical/overlapping/disjoint index pairs. The shape matrix Q=A² is Σ q_i P_i with P_i orthogonal projections on W_i. All q_i with h_i>0 are positive. Center satisfies 0<δ<1 since full-dimensional ellipsoid inside cube; write t=1−δ∈(0,1).

The ellipsoid contains no violation of any upper coordinate or triangle facet iff the two representative support norms satisfy
\[
g_u=\sum_i h_iq_i/N-(1-\delta)^2\le0,\qquad
g_v=\sum_i T_iq_i-\delta^2\le0
\]
with T_i=∥P_i z∥² for z=e_12+e_13−e_23. Coordinate lower facets redundant: two triangles for any pair and third distinct vertex added imply nonnegativity. The upper coordinate projection norm is h_i/N by transitivity and projection trace. Triangle normal squared norm three, constant projection norm 1/N, W2 projection norm 4(n−1)/(n(n−2)). To check latter directly, the row sums of z are 2 at vertex1 and 0 elsewhere; for any d, W2 projection has u_i=(s_i−\bar s)/(n−2), s_i=Σ_{j≠i}d_ij, \bar s=n^{-1}Σs_i, with squared norm Σ(s_i−\bar s)²/(n−2) by expansion. Thus for h_i>0, NT_i/h_i=r_i exactly. Indeed for i=3 use 3−T_1−T_2 and h3=n(n−3)/2; n3 T3=0 and no q3 variable. Also Σh_i=N and Σ h_i r_i=3N (sum all triangle projection squared norms).

The actual John maximizer over δ and positive q maximizes Σ h_i log q_i subject to g_u,g_v≤0. We need not assume joint convexity in this parametrization. At interior δ and q, the constraint qualification holds: decrease all positive q proportionally with δ fixed, making the directional derivative of each active constraint strictly negative (all projection norms nonnegative and totals positive). Standard necessary KKT conditions thus give nonnegative multipliers U,V and
\[
1/q_i=U/N+V T_i/h_i,\qquad U(1-\delta)=V\delta .
\]
The second is stationarity in δ. The first implies U,V not both zero, hence second and 0<δ<1 imply BOTH positive. Complementary slackness makes both constraints exact. Absorb any objective multiplicative constant in U,V. With S=U+V, we have t=V/S and
\[
q_i=N/[S(1+t(r_i-1))].
\]
Let S_0(t)=Σ h_i/[1+t(r_i−1)], S_1(t)=Σ h_i r_i/[1+t(r_i−1)]. Both constraints active give t²=S_0/S and (1−t)²=S_1/S. Because t S_1=N−(1−t)S_0, elimination gives S_0=N t/(1−t), exactly (1). It has unique root: S_0 continuous decreasing on [0,1], strictly decreasing since some positive h_i r_i>h_i; RHS increases from0 to∞. Thus (3) follows. Existence of actual John ellipsoid and its necessary KKT conditions already imply this unique parameter vector is its shape; no separate sufficiency of the nonconvex parametrization is required. This is an exact scalar restatement and simplification of the source's parameter optimization, not a claim that its underlying ellipsoid construction is new.

For n3 we also DEFINE an auxiliary positive q3 by same formula (3) with r3=5; it is NOT an actual missing eigenvalue. This is merely a normalization for the gauge expression, and terms in W3 have zero dimension. The following computations continue identically.

## 4. Uniform exact bounds on t for all n

From active ratio,
\[
(1-t)^2/t^2 = W(t):=S_1(t)/S_0(t).
\]
This is weighted mean of r_i with weights h_i/(1+t(r_i−1)), decreasing in t≥0: derivative is covariance under normalized weights between r_i and −(r_i−1)/(1+t(r_i−1)), a nonincreasing function of r_i. Monotonicity of that covariance follows by taking independent copy and symmetrizing products (≤0). Thus W(t)≤W(0)=3, giving t≥a=(√3−1)/2. Also W(t)≥1, so t≤1/2. To improve upper bound, W(t)≥W(1/2), and
\[
W(1/2)=N/\sum_i h_i/(1+r_i)-1.
\]
We verify denominator ≤4N/13 exactly. n=3 value 1/2+2/5=9/10, n=4 value 1/2+3/4+2/5=33/20, n=5 value 1/2+12/11+15/14=205/77 (indeed 0.5+1.090909+1.071429=2.662338; common denominator154 gives 410/154=205/77). These are respectively <12/13,24/13,40/13. For n≥6, r2≥2,r3≥3 and h's formula give
\[
\sum_i h_i/(1+r_i)\le1/2+(n-1)/3+(N-n)/4
=N/4+(n+2)/12 \le 4N/13.
\]
Last inequality follows (n+2)/(6n(n−1))≤8/180<3/52=4/13−1/4, with left decreasing for integers n≥6. Consequently W(t)≥9/4, implying t≤2/5. We have proved exact
\[
\boxed{a\le t\le 2/5,\quad a>1/3.} \tag{4}
\]
No asymptotic or numerical checks needed for finite-n signs.

## 5. Gauge cancellation and triangle moment bound

Write θ=(n−1)/n, η=(n−2)/(2(n−1))=1−1/(2θ). Thus 1/4≤η<1/2. Let
\[
c=1-q_3/q_1=\frac{t}{\eta+t},\quad b=2(1-t)(1-c).
\]
By (3), exact relation c=[2(n−1)/(n−2)](1−q_3/q_2). Orthogonal projections as in §3 imply for a metric d, with mean m=N^{-1}∑_{i<j}d_ij, second moment v=N^{-1}∑d_ij², row means D_i=s_i/(n−1), w=n^{-1}∑D_i²,
\[
\frac{q_3}{N}\|A^{-1}(d-\delta1)\|²
=v-cw-bm+(1-c)\delta². \tag{5}
\]
Indeed constant component contributes normalized squared (m−δ)², degree component squared [2(n−1)/(n−2)](w−m²), and total squared v−2δm+δ². Weight relative to q3, subtract c times first and c times (w−m²), cancel m². At n3 total is exactly sum of W1,W2, so same identity with formal q3 remains valid. We maximize F=v−cw−bm.

Trivially v≤m, w≥m². Crucial triangle inequality summed over all k, including repeated-index tautologies with d_ii=0, gives n d_ij≤s_i+s_j. Multiply by d_ij≥0 and sum over unordered pairs:
\[
n\sum_{i<j}d_{ij}^2\le\sum_i s_i^2,\quad
\boxed{w\ge v/(2\theta).} \tag{6}
\]
Every two-part binary cut saturates: for cross edge all triangles through any k are equalities; for within edge its length zero multiplies away. Conversely if d is a 0/1 partition metric with at least three nonempty groups, pick i,j,k in three different groups and the inequality for this cross edge is strict; therefore (6) strictly fails as equality. One group also saturates but has m=0.

Set m0=1/(2θ), J=1−c/(2θ), H=J−b. Substituting c and b yields
\[
J=\frac{\eta(1+t)}{\eta+t},\qquad
H=\frac{\eta(3t-1)}{\eta+t}>0 .
\]
For m≤m0, (6) gives F≤H m−J(m−v). For m≥m0, w≥m² gives F≤(1−b)m−cm²−(m−v). Both envelope branches meet at Hm0; the upper branch has derivative at m0 equal to −D where
\[
D=2c m_0+b-1=\frac{t+\eta-4\eta t}{\eta+t}.
\]
It decreases further for m>m0. Need D>H/3. Their difference has numerator
\[
t+4\eta/3-5\eta t.
\]
Since t≥a>1/3, coefficient 4/3−5t negative, so this is ≥t+2/3−(5/2)t=2/3−3t/2≥2/3−3/5=1/15>0 by η≤1/2, t≤2/5. Thus exact strict sign for every dimension.

## 6. Exact optimizer, including parity, via fractional deficit rounding

A balanced cut has m=m_b=floor(n²/4)/N, v=m_b, w=m_b/(2θ), F=H m_b. For even n, m_b=m0. Envelope then implies any maximizer has m=m0, v=m, w=v/(2θ), hence d binary. For odd n, m_b=m0−1/(4N). Any maximizer (compact domain) must have F≥H m_b. The two envelope bounds and their monotonic slopes imply
\[
J(m-v)\le H/(4N)
\]
on both branches, since J≤1. This holds also for even n with zero upper bound. Therefore for all maximizing d,
\[
\sum_{i<j}\min(d_{ij},1-d_{ij})
\le 2N(m-v)\le H/(2J)=\frac{3t-1}{2(1+t)}\le1/14,
\]
by (4) and monotonicity of the last function. This VERY SMALL total fractional deficit is what removes the odd-n exception without asymptotic rounding. It implies every coordinate lies within 1/14 of either 0 or1. Round coordinates at threshold1/2 to get y. This is a valid binary partition metric: a triangle cannot have two rounded zeros and one rounded one, since original distances would satisfy 13/14≤d_ij≤d_ik+d_kj≤2/14 contradiction. Therefore the rounded-zero pair relation (with diagonal) is reflexive, symmetric and transitive; y∈M_n, possibly with more than two groups.

We now show maximizer must itself be binary. Along cube segment to y, within-class distances≤1/14 and cross-class≥13/14. Exact derivative is
\[
N\,\partial F/\partial d_{ij}=2d_{ij}-c(D_i+D_j)-b .
\]
Here D_i∈[0,1]. Inside each class this derivative≤1/7−b<0: from η≥1/4,t≤2/5,
b=2(1−t)η/(η+t)≥ [2(3/5)(1/4)]/(1/4+2/5)=6/13>1/7.
For cross edges derivative≥2(13/14)−2c−b=2η t/(\eta+t)−1/7>0: since η≥1/4 and t≥a>1/3, first term≥2(1/4)(1/3)/(1/4+1/3)=2/7>1/7. Bounds use monotonicity of these rational functions in the indicated ranges. Hence every coordinate change toward y strictly increases F unless that coordinate unchanged; integrating along the segment gives F(y)>F(d) if d≠y, contradiction. All maximizers binary partition metrics, with no general vertex integrality assumption.

For odd n, m of a binary metric is an INTEGER divided by N. If m>m_b then m≥m0+3/(4N), and descending-envelope slope −D gives
F≤Hm0−3D/(4N)<Hm0−H/(4N)=H m_b, contradiction.
For even n m≤m0=m_b already. Therefore every maximizing binary partition has m≤m_b. The first envelope F≤Hm≤H m_b, with equality only if m=m_b and equality in (6) (c>0). As m_b>0, partition cannot have one group; by strictness of (6) for three or more groups, it has exactly two groups. Then m=m_b forces balanced sizes, because product |S||T| is maximized exactly when sizes differ by at most one. This establishes full exact optimizer classification for every n≥3. Compactness and feasible balanced witness ensure there are no missing cases.

## 7. Exact factor and limit

Insert F=H m_b into (5); q3=t(1−t)η/(η+t) and 1−c=η/(η+t); cancellation gives
\[
\beta_n^2 = \frac{N}{q_3}\{(1-c)(1-t)^2+H m_b\}
=\frac{N(1-t)^2+(3t-1)\lfloor n^2/4\rfloor}{t(1-t)} .
\]
This includes n3 despite q3 auxiliary, because gauge identity exact. Equation (1) is a unique scalar rational root and therefore supplies an exact finite algebraic definition with no further maximization. This fully answers the declared optimal-factor problem for all n≥3, not merely its asymptotic order.

As n→∞, h3/N→1, r3→3, and t in fixed compact subinterval (4); scalar equation divided by N yields 1/(1+2t)=t/(1−t) in any subsequential limit, i.e. 2t²+2t−1=0, t→a. Consequently
\[
\lim \beta_n²/n²=
\frac{(1-a)^2/2+(3a-1)/4}{a(1-a)}
=\frac{3^{3/2}(5+\sqrt3)}{36}.
\]
This matches prior balanced lower bound in published Theorem1.3 (not a new lower constant). The earlier frozen same-program note proves normalized L1 rigidity for near-maximizers in asymptotic regime; that proof remains valid because the exact finite formulas here strengthen rather than change any of its hypotheses.

## Scope and independent audit

Source M_n includes cut semimetrics. If strictly positive metrics instead, same supremum by approximation with positive equilateral metric, but cut maximizers not elements; primary source polytope includes them. No alternate perimeter-constrained metric model, optimal translated dilation or cut-polytope inner ball result. This is exact all finite n≥3 and all maximizers; no remaining small-dimensional gap. Both independent internal reviews verified all-n KKT, fictitious q3, exact t bounds, derivative and parity rounding, and published source. No formal or external acceptance/publication claim.
