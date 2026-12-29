# Hyperbolic Brownian convex-hull area: strict positive asymptotic variance by protected local bridge resampling

Frozen December 29, 2026. Separate addendum to uniform seam all-moment and area Gaussian fluctuation note exact13773B the companion proof , which proves Var(A_t)/t→σ² finite ≥0 and a Gaussian √t limit potentially degenerate. This addendum proves a strictly positive variance lower bound for every integer horizon and hence σ²>0, so the CLT is nondegenerate. Depends on earlier area LLN11313B and CLT companion. Source Bolotin2612.09768v1 gives expectation slope only; He WRS-P003071-v1 perimeter results prior, no area result therein per direct scan. Standard Brownian bridge support via positive killed heat kernels and orthogonal independent-block projections are antecedent methods. Exact focused area CLT/nondegeneracy prior gate pending and two independent hard audits required before using strict positivity in any manuscript. No explicit variance numerical value or joint area-perimeter CLT asserted.

## 1. Statement

Let A_t be hyperbolic Brownian path convex-hull area in H² curvature−1, generator (1/2)Δ. There is a deterministic c>0 such that
 Var(A_n) ≥ c n for every integer n≥1.                    (1)
Combining this with the CLT companion gives finite nonzero limiting variance σ²∈(0,∞) and
 (A_t−4t/π)/√t ⇒ N(0,σ²), Var(A_t)/t→σ²,
with all positive absolute moment convergence as in that companion. For curvature −κ², Brownian scaling gives σ²_κ=κ^−2 σ² and normalized centered Gaussian variance κ^−2 σ² (time accelerated κ², area multiplied κ^−2). No calculation of σ² or explicit c needed.

## 2. Orthogonal block projection lower bound

Use upper half-plane model B_t=(X_t,Y_t) starting at i, with independent Brownian drivers W,Z and Y=e^{W−t/2}, X=∫Y dZ. For integer j=0,...,n−1, let ω_j be the pair of Brownian increment paths on [j,j+1], recentered at zero. The ω_j are iid and determine B[0,n]. Let G_j=(x_j,y_j) be the relative endpoint of that unit path after normalizing B_j to i by affine isometry (subtract X_j, divide by Y_j). It is a measurable function of ω_j. Its distribution is that of B_1, with positive smooth hyperbolic heat kernel everywhere. Set
 M_j(ω_j)=E[A_n | ω_j],
where we may and do use the version obtained by integrating over the independent increment paths outside block j. Since A_n has finite second moment, all M_j square-integrable. The centered projections M_j−EA_n are orthogonal for distinct j by independence of the ω_j and zero means. Moreover their inner product with A_n−EA_n equals Var M_j by tower property. Expanding residual squared norm yields the classical inequality
 Var A_n ≥ Σ_{j=0}^{n−1} Var M_j
 ≥ Σ_{j=0}^{n−1} E Var(M_j | G_j).                    (2)
Thus it suffices to show that the right-hand per-block term is bounded below by c>0 uniformly over all j,n. Conditioning on the relative endpoint G_j is important because it ensures the future segment sits at the same transformed position for the different block paths we compare.

## 3. Conditional low and high bridge hulls with strict inclusion

Fix a compact hyperbolic convex ball K0 centered at i with nonempty interior, e.g. radius 1. Let U be a smaller open relatively compact ball about i, with closure inside int K0; the law G_j gives U strictly positive probability. In half-plane coordinates, on closure U let |x|≤C_U, 0<y≤C_U (fixed finite C_U≥1).

Choose a large M>0 to be fixed in §4. Define H*={ (x,y): y>0, (x−M)^2+y^2<1 }, the open geodesic half-disk centered at boundary point (M,0). Its complement in H² is a closed convex geodesic half-plane, since boundary is a complete hyperbolic geodesic. Choose M large enough that K0 lies entirely in this complementary half-plane, with positive distance to H* (K0 compact; bounded x-coordinate suffices). Choose D* a compact embedded small hyperbolic closed disk with strictly positive area contained in H*, for example a sufficiently small ball about (M,1/2). We will compare low and high unit Brownian bridges with endpoint g∈U.

