# Polson–Sokolov Open Problem 30.3: exact Laguerre and tensor-Legendre expansions, nonholonomicity and the sharp control-variate degree law

Status: independently internally audited mathematical result. We give complete explicit coefficient formulas for both actual expansions, identify the Legendre coefficients' relation to the Apéry spectral measure, prove that the Laguerre sequence is not Apéry-like in the precise sense of polynomial-coefficient linear recurrences, and calculate the exact leading ideal tensor-polynomial control variance. No claim about deeper motivic relations or arithmetical independence of odd zeta values.

## 1. Source and normalization

Polson–Sokolov, *On Langlands Conjectures: Probabilistic Methods*, edition 1 (2026), v1.4.0, Open Problem 30.3 p. 560, label op:zvlegendre, https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch_zeta.tex (lines 869–885, 1129–1159, 1174–1177), author list https://vsokolov.org/books/langlands/results.html. The question is currently marked open. It asks for the expansion of g↦g/(1−e^(−g)) in Gamma(2) Laguerre polynomials and the Beukers Legendre system, their relation to the Apéry measure μ, and whether the Laguerre coefficients are Apéry-like. Although the open-question wording mentions a cube, the actual Section Beukers defines G=−log(UV) for two independent uniform coordinates on [0,1]; its Monte Carlo section explicitly uses products of shifted Legendre polynomials P_i(U)P_j(V). We therefore use this exact two-coordinate system. A third-coordinate triple integral obtained by writing −log(xy)/(1−xy) as an integral is recalled below, but is not the product system used for the source's W.

Let G~Gamma(2,1), W=G/(1−e^(−G)) and W(0)=1. Then W=G+G/(e^G−1) satisfies G≤W≤G+1, so W∈L² of Gamma(2). Equivalently W(x,y)=−log(xy)/(1−xy) belongs to L² of uniform measure on the unit square. The standard Laguerre polynomial L_n^(1) has squared norm n+1 for density g e^-g dg, normalized by L_n^(1)(0)=n+1. The shifted Legendre P_n(x)=standard P_n(2x−1) has squared norm 1/(2n+1), P_n(1)=1. Standard completeness supplies the L² expansions; no pointwise convergence at the singular corners is claimed.

## 2. Exact Laguerre coefficients and generating function

Write W(g)=Σ_{n≥0} a_n L_n^(1)(g) in L². The classical finite polynomial expansion gives

L_n^(1)(g)=Σ_{k=0}^n (-1)^k binom(n+1,k+1) g^k/k!.

Since E G^k W = ∫_0^∞ g^{k+2} e^-g/(1−e^-g) dg = (k+2)! ζ(k+3) by the nonnegative geometric expansion and gamma integral, we get exactly

a_n = Σ_{k=0}^n (-1)^k (k+2) binom(n,k) ζ(k+3).

In particular a_0=2ζ(3), a_1=2ζ(3)−3ζ(4). There is also a well-conditioned population formula involving no alternating large binomial terms:

a_n = Σ_{m≥1} [2 m^-3 (1−1/m)^n − n m^-4(1−1/m)^(n−1)],

where the second term is defined as zero for n=0, and 0^0=1 at m=1,n=1. To prove it, insert the zeta series in the finite binomial sum and use the binomial theorem and its derivative. Absolute convergence holds for each n.

For |t|<1, termwise geometric summation (absolute summability follows by summing 2m^-3|t|^n and n m^-4|t|^n) gives

A(t):=Σ_{n≥0} a_n t^n =
Σ_{m≥1} [2/(m³(1−t+t/m)) − t/(m⁴(1−t+t/m)²)].

The m=1 term is the polynomial 2−t. For m≥2, each summand has a genuine double pole at t_m=m/(m−1); its quadratic-principal-part coefficient is nonzero because t_m>0. The t_m are pairwise distinct and accumulate only at 1. On every compact subset of C avoiding 1 and all t_m, the series converges normally: for all sufficiently large m, |1−t+t/m|≥inf_K|1−t|/2>0, and the remaining finitely many denominators avoid zero. The same proof gives analyticity of the sum of all other terms in a small neighborhood of any fixed t_m. Thus analytic continuation from the disk along paths avoiding these isolated poles and their accumulation point exhibits an actual double pole at every t_m (not a formal singularity or cancellation).

## 3. Precise negative answer to the Apéry-like recurrence question

A sequence is called P-recursive if there is a nonzero finite-order linear recurrence with polynomial coefficients in n, valid for all sufficiently large n. This is the conventional property of Apéry sequences; their recurrence has order two and degree three in n. The Laguerre sequence (a_n) is not P-recursive even with complex polynomial coefficients. Indeed the ordinary generating series of any P-recursive sequence is D-finite: summing the recurrence turns shifts and factors n into multiplication by t^±1 and t∂_t, with at most a finite polynomial correction; after differentiating away that correction one has a nonzero linear differential equation with polynomial coefficients. A nonzero D-finite analytic germ can have finite-plane singularities only among the finitely many zeros of the leading coefficient, by the existence theorem for linear holomorphic ODEs along paths avoiding these points. A(t) instead has infinitely many distinct genuine double poles, each accessible by continuation from the origin (e.g. through the upper half-plane). Contradiction.

