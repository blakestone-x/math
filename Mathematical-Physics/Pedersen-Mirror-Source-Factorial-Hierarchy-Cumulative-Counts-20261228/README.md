# Rectangular room mirror-source point process: exact hierarchy and cumulative count

28 December 2026. Two independent cold internal mathematical/source audits passed, not peer-reviewed. Direct source Troels Pedersen, *Stochastic Multipath Model for the In-Room Radio Channel based on Room Electromagnetics*, arXiv:1809.03749v1, https://arxiv.org/html/1809.03749, §§II–III, especially (4), (5), (21) and discussion of the difficulty of higher-order characterization and lattice-point Poisson conjectures. We retain the original mirror locations, assume uniform transmitter location, and examine exact indexed geometric paths. We make no statement about waveform validity, propagation outside the ideal rectangular specular model, or thin-shell Poisson limits. The source itself already notes that one image determines the rest. We give exact all-order indexed moment measures and prove strong failure of a cumulative Poisson approximation; not a refutation of short-shell local Poisson behavior or a useful engineering approximation in its tested regime.

## Exact theorem

Let Q=∏(0,L_i)⊂R³, L_i>0, V=∏L_i, and X uniform Q, Y fixed in its closure. Let G=(2L Z³)⋊{±1}³, where gx=2Lm+εx (coordinatewise). This is exactly the mirror-source enumeration (4), with gQ disjoint and tiling R³ up to null walls. With probability one distinct g have distinct gx. Define μ_X=Σ_g δ_{gX}. The indexed path delays are |gX−Y|/c, c>0.

1. For all k≥1 and nonnegative Borel test functions φ on (R³)^k, the factorial moment measure of μ_X is exactly
[
 E\sum_{g_1,\ldots,g_k\ {m distinct}}\phi(g_1 X,\ldots,g_k X)=
 \frac1V\sum_{h_2,\ldots,h_k\in G\setminus\{e\}\ {\rm distinct}}\int_{R³}\phi(y,h_2 y,\ldots,h_k y)dy.
]
It is locally finite and singular against 3k-dimensional Lebesgue measure for k≥2. For arbitrary bounded Borel sets A,B,
[
 \operatorname{Cov}(\mu_X(A),\mu_X(B))=
 V^{-1}\sum_{h\in G}|A\cap h^{-1}B|-|A||B|/V².
]
This applies directly to angular or delay windows with deterministic receiver mask, by sets or test functions. In particular, image-path arrival factorial moments are obtained by mapping each indexed image to its delay (and any deterministic image-dependent receiver marks), retaining multiplicities in case of coincident delays.

2. For each R>0, N_R(X,Y)=μ_X(B_R(Y)), m_R=4πR³/(3V). Define ξ_k=(π k_i/L_i)_i, r_k=|ξ_k|, C_k(x)=∏cos(π k_i x_i/L_i), s(k)=number of nonzero coordinates. Below k ranges over N_0³\{0}. Write b_R(r)=4π[sin(Rr)−Rr cos(Rr)]/r³. In L²(Q,dX/V),
[
 N_R(X,Y)-m_R=V^{-1}\sum_k 2^{s(k)}b_R(r_k) C_k(X) C_k(Y).
]
For arbitrary fixed Y,Z, radii R,S, the corresponding covariance, using the same X, is
[
 V^{-2}\sum_k 2^{s(k)} b_R(r_k)b_S(r_k) C_k(Y)C_k(Z).
]
If Y is independent uniform Q and used as the same random receiver for both counts, the covariance simplifies to V^{-2}Σ_k b_R(r_k)b_S(r_k).

3. Uniformly over Y∈closure Q, as R→∞,
[
 c_L R²\le\operatorname{Var}(N_R(X,Y))\le C_L R²,
]
where both constants are positive and depend only on L. In particular
[
 \sup_Y\|\mathcal L((N_R-m_R)/\sqrt{m_R})\|_{L²} =O_L(R^{-1/2})
]
where the notation means the L² norm of the random variable, and
[
 \inf_Y d_{TV}(\mathcal L(N_R(X,Y)),\operatorname{Pois}(m_R))\to1.
]
Indeed the latter is at least 1−O_L(R^{-1/3}). The same conclusions hold after independent uniform randomization of Y.

