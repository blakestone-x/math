# Sharp square-root order for planar integrated-Gaussian-walk convex hull vertices

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `22297422d06b68367ba39e036a3ef9a08374b7b45ccc84a7043f78d66b16478e`. 

Internally mathematically audited, 2026-12-26. Primary source *The convex hull for a random acceleration process in two dimensions*, arXiv:1108.5455 https://arxiv.org/pdf/1108.5455 §3 equations (30)–(31), Eq(36), Fig.7 and conclusion. The authors' exact discrete model is independent centered Gaussian acceleration vectors with component variance 2, updated velocity first and position second, both initially zero. They conjecture mean vertex count c1√N+c2+O(N^-1/2) and identify proving this and evaluating constants as open. We prove **the matching sharp order E V_N=Θ(√N)** in the literal discrete planar Gaussian model, including a vertex-by-vertex upper bound and a matching middle-time lower bound. This establishes the exponent rigorously, NOT existence of the leading asymptotic constant, its numerical value, constant-order correction or the full formal expansion Eq36. No claim for integrated stable walks, non-Gaussian planar acceleration, higher dimensions, or continuous hull fractal dimension.

Prior credit: D. Denisov and V. Wachtel, *Exit times for integrated random walks*, Ann. Inst. Henri Poincaré Probab. Statist. 51 (2015)167–193, DOI10.1214/13-AIHP577, https://numdam.org/item/10.1214/13-AIHP577.pdf, Theorem1 equations (7),(8) and Corollary3 give integrated-walk survival order n^-1/4 and scaled conditional endpoint law. These are the essential prior persistence ingredients. Gaussian bridge disintegrations and Brownian support are classical. The proposed new step is a geometric necessary angular cone condition at every hull vertex plus simultaneous backward/forward integrated persistence, with random linear barriers controlled via the Rayleigh speed. Exact source ID1108.5455 returned zero in research repo before this work. Conventional exact title and vertex/persistence queries returned source, integrated walk exit results and unrelated hull/record papers, no matching rigorous exponent theorem located. Priority provisional. This is a partial resolution of the source's asymptotic question, not a full solve count.

## 1. Model and statement

Let ξ_1,ξ_2,… be iid standard two-dimensional Gaussian vectors with identity covariance, V_i=Σ_{j=1}^i ξ_j and X_i=Σ_{j=1}^i V_j, with V_0=X_0=0. Multiplying all points by √2 recovers source variance2 without changing hull vertices. Let H_n be the number of extreme vertices of conv{X_0,…,X_n}, so the source N points correspond to n=N−1.

There exist absolute constants 0<c<C<∞ for which all n≥3 satisfy
    c√n ≤ E H_n ≤ C√n.                                   (A)
More precisely, for all 2≤i≤n−2,
    P(X_i is a hull vertex)
      ≤ C[(min{i,n−i})^(-1/2)+i^(-1)],                    (B)
and uniformly for n/3≤i≤2n/3 and all sufficiently large n,
    P(X_i is a hull vertex) ≥ c n^(-1/2).                (C)
The upper does not require finding the two actual hull neighbors of X_i. The lower uses the event that the consecutive time edge [X_(i−1),X_i] itself is a hull edge.

For each finite n the joint vector (X_1,…,X_n) has an everywhere absolutely continuous distribution in R^(2n) (triangular invertible linear map from ξ vectors). Hence all positions distinct and no three collinear almost surely, also including X_0=0. A point is a hull vertex iff it admits a supporting line, and a line containing exactly two sample points with all others strictly on one side exhibits a hull edge.

## 2. Two scalar integrated Gaussian persistence lemmas

For iid standard one-dimensional Gaussians g_r, set S_j=Σ_{r≤j}g_r and T_j=Σ_{r≤j}S_r. Write
    p_m(a)=P(T_j+j a>0 for all 1≤j≤m), a≥0.
There is C<∞ such that
    p_m(a)≤C (1+a)^(1/2) m^(-1/4)                         (1)
for every a≥0,m≥1. Also p_m(0)≥c m^-1/4. Strict versus non-strict inequalities for a fixed a have no difference because each T_j has a nondegenerate Gaussian law.

First recall DW Corollary3 yields p_m(0)∼c0 m^-1/4, c0>0, under exactly these Gaussian increments. We shall use its strengthened endpoint lower bound: there exist positive constants A1<A2, B1<B2, c1 and m0 such that for all m≥m0,
    P(T_j>0,1≤j≤m;
      A1 m^(3/2)≤T_m≤A2 m^(3/2),
      B1√m≤S_m≤B2√m) ≥ c1 m^-1/4.                         (2)
