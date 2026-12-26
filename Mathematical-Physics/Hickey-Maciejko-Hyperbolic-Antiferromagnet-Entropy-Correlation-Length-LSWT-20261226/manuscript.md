# The graph-entropy transverse correlation length on hyperbolic antiferromagnets: proof in bulk linear spin-wave theory

Research manuscript, 2026-12-26. Independent internal mathematical and source audits passed. Priority provisional. No external publication, interacting-spin proof or experimental claim.

## Source and main result

Alexander Hickey and Joseph Maciejko, *Magnetic long-range order at finite temperature in two-dimensional hyperbolic lattices*, arXiv:2606.27422v2 (25 September 2026), Phys. Rev. B 114, 134430 (2026), DOI 10.1103/bbzf-dzrc, https://arxiv.org/pdf/2606.27422v2 . In §III E, Eqs. (43)–(52), they introduce the zero-temperature linear-spin-wave transverse correlator, define the staggered shell average in Eq. (47), and conjecture in Eq. (52) that the exponential correlation length equals the inverse graph-volume entropy times edge length on every bipartite regular hyperbolic {p,q} tiling. Appendix D.4 proves this for the Bethe lattice and Appendix E.1 for its continuum analogue; their result for a finite {8,3} sample is numerical. We prove Eq. (52) for the infinite regular hyperbolic tiling bulk LSWT kernel, with the correct polynomial order of the shell average, via random-walk occupation. We also give the fixed positive temperature **harmonic-model** extension; it is not a statement about the validity of LSWT near the physical magnetic transition.

Let G be an infinite connected locally finite simple q-regular vertex-transitive bipartite graph, P=A/q its symmetric nearest-neighbor transition operator on l²(V), and assume its l² operator norm rho<1 (nonamenability). Let o be a base vertex, S_n={v:d(o,v)=n}, Q_n=|S_n|. Put e_n=n mod 2. Define the staggered radial bulk transverse LSWT kernel at T=0 by
$$K(o,v)=[P^{e_n}(I-P^2)^{-1/2}]_{ov},\qquad v\in S_n,$$
and its shell mass W_n=Σ_{v∈S_n} K(o,v), shell average Cbar_n=W_n/Q_n.

**Theorem 1 (general nonamenable graphs).** There exist positive constants c,C depending only on q,rho such that, for n≥1,
$$c(n+1)^{-1/2}\le W_n\le C\sqrt{n+1}.$$
In particular the exponential decay of Cbar_n is exactly the graph-volume entropy whenever that entropy is a shell growth limit. In fact for the transitive nonamenable graphs here, the shell growth limit exists and equals the (positive) volume entropy h=lim_n log|B_n(o)|/n, as shown below.

**Theorem 2 (hyperbolic sharp order).** If G is in addition Gromov hyperbolic, then there are positive constants c_G,C_G with
$$c_G(n+1)^{-1/2}\le W_n\le C_G(n+1)^{-1/2}.$$
Equivalently
$$\overline C_\perp(na)=\Theta_G\!\left(\frac{1}{\sqrt{n+1}\,Q_n}\right),\qquad
-\lim_{n\to\infty}\frac{\log\overline C_\perp(na)}{na}=\frac{h}{a}.$$
In particular for bipartite hyperbolic regular tilings {p,q} (even p, (p−2)(q−2)>4), the exponent length is
$$\boxed{\xi_\perp=a/\ln\lambda_{p,q}}.$$
This is Eq. (52) of Hickey–Maciejko, where λ_{p,q} is their volume growth rate from Appendix B. The shell-integrated structure factor up to distance N is Θ(√N), hence diverges as claimed by their shell criterion. We prove two-sided constant bounds on the n^{-1/2} prefactor rather than existence of a single asymptotic prefactor in Eq. (44), and do not claim the pointwise exponent for each individual direction.

