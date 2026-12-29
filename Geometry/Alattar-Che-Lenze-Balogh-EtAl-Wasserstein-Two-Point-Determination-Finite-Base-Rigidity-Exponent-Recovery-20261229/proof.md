# Wasserstein geometry without geodesicity: universal finite-support determination by two-point probes and exact finite-base rigidity and exponent recovery

Frozen December 29, 2026. Primary Mohammad Alattar, Mauricio Che, David Lenze, "Two-point measures and isometric rigidity of Wasserstein spaces," arXiv:2612.25660v1 December16, https://arxiv.org/html/2612.25660v1 , §3 Proposition3.1 establishes two-point determination of finitely supported laws for geodesic Polish X under standing 1<p<∞. Lemma3.2 is ALREADY general Polish and gives the difference-law reconstruction. Lemma3.3 uses geodesicity. We remove geodesicity and extend to p=1, by a diameter peeling argument. No claim full arbitrary-metric isometric rigidity, which is false, nor first use of two-point probes.

Second source Zoltán M. Balogh, Eric Ströher, Tamás Titkos, Dániel Virosztek, "A generic p-Wasserstein space is isometrically rigid," arXiv:2611.19372v1 (actual abs page November14 2026), their finite dense examples use total anisometry and nonsingular p-distance matrix (NDp). We establish universal isometric rigidity of every finite metric base, no anisometry, genericity, or matrix nonsingularity condition, even recover the exponent when comparing to any nonempty Polish base. Related earlier graph metric rigidity by Gehér–Titkos–Virosztek arXiv2201.01076, strict triangle W1 and ultrametric by same authors arXiv2102.02037, discrete equidistant examples prior; Lenze arXiv2612.35447 proves rigidity of geodesic Polish spaces p≠2, and exact condition at p2, distinct from general finite nongeodesic metric. Classical KR norm and Mankiewicz extension theorem are essential prior, not claimed new. Mankiewicz, "On extension of isometries in normed linear spaces," Bull. Acad. Polon. Sci. Sér. Sci. Math. Astronom. Phys. 20 (1972), 367–371.

Own exact GitHub before work ID2612.25660 zero; ID2611.19372 only prior Ströher compact real subset (strictly narrower geometric class) manuscript cites source. Broad exact finite Wasserstein rigidity paths do not show same theorem. Prior worker live WRS13,749 source IDs and finite Wasserstein isometry all zero, historical/rolling queries finite metric space Wasserstein Mankiewicz/isometry/chain metrics returned known generic, graph, ultrametric, related transportation-cost geometry, no exact. Primary authors' linked records and final exact gate pending; no publication until dual HARD review. Neither theorem depends on the other's proof.

## 1. Full two-point determination for arbitrary Polish metric spaces

Let (X,d) be a nonempty Polish metric space, 1≤p<∞, μ a finitely supported probability measure on X and ν∈P_p(X) any probability law with finite pth moment. Let C_2(X) be measures supported on at most two points. If
 W_p(μ,η)=W_p(ν,η) for every η∈C_2(X),
then μ=ν. Consequently any isometric self-embedding (not necessarily surjective) of P_p(X) fixing C_2(X) pointwise is identity, by applying the theorem to all finitely supported μ and using continuity/density. More generally two isometric embeddings into P_p(X) that have the same image for all C2 probes need not satisfy this because those images may not exhaust C2; we assert only the pointwise-fixed conclusion. If an isometry already agrees with the pushforward of a base isometry on C2, and that base isometry is onto, composition reduces to pointwise-fixed. No claim an arbitrary Wasserstein isometry must preserve the C2 family.

### 1a. Prior difference-law reconstruction (credit source Lemma3.2)

For x,y∈X define h_{x,y}(z)=d(z,y)^p−d(z,x)^p, continuous and integrable against any P_p law. For λ∈P_p set F(t)=W_p(λ,(1−t)δ_x+tδ_y)^p, t∈[0,1]. Every coupling to this Bernoulli target is equivalent to splitting λ into measures η and λ−η with 0≤η≤λ, η(X)=t. Thus
 F(t)=∫d(z,x)^p dλ + inf_{0≤η≤λ, η(X)=t} ∫ h_{x,y} dη.
