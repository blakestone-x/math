# Identical complete low-order and local laws but Gaussian versus non-Gaussian spherical counts in saturated hard-sphere packings

Research manuscript, 2026-12-26. Independent internal mathematical audits passed; priority remains provisional. This is a fluctuation-law follow-on to our existing saturated packing construction, not a second claim of hyperuniformity/pore-law nonidentifiability.

## Source and precise scope

Michael A. Klatt and Salvatore Torquato, *Characterization of Maximally Random Jammed Sphere Packings: II. Correlation Functions and Density Fluctuations*, arXiv:1608.01984v2, Phys. Rev. E 94, 022152 (2016), DOI10.1103/PhysRevE.94.022152, https://arxiv.org/pdf/1608.01984v2 . Their abstract and introduction state a broad conjecture of a central limit theorem for spherical counts in general disordered hard-sphere systems. The discussion in §§VI A and VII specifically conjectures this for equilibrium hard-sphere liquid and MRJ state. The counterexamples below are stationary ergodic, saturated, strictly separated genuinely random sphere packings, not equilibrium Gibbs packings, not mechanically jammed, and not asserted to be diffraction-disordered in a stronger technical sense. Thus the theorem refutes an unrestricted CLT assertion for such random hard-sphere processes and shows extra hypotheses are essential; it does not resolve the narrowly stated equilibrium or MRJ problems.

Our earlier repo theorem for saturated strict packings (Geometry/Klatt-Torquato-Saturated-Strictly-Separated-Hard-Sphere-Nonidentifiability-20261225/manuscript.md) supplied a five/six-center motif, its uniform geometric saturation calculation, and local-law/pore-law matching for different hyperuniformity. We explicitly reuse the same motif and geometry, but here both processes have identical **all-distance two- and three-point laws**, same exact covariance of all linear statistics and extensive number variance, yet different limiting count laws. Previous nonidentifiability of hyperuniformity is not claimed again.

### Theorem

For each d∈{2,3} and finite A>0 there are two stationary translation-ergodic simple hard-sphere packings of radius-1/2 congruent balls, X (fixed across choices of A) and Y_A, such that:
1. Both are saturated, strictly separated by minimum center distance 31/30, covering radius ≤sqrt(18713/20000)<1, intensity 11/(2V), V=(31/5)(21/20)^{d−1}.
2. Their complete center/material restriction laws in every bounded Borel observation window of diameter at most A coincide exactly. Their complete pore-size/contact-distance laws coincide independently of A.
3. Their factorial moment measures of orders 1,2,3 coincide on the whole space (all spatial separations), and thus their complete second-order covariance structure, including every pair of bounded compactly supported test statistics, is the same. Their occupied-material pointwise correlations of orders 1,2,3 likewise coincide.
4. Both spherical count variances satisfy Var N(B_R)∼v_d R^d/(4V), where v_d=|B_1|; likewise for occupied volume variance, multiplied by v_d²/2^{2d}.
5. The variance-standardized spherical number counts for X converge to standard normal. For Y_A they converge instead to an explicit non-Gaussian law:
$$\mathcal L\left(M^{-d/2}\sum_{r\in\{0,\ldots,M-1\}^d} J_r\right),\qquad
J_r=v_d^{-1/2}\int_{B_1}\prod_{i=1}^d W_{r,i}(dx_i),$$
where M is a sufficiently large fixed integer depending on A, all W_{r,i} are independent real standard one-dimensional Gaussian white noises, and the integral is the L² tensor-product stochastic integral defined below. Each J_r has mean zero and variance one. The same normalized limits hold for occupied-material volume in a ball. This limit has fourth moment strictly larger than three for each finite M, although no uniform excess in M is asserted. Optional common independently sampled uniform rotation gives stationary isotropic variants with the same conclusions except no claim of translation ergodicity of the isotropic mixtures.

The theorem therefore shows that full two- and even three-point functions, exact pore law, and arbitrarily large prescribed finite-window laws cannot identify the validity of a spherical count CLT, even within a fixed uniform strict hard-core saturated class.

