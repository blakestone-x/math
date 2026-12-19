# The balanced two-ended cusp is sharp in the regular maximal-count sector

This is an audited sector theorem, not the full sharp cutoff and not an arithmetic theorem. Its purpose is to identify a setting in which the known balanced lower-tail mechanism is provably extremal.

Let d≥5, n=d−1, and fix a compact separated normalized weight window. In one of the deterministic normalized charts of 3880, fix sign partition A,B, a+b=d+2 and a,b≥2. Take a shortest primitive dual u, ||u||≈R^-1, H=u⊥ and L0=L∩H. Assume the normalized (unimodular) hyperplane shape R^(1/n)L0 stays in a prescribed compact set. Fix c>0 and restrict to the maximal-count event G_chart,A,B ≥ cR^d. This event in this dual shell has conditional Haar probability
\[
  O\big(R^{-d P(a,b)}(1+\log R)^2\big),
\]
where, with a≤b by exchanging names, 
\[
\begin{split}
 S_d&=3-\frac{2}{d-1},\\
 P(2,d)&=S_d,\\
 P(a,b)&=\min\{S_d,I(a,b)\}\quad(a≥3),\\
 I(a,b)&=\begin{cases}
 1+\dfrac{a-2}{b-1}+\dfrac{b-2}{a-1},&b≤a+1,\\
 2+\dfrac{a-2}{b-1}+\dfrac{b-a-1}{d-1},&b≥a+2 .
 \end{cases}
\end{split}
\]
Constants may depend on the separated window, compact shape bound and c. For all balanced splits this gives exactly the lower exponent of 3912, namely 3−4/d if d is even and 3−4/(d+1) if d is odd. Indeed S_d is strictly larger in both cases. Taking the minimum over all sign splits also matches that exponent for d=5,6,7,8,10; d=9 is the first gap (the upper bound from a=4,b=7 is controlled by exponent 31/12<13/5). This handles only shapes compact after first-dual unfolding and count comparable to the deterministic shell cap. Other sectors may alter the full cutoff.

### 1. A large count forces a deep candidate

Use 3991's intrinsic row-relative thickness. All candidate v satisfy ||v||≲R and lie in O(1) affine layers parallel to H, where the hyperplane lattice has determinant ≈1/R. Its covering radius is O(R^-1/n) by compactness. For any one of the coordinate Riesz forms f_i, candidate points with |f_i(v)|≤m||f_i|_H|| lie in an intrinsic strip of width 2m. A zero restricted row cannot qualify for a strictly nonzero v coordinate. Almost surely all candidate coordinates are nonzero by the coordinate-hyperplane Siegel null-set argument. Voronoi padding and the radius cap bound the total count over all such strips by C R^(d−1)(m+R^-1/n). Choose m=c'R with c' small in terms of c, and take R large. There exists at least one candidate v with every coordinate greater than this row-relative margin. An inward displacement of norm <m in L0, positive on the outside coordinates of either endpoint, would make the fiber connected as in 3991. This is impossible.

### 2. Both full supported spaces are thin for their respective polar duals

Write ν=u/||u||. For S=A or B, let k be its outside size; use only endpoints with |S|≥3, hence k≤n. Let F_S:E→R^k be the outside coordinate map on ambient relation space, W_S=ker F_S (the space supported on S), and ρ_S=||P_{W_S}ν||. This W_S has dimension |S|−2. Restricted map B_S=F_S|_H has nonzero singular values bounded below except possibly the least, which is comparable to ρ_S; its k-row Jacobian is comparable to ρ_S, by 3991 and compact separated weights. Ignore null degeneracies. As in 3991, use an ellipsoid of radius <m contained in strict outside-positive region, with its row-space factor the inverse under B_S of a ball of radius c''mρ_S centered on a positive vector of comparable size, and complementary kernel radius ≍m. The ellipsoid must be empty of L0, hence the usual covering-radius/transference argument supplies a nonzero y_S in L0* in its enlarged centered polar ellipsoid. Explicitly write
\[
 y_S=B_S^\top t+z,\quad z\in\ker B_S,\quad \|t\|\ll (R\rho_S)^{-1},\quad \|z\|\ll R^{-1}.
\]
The polar ellipsoid has volume O(R^-n ρ_S^-(k−1)), and its radius is O(R^-1/ρ_S). Therefore compact hyperplane shape, which gives λ_1(L0*)≳R^(1/n), forces ρ_S≲R^-d/n. Applying conditional Siegel to the physical L0* of determinant ≈R gives a bound λ_S=C R^-d ρ_S^-(k−1) for existence of the polar dual.

The extra geometric point is that y_S is thin along **all** of W_S, not just W_S∩H:
\[
 \|P_{W_S}y_S\|\ll R^{-1}.
\]
Indeed for q∈W_S, its pairing with B_S^T t equals t·F_S(P_Hq)=−(q·ν)t·F_S(ν), whose magnitude is bounded by ||q||ρ_S·O((Rρ_S)^-1), while the z term is already O(R^-1)||q||. This reuses the thin inverse singular direction even though it is not in the literal kernel.

