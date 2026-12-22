# Complexity of signed forest inequalities: co-∃R-complete, already homogeneous star-only

Dec22. Companion to signed forest finite-witness theorem and even-cycle undecidability. We strengthen the upper complexity to exact completeness and show the hardness locus is extremely small.

**Theorem.** Determining the universal nonnegativity of rational polynomial expressions in finitely many forest densities over all bounded symmetric real kernels is co-∃R-complete (explicit forest list, rational polynomial represented by arithmetic circuit or explicit monomials). The same is true for graph-homogeneous polynomial inequalities involving only star densities, over either all bounded symmetric real kernels, kernels in [-1,1], or only nonnegative graphons. Thus signed forest decidability is not generally efficient unless the universal real feasibility class is. The proof also applies when the input is expanded as a rational linear combination of disjoint unions of stars of equal total edge count. Co-∃R is complement of existential theory of reals. No claim of analogous signed comparison for two individual graph densities.

## Complexity source and simplex reduction

Schaefer–Štefankovič, *Beyond the Existential Theory of the Reals*, arXiv:2210.00571 Lemma2.8 proves ∃R-completeness of existential strict negativity of an explicitly given polynomial over R^n, already total degree≤6 (Remark2.9 degree4). Their result directly gives co-∃R-completeness of universal weak nonnegativity on R^n with constant degree. We use fixed degree≤6, so expansion of any subsequent polynomial in O(n) variables has polynomially many terms. Their primary proof/statement verified directly. For any such input P(x_1,...,x_n), choose fixed D=max(1,deg P) and define on simplex with coordinates y_0,y_i^+,y_i^- (2n+1 entries)
\[
H(y)=y_0^D P((y_1^+-y_1^-)/y_0,\ldots,(y_n^+-y_n^-)/y_0).
\]
This expands into an ordinary homogeneous polynomial of degree D, rational coefficients. Every real x represented by simplex point with y0>0 (take y0=1/(1+Σ|x_i|), y_i^+=y0 max(x_i,0), y_i^-=y0 max(−x_i,0)). Conversely points with y0>0 map into R^n. The y0=0 boundary is closure of former points, so continuity implies H≥0 on entire simplex iff P≥0 on all R^n. Thus simplex nonnegativity of fixed-degree homogeneous rational polynomial is co-∃R-hard.

## Exact simplex encoding by normalized degree moments

Let target simplex dimension k−1. Choose distinct rational c_i∈(0,1/2), i=1,...,k, e.g. c_i=i/(2(k+1)). Choose anchor 2. Define Lagrange-type polynomials
\[
 L_i(x)=\frac{x-2}{c_i-2}\prod_{j\ne i}\frac{x-c_j}{c_i-c_j}.
\]
They satisfy L_i(c_j)=δ_ij and all vanish at2. Their only common real zero is2 because ordinary Lagrange polynomials before the (x−2)/(c_i−2) factor have sum one. Degree k and rational coefficients computable in polynomial time with polynomial bitlength (nodes and denominators rational O(log k), polynomially many multiplication/add operations of degree k; explicitly common denominator a product of O(k) bounded integer factors, all coefficient bitlength O(k log k)). For any real bounded g on a probability space with E g=1, put z_i=E L_i(g)^2≥0. Their sum Z>0: Z=0 would imply every L_i(g)=0 almost surely, hence g=2 a.s., contradiction. Thus y_i=z_i/Z lies in simplex.

Conversely every simplex vector y is attained even by a bounded positive g of mean 1: define cmean=Σ y_i c_i∈(0,1/2), τ=1/(2−cmean)∈(1/2,2/3), put mass τ y_i at g=c_i and mass 1−τ at g=2. Then E g=τ cmean+(1−τ)2=1 and z_i=τ y_i. This works also for zero y_i (discard zero mass atoms). Thus map fills exactly simplex.