## 1. Prior motif geometry and new product-bit model

Use L=31/5, h=21/20, D=diag(L,h,...,h), Λ=D Z^d with fundamental volume V. The two finite motifs
$$P_0=\{(iL/5)e_1:i=0,\ldots,4\},\qquad
P_1=\{(iL/6)e_1:i=0,\ldots,5\}$$
are the previous saturated construction; their cardinalities differ by one. At each lattice cell z∈Z^d place the motif P_{(1+ε_z)/2} translated by Dz+U, with U independent and uniform on the fundamental rectangle Q=[0,L)×[0,h)^{d−1}. Define X by iid fair signs ε_z∈{±1}. For Y_A choose M large enough that
$$M\min(L,h)-L>A+1+2c,\qquad c=\sqrt{18713/20000}.$$
For each residue r∈{0,...,M−1}^d and coordinate i=1,...,d take mutually independent iid two-sided sign sequences ξ_{r,i,k}, k∈Z. Write uniquely z=Mk+r and put
$$\varepsilon_{Mk+r}=\prod_{i=1}^d \xi_{r,i,k_i}.$$
Each sign is fair. Distinct signs are pairwise independent: if different residues they use independent arrays, otherwise their index tuples differ in at least one coordinate, producing a centered singleton factor in the expectation of their product. Any product of three distinct signs has zero expectation: in at least one residue class the number of included signs is odd, and for that class the total number of sign factors in any fixed coordinate is odd, so some indexed sign occurs an odd number of times. Thus any three distinct signs are independent, using vanishing nonempty mixed moments of fair signs. Their entire field is not jointly independent; in a fixed residue class axis-aligned rectangles yield deterministic products equal to one.

The geometry is identical to the prior saturated theorem, and can be checked directly. On one row the smallest possible adjacent center gap is L/6=31/30>1, including boundary gaps because each motif has left endpoint and excludes right. Different rows have transverse separation at least h>31/30. Any spatial point is within transverse distance sqrt(d−1)h/2 of a row and then within longitudinal distance L/10 of some center on that row. The nearest-center distance is at most
$$\sqrt{(L/10)^2+(d-1)(h/2)^2}\le c<1.$$
So no further radius-1/2 ball can be inserted without overlap, and all extant balls are strictly separated. No mechanical jamming is implied.

The Y sign field is stationary under all lattice shifts: such a shift permutes residue classes and translates each associated one-dimensional sequence by integer offsets, preserving the independent array law. It is ergodic under the subgroup M Z^d. For this, the generator shift in coordinate i acts on the finite vector of independent sequences for all residues r and that coordinate, and leaves all other coordinate groups fixed. That vector Bernoulli shift is ergodic; an event invariant under that generator is, up to null sets, measurable with respect to the other coordinate groups, by sections and Fubini. Iterating over i removes dependence on all groups. Hence the full Z^d action is ergodic. The X field is ordinary iid and ergodic. Adding an independent uniform fundamental translation U yields a stationary translation-ergodic point process in either case: full translations act by torus displacement of U and lattice reindexing; a translation-invariant event has conditional probability zero or one for a.e. U by lattice ergodicity, and this conditional probability is torus-translation invariant, hence constant a.e. by Haar averaging. Both constructions have nontrivial random motif choices in every residue class, not merely random shifts of a deterministic pattern.

## 2. Matched local laws, pore law and full low-order moments

Condition on U. Two different cells of the same residue class have origins at least M min(L,h) apart, while two possible center offsets differ in length by at most L. A window of diameter A therefore intersects sites from at most one cell of each residue class. All its relevant signs are independent fair under both processes, so the complete conditional and unconditional restriction laws coincide. The same argument applies to the occupied material in a window, determined by the centers in its radius-1/2 enlargement, whose diameter is at most A+1. The contact distance cannot exceed c; for t≤c its survival probability is the no-center probability of B_t, whose diameter is at most 2c and also less than M min−L. For t>c that probability is zero in both. Thus the complete contact laws coincide. Since the common intensity is ρ=11/(2V) by averaging the expected motif measure over one lattice cell, and balls are disjoint, the common void fraction equals 1−ρ v_d/2^d>0 (as in the prior motif calculation). The normalized pore survival function is P(D_X>1/2+t)/P(D_X>1/2), t≥0, agreeing in X and Y and fixed independently of A because X is fixed.