The same negative conclusion holds for the unnormalized projection coefficients (n+1)a_n: P-recursiveness of the multiplied sequence would imply that of a_n after substituting (n+j+1)a_{n+j} into the recurrence. The explicit nonholonomicity theorem here concerns the ordinary L_n^(1) coefficients and the unnormalized inner products; no assertion is made for the orthonormal normalization √(n+1)a_n. All usual Apéry recurrence normalizations by rational or hypergeometric integer-factor ratios preserve this obstruction when the multiplying sequence has a nonzero rational consecutive-term ratio, by substitution and clearing denominators. This is a concrete, robust negative answer to the natural meaning of Apéry-like; it does not pretend to settle every informal use of that phrase.

Classical binomial transforms of zeta values and their generating functions are prior, notably Flajolet–Vepstas, *On Differences of Zeta Values*, JCAM220 (2008), 58–73, https://arxiv.org/abs/math/0611332, including Nörlund–Rice asymptotics for related differences. We do not claim a new method of finite differences or a new root-exponential asymptotic. The contribution is the exact source-specific identification and pole obstruction for these Laguerre coefficients.

## 4. Full tensor Legendre coefficients

Let I_{ij}=E[W P_i(U)P_j(V)] for i,j≥0. Then the exact L² tensor expansion is

W(x,y)=Σ_{i,j≥0} (2i+1)(2j+1) I_{ij} P_i(x)P_j(y).

For real t>0 put

R_n(t)=∫_0^1 x^{t−1} P_n(x) dx=∏_{l=1}^n(t−l)/∏_{l=0}^n(t+l).

Proof: shifted Rodrigues P_n(x)=(1/n!) ∂_x^n[x^n(x−1)^n]. Integrating n times by parts for t>n gives the beta integral and the displayed product, then analyticity for Re t>0 extends the equality to t>0. Also R_n'(t)=∫ x^{t−1} log x P_n(x) dx by differentiation with local domination.

The geometric expansion of W and separation of x,y then give precisely

I_{ij}=−Σ_{k≥1} (R_i R_j)'(k).

Termwise integration is justified by |P_i(x)P_j(y)|≤1 on the square and integrable majorant W, or by dominated convergence of the geometric partial sums. The resulting numerical series is absolutely convergent since each rational R_n=O(1/t) and derivative O(t^-2) as t→∞.

To give a finite exact expression, for N=max(i,j) write the rational partial fraction expansion

R_i(t)R_j(t)=Σ_{l=0}^N [D_l/(t+l)² + E_l/(t+l)].

All D_l,E_l are rational, and Σ_l E_l=0 because R_iR_j=O(t^-2). For 0≤l≤min(i,j), the product of residues gives

D_l = (−1)^{i+j} binom(i,l) binom(i+l,l) binom(j,l) binom(j+l,l),

and D_l=0 otherwise. The E_l may be computed directly as the derivative at t=−l of (t+l)²R_i(t)R_j(t), which is analytic there. In fact the residue of R_n at −l is (−1)^{n−l} binom(n,l)binom(n+l,l), by canceling the factor t+l in the product. Differentiating partial fractions and summing k≥1 gives

I_{ij}=2ζ(3)Σ_l D_l − Σ_l [2D_l H_l^(3)+E_l H_l^(2)],

where H_l^(r)=Σ_{k=1}^l k^−r and H_0^(r)=0. The ζ(2) term vanished by Σ E_l=0. This completely specifies every mixed tensor coefficient by finite rational arithmetic and ζ(3). In particular, replacing ζ(3) by 6∫ x^−1 μ(dx) (book Theorem30.4) gives an exact relation of every coefficient to the Apéry measure; coefficient at (0,0) is 12∫x^−1 μ(dx)=2ζ(3).