Here is a derivation using only DW's fixed-start Theorem1, avoiding any need for a uniform-in-initial-velocity survival theorem. Force g_1∈[1,2], an event of fixed positive probability independent of subsequent increments. From the deterministic positive state (height,velocity)=(1,1), DW Theorem1(7),(8) gives survival asymptotic c m^-1/4 with positive constant and conditional endpoint limit a probability density supported on positive height. In particular choose a compact rectangle [a,b]×[-B,B] inside positive height with positive conditional limit mass and boundary zero measure. The actual process after g1∈[1,2] is a common-increment monotone shift of the one from (1,1); at a time of order m the height shift at most m and velocity shift at most1, so the scaled values stay within a slightly enlarged such rectangle, and survival still holds. Thus with probability ≥c m^-1/4 the process up to m has survived and reaches height in [a0 m^(3/2), b0 m^(3/2)] and velocity in [-B0√m,B0√m] for fixed a0>0.

If desired, ensure the final velocity positive without making any assertion about which velocity quadrant the DW endpoint density charges. Apply this argument only to ℓ=floor(m/2). On the remaining m−ℓ steps, force the fresh velocity increment walk, scaled by √ℓ and evaluated on time mesh of size 1/ℓ, to remain within a fixed narrow sup-norm tube around a deterministic continuous function that starts at 0, rapidly ramps nonnegatively from 0 to B0+3 during a time δ>0, then stays constant on [δ,2]. The function range and δ depend only on a0,B0. For δ sufficiently small, total height loss during the ramp is at most a0 ℓ^(3/2)/2: before ramp ends the velocity is bounded below by −(B0+1)√ℓ, with at most δℓ+1 steps. After the ramp every velocity ≥√ℓ. Total height remains bounded above by a fixed multiple of ℓ^(3/2) and final velocity below a fixed multiple of √ℓ. Such a tube event has fixed positive probability uniform in ℓ, because standard Gaussian increments are exactly integer samples of Brownian motion, and after rescaling the continuous Brownian path on [0,2] has fixed law and positive probability to stay in any such tube. One elementary justification of this Brownian support property is to fix a finite polygonal path mesh, require Gaussian increments at mesh endpoints in small neighborhoods of the desired increments (positive joint density), and require each independent Brownian bridge fluctuation small (positive probability); the desired function is continuous so a fine mesh suffices. Thus (2) follows, with suitably changed constants and for all large m. The case of bounded m can be absorbed in constants.

To deduce (1), choose integer ℓ≥m0 with ℓ=O((1+a)^2) and B1√ℓ≥a. Start from zero, use (2) at ℓ, then Markov property and monotonicity in initial height and velocity using identical increments:
    p_(ℓ+m)(0) ≥ c1 ℓ^(-1/4) p_m(a).
The upper zero-start bound from Cor3 gives p_m(a)≤C ℓ^(1/4)(ℓ+m)^(-1/4)≤C'(1+a)^(1/2)m^-1/4, as claimed. No unproved uniform survival asymptotic used.

The second scalar lemma is the bridge persistence lower bound. For standard Gaussian increments conditioned on S_m=0,
    P(T_j≥0,1≤j≤m | S_m=0) ≥ c m^(-1/4)                 (3)
for all large m, where Gaussian bridge conditional law at zero is its canonical nonsingular prefix disintegration. To prove, put ℓ=floor(m/2). Under the conditional law, initial ℓ increments have density relative to iid increments equal to
    R=ϕ_(m−ℓ)(−S_ℓ)/ϕ_m(0)
      =√(m/(m−ℓ)) exp(−S_ℓ²/[2(m−ℓ)]),
with ϕ_t standard centered Gaussian density variance t. On event (2) at ℓ this ratio bounded below by positive constant, so that event has conditional probability ≥c ℓ^-1/4. Given this prefix and terminal S_m=0, future velocity path from S_ℓ to0 has deterministic linear mean, nonnegative at every remaining step since S_ℓ>0, plus the Gaussian bridge fluctuation at integer samples of a standard Brownian bridge after scaling by √(m−ℓ). Choose ε>0 small fixed; with positive probability independent of m and prefix, the sup absolute centered bridge fluctuation ≤ ε√(m−ℓ). Then any accumulated subsequent height loss is at most ε (m−ℓ)^(3/2)< A1 ℓ^(3/2)/2 for small ε and m≥3. Thus all heights remain positive and (3) follows. The upper bridge prefix bound
    dP(ξ_1,…,ξ_ℓ | S_m=0)/dP ≤√2, ℓ≤m/2             (4)
also follows immediately from R. Conditional on any nonzero endpoint for the *parallel* Gaussian bridge we will instead use exact linear drift plus centered bridge bounds.