In Klein coordinates choose a convex finite polygon P enclosing K0∪D* in its interior; possible since their union is compact in open disk, hence contained in a concentric smaller disk and can be enclosed by a sufficiently large regular polygon inside the unit disk. Let v_1,...,v_H be vertices of P. There exist small open waypoint neighborhoods V_i of each v_i whose closures lie in H², such that ANY selection v'_i∈V_i has polygonal convex hull containing K0∪D*. To see this rigorously, in Euclidean Klein coordinates K0∪D* compactly inside P, uniform positive gap between their support functions and h_P in every unit direction (P contains a fixed Euclidean δ-neighborhood of them). If each waypoint moves by ≤δ/2, h_{conv{v'_i}} differs by ≤δ/2 uniformly, so still dominates the smaller compact set's support function; containment follows from halfspace separation. This proves robustness.

Low event L: normalized unit path on block j stays in int K0 over its whole interval. Its hull lies in K0 by convexity and closedness. High event H: the normalized unit path visits V_i at prescribed deterministic times t_i=i/(H+1) (strictly between zero and one), for i=1,...,H. Then its hull contains K0 and D* by the waypoint property. These events are disjoint since D* has positive distance from K0.

For almost every endpoint g∈U, conditional probabilities
 p_L(g)=P(L|G_j=g)>0,    p_H(g)=P(H|G_j=g)>0.           (3)
Justification: block path has usual hyperbolic Brownian bridge conditional law given endpoint. Its heat kernel p_t(x,y) is continuous and strictly positive for positive times. For H, prescribed visits to open V_i have conditional probability expressed by integrating product of heat kernels over these neighborhoods and final transition to g, divided by p_1(i,g). Each factor strictly positive and every neighborhood has positive area; integral strictly positive. For L, probability of staying in the open connected smooth ball int K0 and ending at g is given by killed heat kernel p^{K0}_1(i,g), which is positive for i,g interior (standard positivity of Dirichlet heat kernel by strong maximum principle on connected smooth domain). Hence p_L(g)=p^{K0}_1(i,g)/p_1(i,g)>0. This is enough for almost all endpoints; no uniform bridge probability lower bound needed, and both event functions are measurable. Positive heat kernels are standard for complete connected H² and bounded connected smooth ball, and all specified points lie in their interiors. The event of remaining in the open ball throughout [0,1] corresponds to exit time >1; endpoints g∈U interior. The law of G_j is same for all j,n, so these conditional probabilities are fixed functions independent of horizon.

## 4. Uniform positive exterior avoidance probability given the endpoint

Normalize whole picture by the affine isometry at B_j, so block starts i and ends g. Conditional on block path and g, the exterior normalized past and future paths depend only on independent BM driver increments before j and after j+1 respectively. Their laws are independent of the block path, except that the postblock normalized Brownian motion is carried to start at g by the affine isometry (x,y)↦(x_g+y_g x,y_g y). The past relative to B_j uses inverse normalized increments; any deterministic finite duration j has the same law as the following reversed process at least on [0,j]:
 Y^-_t=exp(W^-_t+t/2),    X^-_t=∫_0^t Y^-_s dZ^-_s,
with W^-,Z^- independent standard BM. To check horizontal sign/law rigorously, write
 X^-_t=(X_{j-t}−X_j)/Y_j = −∫_{j-t}^{j}(Y_s/Y_j)dZ_s .
Given the vertical driver W on [0,j], the integrands are deterministic and Z independent, so the conditional joint process is centered Gaussian with covariance ∫_{j-min(t,t')}^j (Y_s/Y_j)^2 ds = ∫_0^{min(t,t')} exp(2(W_{j-r}−W_j)+r)dr. The reversed vertical increments W_{j-r}−W_j form standard BM in r over [0,j]. Thus jointly with them the horizontal law agrees with an independent Brownian Gaussian clock, yielding the displayed law for reversed normalized process. Only finite duration law is required; for a uniform lower bound it can be extended to infinite time in this representation. No claim the actual past is a forward hyperbolic Brownian path; the drift sign is reversed.

We show a positive probability c_->0, independent of M>2 and of past length j, that this reversed process never enters H* on [0,j]. Use its infinite representation. Let E_W be event Y^-_1≥4 and Y^-_t>2 for all t≥1. This has positive probability: log height is Brownian with drift +1/2; its height at time1 has positive chance ≥log4 and probability of later downward crossing log2 is at most exp(−log2)=1/2 by drifted-BM hitting probability. Conditional on the vertical driver on [0,1], X^- there is standard Brownian in a finite deterministic Gaussian clock. The event sup_{t≤1}|X^-_t|≤1 has strictly positive conditional probability for every finite clock (Brownian killed on interval (−1,1) has positive survival). Taking conditional expectation on E_W (which involves only W^- past/future) yields
 c_-=P(E_W, sup_{0≤t≤1}|X^-_t|≤1)>0.