The source proves argmin_t(F(t)−u t)=[λ{h<u},λ{h≤u}] for all real u. Directly, minimizing over all submeasures without fixed mass is attained exactly by selecting all λ on h<u, none on h>u, and arbitrary amount from h=u. Each intermediate mass in that interval is attainable (use a constant fraction of the level-set restriction if it has positive mass); fixed-t optimizer exists by standard optimal transport existence or choose a threshold quantile and split its atom. Therefore the cost curve determines the full real pushforward measure h#λ by its CDF. In particular our equal two-point profile hypothesis implies
 (h_{x,y})#μ=(h_{x,y})#ν for every x,y∈X.             (A)
This fact needs no geodesic assumption, and the exact source already explicitly states it in Lemma3.2. All arguments also hold for p=1.

Our subsequent rigidity lemma actually uses only (A), not the potential offsets ∫d(z,x)^p or other profile data.

### 1b. Support restriction without compactness

We prove a more elementary statement: for any p>0 and any two finite positive measures μ,ν of equal finite mass on a Polish metric space, μ finitely supported, equality (A) of every h-law implies μ=ν (no moment needed for pushforwards themselves). The original case p≥1 and probability laws follows. The zero common mass case trivial. Let S=supp μ a nonempty finite set. Since X is separable, the support of any finite Borel measure has full measure (countable base). Equality (A) implies for each x,y
 h_{x,y}(supp ν)⊂h_{x,y}(S).
Indeed the latter finite set is closed and its preimage closed and of full ν-measure. So for every z∈suppν the value at z is attained at some point of S. The same inclusion holds for U=S∪suppν with no qualifier.

The support U is bounded even if ambient X or suppν might initially be unbounded. Fix y∈S and R=max_{w∈S}d(w,y)<∞. If x∈U has d(x,y)>2R, then for w∈S, d(w,x)≥d(x,y)−d(w,y)>R≥d(w,y). Therefore h_{x,y}(w)<0 for every w, whereas h_{x,y}(x)=d(x,y)^p>0, impossible by inclusion. Thus U⊂closed ball B(y,2R). If R=0 this already gives U={y}. The estimate depends only monotonicity of t↦t^p.

### 1c. Diameter attainment forced by finite support

Write D=diam U<∞. If D=0, both measures are at the single point of U and masses equal. Suppose D>0. Choose sequences x_i,y_i∈U with d(x_i,y_i)→D. For each, because h_{x_i,y_i}(x_i) is attained on S, choose w_i∈S with
 d(w_i,y_i)^p−d(w_i,x_i)^p=d(x_i,y_i)^p.
Since w_i,y_i∈U, first term≤D^p. Thus d(w_i,x_i)^p≤D^p−d(x_i,y_i)^p→0. Likewise from h_{x_i,y_i}(y_i)=−d(x_i,y_i)^p choose w'_i∈S satisfying d(w'_i,y_i)^p≤D^p−d(x_i,y_i)^p→0. Finiteness of S gives a simultaneous subsequence where w_i=x and w'_i=y are constant (in S). Hence x_i→x, y_i→y, d(x,y)=D. No compactness of U assumed or inferred, only these two convergent sequences are needed.

### 1d. Peel an atom

For these diameter endpoints x,y∈S⊂U, h_{x,y}(x)=D^p. If z∈U has h_{x,y}(z)=D^p, then d(z,y)^p≤D^p and d(z,x)^p≥0 force d(z,x)=0, hence z=x. Thus the fiber at D^p meets U in exactly {x}. By (A) and full-measure support, μ({x})=ν({x})>0. Subtract that shared atom from both measures. The remaining measures are finite positive equal-mass measures, μ still finitely supported with one fewer point, and (A) persists for every x,y since pushforward is linear. If residual mass zero they coincide; otherwise repeat §§1b–1d using their new supports. At most |S| steps, proving equality. This induction does not rely on distances to two-point probes surviving subtraction directly; it uses the difference laws (A), which do.

This proves the universal finite-support probe theorem. The self-embedding consequence follows because a pointwise fixed probe family makes μ and its image have the same distance profile; then finitely supported laws fixed, dense in P_p(X) for Polish X, all fixed by continuity. The result does not assert all diffuse laws determined by the probe family if neither finitely supported.

## 2. A canonical chain-envelope metric on Wasserstein spaces over finite bases