## 3. A geometric necessary condition for a sample point to be a vertex

Fix an interior index i. Write r=|V_i|>0 almost surely, choose unit e=V_i/r and a measurable perpendicular unit e_perp obtained by fixed planar rotation. Let ζ=ξ_(i+1). If X_i is a hull vertex, there exists unit outward supporting normal u with
    u·(X_j−X_i)≤0 for all 0≤j≤n.
In particular comparing X_(i−1)=X_i−V_i and X_(i+1)=X_i+V_i+ζ yields
    0≤u·V_i≤−u·ζ≤|ζ|.                                   (5)
Call the good event G={r>2|ζ|}. On G, decompose u=u_parallel e+u_perp e_perp, so 0≤u_parallel≤|ζ|/r<1/2 and |u_perp|≥√3/2. Let σ=sign(u_perp)∈{−1,1}, and β=u_parallel/|u_perp|. Then
    0≤β≤2|ζ|/r.                                         (6)
The sign and angle may depend on the whole trajectory. We will bound the union over *all* such angles without discretizing the circle or charging an extra factor.

The complement G^c has probability O(1/i): independently ζ~N(0,I_2) and V_i~N(0,i I_2), whose radius r satisfies P(r≤t)=1−exp(−t²/(2i)). Thus P(G^c)≤2 E|ζ|²/i=4/i.

For 2≤i≤n−2 put
    L=min(floor(i/2), n−i−1)≥1.
Define backward increments η^-_j=ξ_(i−j+1), j=1,…,L, and forward increments η^+_j=ξ_(i+1+j), j=1,…,L (starting just after separately exposed ζ). Write their integrated partial sums T^-_j, T^+_j as vector analogues of T_j above. Let
    M_±=max_{k≤L}| Σ_{j≤k} e·η^±_j |.
In particular absolute parallel projection of T^±_j is at most j M_±.

Directly summing velocity identities gives for k=j+1, 1≤j≤L:
    X_(i−k)−X_i = −k V_i+T^-_j,
    X_(i+k)−X_i = k V_i+k ζ+T^+_j.                       (7)
For example the previous single step is −V_i, next preceding is −2V_i+ξ_i; the first future step is V_i+ζ, next is 2(V_i+ζ)+ξ_(i+2). Induction verifies all coefficients in (7), and the selected L indices ensure both positions exist.

From u supporting, divide inequalities in (7) by |u_perp|. Backward:
    σ(e_perp·T^-_j) ≤ β[k r−e·T^-_j] ≤ β k(r+M_-).
Forward:
    σ(e_perp·T^+_j) ≤ −σ k(e_perp·ζ)−β[k r+k (e·ζ)+e·T^+_j]
                        ≤ k |ζ|+β k(r+|ζ|+M_+).
Since k=j+1≤2j, use (6) and good event |ζ|/r<1/2 to deduce simultaneous necessary persistence constraints
    σ(e_perp·T^-_j) ≤ j a_-,
    σ(e_perp·T^+_j) ≤ j a_+      for every j≤L,             (8)
where we can take common-form barriers
    a_±=8 |ζ| (1+ M_±/r).
Thus, on G, there must be a sign σ for which both **fixed perpendicular-direction** integrated normal walks lie below corresponding linear barriers. Barrier slope depends only on exposed velocity and acceleration and the two parallel paths, not on the remaining normal increments. This is the key reduction; no assumption that a candidate normal must be exactly perpendicular for the upper bound.

## 4. Conditional factorization and upper bound

Condition on V_i (including its direction), ζ, and all parallel projections of the two windows η^±_j. Given V_i, the first i Gaussian increments in the random but now fixed orthonormal frame (e,e_perp) decompose into independent parallel and perpendicular Gaussian bridges conditioned respectively on endpoint r and endpoint zero. The reversed ordering retains the same law (exchangeability under their sum condition). Thus the first L backward normal increments have the canonical normal bridge marginal conditioned on S_i=0 and are independent of the backward parallel projections. By (4), because L≤i/2, their joint density relative to L free independent standard Gaussians bounded by √2. The forward normal increments in the window after ζ are independent free Gaussians and independent of parallel increments and the past (including conditional past). The extra conditioning on ζ does not alter either normal window. These facts follow directly from Gaussian orthogonal coordinate independence and the factorized linear sum condition, not an approximate rotational symmetry under the support event.

