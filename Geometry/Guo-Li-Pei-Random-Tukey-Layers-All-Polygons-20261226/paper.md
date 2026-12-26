# Random Tukey layers in every polygon: exact universal corner constants, all sublinear layer indices, and sharp-order upper transfer for convex peeling

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: f6a964980b92ae931bc213b0eed019f051d51091b7542346b109e59dd462c985. Priority provisional; no outside peer review or complete formal verification claimed. Two geometric layer results in one source program. No external acceptance or priority-settled novelty claim.

## 1. Exact source / prior scope

Z. Guo, Y. Li, S. Pei, Expected size of random Tukey layers and convex layers, Comput. Geom. 103 (2022), 101856, DOI 10.1016/j.comgeo.2021.101856, arXiv:2008.02258, direct author published PDF https://personal.ntu.edu.sg/yili/cgta_tukey.pdf. Definitions3–4 physical p2 define Tukey depth of sample point as one plus minimum number of other points in an open halfplane through it, and U[t] union of first t depths. Convex peeling V[t] removes successive hull vertices, distinct from Tukey; their Lemma2 gives U[t]⊂V[t]. Physical p15 §7 explicitly asks general polygon lower of order kt log n and sharp constant depending on t, and whether O(kt² log(n/(kt²))) first-t convex peeling upper holds in every polygon as known for square. Their Theorems5–6 physical pp12–13 give square/triangle Ω(t log n) for t≤α√n; their literal additional square bound in Thm5 is E|U[t]|≥2t log n+O(1) as n→∞ when t=o((n/log n)^(1/3)). The latter uniform-in-t reading is false by the exact asymptotic below; fixed-t lower and the stated order for t≤α√n remain valid. No accepted erratum asserted.

Prior: Rényi–Sulanke 1963 first hull layer asymptotic (2/3)k log n, credited by source; no first claim t=1. He–Nguyen–Zeh, Maximal and Convex Layers of Random Point Sets, LATIN2018 LNCS10807 pp597–610, direct author PDF https://web.cs.dal.ca/~mhe/publications/latin18_layers.pdf §5.2 physical pp13–14 proves first-t expected convex peeling size O(t² log(n/t²)) in square by orthant diagonal construction. We credit their square bound and transfer it to all polygons via elementary geometry. Related later prior Limit theory for the first layers of the random convex hull peeling in a simple polytope, Adv. Math. 2025 (publisher abstract directly indexed) concerns successive convex hull peeling, not Tukey depths; no first claim for fixed-layer peeling laws, and no new peeling lower beyond Tukey inclusion. Conventional title/author, Tukey exact constant/Poisson quadrant and indexed aiXiv/WRS queries found original source and distinct peeling literature but no identical Tukey theorem or all-polygon square transfer. Specialist coverage incomplete. Live GitHub exact ID2008.02258 returned zero before development. All priority provisional.

## 2. Theorems

Let P be a fixed full-dimensional convex polygon in the plane with k genuine vertices, normalized area1. Let X_n be n iid uniform points in P. General position holds a.s. All logs natural.

(A) For integer t≥1 define, in the positive quadrant Q=[0,∞)^2 with homogeneous PPP of intensity z>0 and deterministic q=(1,1),
    F_t(z)=P(there exists an open halfplane through q containing at most t−1 PPP points in Q),
    c_t=∫_0∞ F_t(z) dz.
These constants are finite positive and independent of P, with t/2≤c_t≤16t, c_1=2/3 (prior), and c_t~t/2 as t→∞. For each fixed t,
    E|U[t](X_n)|~k c_t log n.
More generally for every integer sequence 1≤t=t_n=o(n),
    E|U[t](X_n)|~k c_t log(n/t).
In particular if t→∞, t=o(n),
    E|U[t](X_n)|~(k/2)t log(n/t).
Thus the source's general polygon lower/sharp constant questions are answered for every fixed polygon across all sublinear t, including their t≤α√n range (then log(n/t)≥(1/2+o(1))log n). No geometry-uniform growing-k or degenerating-polygon lower claim. The constants have controlled finite-window approximations below.

(B) There is a universal C such that for EVERY convex k-gon, all n≥1,t≥1 (no fixed geometry requirement),
    E|V[t](X_n)| ≤ C k t² log(1+n/(k t²)).
