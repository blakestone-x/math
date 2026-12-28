# Random exit graphs: exact universal edge-density limit and the full graphon law
Internally audited theorem, 28 December 2026. Two independent cold mathematical/source reviews passed. No resolution claimed of the separate forcing-conjecture §6. Exact source Oswin Aichholzer et al., *Minimal Representations of Order Types by Geometric Graphs*, arXiv:1908.05124v2, https://arxiv.org/html/1908.05124, JGAA paper545, Definition2 lines93–99, Theorem4.4 lines212–214 and Corollary4.6. Theorem4.4 proves only Θ(n²) expected edges for deterministic horizontal positions i and iid vertical heights uniform [1,n]. Their graph stores actual exit edges, not all ordered (edge,witness) triples; their observation at most two witnesses matters. Their §6 forcing conjecture remains open here. Broad conventional exact-asymptotic queries returned the original Θ(n²) theorem and unrelated order-type counts; live repo exact source ID returned zero; indexed WRS/Diderot/LTS/aiXiv combined query did not surface matching result. Direct WRS full-text exact source ID and Aichholzer exit queries were negative; Diderot exact ID, exit graph and order type returned only unrelated works, Luminary exact source/title gate also found no matching result. Registry screening and external priority remain provisional. Two independent cold audits passed. Classical planar Blaschke–Petkantschin credited as standard change of variables, not a new identity.

## 1. Main statements

Let K⊂R² be a bounded compact convex body with nonempty interior. Let f be a probability density supported on K, continuous in its interior, bounded, strictly positive in its interior; f need not extend continuously to ∂K. In particular f=1/area(K) on K is allowed. Take n iid f points in general position a.s. For distinct sites a,b, the unordered edge ab is an exit edge iff some c≠a,b is a witness: for every p distinct from a,b,c, neither line ap separates b from c nor line bp separates a from c. This is literal source Definition2. Denote the resulting graph G_n.

There is an explicit symmetric graphon P_f(a,b) on the probability space (K,f da), given below, such that for every fixed finite simple graph F, the injected induced and ordinary subgraph densities of G_n converge in L² to their graphon values. Equivalently the sequence converges to this graphon in probability in the ordinary dense graph-limit sense. In particular
\[
|E(G_n)|/\binom n2\longrightarrow \int P_f(a,b)f(a)f(b)\,da\,db
\quad\text{in }L^2 .
\]
For uniform f on any planar convex body, this number is a universal constant \(\mathcal E\in(0,1)\), independent of the body. Section4 gives a finite explicit integral using no limiting graph or probability oracle.

For source model p_i=(i,Y_i), i=1,…,n, Y_i independent uniform [1,n], the same complete fixed-subgraph L² law holds with graphon P_uniform-square on [0,1]². Its normalized edge count converges in L² to exactly the same universal \(\mathcal E\). This sharpens source Theorem4.4 from Θ(n²) to an exact normalized expectation and concentration plus the whole finite-subgraph law. The graphon itself is not claimed independent of K; only its edge density is universal for uniform K. No rate, central limit, or forcing conclusion.

## 2. Explicit line kernel

Fix distinct interior endpoints a,b. Let L=|b−a|, e=(b−a)/L and e⊥ a unit perpendicular. Coordinates p=a+L(xe+ye⊥); preserve orientation by choosing e⊥ positively oriented. Thus a=(0,0), b=(1,0). Define compact line intensity
\[
\rho(x)=L^2 f(a+Lxe).
\]
Its support is a closed chord interval [−l,1+r], l,r>0; endpoints measure-zero choice irrelevant. It is bounded and strictly positive on the chord's interior. Let \(\Pi_\rho\) be a Poisson process on R_x×R_z with intensity ρ(x)dx dz. This intensity is invariant under z→−z. We will realize the local scaled point process by z=n y.

For 0<s<1 set
\[
 U_s(x)=\max\{0,x/s,(1-x)/(1-s)\},\qquad
 V_s(x)=\max\{0,-x/s,(x-1)/(1-s)\},
\quad A_s=\int \rho(x)(U_s(x)+V_s(x))\,dx .
\]
For a positive-side candidate (s,u), u>0, define the open exclusion strip
\[
 D_{s,u}^{+}=\{(x,z):-uV_s(x)<z<uU_s(x),\ z\ne0\}.
\]
For a negative candidate (t,−v), v>0 define \(D_{t,v}^{-}\) as the reflection in z=0 of \(D_{t,v}^{+}\). A Poisson point (s,u) with s∈(0,1),u>0 is a positive witness if no other point is in D^+; it is excluded itself from the emptiness test. Negative analogous. There is at most one witness of each sign a.s. Indeed two distinct positive witnesses must each minimize the projective slope z/x among points with xz>0; these ratios are almost surely distinct (local finite Poisson continuity, exhaust compact sets). More directly, for two positive candidates with s,t∈(0,1), one of u/s or v/t is smaller, and that candidate lies in the other's a-exclusion interval. Same negative.