For any bounded compactly supported test f, define
$$g_f(y)=\sum_{p\in P_1}f(y+p)-\sum_{p\in P_0}f(y+p),\qquad
\mu_f(U)=\sum_{z\in\mathbb Z^d}\frac12\sum_{j=0}^1\sum_{p\in P_j}f(Dz+U+p).$$
The statistic S(f)=Σ_{x∈process}f(x) has exact decomposition
$$S(f)=\mu_f(U)+\tfrac12\sum_z g_f(Dz+U)\varepsilon_z.$$
The centered conditional cross-products of signs vanish unless the cells coincide, for both fields. Hence for every such f,g the common covariance is
$$\mathrm{Cov}(S(f),S(g))
=\mathrm{Cov}_U(\mu_f(U),\mu_g(U))+\frac1{4V}\int_{\mathbb R^d}g_f(y)g_g(y)\,dy.$$
In particular intensity and the full second-moment measure coincide by testing indicators of bounded Borel sets (subtract the common diagonal if using factorial measure). The factorial moment measures of order three also agree: condition on U, expand any bounded-domain sum over ordered triples of distinct centers. Each summand depends on at most three different motif choices; their joint distribution is identical under the two models by three-wise independence, and choices within one motif also have the same law. Finiteness of local configurations permits termwise comparison. This proves equality at all locations, not just nearby triples. For occupied-material correlation functions, the indicator of union of congruent closed or open balls at x equals Σ_{centers y}1_{|x−y|≤1/2}, aside from null boundaries (and here strictly separated even closed balls do not meet). Products up to order three depend only on center moment measures to those orders, giving the same conclusion.

## 3. Extensive variance and reduction of large ball counts to sign sums

For number counts let f_R=1_{B_R}, c_*=1; for material volume in B_R let f_R=1_{B_R}*1_{B_{1/2}}, c_*=v_d/2^d, using disjoint interiors. We treat both simultaneously. With w=L+1/2, the function g_R=g_{f_R} is c_* for |y|≤R−w, zero for |y|>R+w, and |g_R|≤11c_* everywhere. This is solely the one-center difference of motif cardinalities and the fixed maximum offset. Therefore
$$\int g_R^2=c_*^2 |B_R|+O(R^{d-1}).$$
In the conditional mean, the periodized motif-average has Fourier coefficients bounded in magnitude by (11/(2V))|\widehat f_R(k)| at reciprocal lattice points k∈Λ*. For k≠0 the ball Fourier transform is R^{d/2}|k|^{-d/2}J_{d/2}(2πR|k|); the fixed-order Bessel bound implies |\widehat f_R(k)|²≤C R^{d−1}|k|^{-d−1}, with the harmless extra factor c_*² for the convolution case. The lattice series Σ_{k≠0}|k|^{-d−1} converges, and Parseval on Q yields Var_U μ_{f_R}(U)=O(R^{d−1}). This standard shifted-lattice estimate is already used in the earlier motif paper and not a new Fourier result here.

The exact covariance formula then gives variance ∼c_*²|B_R|/(4V) for both processes. Let I_R={z:|Dz|≤R} and ℓ_R=|I_R|∼|B_R|/V. Replacing the coefficients g_R(Dz+U) by c_*1_{I_R}(z) changes only O(R^{d−1}) lattice terms (uniformly in bounded U), each bounded by a fixed constant. By pairwise independence, conditional mean-square of the difference of resulting centered sign sums is O(R^{d−1}); the iid case obeys the same identity. Thus the normalized difference tends to zero in L². The centered random phase mean is also negligible on the √|B_R| scale. We have proved for both statistics and both processes
$$\frac{S(f_R)-\mathbb E S(f_R)}{\sqrt{\mathrm{Var}S(f_R)}}
=\frac{1}{\sqrt{\ell_R}} \sum_{z\in I_R}\varepsilon_z+o_P(1).$$
For X this converges to N(0,1) by the elementary iid CLT. It remains to analyze this precise spherical sign sum for Y.