For fixed sign σ, apply (1) to normal sign-flipped walks in (8), conditional on all exposed quantities. The inequality ≤ j a is equivalent, by symmetry, to T_j+j a≥0 for free normal increments. For a fixed conditional slope, equality events are Gaussian null; bridge prefixes likewise absolutely continuous. Therefore conditional probability of both constraints for either sign is at most
    C L^(-1/2) [(1+a_-) (1+a_+)]^(1/2)
including the union factor2 and backward density factor√2. This bound holds for all endpoint directions, all exposed tangent paths, and G. No integration over unknown angles, only sign union.

We verify a uniform unconditional moment bound on G. By arithmetic-geometric mean
    [(1+a_-)(1+a_+)]^(1/2)≤1+(a_-+a_+)/2.
The event G permits using exactly the displayed a_±; we may upper bound their integrals by dropping G and using same positive expression with r>0. Given V_i, the backward parallel partial sums have deterministic mean k r/i for 1≤k≤L, plus centered Gaussian bridge fluctuations. A centered discrete Gaussian bridge of length i is exactly samples of Brownian bridge of length i, whose expected sup absolute value ≤C√i (e.g. Brownian representation B(t)−(t/i)B(i), then Doob). Hence
    E[M_-|V_i] ≤ r/2+C√i.
For the free forward parallel random walk, E[M_+|V_i]≤C√L≤C√i by Doob's L2 maximal inequality. These maxima independent of ζ conditional on V_i; ζ independent of V_i and Gaussian with finite mean norm. Finally r/√i is a unit Rayleigh random variable R with E(1/R)<∞ (density s e^(−s²/2), s>0); thus √i E(1/r)=E(1/R) constant. It follows that
    E[1+(a_-+a_+)/2] ≤ C
uniformly in i,L,n. Consequently
    P(X_i vertex) ≤ P(G^c)+C L^(-1/2) ≤ 4/i+C'(min(i,n−i))^(-1/2),
where L≥min(i,n−i)/3 for 2≤i≤n−2. This proves (B). Sum over i plus at most four endpoint/neighbor indices:
    E H_n ≤ 4+C Σ_(i=2)^(n−2) min(i,n−i)^(-1/2)
              +4 Σ_(i=2)^(n−2) i^(-1)
           ≤ C'√n.
This controls the actual expected vertex count, not just an estimate for consecutive hull edges.

## 5. Matching lower bound from a consecutive hull edge

Fix i in the middle third. The line through X_(i−1),X_i has normal e_perp. Conditional on V_i, the normal components of ξ_1,…,ξ_i in this frame have the centered Gaussian bridge law conditioned on total normal velocity zero; the reversed order has the same law. For every backward k, the normal projection of X_(i−k)−X_i is the integrated reversed bridge T^-_(k−1) (with T^-_0=0), by the first formula of (7) extended through all past steps. The normal case ignores −k V_i because that velocity has zero normal component. At k=i we need survival through i−1. Conditional on terminal S_i=0, T_i=T_(i−1), so exactly the event of (3) controls all past positions. Restrict to the negative side by symmetry; its probability at least c i^-1/4 for large i.

For the entire future, the increments ξ_(i+1),…,ξ_n are independent of the past and isotropic. Their perpendicular projections in the fixed conditional frame are iid standard normals. The normal projection of X_(i+k)−X_i equals their free integrated walk, because e_perp·V_i=0. Its probability of lying on the negative side for all k≤n−i is p_(n−i)(0)≥c (n−i)^(-1/4) by DW Cor3 and symmetry. Given V_i, the two normal path events are independent, and both latter probability estimates do not depend on its value/direction. Thus
    P(all samples lie on one side of line through X_(i−1),X_i)
       ≥ c i^(-1/4)(n−i)^(-1/4).
For finite n all sample points in general position a.s., and on this event the line contains precisely the consecutive points (at least those two, no other), so this segment is a hull edge and X_i a vertex. This proves (C) in the middle third with c' n^-1/2. Summing over those Θ(n) indices gives E H_n≥c''√n for all large n. Combine with upper and adjust constants for finitely many n≥3.

## 6. Scope

The rigorous upper/lower mechanism identifies the exponent 1/2 as the product of the two integrated-persistence exponents 1/4 at opposite temporal sides of candidate vertex. It is special to planar hull normals constrained by two consecutive velocities and two-dimensional Gaussian speeds with integrable inverse radius. The proof does NOT give asymptotic equivalence, nor identify c1,c2 of Eq36. It uses a fixed finite source sampling grid in time (not continuous RAP hull), zero initial velocity, iid isotropic Gaussian acceleration. It does not assert pointwise lower at endpoint indices, concentration or distributional limit of hull counts. All source numerical and continuum perimeter/area results are prior; persistence exponent and endpoint theory explicitly credited. Independent cold verification and final priority check required.