This generalizes the exact prior square upper order and resolves the source question when n/(kt²) is large; log(1+.) is the correct all-regime form, automatically O(n) in the dense-layer regime. No matching t² lower claimed. Source U[t]⊂V[t] gives lower from (A) only.

## 3. Poisson quadrant functional and its approximation

For q=(1,1) every open halfplane through q contains one of the four open quarters of [1/2,3/2]^2 (choose the sign of its inward normal in each coordinate). Each quarter area1/4. Hence F_t(z)≤min(1,4 P(Pois(z/4)≤t−1)). Conversely triangle x+y<2 in Q is a valid cap with area2, so F_t(z)≥P(Pois(2z)≤t−1). Since ∫_0∞P(Pois(a z)≤t−1)dz=t/a (termwise elementary gamma integral), bounds for c_t follow.

For M≥4 restrict PPP to [0,M]^2; denote probability of the same halfplane event by F_{t,M}^{box}(z), and probability of a witness whose entire triangular cap Q∩H lies in that box by F_{t,M}^{tri}(z). Triangular cap means normal pointing into the positive quadrant in the inequality u·(x−q)<0, with both coordinates u_i>0. Then
    F_{t,M}^{tri}≤F_t≤F_{t,M}^{box}.
Moreover their difference is bounded by
    F_{t,M}^{box}−F_{t,M}^{tri} ≤ 5 P(Pois(z M/4)≤t−1).
To see this take any witness halfplane counted in box but not a valid bounded triangle inside it. If its normal has both coordinates positive, triangle intercepts L1,L2>1 satisfy 1/L1+1/L2=1. If L1>M, it contains rectangle (0,M/2)×(0,1/2) (since x/L1+y/L2<1), size M/4; similarly for L2>M. Otherwise a normal coordinate is nonpositive. If u1≤0,u2≥0 the open halfplane contains (1,M)×(0,1) except the case both zero impossible; if u2≤0,u1≥0 contains (0,1)×(1,M); if both nonpositive contains (1,M)^2. Each has area≥M/4, so union of these five deterministic cell events proves bound, including normals with a zero component. Open boundaries are irrelevant for deterministic rectangles. Consequently ∫ difference ≤20 t/M. In particular this proves box and triangular probabilities converge to F_t as M→∞ and gives explicit c_t approximation:
    c_{t,M}=∫ F_{t,M}^{box}(z)dz,
    0≤c_{t,M}−c_t≤20t/M.
If desired c_{t,M}=M^-2 Σ_{j≥0} p_{j,t,M}, where p_{j,t,M} is the probability that among j iid uniform points in the box some open halfplane through q has ≤t−1 points (q itself not sampled). Conditional Poisson count and gamma integral give identity, Tonelli nonnegative. Each term is a finite-dimensional geometric integral (angular sorting around q suffices for exact event test); tail geometrically summable up to fixed polynomial j^{t−1} by the quarter-rectangle binomial bound with success probability 1/(4M²). This is an exact universal computable integral/series with controllable truncation; no closed elementary formula for all c_t asserted. c1=2/3 follows by comparison of (A) at t=1 with the credited classical expected hull size.

The events are measurable: for finite configurations count minima over halfplanes through q are attained/checkable at line directions perpendicular to q-point vectors and intermediate intervals; fixed deterministic q has no coinciding point a.s. Restricted triangular witness set similarly has interval constraints on angles or intercepts. For infinite locally finite Q, finite-window approximation just proved establishes relevant probability limits and measurability; equivalently use countable rational compact slope intervals and minimum count on each (open halfplane counts lower semicontinuous in direction).

## 4. Local corner scaling in arbitrary polygon

At vertex v choose affine coordinates x=v+a e+b f where e,f independent along the two neighboring edge rays toward their adjacent vertices. P lies in quadrant a,b≥0, and contains [0,2c]^2 in these coordinates for some c>0 depending on vertex. Choose c small enough at all vertices so corner rectangles v+[0,c]e+[0,c]f have disjoint interiors. Write J=|det(e,f)|>0. Conditional on sample point X_1=x with a,b>0, transform all positions to coordinates (a'/a,b'/b), taking x to q=(1,1). Remaining n−1 are iid uniform in transformed domain P_{a,b}⊂Q, which contains rectangular box [0,2c/a]×[0,2c/b]. Their density in these coordinates is J ab because P has original area1. Let p_{n,t}(a,b) be probability that some open halfplane through q has ≤t−1 of these other points; this is exactly original Tukey depth≤t by invertible affine map.