4. For each fixed Y the normalized variance is asymptotic to a nonconstant, uniformly almost periodic function of R:
[
 R^{-2}\operatorname{Var}(N_R(X,Y))=
 \frac{16π²}{V²}\sum_k\frac{2^{s(k)}C_k(Y)^2}{r_k⁴}\cos²(Rr_k)+O_L(R^{-1}).
]
It has no limit, while its Cesàro limit exists and equals 8π²/V² times the same sum without cos². Its uniform bound and Cesàro formula also apply upon averaging Y, with 2^{s(k)}C_k(Y)² replaced by 1.

5. All weak subsequential laws of (N_R−m_R)/R are given exactly as follows. Let H be the closure of the real one-parameter torus subgroup {(exp(it r_k))_k:t∈R} in the product topology. For z∈H define
[
 D_z(X,Y)=-\frac{4π}{V}\sum_k\frac{2^{s(k)}}{r_k²}C_k(X)C_k(Y)\Re z_k
]
in L². The cluster set of laws equals {law(D_z):z∈H}. Along the attaining phase subsequence the variables converge in L² on the original transmitter probability space. The limit laws are not all equal, so there is no overall weak limit at this natural fluctuation scale.

## Proof

(1) Fix g1 and set y=g1 X, h_j=g_jg1^{-1}. For this fixed g1 the h tuples range over exactly the displayed distinct nonidentity tuples. The change of variable has absolute Jacobian one. Sum over g1 using the partition g1Q (walls negligible) and Tonelli. On a bounded test support the y variables and each h_jy stay in bounded sets, so there are only finitely many possible translation parts of each h_j. Thus local finiteness. The support is a countable union of 3-dimensional affine images. For covariance use k=2 on A×B, and add the coincident-image contribution |A∩B|/V, which is exactly the identity term. General mixed ordinary moments of counts follow by the finite set-partition identity, organizing repeated labels into blocks.

There is also an exact formula for arbitrary common random transmitter orientation or other externally sampled mark U, provided the original visibility rule for each indexed path is measurable. If W_g(x,U)∈[0,1] is the visibility indicator (or a bounded deterministic path weight), multiply φ(g_j x...) by ∏W_{g_j}(x,U) and average U conditionally on X=x. After the preceding change of variables the integrand acquires
[
 E\left[\prod_{j=1}^k W_{h_jg(y)}(g(y)^{-1}y,U)\mid X=g(y)^{-1}y\right],
]
where h1=e and g(y) is the unique tile label away from walls. This is not a product of individual visibility probabilities in general. It keeps the same orientation U across images, as required by the source's common random transmitter orientation. No assumption about its distribution or a particular departure-vector convention is needed for this formula. If W is a deterministic receiver mask on y and h_jy, simply use it in φ.

(2) Let the torus period cell be ∏[0,2L_i); its volume is 8V. The periodization F_R(v)=Σ_m 1_{B_R(0)}(v+2Lm) is bounded for fixed R and has Fourier coefficient b_R(|ξ_k|)/(8V), with b_R(0)=volume B_R. The coefficient follows by integrating e^{-iξ·z} over the ball, in spherical coordinates. Then N_R=Σ_{ε∈{±1}³}F_R(ε X−Y). Summing over ε turns e^{i ξ·ε X} into 8 C_k(X). Grouping signed versions of each nonnegative k gives sum of e^{-iξ·Y} equal to 2^{s(k)}C_k(Y). Torus L² Fourier convergence holds and shifts/reflections with restriction to Q are bounded maps, so the identity holds in L² without pointwise Fourier issues. Boundary balls have probability zero under X, even with Y on a wall. Orthogonality in Q gives EC_k=0 for nonzero k and EC_k C_l=δ_{kl}2^{-s(k)}, also valid for independent uniform Y. This proves the covariance and mean exactly. No independence across mirror sources is used.

(3) The radial transform satisfies b_R(r)=−4π R cos(Rr)/r²+4π sin(Rr)/r³. Since lattice dimensions fixed positive, r_k is comparable to Euclidean |k|. Summability of r_k^{-4}, r_k^{-5}, r_k^{-6} gives the expansion in (4) and its uniform O_L(R^{-1}) remainder directly. Upper bound follows.

For lower bound, use only axis modes m e1 and 2m e1. Write y=πY1/L1. One of m=1,2,4 makes |cos(my)| and |cos(2my)|≥1/4: if both original cos y, cos 2y satisfy it use m=1; if |cos y|<1/4 then cos 2y<−7/8 and cos 4y>17/32, so use m=2; otherwise if |cos 2y|<1/4 the same argument gives m=4. The corresponding positive geometric weights in (4) have a fixed positive lower bound across this finite set. For any t, cos²t+cos²2t≥7/16, by minimizing x+(2x−1)² for 0≤x≤1. Hence the leading sum is bounded below independently of Y,R. Taking large R proves the variance claim.

