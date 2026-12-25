# Centered noncentral chi-square invariance under independent blocks: disproof and corrected classification of Ejsmont Conjecture 5

Blake Stone, AI-assisted candidate. December 25, 2026.

## Exact source and result

Wiktor Ejsmont, A Characterization of Symmetric Stable Distributions, Journal of Function Spaces 2016, Article 8384767, p.3 Conjecture 5 Eq.(14), DOI https://doi.org/10.1155/2016/8384767. Primary PDF https://pdfs.semanticscholar.org/dcbc/d8c45e0043fa5a2515a45c7b634279ccdc00.pdf lines380–391 states: let X=(X_1,...,X_n) have nondegenerate coordinates and independent blocks X^(1)=(X_1,...,X_m), X^(2)=(X_{m+1},...,X_n), where m,k=n−m≥1, n≥3. Put 1=(1,...,1)^T, E=1^⊥, P=I−11^T/n and Xbar=n^−1 ΣX_i. The statistic Q(a)=Σ_i(X_i−Xbar+a_i)^2=||PX+a||² depends in law only on ||a||² for all a∈E. Conjecture: coordinates are independent and normal.

**Theorem.** If both m,k≥2, this hypothesis holds if and only if the independent blocks are multivariate Gaussian with common coordinate mean μ and covariances

Σ_1=λI_m+2cJ_m, Σ_2=λI_k−2cJ_k,

where J_j=1_j1_j^T, λ>0 and −λ/(2m)≤c≤λ/(2k). Coordinates independent iff c=0. In particular all nonzero c strictly inside the interval give nonsingular Gaussian counterexamples. If either block is singleton, there are counterexamples with all moments finite and nonnormal marginal coordinates, and counterexamples in which no coordinate is normal. Hence the literal conjecture is false in every allowed block-size regime.

The Kagan–Letac 1999 independent-identically-distributed theorem motivating Conjecture 5 remains intact. The earlier Ejsmont normal-characterization moment-removal problem for an uncentered linear statistic on the full coefficient sphere is already covered by Theorem 1 of the stable-distribution paper and Ejsmont–Milošević–Obradović (2022 DOI10.1007/s00362-022-01365-1), not claimed here. Indexed literature searches December 25 for Ejsmont Conjecture 5, centered noncentral chi-square independent blocks and contrast counterexamples found source, Kagan–Letac and related uncentered results, not matching resolution. Independent direct WRS exact DOI/title and Ejsmont symmetric stable full-text zero hits. Priority provisional.

## 1. Quadratic invariance equals spherical contrasts

Let W=PX. For any unit a,b∈E and r>0 the variables

(Q(ra)−r²)/(2r)=〈a,W〉+||W||²/(2r)

and its b counterpart agree in law. As r→∞ their correction terms vanish almost surely. Thus every unit projection of W has the same law. Its characteristic function depends only on length of its argument in E, so uniqueness of characteristic functions implies spherical symmetry on E. Conversely spherical symmetry gives the original statistic invariance by orthogonal rotation. No moments required.

## 2. Both blocks non-singleton: complete characterization

Choose unit vectors u,w supported respectively on the first/second blocks, each with zero coordinate sum (possible because both dimensions ≥2). They are orthogonal in E. U=〈u,W〉=〈u,X〉, V=〈w,W〉=〈w,X〉 are independent by block independence and jointly spherical. Their common real even characteristic function φ satisfies φ(s)φ(t)=φ(√(s²+t²)). Then φ(r)=φ(r/√2)^2≥0; no zeros can occur, since iteration would contradict continuity at 0. Thus log φ(√x) is continuous additive on x≥0, equals −λx/2 with λ≥0. This is the elementary Herschel–Maxwell argument. All unit projections of W share that law, proving W centered Gaussian on E with covariance λI_E.

If λ=0 then all coordinates coincide almost surely. Two coordinates in opposite blocks independent yet almost surely equal force a point mass (each measurable event probability equals its square), contradicting nondegeneracy. Thus λ>0.

For every nonzero a in R^m choose b in R^k with opposite coordinate sum. Then (a,b)∈E and independent summands 〈a,X^(1)〉+〈b,X^(2)〉=〈(a,b),W〉 have nondegenerate Gaussian sum. Classical Cramér decomposition implies both summands Gaussian, possibly degenerate individually. Since all first-block linear forms are Gaussian the block is multivariate Gaussian. Symmetrically so is the second. Independence gives joint Gaussian X and hence moments without assumptions.

Its mean μ_X and covariance Σ satisfy Pμ_X=0 and PΣP=λP, hence μ_X=μ1. Let D=Σ−λI. Symmetric D satisfies PDP=0. Expanding D=(P+11^T/n)D(P+11^T/n) gives D=1z^T+z1^T with z=D1/n−(1^TD1)1/(2n²). Block independence makes cross entries D_ij=z_i+z_j=0, so z equals a common c in the first block and −c in the second. Hence exactly covariance matrices (2). Each has eigenvalue λ on its internal contrast subspace and respective common-direction eigenvalues λ+2mc, λ−2kc. Positive semidefiniteness is exactly the asserted interval. Diagonal entries positive even at endpoints (at least λ(1−1/m), λ(1−1/k)), since both blocks non-singleton.

