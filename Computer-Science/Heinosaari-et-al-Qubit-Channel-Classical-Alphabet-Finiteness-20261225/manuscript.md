# Exact classical alphabet finiteness for qubit channels: a pure-output contact dichotomy

**Internally reviewed research result, December 25, 2026 (v2 status-only).** A channel-level consequence of the operational nested-polytope viewpoint, giving an exact classification for every qubit-to-qubit channel, including nonunital and singular affine Bloch maps. This is not a conventional channel capacity statement. Prior rank separations and channel simulation literature are credited; novelty of this particular one-shot alphabet criterion remains provisional. Two independent internal mathematical audits passed; no experimental, external or formal verification.

## 1. Model and theorem

We follow Heinosaari–Kerppo–Leppäjärvi, *Communication tasks in operational theories*, J. Phys. A 53 (2020) 435302, arXiv:2003.05264, in distinguishing exact finite prepare-and-measure tables with one arbitrary measurement and no shared randomness from ordinary signaling capacity. The authors' own later paper with Martin Plávala, *Simple information-processing tasks with unbounded quantum advantage*, PRA 109 (2024) 032627, DOI 10.1103/PhysRevA.109.032627, arXiv:2308.07727v4, proves unbounded dimension in the noiseless qubit setting, explicitly refuting the 2020 conjecture. That result is prior, not a new claim.

Let Φ be any qubit-to-qubit completely positive trace-preserving linear channel. Its action on the real Bloch representation ρ_x=(I+x·σ)/2 is affine,

    x ↦ c+A x,  x∈B={x∈R³: ||x||≤1},

with c∈R³ and a real 3×3 matrix A. Positivity gives K:=c+A B ⊆ B. Let D(Φ) be the supremum of nonnegative ranks of all finite stochastic matrices of probabilities

    C_ij=Tr[E_j Φ(ρ_i)],    {E_j} any one finite POVM.

As in the named model, each table may have its own classical encoding and decoding but without shared randomness, and rank_+(C) equals the smallest exact classical alphabet cardinality for the table. D is not the Holevo capacity, transmission of arbitrary unknown quantum states, or a common context-preserving representation across multiple measurements. Assume no access to extra quantum systems; only this single prepare-and-measure use.

**Theorem 1.** Put k=rank A, and ε=1−max_{x∈K}||x||. Then:

* k=0: D(Φ)=1.
* k=1: D(Φ)=2.
* k≥2 and ε=0: D(Φ)=∞.
* k≥2 and ε>0: D(Φ)<∞. In fact for 0<ε≤1/2, D(Φ)≤C log(1/ε) with a universal constant C; if ε>1/2 a uniform finite constant suffices.

In particular a nondegenerate rank-at-least-two qubit channel permits arbitrarily large exact one-shot classical simulation alphabet requirements if and only if it has a pure output state. Every nontrivial amplitude damping channel preserving the ground state has this property, even for arbitrarily strong but incomplete damping. Every positive-depolarization channel has finite dimension, tending to infinity at the noiseless limit. The latter family has matching logarithmic bounds in the nested-operational companion; we do not claim a sharp dependence on ε for every channel shape.

## 2. Geometric finite-alphabet criterion, including lower-dimensional preparations

We give a self-contained proof of the finiteness implication needed here, rather than assuming that any affine effect on a lower-dimensional section of B extends to a positive affine effect on B.

**Lemma 2.** Let K be any nonempty compact convex subset of B, possibly lying in a proper affine subspace. Permit preparations in K and one arbitrary affine nonnegative measurement on B with outcomes summing to one. A finite uniform bound on rank_+ across all finite tables exists if and only if there is a polytope P with K⊆P⊆B.

For the easy implication, if such P has vertices v₁,…,v_N, each preparation is a convex combination of these vertices. Each row of the communication matrix is the same mixture of the corresponding outcome vectors at those vertices, hence the table factors through a stochastic alphabet with N labels. Thus its rank_+≤N.

For necessity assume the rank_+ uniformly bounded by integer r. Choose finite 1/n-nets X_n of K and finite increasing sets U_n of unit directions, containing the three coordinate directions and with dense union in S². Let M_n=|U_n|. The following is one legitimate qubit measurement with 2M_n outcomes:

    f_{u,±}(z)=(1±u·z)/(2M_n),    u∈U_n.

Its effects E_{u,±}=(I±u·σ)/(2M_n) are positive and sum to I. The affine evaluation vector f_n is injective on R³. Factor its table on X_n as L_n R_n with nonnegative factors of inner dimension r; normalize row sums of R_n to one, multiplying corresponding columns of L_n by the previous row sum and suppressing zero rows if needed. Since the table is row stochastic, L_n is row stochastic as well. Padding to r is harmless. Now consider the bounded extended polytope

    E_n={(z,y): y∈Δ_{r−1},  f_n(z)=y R_n},