For the diagonal the relation is stronger. Let A_n,B_n be Apéry denominators and numerators in the book (called v_n,u_n there), starting A_0=1,A_1=5,B_0=0,B_1=6. The classical Gutnik–Nesterenko representation (see Zudilin, *An elementary proof of Apéry’s theorem*, arXiv https://arxiv.org/pdf/math/0202159, Lemmas1–3 and equation4; also his 2003 zeta(4) paper Eq8) gives

−Σ_{k≥1}(R_n²)'(k)=2(A_n ζ(3)−B_n).

Indeed their expression satisfies the Apéry recurrence and takes initial values 2ζ(3),10ζ(3)−12, identifying it uniquely. This prior diagonal identity was already implicit in Beukers's classical proof; no new identity priority. The source book Theorem30.7, with its orthonormal Jacobi polynomials p_n, gives A_nζ(3)−B_n=6(−1)^n∫ p_n(x)x^−1 μ(dx). Consequently the exact diagonal Legendre coefficient is

I_nn=12(−1)^n∫ p_n(x)x^−1 μ(dx).

Thus the two orthogonal systems are directly linked on their diagonal projections, while all mixed coefficients are explicit affine forms in the zeroth inverse moment. For comparison, the Laguerre sequence has a_n=12∫x^−1 μ(dx)+Σ_{k=1}^n (-1)^k(k+2)binom(n,k)ζ(k+3); we make no claim to express the remaining zeta values themselves as simple moments of μ. In fact n→a_n is not P-recursive, in contrast to n→I_nn.

The familiar Beukers triple integral follows from W(x,y)=∫_0^1 [1−(1−xy)z]^−1 dz. This is an alternative representation of the same square coefficient; the source's control system is the square marginal. An arbitrary extra Legendre polynomial in z would define a different tensor problem and is not asserted here.

## 5. Exact ideal Legendre control-variate variance as degree increases

The source reports roughly geometric variance reduction for degrees up to six using estimated controls. We establish the population optimum for an unlimited exact tensor control family of rectangular degree ≤m. This is directly relevant to the source's Monte Carlo scope; no finite-sample fitted-regression accuracy claim.

Let Π_m denote L² orthogonal projection onto span{P_i(x)P_j(y):0≤i,j≤m}; includes constant. For unbiased estimation of E W based on independent samples at uniform pairs, subtracting any linear combination of nonconstant controls in this space yields variance minimized by choosing the exact population projection coefficients. Its per-sample variance is

V_m=||W−Π_m W||₂².

We prove V_m=2/(m+1)²+O((m+1)^−3), so ideal estimator W/2 has variance 1/[2(m+1)²]+O(m^-3), before dividing by sample count. Hence asymptotic degree decay is quadratic rather than geometric.

Write W=g+H with g=−log x−log y and H=h(xy), h(q)=−q log q/(1−q), continuously extended at q=1 by 1 and q=0 by 0. Both terms in L². For n≥1 the univariate projection coefficient inner product of −log x is −R_n'(1)=(-1)^n/[n(n+1)]: in R_n the factor (t−1) is simple, the remaining numerator at t=1 is (−1)^{n−1}(n−1)! and denominator (n+1)!. Its squared contribution in the normalized basis is (2n+1)/(n²(n+1)²)=1/n²−1/(n+1)². Summing n>m telescopes to 1/(m+1)². The two univariate residuals in g have mean zero and are orthogonal because x,y independent. Thus ||g−Π_mg||₂²=2/(m+1)² exactly.

For H use the Legendre differential operator L_x f=−∂_x[x(1−x)∂_x f] and analog L_y. On the interval 0<q≤1/2, |h'(q)|≤C(1+|log q|), |h''(q)|≤C/q, by elementary differentiation; both derivatives are bounded on [1/2,1] since the singularity at q=1 is removable analytically. Hence

|L_x H|≤ C[ y(1+|log x|+|log y|) + y]

and analogously in y, giving both L_x H,L_y H∈L². For each fixed y>0 integration by parts against P_i(x) is valid: x(1−x)H_x tends to zero at both endpoints, because x log x→0; H is bounded and x(1−x)P_i'(x) vanishes at endpoints as well. Thus (i(i+1)) times the coefficient of H equals that of L_xH, by the eigenvalue equation L_xP_i=i(i+1)P_i. Fubini is justified by the L² bounds. Parseval and union bound over i>m or j>m yield

||H−Π_m H||₂² ≤ [(m+1)(m+2)]^−2 (||L_x H||₂²+||L_y H||₂²)=O(m^−4).

Therefore ||W−Π_mW||₂² is the g residual square plus a cross product O(m^−3) and H residual O(m^−4), proving the assertion. Relative ideal variance reduction is V_m/Var(W)~2/[Var(W)(m+1)²]. The source's finite-degree table does not imply a theorem of geometric convergence, so this is an asymptotic correction to extrapolation, not an accusation that its numerical results are erroneous.

## 6. Prior and scope

The exact polynomial identities used here are standard; source diagonal Beukers/Gutnik and Apéry measure identity are prior, as are binomial-zeta transfer methods (Flajolet–Vepstas). Precise sources checked above. Preliminary searches for actual Laguerre Beukers coefficient/HCM, Polson–Sokolov Open30.3, finite zeta differences and tensor control residual found no matching source-specific non-P-recursiveness plus sharp control degree theorem; current repo keyword gate likewise no exact result. Priority remains provisional and this is not an externally approved manuscript. The deeper question of spectral/motivic relations beyond the explicit affine relation and the Gamma(2) Laguerre formula is not claimed resolved. No finite-sample estimation guarantees, no P-recursiveness assertion for arbitrary rescaling, and no pointwise boundary convergence claim.