Set \(W_+,W_-\) the two witness indicators. Their common mean by the single Poisson Mecke identity is
\[
 h=\int_0^1 \rho(s)\int_0^\infty e^{-uA_s}\,du\,ds
 =\int_0^1\frac{\rho(s)}{A_s}\,ds.
\]
For one candidate of each sign, their insertion never invalidates the other's empty-strip test: at x∈(0,1), V_s(x)=0 and positive and negative exclusion strips lie on opposite sides. Same-sign multiplicity impossible. The double Mecke identity gives
\[
 j=\Pr(W_+=W_-=1)=
 \int_0^1\int_0^1\rho(s)\rho(t)
 \int_0^\infty\int_0^\infty
 e^{-B_{s,t}(u,v)}\,du\,dv\,ds\,dt ,
\]
where
\[
 B_{s,t}(u,v)=\int\rho(x)
 \big[\max\{uU_s(x),vV_t(x)\}+
       \max\{uV_s(x),vU_t(x)\}\big]\,dx .
\]
The positive and negative strips each occupy an interval anchored at zero in each vertical section, so this is exactly the intensity of their union, not the sum in the exterior chord portions. Therefore
\[
 \boxed{P_f(a,b)=2h-j.}
\]
All integrals are nonnegative and finite by the probabilistic derivation. Alternatively set \(v=ku\), k≥0, to replace the inner double integral by
\(\int_0^\infty B_{s,t}(1,k)^{-2}dk\) (homogeneity and \(\int_0^\infty u e^{-uB}du=B^{-2}\)). This is a deterministic quadrature formula. Multiplying ρ by a positive constant leaves h,j unchanged; horizontal and vertical affine scaling gives the same value if the line coordinate is changed consistently. Exchanging endpoints x↦1−x swaps the two wedge constraints and preserves the probability, so P_f symmetric. Measurability follows either from these explicit Borel integrals or conditional construction.

## 3. Rigorous local Poisson limit and multi-edge joint law

### Exact exclusion formula and localization.
Write p=(x,y), candidate c=(s,h), a=(0,0), b=(1,0). The line ap separates b,c iff the two oriented determinants have opposite signs. They are −y and xh−ys, so for 0<s<1 this is exactly y strictly between 0 and xh/s. At b the analogous condition is y strictly between 0 and (1−x)h/(1−s). Their union is exactly the strip in §2 after the linear scaling z=ny (reflect when h<0). For generic finite samples all equality issues outside the intentionally inserted candidate occur with probability zero. The same holds in the continuous Poisson process.

We must exclude candidate x outside (0,1) and arbitrarily high z, rather than assume the local scaling. Choose one fixed interior test subinterval J⊂(1/4,3/4) of positive length. For any M>0 consider sample points with x∈J and y∈(0,M/n), and another with x∈J and y∈(−M/n,0). If both exist, their lines through a force every possible witness c to lie in the narrow intersection of the two halfplanes containing b. In fact their slopes \(\theta_+>0,\theta_-<0\) have |\theta|≤4M/n; the inequalities for c are \(\theta_-s<h<\theta_+s\), which imply s>0 and |h|≤4Ms/n. None of these constraints is lost if candidate equals a test point: one equality is then allowed, while the other inequality is strict, still yielding s>0 and the same nonstrict bound. Likewise the very same two test points, using lines through b and the halfplanes containing a, imply s<1 and |h|≤4M(1−s)/n. Hence every witness lies in 0<s<1, |z|≤4M min(s,1−s). Additionally any point capable of excluding such a witness lies in |z|≤4M max(|x|,|1−x|), directly from the two wedge slopes. The support of x is bounded for fixed endpoints. Thus on the test-point event the entire witness indicator is determined by the point configuration within one bounded rectangular strip \(|x|\le C,\ |z|\le C M\). This also ensures any witness decision made using only the strip and those test points equals the full decision: every locally eligible candidate satisfies the same test inequalities, and every excluding point would be inside the strip. The two test intervals have limiting intensity M∫_Jρ(x)dx>0. Their empty probabilities are bounded by 2e^{-c(a,b)M} in the limsup (and exactly in the limit Poisson process). This supplies an arbitrarily small truncation error uniformly for large n at fixed endpoints. No uniformity over all close endpoint pairs is needed below.