Throughout [0,c]^2, centered [1/2,3/2]^2 lies in P_{a,b}. Thus uniformly
    p_{n,t}(a,b)≤min(1,4 P(Bin(n−1,J ab/4)≤t−1)).           (1)
Set z=n J ab. For n≥2 this binomial mean is ≥z/8. If z≥16t, Chernoff lower tail P(Bin≤half mean)≤exp(−mean/8) proves
    p_{n,t}(a,b)≤min(1,4 exp(−z/64)) for z≥16t.
For growing t write z=t v; in either case there is a uniform integrable exponential envelope in v beyond v≥16 (since t≥1), with bound1 below, also integrable times |log v|.

### Fixed t local limit

Suppose n→∞, a,b→0, nJab=z fixed in (0,∞). Each fixed box [0,M]^2 is eventually in transformed domain. The count of n−1 points there is Bin(n−1,zM²/n)→Pois(zM²) in total variation (pointwise probabilities plus tightness; equivalently elementary Poisson approximation). Conditional on count the locations are iid uniform box exactly. Hence configuration laws converge in total variation, uniformly over a,b satisfying box-in-domain and z fixed. The Tukey probability lies between triangular witness-in-box and box-only halfplane probabilities. These converge to F_{t,M}^{tri},F_{t,M}^{box} respectively; section3 bound as M→∞ gives p→F_t(z). This avoids any continuity assumption for minimizing directions and includes arbitrary imbalanced coordinate rates a/b.

### Growing t local limit

Suppose t→∞, n→∞, t=o(n), a,b→0, nJab=t v fixed v∈(0,∞). If v<1/2, triangle x+y<2 is contained in transformed domain eventually. Its count Bin(n−1,2tv/n) has mean~2tv<t by fixed relative gap, variance≤mean; Chebyshev gives count≤t−1 w.h.p. so p→1.

If v>1/2, choose η>0 such that (2−η)v>1. Every halfplane H through q has area at least2 in Q, or infinite area: for normal positive triangle area L1L2/2≥2 by relation 1/L1+1/L2=1 and AM-GM; other normals give infinite strips/quadrant. For each unit normal u choose a compact measurable subset inside its open halfplane and in Q of area≥2−η, bounded and a positive distance from its defining line. Existence by inner approximation of area (first truncate, then shrink away from line; can take ≥2−η by strict slack). This subset remains inside H for normals in a neighborhood of u, by compactness and positive margin relative to q. Finite subcover of unit circle gives finitely many such subsets, all in a fixed box [0,M]^2. For sufficiently small a,b these lie in P_{a,b}. Any halfplane with ≤t−1 counts thus forces one of finitely many subsets with ≤t−1 counts. Each count has Bin(n−1,(area)tv/n), mean ≥(2−η)v t(1−1/n)> (1+γ)t eventually for some γ>0. Chernoff bounds probability exponentially small in t, so p→0. All estimates uniform once max(a,b) sufficiently small, regardless of imbalance. Hence p→1_{v<1/2} at all v≠1/2. Identical argument directly for quadrant PPP with z=t v, using Poisson counts and the same finite subcover, gives F_t(tv)→1_{v<1/2}; exponential domination from section3 gives c_t/t→1/2 by DCT.

## 5. Integrate corners, control all other points

Exchangeability gives E|U[t]|=n∫_P p_{n,t}(x)dx. For a corner fixed t substitute z=nJab and retain a:
    nJ ∫_0^c∫_0^c p_{n,t}(a,b) db da
       = ∫_0^{nJc²} [∫_{z/(nJc)}^c p_{n,t}(a,z/(nJa)) da/a] dz.
For each fixed z>0 log interval length log(nJc²/z)=log n+O_z(1). Except a subinterval total logarithmic length O(loglog n), both a,b≤1/log n (truncate ends accordingly), uniformly tending zero. On remaining central interval local limit fixed t is uniform by the box proof. Thus inner integral divided by log n→F_t(z). Entire normalized integrand bounded by (1+|log(Jc²)|+|log z|) times min1/exponential envelope for large z (t fixed), all integrable; extend by zero outside range. DCT yields contribution c_t log n.