Let X be finite nonempty metric space with |X|=n≥2, and 1≤p<∞. For any r>0 define on P(X) the chain envelope
 E_r(μ,ν)=inf { Σ_{i=0}^{k−1} W_p(μ_i,μ_{i+1})^r : k≥1, μ_0=μ, μ_k=ν }.
This is defined entirely by metric W_p, even when E_r degenerates. Let ρ_p(x,y) be shortest-path distance on the complete graph with distinct-vertex edge cost d(x,y)^p; diagonal zero. It is a genuine metric: costs positive and finite, simple path minimizes by loop removal, nonzero distances ≥min_{x≠y}d(x,y)^p>0. Symmetry and triangle obvious by concatenation. ρ_p≤d^p.

Claim:
 E_p(μ,ν)= W_{1,ρ_p}(μ,ν).                          (B)
Lower bound follows since W_{1,ρ_p}≤W_p^p on every pair of measures, simply compare all couplings; then triangle inequality of W1 along every chain and inf.

For upper, choose optimal coupling π on finite X^2 for cost ρ_p (compact transportation polytope). For each ordered pair x≠y with π(x,y)>0, fix one simple shortest path x=x0,...,x_j=y for edge costs d^p. Route packet of mass m=π(x,y) along this path by successive measure moves of m from current path vertex to next. Do this separately and sequentially for all offdiagonal entries, in any fixed order; diagonal packet stays. Feasibility: at start of routing packet from x, all earlier packets have been fully delivered. Original mass at x minus previously routed outgoing packets is at least sum of remaining outgoing masses and its diagonal π(x,x), hence at least m; any previously received packets only add. During this packet, intermediate vertices receive m before forwarding it, so nonnegativity holds at each step. Equivalently keep conceptual labels of each packet; a probability measure is their sum at current locations. After all packets delivered, the resulting measure is ν by the coupling column sums.

For a single move carrying m from u to v, a coupling with diagonal retained mass and this move gives W_p^p≤m d(u,v)^p. Summed along a packet path this is ≤mρ_p(x,y). Summing across all finite packets proves total chain cost≤Σπρ_p=W_{1,ρ_p}. This proves (B) exactly. Note original d^p may fail triangle, but chain envelope uses arbitrary intermediate probability measures, precisely allowing routing. No claim W_p^p itself equals this metric, except in suitable cases.

### 2a. Recover the Wasserstein exponent intrinsically

Let D=diam_d X>0. Then W_p≤D everywhere. For 0<r<p, W_p^r≥D^{r−p}W_p^p (including zero). Hence E_r≥D^{r−p}E_p and is nondegenerate: E_r(μ,ν)>0 whenever μ≠ν. At r=p, this follows from (B). For r>p, fix the finite packet sequence above for any pair μ,ν; split each single-edge packet of mass m into ℓ successive equal submoves of size m/ℓ, retaining nonnegativity. Each submove yields W_p^r≤((m/ℓ)d(u,v)^p)^{r/p}. Their sum is ≤m^{r/p}d(u,v)^r ℓ^{1−r/p}, tending to zero. Finite edges/moves, so all chain costs can tend to zero. Thus E_r≡0 for every r>p. Intrinsic metric invariant:
 p=sup{r>0:E_r is nondegenerate}.                     (C)
It determines p without knowing the base or its cardinality, whenever the metric space is a Wasserstein space over a finite base of at least two points. A singleton probability space gives no exponent information, exactly as expected.

## 3. Every isometry is affine and recovers finite base

Let X,Y be nonempty finite metric spaces, 1≤p,q<∞, and Φ:(P_p(X),W_p)→(P_q(Y),W_q) be a surjective isometry. If one is a singleton then both are, and base isometries trivial, no p comparison. Else (C), preserved under any isometry, gives p=q. Then (B) makes the same Φ a surjective isometry between (P(X),W_{1,ρ_p^X}) and (P(Y),W_{1,ρ_p^Y}).

Identify P(X) with the standard probability simplex in the affine hyperplane of vectors of total mass one over X; choose any origin in the simplex (e.g. a Dirac), translate it to the real vector space of zero-total vectors. Classical Kantorovich–Rubinstein duality for finite spaces gives W_{1,ρ}(μ,ν)=||μ−ν||_{KR,ρ}, where
 ||v||_{KR,ρ}=sup{Σ_x f(x)v(x): |f(x)−f(y)|≤ρ(x,y)}