Conversely under (2) and common mean, Pμ_X=0 and PΣP=λP because P1=0. Thus W centered isotropic Gaussian on E and hypothesis holds. Joint Gaussian coordinates independent iff off-diagonal covariances vanish, here iff c=0.

Concrete example n=4, m=k=2, λ=1,c=1/8: Σ_1=[[5/4,1/4],[1/4,5/4]], Σ_2=[[3/4,−1/4],[−1/4,3/4]]. Independent centered bivariate Gaussian blocks, positive definite, both internally correlated. Yet projected quadratic statistic is noncentral chi-square in three dimensions with unit scale and noncentrality ||a||². This is a direct counterexample to literal Conjecture 5.

## 3. Singleton block: every moment finite

Let m=1,k=n−1≥2. Choose singleton X_0∼N(0,a), a>0. Independently choose two-point random variance L taking distinct values both greater than ak/(k+1). Conditional on L set Y=M1_k+Z, with conditionally independent centered Gaussians M,Z, independent of singleton, and

Var(M|L)=(k+1)L/k−a,
Cov(Z|L)=L(I_k−J_k/k).

Then Z lies in second-block contrast subspace. Global E is orthogonal sum of that subspace embedded with first coordinate zero and span of the unit vector (√(k/(k+1)),−1_k/√(k(k+1))). The latter scalar component of P(X_0,Y) is √(k/(k+1))(X_0−M), conditional Gaussian with variance L independent of Z. Thus conditional on L the full contrast is centered isotropic Gaussian of scale L; its mixture is spherical and satisfies (1).

Every coordinate Y_i conditional on L has variance (k+1)L/k−a+L(1−1/k)=2L−a, two distinct positive values. Its unconditional fourth moment is three times mean squared variance, strictly larger than three times square of mean variance. Hence each Y_i not Gaussian. All moments finite.

## 4. Singleton block: every marginal nonnormal

Let E have dimension d=k, v=P e_0 be projected singleton basis vector, and f the centered isotropic multivariate Cauchy density on E proportional to (1+||z||²)^(-(d+1)/2). Its logarithmic gradient is globally bounded by C=(d+1)/2, giving f(z−jv)≤exp(C j||v||) f(z). Choose p∈(0,1) small enough that r=p/(1−p) obeys r exp(C||v||)<1/2. Singleton X_0 Bernoulli(p).

Define g(z)=(1−p)^−1 Σ_{j≥0}(−r)^j f(z−jv).

The series converges absolutely in L¹ since r<1, and pointwise by the logarithmic gradient bound. The absolute tail after its zeroth term is bounded by f(z)r exp(C||v||)/(1−r exp(C||v||))<f(z), so g strictly positive. Integrating the geometric series gives ∫g=1. Telescoping gives (1−p)g(z)+p g(z−v)=f(z).

The linear map A:R^k→E, A(y)=P(0,y), injective because P(0,y)=0 makes full vector constant with singleton zero, hence zero. Dimensions agree so bijective. Independently of X_0 draw G with density g and put Y=A^−1G. Then W=P(X_0,Y)=X_0v+G has density f by convolution equation. Hence W spherical and (1) holds. Singleton is nondegenerate Bernoulli. Each coordinate Y_i is a nonzero linear projection of W−X_0v. Every nonzero projection of isotropic multivariate Cauchy W is nondegenerate univariate Cauchy (integrate radial density transversally), thus infinite second moment; subtracting bounded variable cannot make it finite. Therefore every Y_i nondegenerate and non-Gaussian. This supplies stronger counterexample with no normal coordinates.

## Scope

The contrast statistic identifies law on 1^⊥, not full common-direction covariance. Independent non-singleton blocks force Gaussianity but leave exactly one compensating covariance parameter. Additional equal coordinate variances forces c=0 and restores independence in that regime. Singleton has no within-block contrast, and marginal normality can fail completely. Full disproof and exact classification for non-singleton blocks; not all singleton-block solutions classified. Pending independent mathematical audit, no formal/external verification claimed.

### References

- W. Ejsmont, A Characterization of Symmetric Stable Distributions, J. Function Spaces 2016, Article 8384767, DOI10.1155/2016/8384767.
- A. Kagan, G. Letac, Characterization of the normal distribution through the power of a one-way ANOVA, J. Stat. Plann. Inference 77 (1999),1–9.
- W. Ejsmont, B. Milošević, M. Obradović, A test for normality and independence based on characteristic function, Statistical Papers 64 (2023),1861–1889, DOI10.1007/s00362-022-01365-1.