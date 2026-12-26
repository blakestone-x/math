# Sparse maximum-likelihood out-of-sample spectral estimation: oracle efficiency down to polylogarithmic degrees

Research companion to the dense resolution of Levin–Roosta–Tang–Mahoney–Priebe's maximum-likelihood ASE out-of-sample asymptotic normality conjecture. Not a second open-problem count. Independently internally audited. Primary prior checked below.

## Theorem and exact model

Fix d and iid unscaled latent positions X_i in R^d with compact support K, positive definite Delta=E[XX^T], and eta>0 such that eta<x^Ty<1−eta on K×K. A fixed OOS position w satisfies eta<x^Tw<1−eta for every x in K. Write p_i=X_i^T w. Let known sparsity 0<rho_n<=1 tend to rho_0 in [0,1]; require n rho_n / (log n)^(4c) -> infinity for the universal c>1 in Rubin-Delanchy et al.'s uniform spectral consistency theorem (see below). Given X, draw independent Bernoulli(rho_n X_i^T X_j) in-sample graph edges for i<j, with A_ii=0. Given X and independently of A draw independent Bernoulli(rho_n p_i) OOS indicators a_i.

Let Xhat be the unscaled top-d adjacency spectral embedding (usual square-root eigenvalue convention). The normalized estimate is Zhat=Xhat/sqrt(rho_n). Let Q be the orthogonal Procrustes alignment and Y=Zhat Q^T, so ||Y−X||_F minimized. The estimator in the original normalized embedding frame maximizes
    ell(v)=sum_i [a_i log(rho_n Zhat_i^T v)+(1−a_i)log(1−rho_n Zhat_i^T v)]
subject to epsilon<=Zhat_i^T v<=1−epsilon for fixed 0<epsilon<eta. Denote its alignment uhat=Q what. This extends the exact dense source Eq9, with the constraints imposed on the unscaled latent products (not on their shrinking probabilities). The known rho_n is a model choice, not estimated here. When rho_n=1 the estimator is exactly the dense original.

Define I_r(w)=E[XX^T/(p(1−rp))], p=X^T w, for 0<=r<=1. These matrices are uniformly positive definite.

Then with probability tending to one the optimizer exists, is unique and interior, and
    sqrt(n rho_n)(uhat−w)
       = I_{rho_0}(w)^(-1) / sqrt(n rho_n) *
         sum_i X_i(a_i−rho_n p_i)/(p_i(1−rho_n p_i)) + o_P(1).
In particular it converges to N(0,I_{rho_0}(w)^(-1)). The infeasible oracle estimator using the actual X_i with the same objective and constraints has the identical first-order linear representation, so their discrepancy is o_P((n rho_n)^(-1/2)). Joint fixed-finite OOS positions, mixed law for iid OOS positions, and an information estimator and chi-square pivot also hold as below.

In particular for rho_n->0, the limiting information is E[XX^T/(X^T w)], and the oracle-efficient accuracy is inverse square root of the effective sample size n rho_n, not inverse square root of n. The theorem applies even when n rho_n grows only as a sufficiently large power of log n.

## 1. Spectral input and Procrustes expansion

Put rho=rho_n, S=X^T X, W=A−rho XX^T, D=W/rho. All O_P orders below refer to n→inf. The bounded deterministic diagonal of W is −rho||X_i||². Conditional on X, its centered off-diagonal upper triangular entries are bounded by 1 and have variances <=rho. The bounded-entry spectral norm estimate of Bandeira–van Handel, Ann. Probab.44(2016), 2479–2506, Cor.3.6 (arXiv1408.6185, p15; or Cor.3.12 and Remark3.13), gives
    ||W||=O_P(sqrt(n rho)+sqrt(log n))=O_P(sqrt(n rho)).