Chebyshev gives actual probability at least 1−O_L(R^{-1/3}) in the integer window |n−m_R|≤R^{7/6}. Poisson(m_R) has largest point mass O(m_R^{-1/2}) by Stirling, hence probability O_L(R^{-1/3}) in this window. The TV lower bound follows from this measurable event, and upper bound is one. Since conditional means are all exactly m_R, independent uniform Y simply averages variance and retains the same argument.

(4) Absolute uniform convergence follows from Σr_k^{-4}<∞. Cesàro averaging each cos² gives 1/2. To prove nonconvergence, at some finite mode with C_k(Y)≠0 use the Bohr coefficient at frequency 2r_k>0; it is strictly positive because cos²(Rr)=(1+cos(2Rr))/2 and coincident frequencies add nonnegative weights. Uniform absolute convergence justifies the averaging against exp(−2ir_k R). A bounded function tending to a limit at +∞ has coefficient zero at any nonzero such frequency, contradiction. This also works for random Y after averaging.

(5) The error from replacing b_R(r)/R by −4π cos(Rr)/r² has L² norm O_L(R^{-1}), uniformly in Y by orthogonality and summability of r_k^{-6}. The map z↦D_z is continuous from compact product torus H to L²: finite partial sums continuous, tails uniformly bounded in L² by C_L times (Σ_tail r_k^{-4})^{1/2}. Every z∈H is a limit along times tending to +∞. To verify the latter, for each finite set of frequencies and tolerance, there are arbitrarily large integer positive simultaneous return times close to identity: compactness gives infinitely many integer times in some finite covering ball, take pair differences arbitrarily large. Thus approximate a target phase by a real time t, then add an arbitrarily large return time at the required finite accuracy. Diagonalize on the first n coordinates and tolerance 1/n. Conversely every infinite sequence of positive times has a subsequence converging in this countable compact torus. The L² series limit then gives precisely the cluster law statement. If the cluster laws were identical, their second moments would be identical, since all phase limits are L² limits; compactness and continuity would force the normalized variance to converge, contrary to (4).

## Scope and priority

The source mean is already its Eq(21) in the isotropic full-direction case, and image-generated directions and transmitter orientation are in §§II–III. The source's transition to a Poisson model is an approximation; our result is an exact obstruction for its cumulative geometric counts as τ→∞ (R=cτ), not a disproof of engineering usefulness at finite scales, thin-shell arrival approximations, random environments, or real measured fields. The source cites Kendall–Moran Geometrical Probability (1963), Minami on Poisson limit theorems of Sinai and Major (2000), Bourgain–Sarnak–Rudnick on local lattice-point statistics on spheres (2016). The latter local regimes are not the cumulative count here. Fourier/Parseval ball-discrepancy ingredients are classical, in particular Kendall 1948 random ovals, Kendall–Rankin 1953 *On the number of points of a given lattice in a random hypersphere*, QJM 4:178–189, https://doi.org/10.1093/qmath/4.1.178, and mixed lattice discrepancy norms (Colzani–Gariboldi–Gigante, https://aisberg.unibg.it/retrieve/e40f7b89-eb95-afca-e053-6605fe0aeaf2/CGG_revised.pdf). The acoustic image-point reciprocal lattice itself is classical (Kuttruff, Room Acoustics). We claim no novel general random-translate lattice variance or Fourier discrepancy theory. The distinct application is the exact correlated reflection-orbit factorial hierarchy, conditional Neumann cosine covariance, uniform all-receiver variance lower bound/TV separation and exact phase-cluster description for this mirror-source stochastic model. Literature screen provisional, not exhaustive.

Direct active repo exact source ID and Pedersen multipath query zero before work; direct WorldResearchState registry (13,837 listed PDFs) exact ID, mirror source Pedersen, multipath arrival mirror zero; direct Project Diderot catalog (330) same terms zero. Conventional exact mirror-source second-order and variance searches found source and acoustic mean formulas, not this hierarchy. OpenRSI search identified Frontis AI and OpenRSI Foundation/Physics Commons, site-specific and exact Pedersen multipath searches no directly indexed matching result; a complete independent Physics Commons catalog was not verified. Site-specific Luminary and other registry searches were negative, but direct Luminary catalog completeness not established. Priority remains provisional until further independent audit and comprehensive external screening. No public edits.