For a bounded real symmetric kernel U let d=T_U1, μ=E d=t(K2,U). If μ≠0, set g=d/μ, then E g=1 and E g^j=t(S_j,U)/μ^j where S_j is star with j edges, S_0 leaf single vertex moment1. So each z_i is rational linear combination of normalized star moments with j≤2k. Given homogeneous H from preceding source reduction, H(z)=Z^D H(y) has same sign since Z>0. Substitute the normalized star moments, and choose the even power L=2kD (or any larger even integer) to clear all powers of μ in denominator:
\[
       f(U)=\mu^{L} H\big(z_1(U),...,z_k(U)\big).
\]
After substitution this is an ordinary rational graph-homogeneous polynomial in star densities S_1,...,S_{2k}, every monomial of graph-edge degree L. The sign for μ≠0 is exactly sign H(y), since L even. At μ=0 define polynomial via its expanded expression; if H≥0 on simplex, f≥0 on every kernel with μ≠0, and then also at kernels with μ=0 by continuity perturbing a constant (for unrestricted domain). For [-1,1] domain use small convex mixture with constant1 rather than addition; for graphons same mixture stays in [0,1]. Thus suff universal all domains.

If H(y)<0 for some simplex point, use its positive g mean1 realization above and the rank-one nonnegative kernel U=g⊗g. Its degree =g E g=g, μ=1. Scale kernel by small positive constant to put it into [0,1], preserving normalized g and sign of f; thus graphon witness (also signed). If desired strict violation also has a finite simple host graph by graphon approximation, although no need for complexity domain here.

This is polynomial-time many-one reduction: D fixed ≤6 from primary source, k=2n+1, moment expressions up to 2k computed rationally, expansion of fixed-degree compositions has polynomial term count and coefficient bitlength, edge degree O(k). Source and star graph list sizes polynomial. If requiring explicit linear combination of forests, expand monomials into disjoint unions of stars; all have L edges, number/size polynomial. Therefore universal star-only graph-homogeneous nonnegativity is co-∃R-hard for all claimed domains.

## Upper bounds and exact completeness

For general signed forest polynomial inequality inputs, membership in co-∃R proved in [finite witness proof](../signed-forest-finite-witness-4429/theorem.md) by polynomial atom bound and per-atom rooted-message equations. This and star-only hardness prove completeness for signed forest class and homogeneous signed star subclass.

For homogeneous star-only inequalities over nonnegative graphons, membership is also in co-∃R by a direct moment argument: normalized degree g=d/μ≥0 with mean1 if μ>0. Conversely any finite nonnegative distribution with mean1 realized by rank-one g⊗g scaled to graphon, and sign of homogeneous inequality depends only on normalized moments. For finitely many moments up to maximum j=m, use Carathéodory on compact essential range of (1,g,g²,...,g^m) to reproduce all moments of any bounded g with ≤m+1 atoms and positive weights. Thus a strict counterexample with μ>0 exists iff there are at most m+1 nonnegative atom values and weights (sum1, mean1), satisfying polynomial negative expression in normalized moments; existential real polynomial-size encoding. μ=0 graphons have zero degrees, and any homogeneous positive edge degree expression vanishes (or handle constant separately), so no missing counterexamples. For signed domain use same argument with atom values real and symmetric kernel U(x,y)=g(x)+g(y)−1 realizing arbitrary bounded real g mean1, scaled if needed. At μ=0, any strict violation persists under perturb constant, since polynomial continuous and homogeneous. Co-∃R membership applies explicit star graphs of up to m leaves, circuit polynomial input; thus completeness over both real kernels and graphons. No upper complexity claimed for general nonnegative forest profile problem, only homogeneous stars.

This complexity result strengthens the treewidth boundary: signed forests co-∃R-complete for polynomial inequalities (stars already hard), even cycles already undecidable; signed exact forest profile semialgebraic, fixed three-cycle profile not semialgebraic. References as above and main finite-witness notes. Independent internal cold proof audits passed, including polynomial-time size and signed/nonnegative membership. Novelty provisional.