For growing t use v=nJab/t, so corner integral equals t∫_0^{nJc²/t}∫_{t v/(nJc)}^c p(a,tv/(nJa)) da/a dv. Put L_n=log(n/t)→∞. For each v>0 log length L_n+O_v(1); restricting both a,b≤1/L_n loses O(log L_n) from endpoints, hence negligible proportion. Uniform growing-t corner limit on middle and bound (1) give normalized integrand→1_{v<1/2} except v=1/2, with majorant (1+|log(Jc²)|+|log v|) times1 up to16 and 4e^-v/64 afterwards. DCT gives t L_n/2 per corner. No relation t²/n assumed.

Away from the interiors of chosen vertex rectangles, use fixed finitely many boundary side strips and a compact interior remainder. More explicitly, the portion of each side outside vertex rectangle neighborhoods is a compact segment separated from all other sides and vertices. Along its relative interior, coordinates tangent and inward normal allow a uniform positive-width rectangular neighborhood cut only by that side (compactness/finitely many affine inequalities), possibly slightly shortened at ends, with side-distance s∈(0,s0) and tangential coordinate in a bounded interval. Choose these strips to cover every boundary point not in the vertex rectangle interiors relative to P (endpoints of strips can overlap). For each p in such strip, there is a rectangle centered at p inside P with half-side lengths fixed tangential width c' and normal length at least c'' s, possibly shrink uniformly to accommodate upper limit s0. Then each open halfplane through p contains a quarter of area≥C_P s. Count bound ≤4 P(Bin(n−1,C_P s)≤t−1). Its integral over s from0 to s0 is O(t/n): substitute u=ns, bound by1 up to const t and Chernoff exp−c u thereafter. The n-weighted contribution of finite strips is O_P(t). Remaining closed region lies positive distance from P boundary, so fixed centered square fits uniformly, lower area of quarters constant. For t=o(n) probability exponentially small in n by Chernoff, and n times area negligible. Thus all noncorner contribution O_P(t) (for fixed t O_P(1)), negligible vs respective logarithmic leading terms. Overlaps only improve upper bound; we already integrated disjoint corner rectangles. Summing k gives both fixed and divergent formulas. For arbitrary bounded/nonbounded t_n sequence one can pass to subsequence where t fixed or t→∞; c_t~t/2 in latter and log(n/t)~log n in former. Thus single asymptotic E~k c_t log(n/t) for every t=o(n). No uniform geometry or variable k lower conclusion.

## 6. Literal square bound correction and prior exact cap calibration

The source's square Theorem5 additionally states E≥2t log n+O(1) whenever t=o((n/log n)^(1/3)). Taking t=floor(n^{1/4}) in our all-t result gives E/(2t log n)→3/4, contradicting that literal uniform lower. Their order Θ(t log n) on t≤α√n remains valid (our result gives precise dependence log(n/t)), as does fixed-t bound.

The mechanism is visible already in exactly the single-cap integral used in source proof. For fixed corner of unit square, query (a,b)∈[0,1/2]^2, triangle through it with intercepts 2a,2b area2ab. Consider four disjoint symmetric corner query regions. Their n times probability that this particular cap has at most t−1 other samples equals
    2n ∑_{i=0}^{t−1} ∫_0^{1/2} binom(n−1,i) z^i(1−z)^{n−1−i} log(1/(2z)) dz .
This follows product substitution z=2ab, log Jacobian. If t=o(n), may extend integral to1 with exponentially small additive error (for z≥1/2 all lower binomial counts ≤t−1 exponentially improbable uniformly; log bounded). The beta logarithm moments are exact:
    n∫_0^1 binom(n−1,i) z^i(1−z)^{n−1−i} dz=1,
    same integral with log(1/z) = H_n−H_i,
where H_j harmonic numbers, H_0=0 (differentiate beta or elementary digamma integer recursion). Thus exact value of that cap strategy is
    2t[H_n−H_t+1−log2]+O(n exp(−c n)).
The sum identity Σ_{i=0}^{t−1}H_i=t(H_t−1). This sharpens the underlying source lower bound and displays missing log t at growing indices. It is not a claim that the cap strategy captures every event at fixed t; c1=2/3>1/2 explicitly shows not. Actual new growing-t upper matches its leading order.

## 7. Transfer square peeling bound to every polygon