**Theorem 3 (fixed positive temperature LSWT).** For the same infinite harmonic spin-wave Hamiltonian, fix 0<T<∞, with absolute temperature measured in energy units, J>0, S>0. Define b=JSq/(2T)>0 and
$$F_b(P)=(I-P^2)^{-1/2}\coth\!\left(b(I-P^2)^{1/2}\right),\quad
K_b(o,v)=[P^{e_n}F_b(P)]_{ov}.$$
On the graphs of Theorem 2, the shell mass W_{n,b}=Σ_{v∈S_n}K_b(o,v) lies between positive finite constants independent of n. So the shell average is Θ_G,b(1/Q_n), with the same exponential correlation length a/h but a different polynomial factor from the zero-temperature case. The truncated harmonic-model shell structure factor is Θ_G,b(N). No assertion about the true finite-temperature interacting spin system or its spontaneous order follows from this harmonic kernel calculation alone.

## 1. Derive the exact source spin-wave kernel, with parity and signs

The source §II B, Eqs. (7),(9),(14),(15),(18), gives the bipartite antiferromagnet quadratic Hamiltonian with normal matrix JSq I, anomalous matrix JS A. The real self-adjoint adjacency A on l²(V) has spectrum in [−q rho,q rho] strictly inside [−q,q]. Every spectral mode has positive frequency ω(λ)=JS sqrt(q²−λ²). The usual Bogoliubov transformation in (15),(18) has real u_new and v_new satisfying
$$u^2+v^2=q/\sqrt{q^2-\lambda^2},\quad 2uv=\lambda/\sqrt{q^2-\lambda^2},\quad u^2-v^2=1.$$
These are also the source's (D.43) for its Bethe-lattice calculation, and they depend only on the spectral parameter, not on the graph being a tree. All these functions are bounded on the infinite bulk spectral interval here. They define the corresponding quasifree vacuum/thermal covariance by bounded functional calculus; no infinite-mode Fock normalization or isolated zero mode is needed in the statement of the bulk kernel.

For clarity the sign and normalization can be seen directly mode by mode. The source rotates the down sublattice and uses S_i^+≈sqrt(2S)a_i, S_i^-≈sqrt(2S)a_i^† in the up local frame, interchanged on the opposite sublattice (Fig.1 and §II B). In a normal mode α=uγ−vγ^† the equal-time symmetrized normal contraction is u²+v² at T=0; the sum of anomalous contractions is −2uv. At temperature T both receive the common multiplier 2n_B(ω/T)+1=coth(ω/(2T)). The quadratic truncation of Eq. (43) divides the physical spin correlator by 2S, canceling the sqrt(2S) factors. Thus same-sublattice entries are those of q(q²−A²)^−1/2, as in source Eq. (D.44), and opposite-sublattice entries have a minus sign times A(q²−A²)^−1/2. The staggered sign η_oη_v in source Eq. (47) removes this minus sign. In the infinite nonamenable bulk, none of the finite-volume ±q collective modes lie in the spectral interval, as required by the source's prescription to exclude the isolated global zero modes. This is a statement for the infinite bulk operator, not a uniform-in-size extrapolation for arbitrary open finite clusters.

Substituting A=qP gives exactly K at T=0, and K_b at fixed positive T using ω/(2T)=b sqrt(1−P²). Since the graphs are bipartite, a walk from o to v at distance n has length of parity n, and the even/odd powers occupy precisely their respective sublattice blocks.

## 2. Positive series and comparison to sphere occupation

The binomial series is absolutely operator-norm convergent because rho<1:
$$(I-P^2)^{-1/2}=\sum_{k\ge0} a_k P^{2k},\qquad a_k=4^{-k}{2k\choose k}.$$
There are universal constants c_0,C_0>0 such that
$$c_0(k+1)^{-1/2}\le a_k\le C_0(k+1)^{-1/2}.$$
This follows immediately from Stirling bounds or the Wallis product, with k=0 included by enlarging constants. In particular all kernel entries written above are nonnegative after staggering. If X_t denotes the simple random walk from o, then P^t(o,v)=Pr_o(X_t=v), and nonnegative series yield
$$W_n=\sum_{k\ge0} a_k\,\Pr_o(d(o,X_{2k+e_n})=n)
     =\sum_{t\ge n,\ t\equiv n\;(2)} a_{(t-e_n)/2}\,\Pr_o(X_t\in S_n).$$