## 4. Derive the explicit limit in the residue product field

For each residue r define independent real Gaussian white noises W_{r,i} on R for i=1,...,d, on one auxiliary probability space. For a finite linear combination of rectangle indicators f(x_1,...,x_d)=Σ_j b_j∏_i1_{A_{j,i}}(x_i) with bounded intervals A_{j,i}, define
$$\mathcal I_r(f)=\sum_j b_j\prod_{i=1}^d W_{r,i}(A_{j,i}).$$
Independence and the white-noise intersection covariance give
E[\mathcal I_r(f)\mathcal I_r(g)]=∫fg. Thus this is well-defined independently of the rectangle representation, and extends by L² completion to every f∈L²(R^d). Write J_r=v_d^{-1/2}\mathcal I_r(1_{B_1}); different r give independent copies with variance one and mean zero.

Here is an independent proof of convergence for the spherical domain, not just boxes. Put α_i=M D_{ii}/R and
$$Z_{R,r}(f)=\left(\prod_{i=1}^d\sqrt{\alpha_i}\right)
\sum_{k\in\mathbb Z^d} f\left(\left(\frac{D_{ii}(Mk_i+r_i)}{R}\right)_{i=1}^d\right)\prod_{i=1}^d\xi_{r,i,k_i}.$$
For bounded rectangular step functions f as above, expand this sum into products of one-dimensional interval sums. For each i, take a common partition into disjoint intervals covering the finite family of A_{j,i} (endpoints treated half-open). Scaled independent Rademacher sums on these intervals converge jointly to independent centered normals with variances their interval lengths, since α_i→0 and α_i times the number of grid sites in the interval tends to its length. Across i the arrays are independent too. The finite continuous polynomial map therefore gives Z_{R,r}(f)⇒\mathcal I_r(f).

Choose rectangular step approximations f_m to 1_{B_1} supported in a fixed bounded cube, e.g. indicators of unions of dyadic cubes contained in B_1. Their symmetric differences have vanishing volume, and each f_m and its difference from the ball indicator is Riemann integrable (boundaries have Lebesgue measure zero). By exact monomial orthogonality for distinct grid tuples,
$$\mathbb E|Z_{R,r}(1_{B_1})-Z_{R,r}(f_m)|^2
=\left(\prod_i\alpha_i\right)\sum_k |1_{B_1}-f_m|^2((D_{ii}(Mk_i+r_i)/R)_i)
\longrightarrow \|1_{B_1}-f_m\|_2^2.$$
The limiting white-noise integral has precisely the same L² approximation bound, so convergence-together (e.g. using bounded Lipschitz tests and Cauchy–Schwarz on the two approximation errors) gives Z_{R,r}(1_{B_1})⇒\mathcal I_r(1_{B_1}). The finitely many residues are genuinely independent arrays, so the convergence is joint to independent copies. Since ∏α_i=M^d V/R^d and ℓ_R∼v_d R^d/V, summing residues gives
$$\ell_R^{-1/2}\sum_{z\in I_R}\varepsilon_z
\Rightarrow M^{-d/2}\sum_r J_r,$$
as asserted.

## 5. The limit is provably non-Gaussian: persistent rectangle moment

We show the claimed fourth moment strictly exceeds 3, without assuming any theorem about non-Gaussian Wiener chaos. For the unweighted sign sum T_R=Σ_{z∈I_R} ε_z, every fourth mixed moment is either zero or one: in the underlying independent fair-sign arrays, a product has expectation one precisely when every indexed factor occurs an even number of times. The usual pairings from identical site indices contribute exactly 3ℓ_R²−2ℓ_R (3 choices of partition into two pairs, with the all-four-equal quadruple overcount corrected by subtracting 2ℓ_R).