On this event for t≤1 horizontal coordinate at most1 in absolute value, so avoids H* whose x-coordinates exceed M−1>1; for t≥1 vertical coordinate >2 whereas H* has y<1. Thus the whole infinite reversed path avoids H*, proving uniform lower for finite past (if j=0, trivial).

For future after block, use standard forward Brownian from i, independent of block and past. Previous seam bound proof shows sup_{t≥0}|X^+_t| finite a.s. (indeed all a<1 moments). Hence choose finite L0 with
 P(sup |X^+_t|≤L0)≥1/2.
For g∈U, on this event absolute horizontal coordinate in start-of-block frame is bounded by C_U(1+L0). Now choose M larger than C_U(1+L0)+2, larger than 2 and larger than max horizontal coordinate of K0 plus2. This deterministic choice also ensures the geometry of §3 (choose D*, P, waypoints after M). Then future path starting at every g∈U avoids H* on the above event. The past and future events are independent conditional on g, because the original increment blocks before j, in [j,j+1], after j+1 are independent and the former/future event rules depend only on g (which is fixed in the conditional expectation). Thus for all g∈U, every n≥j+1,
 P(all exterior paths lie in complement of H* | G_j=g, block path)≥c_-/2=:c_ext>0. (4)
For finite future horizon we use the stronger infinite avoidance event in a continuation (same finite marginal). The event only needs the open H* avoided, not any boundary convention, since complement closed convex. Constants independent j,n. No reliance on nonadapted times; these are distributional lower bounds on exterior paths at deterministic seams.

## 5. Endpoint-conditional expectation gap and variance positivity

Fix j,n, g∈U, and any two normalized unit paths of endpoint g, one in H (high), one in L (low). Their hulls satisfy high⊃K0⊃low and high⊃D*. For each common realization of exterior paths in start-of-block frame (past and future, latter starts at g), the convex hull of all paths is monotone under replacement of low by high because their block hulls are nested. Thus full area with high ≥ full area with low for every exterior realization. On the exterior event in (4), every exterior point lies in the closed convex complement of H*, as does low block hull inside K0. Therefore full low hull lies in complement of H*, and excludes D*; full high hull contains full low hull as well as D* (disjoint), so the area increase is ≥Area(D*)>0. Integrate over the independent exterior law. The conditional expectation M_j on the high block path exceeds M_j on the low block path with same endpoint g by at least
 d_* = c_ext Area(D*) >0.                             (5)
This comparison is between the version of M_j obtained by integration over exterior increments, so applies to almost all conditioned paths; the deterministic inequalities hold pointwise whenever the exterior coordinates are realized. Integrability of the conditional expectation for almost every endpoint/path follows because A_n∈L². We need no ordering among two high paths or two low paths.

For each almost every g∈U, take independent conditional copies of the block path with endpoint g. The elementary variance identity Var(M_j|g)=(1/2)E[(M_j−M'_j)^2|g] and (5) show
 Var(M_j|g) ≥ p_L(g) p_H(g) d_*²
(two orders of the high/low event cancel the factor 1/2). By (3) both probabilities positive a.e. on U. Since U has positive endpoint probability,
 c := d_*² ∫_U p_L(g)p_H(g) Law(G_j)(dg) >0.
All factors fixed independent j,n. Hence E Var(M_j|G_j)≥c for every block. Inserting into (2) proves Var(A_n)≥cn, the claimed strict lower. By previous CLT companion's variance convergence, σ²≥c>0 and the Gaussian limit is genuinely nondegenerate.

## 6. Scope

The positive lower variance proof uses independent increments only at deterministic unit block seams, conditioning on exact relative endpoint to compare both local hulls with the same exterior law. It does not assume block contributions are additive or independent, only that independent block conditional expectations give orthogonal variance projections. Strict monotone hull comparison and a fixed protected disk avoid any estimate of how exterior boundary curvature changes. The event probabilities need only be positive, not numerically estimated. All references and direct priority scope of prior LLN/CLT remain mandatory. This closes nondegeneracy only after independent hard review of this addendum; no variance value or joint fluctuation formula. 