### Iid site law.
Condition on a finite set of designated vertices in general position with interior coordinates. Other points are iid f. For each designated pair a,b, in the above coordinates the rescaled density on (x,z) is \(n^{-1}L^2 f(a+L(xe+(z/n)e_\perp))\). For any fixed bounded rectangle it converges in L¹ after multiplying by n to ρ(x), by dominated convergence (chord boundary is two x values; interior continuity, exterior eventually outside except boundary). Thus the binomial point process of non-designated sites converges locally to Π_ρ by the elementary Poisson law of rare events, e.g. Laplace functional: \((1-\int(1-e^{-\varphi})d\mu_n)^{n-m}\to\exp[-\int(1-e^{-\varphi})\rho dx dz]\).

For multiple distinct designated pairs their supporting lines are distinct and nonparallel except on a measure-zero set; pairs sharing endpoints still have positive angle almost surely by general position. The preimages of bounded rescaled strips have physical widths O(1/n) and bounded extent; their pairwise overlaps have area O(n^{-2}) by two independent normal coordinates and the fixed angle. Bounded f implies probability any random point lies in an overlap is O(n^{-1}). Therefore all strip processes converge jointly to independent Poisson processes (delete overlaps, use the same Laplace functional, and add back with negligible probability). Any designated endpoint not belonging to a given pair is strictly off that line and thus eventually outside its rescaled strip. On a fixed compact strip the witness test is a locally constant indicator at every configuration with no exact wedge-boundary coincidences, no point on the truncation boundaries or x=0,1,z=0, and no equal projective slope ratios. All these excluded events are null under Π_ρ because its finite-dimensional densities are absolutely continuous. Thus the joint strip witness indicators converge by the continuous mapping theorem (or Janossy densities). Let M→∞ using the preceding test-point localization and its finite union error. This proves joint conditional convergence to independent Bernoulli variables with probabilities P_f(a,b), for the finitely many pairs. The proof does not assert independence at finite n, or after averaging over the shared endpoints.