There are in addition at least c_{M,d}R^{2d} ordered quadruples of distinct sites with expectation one. To see this, fix a residue r and choose a Cartesian grid cube within I_R, with at least C_{M,d}R allowed values of k_i in each coordinate; for example restrict every |D_{ii}(Mk_i+r_i)|≤R/(2√d). Choose a_i<b_i among allowed k_i independently in each coordinate. Form the four points with first coordinate a_1 or b_1 and remaining coordinates either all their chosen a_i or all their chosen b_i. These are distinct since d≥2, each coordinate value occurs exactly twice in the quadruple, and all points lie in the indicated cube. Every choice of coordinate pairs is recovered from the four sites, so counts distinct unordered quadruples, each generating 24 ordered ones. The number is ∏_i binom(m_i,2)=Ω_{M,d}(R^{2d}). Thus
$$\liminf_{R\to\infty}\mathbb E(T_R/\sqrt{\ell_R})^4>3.$$

To pass fourth moments to the weak limit, use the classical Bonami hypercontractive inequality for degree-d multilinear polynomials of finitely many independent fair Rademacher variables:
$$\|F\|_6\le 5^{d/2}\|F\|_2.$$
The sum T_R is such a polynomial of degree exactly d with distinct monomials, ||T_R||²_2=ℓ_R. Therefore the fourth powers of the normalized sums are uniformly integrable, since their sixth moments are uniformly bounded. Consequently the actual limit of §4 has fourth moment strictly larger than 3. Its variance is one, either from the white-noise isometry or the same uniform integrability; its mean is zero. It cannot be Gaussian. This holds for all finite M, notwithstanding the attenuation of the excess kurtosis by increasing the number of independent residues. Slutsky transfers the nonnormal convergence to the standardized physical number and volume counts proved in §3.

## 6. Interpretation, prior and limitations

The prior saturated motif theorem delivered equal finite-window and pore law for two processes with **different** large-scale variance behavior. Here we instead obtain equal all-distance covariance, equal third moment measures, equal extensive variance growth, and different count limit law. Both the iid companion and nonnormal model have fixed deterministic geometric constraints. For prescribed finite observation size A, increasing M hides the nonnormality from the restriction law, while X remains fixed. No uniform finite-window classification of validity of CLT is possible on this broad saturated stationary ergodic class; opposite models have exactly equal bounded-observation distributions. An isotropic stationary version follows by applying an independent common-uniform-in-law orthogonal rotation to each process; ball counts unchanged and equal moment/local laws averaged over orientation. A global orientation mixture need not be translation-ergodic, so we do not claim both properties simultaneously.

The product-field obstruction to CLT is classical. Dalibor Volný, *On limit theorems for fields of martingale differences*, arXiv:1803.09100, pp.2–3, describes the product-type two-dimensional field and rectangular-sum product-Gaussian limit, and credits Wang–Woodroofe and Furstenberg's earlier idea; https://arxiv.org/pdf/1803.09100 . Stronger one-dimensional pairwise or finite-tuple independence CLT counterexamples are likewise classical, e.g. Bradley and Pruss (2009), DOI10.1016/j.spa.2009.05.009. No novelty is asserted for pairwise independence failing to imply CLT, Gaussian-white-noise tensor integrals, Bonami inequality, or the pre-existing geometric motifs. The distinct result is the combined *saturated hard-sphere* realization with exact full first/second/third moment measures and pore/local-law matching, both volume-order variance, and explicit spherical nonnormal fluctuation law.

Conventional exact Klatt–Torquato hard-sphere CLT counterexample and pairwise-independent field searches on 26 December 2026 revealed the original conjecture, known abstract probability counterexamples and statistical discussions, not this geometric indistinguishability theorem. Exact internal source-ID search identified earlier peer-internal audited saturation/pore-law construction, fully credited; the additional CLT/second-order matching target absent from exact repo searches other than unrelated index mentions. External priority provisional. Source §§VI and VII specifically restrict their simulation-based conjecture to equilibrium liquid and MRJ; these remain unanswered. The stronger interpretation of their abstract for general random hard-sphere systems cannot hold without assumptions, as the theorem establishes. No claim of equilibrium, strict jamming, disordered diffraction, physical experiment, or first priority is made.