For the nonsymmetric-in-law Bernoulli entries, apply the symmetric estimate to W0−W0' where W0 excludes the diagonal and W0' is an independent conditional copy: Jensen for the norm bounds E(||W0|| | X) by E(||W0−W0'|| | X). The symmetric difference variances are <=2rho and absolute entries <=1; Cor.3.6 with alpha fixed yields the bound uniformly in X, and Markov gives the claimed O_P. The diagonal has norm <=rho.

By LLN S has eigenvalues of order n. The spectral signal A/rho=XX^T+D has perturbation ||D||=O_P(sqrt(n/rho))=o_P(n). Its top d eigenvalues are positive and separated, and the Gram truncation error has rank <=2d, Frobenius O_P(sqrt(n/rho)). Write H=S^(1/2), U=XH^(-1). Projecting the spectral identity onto U-perp, as in the dense argument, bounds
    ||(I−UU^T)Zhat||_F
       <= ||D|| ||Zhat||_F ||(Zhat^T Zhat)^(-1)||
       =O_P(rho^(-1/2)).
For the in-span factor B=U^T Zhat, ||BB^T−H²||_F=O_P(sqrt(n/rho)). Both square roots have eigenvalues of order sqrt(n); the Sylvester inverse for their difference gives ||(BB^T)^(1/2)−H||_F=O_P(rho^(-1/2)). Polar alignment of B gives a trial alignment of Zhat with the same Frobenius error, hence by optimality
    E=Y−X, ||E||_F=O_P(rho^(-1/2)).
Since this is o_P(sqrt(n)), X^T Y is full rank with high probability and the optimal Procrustes choice ensures C=X^T E=E^T X symmetric.

The eigen-embedding identity (XX^T+D)Y=Y(Y^T Y) gives, by direct expansion,
    DX+DE=ES+XC+XE^T E+E(2C+E^TE),
    CS+SC=X^TDX+X^TDE−2C²−(S+C)E^TE.
Initially ||C||_F=O_P(sqrt(n/rho)). Entries of X^TDX have centered off-diagonal sums of variance O(n²/rho) conditional on X, because W has variance O(rho) and D=W/rho; the diagonal contribution is O(n). Thus ||X^TDX||_F=O_P(n/sqrt(rho))=O_P(n/rho). Every other right-hand term in the second equation is O_P(n/rho) by the Frobenius/operator bounds above. Since S has min eigenvalue order n, the Sylvester inverse yields
    ||C||_F=O_P(1/rho).
Substituting into the first identity and dividing on the right by S gives
    E = (1/rho) W X S^(-1)+R_n,
    ||R_n||_F=O_P(1/(sqrt(n) rho)).                           (1)
For completeness each of DE,XC,XE^TE is O_P(sqrt(n)/rho) in F norm, and E(2C+E^TE) is O_P(rho^(-3/2)) = O_P(sqrt(n)/rho) because n rho→inf. This exact-order Frobenius expansion is what allows the sparse OOS score bias to remain bounded.

We also need uniform row consistency, which may not follow from (1) alone in the polylog regime. For any positive limit rho_0, rho is bounded below eventually, so ||R_n||_F=O_P(n^(-1/2)) in (1); conditional Hoeffding and a union bound give max_i|| (WX)_i ||=O_P(sqrt(n log n)), hence max_i||E_i||=O_P(sqrt(log n/n)) directly. For rho_n→0, we invoke Rubin-Delanchy, Cape, Tang and Priebe, "A statistical interpretation of spectral embedding: the generalised random dot product graph," JRSS B 84 (2022), DOI10.1111/rssb.12509, Theorem 1 of the published version / Theorem 3 on p10 of current arXiv1709.05506. The primary PDF formula was visually checked: there exists universal c>1 such that n rho=omega(log^(4c) n) implies the maximum row error between the ASE and the latent positions sqrt(rho) X after their (indefinite-)orthogonal transformation is O_P(log^c n/sqrt(n)). In PSD signature (d,0), this transformation is an ordinary orthogonal matrix. Their assumptions are iid scaled latent positions, fixed rank chosen with full Delta, exactly as here (our strict margin is stronger). After dividing by sqrt(rho) this gives an alignment Y' of Zhat satisfying
    max_i ||Y'_i−X_i||=O_P(log^c n/sqrt(n rho))=o_P(1).
This uniform result also applies to our Frobenius-minimal Procrustes alignment: write Y=Y' O with orthogonal O, define delta'=max_i||Y'_i−X_i||, and use
    sigma_min(X)||O−I||_F
       <= ||X O−X||_F
       <= ||Y−X||_F + ||(Y'−X)O||_F
       <= 2 sqrt(n) delta'.
Thus ||O−I||_F=O_P(delta') and bounded X_i gives max_i||Y_i−X_i||=O_P(delta')=o_P(1). This check avoids imposing an unproved entrywise bound on the particular Procrustes alignment. For positive rho_0 the direct argument above replaces this cited result. The original dense proof likewise did not require it.

## 2. Sparse score cancellation

Set q_i=Y_i^T w and h_r(t)=1/[t(1−rt)] for 0<=r<=1. Uniform row consistency and the strict margin imply that, with probability tending to one, q_i and p_i lie in a fixed compact interval strictly inside [epsilon,1−epsilon]. There h_r and its needed derivatives are uniformly bounded for every r in [0,1].

The true and plug-in scores are
    G_X(w)=sum_i X_i h_rho(p_i)(a_i−rho p_i),
    G_Y(w)=sum_i Y_i h_rho(q_i)(a_i−rho q_i).
Their difference is
    sum_i [Y_i h_rho(q_i)−X_i h_rho(p_i)](a_i−rho p_i)
        −rho sum_i Y_i h_rho(q_i)(q_i−p_i).                  (2)
Conditional on X,A the first term is centered with independent contributions, and total conditional variance at most C rho||E||_F²=O_P(1), since Var(a_i|X,A)<=rho. Hence it is O_P(1) by conditional Chebyshev (first restrict to an event bounding the random conditional variance). Replacing Y_i h_rho(q_i) by X_i h_rho(p_i) in the second term adds magnitude <=C rho||E||_F²=O_P(1).

A coordinate of the remaining term is rho v^T E w, v_i=X_{ik}h_rho(p_i). The bounded weights v depend only on X and rho. Inserting (1), the residual part has magnitude <=rho||v||||R_n||_F||w||=O_P(1). For the noise part v^T W X S^(-1)w, let t=XS^(-1)w. Then ||v||²=O(n), ||t||²=O(1/n), and its conditional centered off-diagonal variance <=2rho||v||²||t||²=O(rho). Its diagonal is bounded by rho||v||||t||=O(rho). Hence the noise part is O_P(sqrt(rho)), in particular O_P(1). Therefore
    G_Y(w)−G_X(w)=O_P(1).                                    (3)
This is true even if rho is almost of order 1/n up to polylog factors. Unlike using rowwise consistency alone, the Frobenius expansion does not lose a divergent power of rho.

Each summand of G_X(w) is independent and has mean zero unconditionally (the pairs (X_i,a_i) within each n are iid); its covariance is rho I_rho(w). Summands are uniformly bounded. Since n rho→inf, the triangular-array Lindeberg condition is automatic after normalization sqrt(n rho); dominated convergence gives I_rho(w)→I_{rho_0}(w). Thus G_X(w)/sqrt(n rho)→N(0,I_{rho_0}(w)), and (3) transfers this to G_Y.

## 3. Actual sparse optimizer and curvature

The feasible set is nonempty with probability tending to one by uniform row consistency at w. Also Y^T Y/n→Delta because ||E||_F=O_P(rho^(-1/2))=o_P(sqrt(n)); thus Y has full column rank and the feasible set is compact as in the dense proof. The objective is continuous on it.

The negative Hessian on the feasible set is
    H_Y(v)=sum_i Y_iY_i^T [
             a_i/(Y_i^T v)^2 +
             rho²(1−a_i)/(1−rho Y_i^T v)^2 ].
For the sparse graph it is not enough to use the dense curvature bound by Y^TY; instead,
    H_Y(v) >= sum_i a_i Y_iY_i^T
uniformly on the feasible set, since Y_i^T v<=1−epsilon<1. Put Aplus=sum_i a_i X_iX_i^T. The independent summands have expectation rho E[pXX^T], entrywise variance O(rho) and bounded size. Consequently Aplus/(n rho)→J=E[pXX^T] in probability by Chebyshev. J is positive definite since p>=eta. Also sum_i a_i/(n rho)=O_P(1) by the same argument. Uniform row consistency controls
    ||sum_i a_i(Y_iY_i^T−X_iX_i^T)||/(n rho)
        <= C max_i||E_i|| (sum_i a_i)/(n rho) = o_P(1).
Thus H_Y(v)>=c n rho I_d for every feasible v with probability tending to one. This gives strict concavity, unique optimizer, and Taylor plus optimality at w implies
    ||uhat−w||<=2||G_Y(w)||/(c n rho)=O_P((n rho)^(-1/2)).
The fixed constraint margin at w and uniformly bounded Y_i imply interiority of uhat with probability tending to one. Its exact gradient equation is therefore available.

The oracle negative Hessian H_X(w) is a sum of bounded independent random matrices. Each summand has conditional expectation
    rho X_iX_i^T/[p_i(1−rho p_i)]
and each entry variance O(rho), because its positive-edge term is bounded times a_i and absent-edge term is bounded times rho². Therefore H_X(w)/(n rho)→I_{rho_0}(w) in probability. On the good margin event, the derivatives in each summand of the Hessian with respect to its row and to v are bounded by C(a_i+rho²) uniformly over the segment from w to uhat. Since
    sum_i (a_i+rho²)/(n rho)=O_P(1),
uniform row consistency and consistency of uhat prove
    sup_{0<=t<=1} ||H_Y(w+t(uhat−w))−H_X(w)||/(n rho)=o_P(1).
The average normalized Hessian along the segment converges to I_{rho_0}(w). Solving the exact score identity and using (3) gives the stated asymptotic linear representation and Gaussian covariance. With E=0 the same proof gives the identical oracle representation, establishing equivalence on the same data.

For finitely many OOS vertices with conditionally independent new-edge vectors given X, use the same uniform estimates and intersect their high probability events. Their vertically stacked oracle score summands have zero off-diagonal covariance blocks conditional on the latent X_i, so the joint triangular-array CLT is block diagonal. If positions themselves are iid F independent of the in-sample graph, integrate the conditional conclusions against them by bounded convergence.

A feasible information estimator for the normalized covariance is
    Ihat=(1/n)sum_i Y_iY_i^T/[(Y_i^T uhat)(1−rho Y_i^T uhat)].
Uniform consistency and LLN give Ihat→I_{rho_0}(w), and the pivot
    n rho (uhat−w)^T Ihat (uhat−w) -> chi-square_d
follows by Slutsky. The same covariance matrix can be represented in the observed embedding coordinates by orthogonal conjugation.

## 4. Prior and scope

Levin et al. ICML2018 PMLR80 and expanded JMLR22 (2021) Eq9, Thm8 and §4.1 provide the original dense OOS ML estimator and conjecture. The sparse extension above imposes the margin on the normalized inner products and assumes rho known. This is not the literal dense probability constraint when rho→0. We do not assert the source itself conjectured this precise sparse extension.

The cited standard spectral inputs are Bandeira–van Handel arXiv1408.6185 / Ann. Probab.44 (2016) and Rubin-Delanchy et al arXiv1709.05506 / JRSS B84 (2022). The latter proves rowwise consistency and in-sample ASE CLT, not the OOS constrained ML CLT. A particularly close related prior is Fangzheng Xie and Yanxun Xu, Efficient Estimation for Random Dot Product Graphs via a One-Step Procedure, arXiv1910.04333, JASA118 (2023)651–664, DOI10.1080/01621459.2021.1948419. Their one-step estimator for all vertices uses the adjacency matrix including the vertex under estimation and obtains an efficient Fisher covariance; it is an in-sample one-step update, not the exact constrained out-of-sample maximum-likelihood estimator using an independently fitted embedding. Their paper on optimal Bayesian RDPG estimation (arXiv1904.12070, Biometrika107 (2020)875–889) addresses global minimax efficiency, also distinct. We do not claim a first Fisher-efficient graph embedding in general.

Conventional exact-title/ML out-of-sample sparse RDPG asymptotic normality searches on December 26, 2026 returned the source papers and these in-sample methods, not a matching complete proof for the constrained OOS ML estimator. Priority remains provisional, and no external review or formalization has been claimed. No theorem is claimed for unknown rho, growing d, ultra-sparse fixed-degree graphs, latent probability boundary, indefinite inner product, adversarial OOS links, or use of joint OOS edges.