For completeness a self-contained square bound recovers the prior HNZ §5.2 diagonal construction with harmless log(1+.) at all regimes. Uniform m points in unit square, query z=(x,y) in lower left half [0,1/2]^2, the centered rectangle z+[-x,x]×[-y,y] lies in square. In each of four quadrants around z split both radial coordinate ranges into 2t equal intervals and take corresponding 2t diagonal cells. Each cell area xy/(4t²), open interiors. A level i is good if each of four quadrant diagonal cells at i contains at least one other sample. Given t or more good levels, choose four points per good level. Their quadrilateral convex hull contains z and all points in strictly earlier levels in its interior: for any direction w, support relative z at selected point in the corresponding sign quadrant strictly exceeds lower radial endpoint times |w_x|x+|w_y|y (using normalized radial coordinate), while earlier cell points lie below or equal that lower endpoint in each absolute coordinate. Thus strictly nested disjoint four-point hulls around z, guaranteeing z survives at least t convex peel rounds. Formal induction from outermost hull: no point strictly inside remaining outer points' hull can be a global extreme in that round; after one removal all inner groups persist and repeat. Distinct levels may touch on radial boundary only, probability zero. Hence shallow query forces at least t bad levels among2t; each bad probability≤4(1−xy/(4t²))^{m−1}. Markov on number bad gives shallow probability≤min(1,8 exp(−(m−1)xy/(4t²))). Other square quadrants by reflection. For m≥2 integration over [0,1/2]^2 and multiplying m,4 gives O(t² log(1+m/t²)): if m≤const t² use trivial m≤C t² log(1+m/t²); otherwise integrate min1,C exp(−c m xy/t²) using product Jacobian, obtaining O((t²/m) [1+log(m/t²)]) then multiply m. m=0,1 trivial by same bound. All constants universal. This is the established HNZ idea, not first square result.

Now triangulate any convex k-gon into k−2 triangles with disjoint interiors. In any triangle with barycentric coordinates (λ1,λ2,λ3), the parallelogram based at vertex i with both adjacent edge parameters in [0,1/2] is λ_j,λ_l∈[0,1/2]. The three parallelograms cover triangle: choose i maximizing λ_i, then both others ≤1/2. Each has area exactly half its triangle. Thus P is covered by L=3(k−2) parallelograms R_l⊂P with sum of areas 3/2 (P area1); overlaps allowed.

Peeling monotonicity: for any finite A⊂B, after each round remaining A points are subset of remaining B points. Indeed if x remains in A after peeling, it is non-extreme in previous A, hence non-extreme in previous B by convex hull inclusion, induction. Equivalently points in first t layers of B that are in A belong to first t layers of A. This holds with general position and also extreme-vertex convention for any finite points. Therefore
    |V[t](X_n)|≤Σ_l |V[t](X_n∩R_l)|.
Conditional on N_l count in R_l, their locations are iid uniform in R_l (unordered labels; independence among rectangles NOT needed); N_l marginal Bin(n,|R_l|). Affine maps preserve convex peeling and take each parallelogram to square, so conditional prior-bound O(t² log(1+N_l/t²)) valid all sizes. Jensen, sum and concavity once more give
    E|V[t]| ≤ C t² Σ_l log(1+n|R_l|/t²)
             ≤ C L t² log(1+(3/2)n/(L t²)).
Since L=3(k−2) comparable to k for k≥3, desired geometry-free bound. For t large same formula O(n). No new sharp lower in t², no transfer of exact fixed-layer peeling constants claimed.

## 8. Summary of limits/scope

Exact Tukey result applies to first t depth layers of every fixed polygon, uniform over all sublinear t sequences, with explicit universal intensity integral and certified finite-window approximation, critical t→∞ coefficient1/2 per vertex. The growing-t literal extra square lower of source is incompatible but fixed-t and order lower remain valid. All-polygon convex peeling upper is separate and geometry-uniform. The source’s Lemma 5 (pp. 4–5) already gives finite-cover peeling monotonicity and Lemma 8 gives a quadrant method; both are prior. The distinct transfer here is the parallelogram cover plus Jensen using the earlier HNZ §5.2 square bound. These resolve precise source §7 questions in stated scope, not arbitrary changing geometry lower, all convex bodies, fluctuations, sharp convex peeling t² order, or a new standard depth algorithm. No external acceptance.