and let P_n be its projection onto z. It contains X_n. Its equations and r nonnegativity inequalities determine at most 2^r vertices, one per possible active set; the projection cannot increase the number of vertices. Boundedness follows since y belongs to the simplex and f_n injectively determines z, and closedness is immediate. Every z in P_n satisfies |u·z|≤1 for all u∈U_n. The coordinate directions bound P_n uniformly in [−1,1]³.

Set M=2^r, list P_n vertices padding by repeated points, and pass to a convergent subsequence of all M tuples. Let P be the convex hull of the limit vertices. The finite hulls converge in Hausdorff distance by the bound involving maximum vertex displacement. The nets force K⊆P. Every limit vertex lies in B by the increasing dense unit directions and their support inequalities, so P⊆B. This proves the converse, even when K has no ambient interior. In particular we did not need to restrict or enlarge the effect domain on its affine hull.

The sharper equality between the worst finite rank and the minimum extension complexity of an intermediate polytope for compact full-dimensional inner/outer pairs is proved in the separately frozen nested-operational companion, building on Yannakakis, BFPS and other prior factorization theorems. Only the elementary bounded-vertex criterion was required here. For quantitative upper bounds one may also use the established slack matrix theorem directly: if P has extension complexity r, every evaluation matrix at points of P of affine nonnegative functions on P has rank_+≤r. For full-dimensional P this follows by expressing each point as a convex combination of vertices and each function as a nonnegative combination of facet slacks, and factorizing the slack matrix (Yannakakis 1991). The constant function itself is a nonnegative combination of facet slacks of a bounded positive-dimensional polytope, by LP duality applied to both signs of a nonconstant affine function. Thus even measurements not equal to actual facet slacks satisfy this upper bound. We use this only for full-dimensional approximating polytopes.

## 3. A finite polytope inside the ball cannot contain a smooth tangential contact

**Lemma 3.** Let K=c+L B_k⊂B, where L:R^k→R³ is injective, B_k denotes the closed Euclidean unit ball, and k≥2. If K contains any unit-norm point u, then no polytope P satisfies K⊆P⊆B.

Proof. Let u=c+Lw with ||w||≤1. If w is interior to B_k, then for any nonzero v and sufficiently small t>0 the points u±tLv both lie in K. Since ||u||=1, the average of their squared norms is 1+t²||Lv||²>1, contradicting K⊆B. Thus ||w||=1. Choose any unit v perpendicular to w, possible because k≥2. Define the curve

    z(t)=c+L(w cos t+v sin t) ∈K,   t∈R.

The function u·z(t) is at most 1 for all t, with equality at 0. Hence its derivative vanishes there: u·Lv=0. Thus

    1−u·z(t)=(u·Lw)(1−cos t)=O(t²),

while the component of z(t)−u tangent to the supporting plane at u is

    (I−u u^T)(z(t)−u)=t Lv+O(t²),

whose norm is asymptotic to |t| ||Lv||, positive because L is injective. This argument only uses the ellipsoid curve and the outer sphere, not strict convexity of an ambient full-dimensional K.

In any polytope P⊆B containing u, the point u must be a vertex: u·z≤1 for z∈B, with equality only for z=u. Thus any convex representation of u using vertices has all positive-weight vertices equal to u. For every other vertex w_i of P the inward deficit d_i=1−u·w_i is strictly positive. Set T=I−uu^T. Among the finitely many vertices with ||T(w_i−u)||>0, the minimum ratio

    a = min_i d_i / ||T(w_i−u)||

is strictly positive. If there are no such vertices, then P is contained in an affine line and cannot contain the k-dimensional ellipsoid for k≥2. Otherwise d_i≥a||T(w_i−u)|| holds for all vertices including u and zero-tangential ones. For a general z∈P, convex combination and the triangle inequality give

    1−u·z ≥ a ||T(z−u)||.

This is inconsistent with the curve z(t)⊂K when t→0 through nonzero values. The contradiction proves Lemma 3. Notice that merely asking whether K has finitely many pure points would miss the obstruction; a single tangential pure-output contact suffices.

## 4. Interior ellipsoid and quantitative size