is a norm on the zero-total hyperplane; constants don't matter, Lipschitz functions after fixing one value are compact in finite dimensions, and the norm truly separates nonzero v (e.g. scaled single-coordinate indicator since all offdiag distances positive). Thus the simplex is a convex body with nonempty interior relative to this finite-dimensional real normed space, and analogously on Y.

By the classical Mankiewicz extension theorem, a surjective isometry between such convex bodies extends to an affine isometry of their ambient normed spaces. No strict convexity needed. Hence Φ is affine, maps extreme points of simplex bijectively to extreme points, and these are exactly Diracs. It follows Φ(δ_x)=δ_{f(x)} for a bijection f:X→Y. Since Φ is affine,
 Φ(Σ_x μ(x)δ_x)=Σ_x μ(x)δ_{f(x)}=f#μ
for every probability vector. Since Φ is an isometry in the original W_p and W_p(δ_x,δ_y)=d(x,y), f is a base isometry (and unique). Conversely a base isometry induces a Wasserstein isometry by transporting couplings, for matching p. Therefore every finite metric space is isometrically rigid for every p≥1. The unknown exponent and base are both recovered for n≥2. This uses no comparison of costs d^p on all pairs beyond the metric envelope, no anisometry or distance-matrix hypothesis.

## 4. Recovery even against an arbitrary Polish space

Stronger formulation in the setting of the generic recovery source. Suppose X is finite n-point nonempty metric, Y any nonempty Polish metric, p,q≥1 finite, and Φ:P_p(X)→P_q(Y) is a surjective isometry. If Y has n+1 distinct points, let C be that finite subset. The measures supported on C form an isometrically embedded P_q(C) in P_q(Y), because couplings supported on C×C use exactly restricted ground distances. Topologically this probability simplex is the usual n-dimensional Euclidean simplex: if F is a finite metric space with min nonzero distance δ>0 and diameter M, then
 δ^q ||μ−ν||_{TV} ≤ W_q(μ,ν)^q ≤ M^q ||μ−ν||_{TV};
the lower bound because diagonal matching cannot exceed coordinatewise min; upper by matching common mass diagonally and coupling residual surplus to deficit arbitrarily. Thus the simplex topologies agree with coordinate topology (total variation). Analogous bounds identify P_p(X) with its (n−1)-dimensional simplex. Composing inclusion and Φ^−1 yields a continuous injection from the open relative interior of an n-simplex (identified with a nonempty open subset of R^n) into R^{n−1}, and then into R^n via a standard linear hyperplane embedding. Brouwer invariance of domain contradicts the latter image being both open and contained in a proper hyperplane. Hence Y has at most n points and is finite. If it has fewer than n, reverse the same argument, contradiction. Thus |Y|=n. For n=1 the same conclusion also follows immediately because P_q(Y) singleton iff Y singleton. Apply §3: if n≥2 then p=q and Φ=f#, with unique base isometry; if singleton then exponent arbitrary. No compactness of competitor Y assumed beyond Polish, and only finite subset embedding plus elementary topology used.

This closes the recoverability question on every finite base including when the target is initially not assumed finite. It strengthens the finite examples in the generic source, not the generic theorem already proved there. It does not give arbitrary compact infinite-base rigidity, false in certain spaces, and no claim is made about arbitrary discrete infinite nongeodesic spaces. For r-chain exponents on general infinite spaces the envelope may collapse at p (e.g. geodesic base), so do not generalize (C) without hypotheses.

## 5. Novelty discipline

Alattar–Che–Lenze Lemma3.2 difference-law characterization is expressly prior, Prop3.1 geodesic p>1 prior. New universal finite support peeling uses approximate diameter endpoints forced to converge to finite support, avoiding any compactness/geodesicity. Balogh–Ströher–Titkos–Virosztek generic rigidity/recovery prior, related graph/ultrametric/W1 strict triangle prior, KR and Mankiewicz classical. New finite-base argument is the metric chain-envelope recovery of the shortest-path p-cost closure, together with exponent detection and affine rigidity/recovery against arbitrary Polish competitor. No first transport norm or affine extension theorem. Exact direct registry/historical gate and two independent mathematical HARD passes before release.