### 3. The polar duals are either independent or share a primitive line

Condition on the marked u without asserting a Haar shape for an actual shortest vector. Compactness and shortestness give deterministic region constraints, then may be dropped in the positive unfolded upper bound. Under primitive-vector unfolding the planar normalized L0* is Haar, and the marked shell mass for u is O(R^-d). For both supports of size ≥3, if the polar duals are independent, Rogers' pair integral (its dimension n≥4 permits rank two) gives λ_Aλ_B. Together with 1 and the two separate Siegel bounds this is
\[
 O(\min(1,\lambda_A)\min(1,\lambda_B)).
\]
No shape or direction independence is asserted. If the duals are collinear, their common primitive generator up to sign belongs to both polar regions by central symmetry and convexity. W_A and W_B are orthogonal (disjoint coordinate supports) with dimensions a−2,b−2, summing to d−2. Since both ρ's are small, ν is close to the two-dimensional orthogonal complement of W_A⊕W_B. Consequently P_{W_A⊕W_B}|_H has (d−2)-row Jacobian bounded below and kernel dimension one. The shared generator is bounded by O(R^-1) in all d−2 joint projected coordinates, and its norm is O(R^-1/max(ρ_A,ρ_B)). Hence its region has volume O(R^-n/max(ρ_A,ρ_B)) and Siegel costs O(R^-d/max(ρ_A,ρ_B)).

### 4. Evaluate the angular integrals

The pair of projections of the spherical ν onto W_A and W_B has bounded joint density in its d−2-dimensional unit ball (complement dimension two). Write x=ρ_A,y=ρ_B, c_A=a−2,c_B=b−2. Use polar densities O(x^(c_A−1)y^(c_B−1)). For the shared vector and h=CR^-d/n, the integral over x,y≤h of 1/max(x,y) times this density is O(h^(d−3)): split x≥y and y≥x and integrate. Including the conditional Siegel factor R^-d and the marked radial mass R^-d gives exponent S_d.

For independent polar vectors, a support with dimension c_S and outside size k contributes
\[
 \int_0^h \rho^{c_S-1}\min(1,C R^{-d}\rho^{-(k-1)})\,d\rho .
\]
Split at \(\rho \asymp R^{-d/(k-1)}\), below the h scale as k−1<n. Dividing the resulting power exponent by d gives c_S/(k−1) if c_S≤k−1 (with a log when equal), and 1+(c_S-(k−1))/n otherwise. For a≤b and a≥3 use (c_S,k)=(a−2,b) and (b−2,a); the displayed I(a,b) follows after the first radial unit. If a=2 use just B with c_B=d−2 and k=2. Its one integral contributes 1+(d−3)/n, so radial total again equals S_d. Finite charts and signs can be summed on the compact weight window. Dyadic summation for the tail restricted to this sector uses R≥const N^(1/d) by the chart cap.

### Matching scope and remaining barrier

The 3912 lower construction for every feasible balanced split gives G≳R^d with normalized first-dual hyperplane shape in a compact set. On a fixed separated window the finitely many chart transformations and inverses are uniformly bounded; any other independent dual has length ≳R^(1/n) in that construction, so u remains the shortest primitive direction in every occupied chart for sufficiently large R. The hyperplane shape remains compact. All lower contributors have the selected balanced sign partition, and pigeonholing their chart assignments preserves a maximal count in at least one chart. Thus for a union of occupied charts with a sufficiently generous compact set and a sufficiently small fixed count fraction $c$, the exponent in this restricted balanced sector is sharp (upper logs not matched); for finitely many dimensions listed above it is sharp even allowing all signs in that same sector. The comparison is conditional at fixed weights and uniform upper on any compact separated window; a joint lower follows on a feasible compact patch as in 3912. This does not control submaximal chart counts R^d/N≫1, noncompact normalized hyperplane shape, or nearly colliding weights. For example, replacing a maximal count by N≪R^d in just the single-row thickness step sets m≈N/R^(d−1) and loses too much before summing, motivating a simultaneous multi-row argument. No claim of sharpness for the overall law.

Inputs: 3880, 3912, 3991; Rogers independent-tuple formula in [Kim, Theorem 2](https://arxiv.org/abs/2005.10874). Proof concerns additive-combinatorial generator counts only. Independent audit checked the polar-volume bounds, Rogers pair mean, exact powers, logarithms, and the matching scope. In particular, no matching lower bound is asserted for every individual chart, arbitrary prescribed compact windows of hyperplane shape, or an arbitrary large count fraction.


For reference, the minimum of the upper-bound exponent $P(a,b)$ over all signs for $d=5,6,7,8,9,10$ is respectively $7/3,7/3,5/2,5/2,31/12,13/5$, by direct exact evaluation of the displayed formula. At $d=9$ the balanced lower exponent is $13/5$, not $31/12$.