If ε>0 then K⊆(1−ε)B. An inscribed polytope containing that smaller ball exists, so Lemma 2 gives finite D. For a quantitative bound use Ben-Tal–Nemirovski, *On polyhedral approximations of the second-order cone*, Math. Oper. Res. 26 (2001), 193–205, author-hosted primary PDF https://www2.isye.gatech.edu/~nemirovs/Mor-LorentzAppr_2001.pdf . Their established O(m log(1/η)) extension-size approximations provide for m=3 and 0<η≤1/2 a polytope G with B⊆G⊆(1+η)B. Set η=ε and P=G/(1+ε). Then (1−ε)B⊆P⊆B by (1−ε)(1+ε)≤1. The upper bound for general affine evaluation matrices from §2 yields D≤xc(P)≤C log(1/ε). If ε>1/2 use the same construction with η=1/2, which still covers K. This is an application of the prior geometric result and not a new ball approximation theorem.

For rank k≥2 the affine image c+A B has representation c+L B_k with L injective from singular value decomposition; hence ε=0 triggers Lemmas 2–3, and ε>0 triggers the upper bound. For k=1 the image is a nontrivial line segment, so its endpoints give a two-label encoding for every table; two distinct points on that segment have different probabilities under some binary affine measurement, giving ordinary rank two and D≥2. For k=0 all rows equal, so D=1. All cases of Theorem 1 are now proved.

## 5. Consequences and prior scope

For a channel with amplitude damping probability γ∈[0,1], a standard Kraus representation uses

    K₀=diag(1,sqrt(1−γ)),   K₁= [[0,sqrt(γ)],[0,0]].

Direct evaluation shows its Bloch image has matrix A=diag(sqrt(1−γ),sqrt(1−γ),1−γ), c=(0,0,γ), in the usual σ_z convention. When γ<1, rank A=3 and the north pole ground state remains fixed. Therefore D=∞ for every γ<1, even as γ tends to one. At γ=1 it is a constant channel, D=1. In contrast nontrivial depolarization ε>0 has a full-dimensional image strictly inside B for ε<1 and finite D; the exact worst-case dimension diverges only logarithmically as ε→0, per separate proof. No conclusion about unassisted asymptotic communication capacity, entanglement-breaking status, or physical implementation follows from this effect.

The source authors' 2024 infinite alphabet result, the basic one-shot operational rank identity, and all polytope lift/rank results are credited. Further related Sun et al., *Sudden death of quantum advantage in correlation generations*, Sci. Adv. 10 (2024), eadr5002, DOI 10.1126/sciadv.adr5002, considers noisy bipartite correlation generation with depolarization on both sides and specific positive matrices, including nested regular polygon geometry; it is distinct from our worst prepare/one unrestricted measurement criterion. We inspected primary accessible theorem snippets but full article browser verification wall precluded exhaustive check, so no absolute priority assertion. Conventional searches for “qubit channel amplitude damping nonnegative rank unbounded classical simulation dimension”, “quantum channel classical alphabet dimension finite pure output ellipsoid nonnegative rank” and variants found established channel capacity, noisy correlation and teleportation simulation papers, no matching exact contact criterion for this alphabet model. Direct WRS catalogue (12,447 works) target “qubit channel classical alphabet pure output” returned zero. The earlier exact 2003.05264, 2308.07727 source gates returned zero; conventional primary exact prior was found for the original noiseless problem and explicitly credited. The channel contact dichotomy is the limited additional result; two independent internal mathematical audits passed, while priority remains provisional.

No claim is made about general qudit channels or maps from larger Hilbert spaces to a qubit (their image need not be ellipsoidal); Lemma 2 remains valid for arbitrary compact convex qubit preparation subsets. No claim of a sharp ε-dependent lower bound for nonisotropic channels is made. The sharp logarithmic result for isotropic depolarization is separate. The change from finite to infinite alphabet reflects exact probabilities without shared randomness and unrestricted measurements, not a failure of ordinary finite-rate channel capacity theory. 

## 6. Review provenance

Exact mathematical v1, 13,308 UTF-8 bytes SHA256 2824550e8e9964b530e97ec902e12e73c936bdc9d80c2ccff5fef0bb23d1a44e. This reviewed v2 has no mathematical changes. Independent internal PASS receipts: `Heinosaari-Kerppo-Leppajarvi-Qubit-Channel-Alphabet-Finiteness-Geometry-Independent-Cold-Audit-20261225.md` (7,490 bytes, SHA256 05d6482863b620ed23e50532eb955d8c72fb82d9ca0fae8f15b76cd4bf59fbf6) and `Heinosaari-Kerppo-Leppajarvi-Qubit-Pure-Output-Contact-Independent-Recovery4-Cold-Audit-20261225.md` (5,570 bytes, SHA256 0ae3dfbdac234b8d9c278597d2399c22831df36e9ae8cde0feeb97dc6d30e88c). No external expert acceptance or machine formalization; no physical hardware claim. The ordinary noiseless infinite dimension is established 2024 prior, and the contribution here is the channel-level pure-output criterion under the exact restricted simulation model.