Distance cannot exceed t, and parity restriction follows from bipartiteness. Thus each coefficient is bounded above and below by positive constants times (t+1)^−1/2.

A spectral norm estimate valid for any finite vertex set D and any start w is
$$\Pr_w(X_t\in D)=\langle\delta_w,P^t1_D\rangle\le \rho^t\sqrt{|D|}.$$
Bounded degree gives |B_n|≤(q+1)^{n+1}. Choose an integer L≥1 large enough that rho^L (q+1)<1/2. Then
$$\Pr_o(X_{L(n+1)}\notin B_n)\ge 1-Ce^{-c n},$$
by the spectral estimate. Every path in that event crosses S_n by time L(n+1), because it starts at o and steps along single edges. Let τ_n be the first hitting time. It has parity n when finite. On this event the sum over path visits to S_n, weighted by a_{(t-e_n)/2}, contains a term at τ_n with weight at least c'(n+1)^−1/2. Taking expectation gives the lower bound in Theorem 1 for all sufficiently large n. Each small n has strictly positive hitting probability by time n along a prescribed geodesic, so adjust c to cover them. In fact τ_n<∞ almost surely for every n by allowing t→∞ in the spectral estimate for the fixed ball.

For the general upper bound, times n≤t≤L(n+1) contribute at most a constant times √(n+1) since each probability ≤1. For t>L(n+1) use ρ^t√|B_n| and a_k≤1; the geometric series is exponentially small. This proves Theorem 1.

## 3. A sphere-occupation bound on transitive hyperbolic graphs

We prove a uniform auxiliary estimate for the ordinary Green kernel
$$G_0(w,z)=\sum_{t\ge0} P^t(w,z).$$
For all n and all starting vertices w,
$$\sum_{z\in S_n}G_0(w,z)\le C_G.$$

### 3.1 Prior Green estimate and hypothesis verification

We use the classical Ancona submultiplicativity of Green functions on coercive hyperbolic graphs, stated in Camille Petit, *Harmonic functions on hyperbolic graphs*, arXiv:0905.4118, §6 Theorem 6.2, https://arxiv.org/pdf/0905.4118 : for every fixed radius r>0 there is A_r<∞ so that when c is within distance r of a geodesic [w,z],
$$G_0(w,z)\le A_r G_0(w,c)G_0(c,z).$$
This is an established theorem, not part of our novelty. Petit's Definitions 2.2–2.3, §2.2 and §4 setting require a coercive hyperbolic graph with the geodesic-ray-at-bounded-distance property (GRBD), and admissible Markov kernel with submarkovian adjoint. Our spectral bound implies coercivity by the Dirichlet form q⟨u,(I-P)u⟩≥q(1−rho)||u||², up to the unimportant normalization of summing edges once or twice. The nearest-neighbor kernel is admissible with local transition probabilities 1/q and only graph-distance-one jumps; P*=P. The GRBD property holds for any proper locally finite transitive hyperbolic graph: choose arbitrarily long geodesic segments, translate their midpoints to the vertex x, and take a diagonal limit to produce a bi-infinite geodesic through x. By a thin triangle with basepoint o and the endpoints moving to the two infinities along this line, x is a bounded distance from one of the geodesic segments starting at o. A subsequence of these locally finite segments converges to a ray from o within the same bounded distance of x. The bound depends only on the hyperbolicity constant, not x. Thus the source conditions for the Ancona inequality are satisfied. Also the elementary estimate
$$G_0(w,z)\le \frac{\rho^{d(w,z)}}{1-\rho}$$
follows by distance and each matrix entry |P^t(w,z)|≤rho^t.

### 3.2 Outward escape to a vertex with uniformly small sphere potential

Let F_n(w)=Σ_{z∈S_n}G_0(w,z), and L_n=max_{x∈S_n}F_n(x). The shell is nonempty and finite for every n in an infinite connected bounded-degree graph. The maximum is finite by the last bound. The strong Markov property at the first hitting time of S_n shows F_n(w)≤L_n for all w (counting no visits on paths never hitting it). In particular no uniformity assumption on the starting vertex is hidden here.