Integrate the conditional probabilities over designated iid sites. For every fixed finite simple graph F on m vertices, the probability that the induced labeled graph equals F tends
\(\int\prod_{ij\in E(F)}P_f(a_i,a_j)\prod_{ij\notin E(F)}(1-P_f(a_i,a_j))\prod_i f(a_i)da_i.\)
Ordinary subgraph probability follows by summing patterns. The empirical injected count is the conditional probability of the pattern given G_n when choosing a uniform injection. To bound its variance, two independent uniform m-injections overlap with probability O(m²/n). On disjoint injections, by exchangeability and the same joint conditional argument for 2m designated vertices, the limiting second moment is the square of its expectation limit (the two groups' designated coordinates are independent). This proves L² convergence of each fixed density. Noninjective homomorphism tuples differ by O(1/n), so standard dense graphon convergence follows, or use exactly the stated density convergence as the definition.

### Original vertical-grid model.
Scale source coordinates to (i/n,(Y_i-1)/(n-1)) with independent uniform heights on [0,1], or directly use i/n,Y_i/n on [1/n,1]. Both are affine transforms of the source, so exit edges unchanged. Fix designated indices with i/n→distinct interior horizontal coordinates a_1,…,a_m and designated heights converging to interior values. For each pair choose an affine chart where x=(X-a_i)/(a_j-a_i), y=Y−Y_a−x(Y_b−Y_a) (interchange endpoints to ensure horizontal difference positive). The witness strip proof is affine invariant and works with this chart, whose Jacobian is |a_j−a_i|. At deterministic abscissa X=k/n, the y-coordinate before scaling is uniform on an interval of length one centered according to the line's height; the local z=n y law has density 1/n on the vertical interval. Riemann sums over X show the local process intensity is
\(\rho(x)=|a_j-a_i|\,1_{\{0<a_i+x(a_j-a_i)<1,\ 0<Y_a+x(Y_b-Y_a)<1\}}\).
This matches uniform-square chart intensity. For varying designated coordinates converging as stated, the Riemann convergence for continuous compact test functions follows uniformly away from the finitely many x values where the line meets the square boundary; near those values the number of grid indices in a band of width η is O(nη+1), each carrying probability O(1/n). If the limiting line is horizontal and interior it never meets a horizontal boundary; vertical line excluded by distinct designated horizontal coordinates. Thus all single-strip Laplace contributions converge. Individual site probabilities O(1/n) uniformly; product Laplace expansion replacing log(1−u_k) by −u_k has error ΣO(u_k²)=O(1/n). For two distinct designated pair lines of different slopes, the preimages overlap within a horizontal interval of length O(1/n), containing O(1) grid abscissae (uniform along the convergent endpoints), each with vertical probability O(1/n). Hence shared point probability o(1), proving independent Poisson limits exactly as iid. Parallel distinct limit lines have disjoint thin strips for large n, also harmless. All other fixed endpoints are off each line and thus outside strips. Test positivity near segment and localization remains valid, by rare-event convergence. Therefore joint conditional law and continuity for all converging generic endpoint arrays established.

Choose uniform random distinct indices for injected patterns, independently of their iid heights. Their scaled horizontal positions converge jointly to independent uniform [0,1] values, and can be coupled with almost-sure convergence by taking independent U_j and indices ceil(nU_j), conditioned on distinct indices or changing them only when collisions occur (collisions eventually absent almost surely because U_j distinct); adjust the finite-n index distribution by resampling on collision. Heights chosen iid uniform independently. The conditional result along each generic limiting realization and bounded convergence yield exactly the uniform-square graphon law. For second moments, choose disjoint injections as above; uniform sampling from grid indices has the same asymptotic independence of the two groups. This proves the claimed full L² law for source vertical-grid, no false exchangeability of labels.

## 4. Shape-universal exact constant for uniform convex K

Let a,b be two independent uniform K sites. Disintegrate Lebesgue da db into their unoriented joining line \(\ell\), signed coordinates on that line \(\alpha<\beta\) measuring arc length, and the two orderings. In planar affine Blaschke–Petkantschin the Jacobian is \(\beta-\alpha\). For direct derivation, write \(a=r n_\theta+\alpha e_\theta,\ b=r n_\theta+\beta e_\theta\), where \(\theta\in[0,\pi)\) and r is signed normal offset; direct differentiation gives absolute determinant |\beta−\alpha|. Modulo diagonals this parameterizes pairs uniquely up to the chosen order convention, and sorting incurs constant factor two. Restrict both endpoints to chord of length T(\ell)>0; relative sorted chord positions \(\xi,\eta\in(0,1)\), \(\xi<\eta\), then have conditional joint density \(6(\eta-\xi)\) (since ∫_0^1∫_ξ^1(η−ξ)dηdξ=1/6), independent of chord length and orientation. The line-dependent weight from Jacobian/length is T³ and cancels in normalized conditional distribution.

In coordinates with endpoints 0,1 as §2, the chord is
\[
 [-l,1+r],\qquad l=\frac{\xi}{\eta-\xi},\quad
 r=\frac{1-\eta}{\eta-\xi}.
\]
For uniform f, ρ is constant on this interval, and §2 probability does not depend on the positive multiplicative intensity. Set ρ=1 on that interval in all formulas, and denote resulting edge probability p(l,r). Then exact universal normalized edge-density constant is
\[
 \boxed{\mathcal E=6\int_0^1\int_{\xi}^1
 (\eta-\xi)\,
 p\!\left(\frac{\xi}{\eta-\xi},\frac{1-\eta}{\eta-\xi}\right)d\eta\,d\xi .}
\]
All ingredients are explicit elementary quadratures. In particular in §2
\[
 A_s=\frac{(1+r)^2+l^2}{2s}
     +\frac{(1+l)^2+r^2}{2(1-s)}-\frac12 ,
\]
by integrating U_s,V_s separately on [−l,0],[0,s],[s,1],[1,1+r]. B is an integral of maxima of affine functions in x, or may be evaluated piecewise directly. No numerical value is needed for the theorem. Because h>0 (positive density and finite positive A_s on interior), p≥h>0 for every fixed chord and interior endpoint pair. Also p<1: choose four small disjoint boxes around (1/4,1),(3/4,1),(1/4,−1),(3/4,−1), require exactly one point in each, and no other point in a sufficiently large finite strip. For positive candidates the two slopes z/x and z/(1−x) have different minimizers among the two positive box points; same for negative. Thus neither pair point is a witness, and every possible witness would lie in that finite strip by the two test points with opposite signs. The boxes can be chosen small enough to preserve all strict slope inequalities, and the strip enlarged to contain all potential candidates (the localization argument applies with these fixed boxes). This event has strictly positive Poisson probability. Therefore 0<𝓔<1.

The proof gives no statement of shape-universal higher subgraph densities, no sharp numerical estimate of 𝓔, and no forcing theorem. All claims depend only on the exact exit-edge definition, local Poisson continuity and elementary geometric change of variables.

## 5. Additional negative research log
A separate attempt to refute §6 forcing by random generic integer coordinates with n=6,…,10 compared labeled edge sets, rotation/crossing orders, outer face, and isolated-vertex face assignments. In 599662 valid random draws no collision with differing orientation signature was found. This is neither exhaustive nor a proof. In particular rotation/crossing orders alone gave false positives because isolated vertices can sit in different faces; the full graph definition requires face incidences. No novelty claim for that attempt.