Fix δ so that the vertex Gromov product satisfies the δ-hyperbolicity inequality and all graph geodesic triangles are r_δ-thin at their vertices for some finite r_δ≥1. For each x∈S_n, select a bi-infinite geodesic through x, and its two vertices y_± at common integer distance T from x in opposite directions. Their Gromov product at x is zero. The hyperbolicity inequality implies min{(o,y_+)_x,(o,y_-)_x}≤δ. Choosing the corresponding endpoint y then gives
$$d(o,y)=n+T-2(o,y)_x\ge n+T-2\delta.$$
Let K be a fixed positive even integer large enough that K/2>r_δ and
$$A_{r_δ}\rho^{K/2}/(1-\rho)\le1/2.$$
Choose T≥K+2δ integer (fixed, independent of n,x). Thus d(o,y)≥n+K. Fix one geodesic [y,o], and c on it at distance K/2 from y. Then d(o,c)≥n+K/2. For every z∈S_n, all points on [o,z] have distance ≤n from o. Consequently c has distance at least K/2>r_δ from [o,z]. Thinness of the triangle (y,o,z) forces c to lie within r_δ of [y,z]. The same c works for **every** z in S_n; this is the critical geometric observation.

Ancona and the elementary Green estimate imply
$$F_n(y)\le A_{r_δ}G_0(y,c) F_n(c)
\le A_{r_δ}\frac{\rho^{K/2}}{1-\rho} L_n\le L_n/2.$$

Finally choose x∈S_n with F_n(x)=L_n. The fixed length-T geodesic from x to y is followed by the random walk with probability exactly q^{-T}. The deterministic-time Markov property splits visits before T and from T onward:
$$L_n=F_n(x)\le T+\mathbb E_x F_n(X_T)
\le T+(1-q^{-T})L_n+q^{-T}L_n/2.$$
The event of following the prescribed path can be isolated even if other paths also end at y, since all remaining F values are bounded by L_n. Rearranging yields L_n≤2T q^T, uniformly in n. This proves the auxiliary bound, with no circular inference about the existence of L_n or conditional distributions.

Every time in the series for W_n is at least n. Thus the coefficients a_{(t-e_n)/2} are ≤C(n+1)^−1/2, giving
$$W_n\le C(n+1)^{-1/2}\sum_{t\ge0}\Pr_o(X_t\in S_n)
\le C_G'(n+1)^{-1/2}.$$
Combined with the prior lower estimate, this proves Theorem 2.

## 4. Shell entropy and application to all regular hyperbolic tilings

For any infinite connected transitive graph, ball sizes V_n=|B_n(o)| are submultiplicative: B_{n+m}(o)⊆∪_{x∈B_n(o)}B_m(x), and by transitivity each term has V_m vertices. Thus h=lim_n log V_n/n exists by Fekete's lemma. Under nonamenability there is κ>0 such that every finite vertex set has outside neighborhood of size at least κ times its size. This is the familiar edge-Cheeger condition divided by degree, equivalently rho<1 for the bounded-degree regular walk. In particular Q_{n+1}=V_{n+1}−V_n≥κ V_n. Hence h>0 and lim_n log Q_n/n=h, since Q_n≤V_n and Q_n≥κ V_{n−1}. This argument avoids an assumption of a precise coefficient or absence of oscillations in a sphere generating function.

A regular hyperbolic {p,q} tiling graph is proper, bounded-degree, vertex-transitive, and quasi-isometric to the hyperbolic plane: its tiles have fixed bounded diameter, the vertex set is uniformly separated and coarsely dense, and crossing a bounded-length hyperbolic path can be routed along adjacent tile edges with bounded multiplicative/additive length distortion, by subdividing into bounded segments and using the local finite tiling. Equivalently the symmetry group is a cocompact discrete hyperbolic plane reflection group acting properly and cocompactly on the tiling graph, so the Milnor–Švarc lemma gives the same quasi-isometry. Hyperbolicity and nonamenability of such bounded-geometry nets follow from quasi-isometry invariance of hyperbolicity and of positive isoperimetric inequality, or standard hyperbolic-plane area/perimeter inequality and bounded cells. These are classical facts about cocompact hyperbolic tilings. Degree q≥3, even p implies bipartiteness: every finite simple cycle bounds finitely many faces in the plane, whose even edge-count sum counts each interior edge twice and each boundary edge once, so the cycle is even. This verifies all hypotheses for the source model.

The source Appendix B, Eq. (B.3), defines λ_{p,q}=limsup Q_n^{1/n}, and lists its exact correlation-free generating functions. We have shown this is a limit for these graphs; h=ln λ_{p,q}. The Θ(n^-1/2/Q_n) result gives the claimed exponential length by taking logarithms, and the truncated shell mass satisfies Σ_{n≤N}W_n=Θ(√(N+1)). Thus the source Eq. (52) is proved for all its bipartite regular hyperbolic graph geometries in the natural infinite bulk harmonic theory; the known continuum and Bethe lattice results remain explicitly credited. The stronger prefactor statement is the Θ estimate in terms of the exact Q_n; we do not claim that Cbar_n divided by n^-1/2 λ^{-n} converges to a single nonzero constant.

## 5. Positive temperature extension (harmonic theory only)

The standard coth partial-fraction expansion for real w>0 gives
$$\frac{\coth(b\sqrt w)}{\sqrt w}
=\frac1{b w}+\frac2b\sum_{m\ge1}\frac1{w+(\pi m/b)^2}.$$
It follows, for example, by differentiating the convergent Euler product for sinh(z)/z. Set w=1−x², |x|≤rho<1. Expand each resolvent as a geometric series, which is absolutely and uniformly convergent in this interval with summable m bounds. Then
$$\frac{\coth(b\sqrt{1-x^2})}{\sqrt{1-x^2}}
=\sum_{k\ge0}a_{k,b}x^{2k},
\qquad a_{k,b}=\frac1b+\frac2b\sum_{m\ge1}(1+(\pi m/b)^2)^{-k-1}.$$
Thus 1/b≤a_{k,b}≤a_{0,b}=coth b<∞ for all k. The functional calculus now gives the same exact positive shell series as §2 except with a_{k,b}. It is bounded above by (coth b)F_n(o)≤(coth b)C_G and below by (1/b)Pr_o(τ_n<∞)=1/b. Hence W_{n,b}=Θ(1) and Cbar_{n,b}=Θ(1/Q_n), proving Theorem 3. The exponent is again h/a. This is an exact theorem for the specified Gaussian/LSWT covariance at fixed nonzero temperature; in particular taking T→0 before or after the large-distance limit affects the polynomial order, not this correlation-length exponent. It is not a claim about the approximation's applicability at arbitrary temperatures to the underlying spin Hamiltonian; the source explicitly notes loss of LSWT reliability near the thermal transition.

## 6. Prior, limits and validation

Source version v2 and published bibliographic record checked directly on 26 December 2026. Eq. (52) is explicitly presented as a conjecture and §IV repeats it as open; source gives the Bethe and continuum special cases and numerical fit for {8,3}. Conventional direct author/title, Eq. (52), correlation length/entropy queries did not return a separate proof; exact source ID, author pair and hyperbolic spin-wave entropy searches in the research repository returned no matches. This is not a comprehensive archive or specialist priority certification. Petit's statement of Ancona inequality (arXiv0905.4118 §6 Theorem6.2) and its graph hypotheses, the standard nonamenability/spectral norm relationship, thin triangles and classical positive binomial/coth expansions are established prior methods. The new argument is their combination with a radial sphere occupation bound and the exact LSWT parity kernel. No claim of exact pointwise Green decay at arbitrary angular locations, exact amplitude convergence, finite-volume uniform estimates for irregular boundary graphs, interacting-system finite-temperature order or laboratory performance.

Verification status: complete mathematical proof supplied, independent internal cold reviews passed. All inequalities are exact, no numerical fitting or solver used.