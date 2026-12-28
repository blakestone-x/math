# The three-halves upper growth exponent for discrete unpivoted LU

Internally audited upper-bound proof, 2026-12-28; two independent mathematical/source audits and director check passed. The matching lower theorem is supplied separately. No exact-law claim.

## 1. Source and precise improvement

S. Orellana Mateo, J. Urschel, N. West, *LU Factorization of Discrete Random Matrices*, arXiv:2608.08998v1, 10 August 2026, https://arxiv.org/html/2608.08998. Theorem1.1 proves polynomial growth bounded by n^(5/2+δ) with constant positive probability for every fixed nondegenerate finitely supported real iid law. Immediately afterward the authors predict exponent 3/2 based on experiments for continuous and discrete matrices. Their Corollary1.2 gives a positive lower bound uniform in n for strong nonsingularity. The separate numerical-threshold Open Problem1.5 about Bernoulli(1/2) is not addressed. October 2026 J. Urschel, *On the Growth Factor of Random Matrices*, arXiv:2610.06785v1, https://arxiv.org/html/2610.06785, Theorem1.3, already characterizes the exact Gaussian limit n^-3/2 growth(G) as inverse exponential of rate 2/(3√π). That much stronger Gaussian result is prior; the current proof addresses the source's discrete iid finite-support class only and provides an upper bound.

Let A_n be n×n with iid entries ξ of a fixed finite real support, nondegenerate. Let E_n be the event that all strict leading principal minors of orders 1,...,n-1 are nonzero (the source distinguishes LU existence from strong nonsingularity, which also requires the final n×n determinant nonzero). On E_n, let A_n=L_n U_n be the unique unpivoted LU with L lower unitriangular and U upper triangular (the final pivot may be zero). Use the source convention
G_n=max{||L_n||_max, ||U_n||_max/||A_n||_max}.
The exact-arithmetic growth factor is meant, as in source. Then
G_n 1_{E_n}=O_P(n^{3/2} √log(n+1)),
where G_n 1_{E_n} means G_n on E_n and zero otherwise. In particular for every ε>0,
P(E_n and G_n>n^{3/2+ε})→0.
The same holds for the event of strong nonsingularity. Since source Corollary1.2 ensures a positive uniform probability of that event, the above is also a conditionally high-probability statement on LU existence or strong nonsingularity. This improves the source's exponent 5/2+δ to the predicted 3/2+δ as an upper exponent in every original finite-support iid case, including arbitrary nonzero mean. No matching lower discrete exponent, exact inverse-exponential distribution, uniformity over changing entry law, pivoted LU, or numerical floating-point error validation is claimed.

Mandatory nearby prior: John Urschel (sole author), *On the Growth Factor of Random Matrices*, arXiv:2610.06785v1, October 5, 2026, https://arxiv.org/html/2610.06785v1. Theorem 1.2 obtains the same upper order n^{3/2}√log(en) for a fixed invertible matrix left-preconditioned by a Haar orthogonal matrix. Theorem 1.3 gives the exact inverse-exponential limiting law of the actual Gaussian unpivoted growth factor normalized by n^{3/2}. Both results are prior, for distinct ensembles; neither is the present discrete iid theorem.

## 2. Uniform inverse Hilbert–Schmidt tail including nonzero mean

Write B_k for the leading k×k block and μ=Eξ, σ²=Var ξ>0. Centered block X_k=B_k−μ 11^T has iid centered bounded entries. Constants below may depend on the fixed ξ, as in source. List singular values in increasing order s_1≤...≤s_k.

Input 1: the original paper's Corollary2.6 (directly from V. Jain, A. Sah, M. Sawhney, *Singularity of discrete random matrices*, Theorem1.4) states for all sufficiently large k and all t≥0,
P(s_1(B_k)≤t/√k)≤C t+γ^k
for some fixed γ∈(0,1). This holds with arbitrary nonzero mean, and we include singular events in this inequality.

Input 2: M. Rudelson, R. Vershynin, *The smallest singular value of a random rectangular matrix*, arXiv0802.3956v4, Theorem1.1 (https://arxiv.org/html/0802.3956), gives for an N×m centered unit-variance iid subGaussian matrix (m≤N), all t≥0,
P(s_min≤t(√N−√(m−1)))≤(C t)^{N−m+1}+e^{-cN}.
Their constants depend only on subGaussian parameter. Apply to the first k-j+1 columns of X_k/σ. The smallest singular value of that column submatrix is a lower bound for s_j(X_k) by min-max interlacing of the principal submatrix of X_k^T X_k. Also √k−√(k-j)=j/(√k+√(k-j))≥j/(2√k). Thus, for every j≥1 and x≥1,
P(s_j(X_k)< j/(x√k)) ≤ (C'/x)^j+e^{-ck}
(after absorbing σ and constants).

A rank-one perturbation shifts singular values by at most one index interlacing: for j≥2, s_j(B_k)≥s_{j-1}(X_k). This follows from restricting min-max subspaces to the kernel of rank-one difference, or standard singular value rank inequality. Consequently on the intersection of
s_1(B_k)≥1/(x√k), s_{j-1}(X_k)≥(j-1)/(x√k) for j=2,...,k,
we have
||B_k^{-1}||_HS²=Σ_j s_j(B_k)^(-2) ≤ x² k (1+Σ_{l≥1}l^-2) ≤ C x² k.
Union bound using Input1 and the geometric sum Σ_{j≥1}(C'/x)^j yields for x≥2C',
P(B_k singular or ||B_k^-1||_HS > C_0 x√k) ≤ C_1/x + C_2 k e^{-c_2 k}.
With modified constants this implies, for t>0,
P(B_k invertible and S_k=||B_k^-1||_HS>t) ≤ min(1,C√k/t)+C k e^{-ck}.
The singular event need not be included in the conditional estimates below. Finite small k are treated separately using finite support.

We also need directional bounds on the mean vector. If μ=0 all mean-dependent terms below disappear, and no angle estimate is necessary. Suppose μ≠0. The standard centered iid bounded subGaussian norm estimate gives ||X_k||op≤C√k except with probability at most 2e^{-ck}; for completeness it follows by 1/4-net union bound over two unit spheres, using Hoeffding on each fixed unit bilinear form. Let e=1/√k times all-ones unit vector, and write B_k=μ k ee^T+X_k. Its top singular value λ≥|μ|k−C√k≥|μ|k/2 for large k. Its second-largest singular value ≤||X_k||op by rank-one interlacing, so the top singular value is simple on this event eventually. Let u,v denote associated left and right unit singular vectors, B_k v=λu and B_k^T u=λv. Project to e^⊥:
||(I-ee^T)u||≤||X_k||op/λ=O_ξ(k^-1/2),
and same for v. Hence ||(I-uu^T)1|| and ||(I-vv^T)1|| are bounded by a constant depending only on ξ. This follows by ||(I-ee^T)u||²=1-|<e,u>|²=||(I-uu^T)e||². On invertibility, decompose
B_k^-1= λ^-1 v u^T + C_k,
where C_k maps u^⊥ to v^⊥, with ||C_k||op≤S_k. It follows explicitly that
||B_k^-1 1|| ≤ √k/λ + C_ξ S_k,
||1^T B_k^-1|| ≤ √k/λ + C_ξ S_k,
|1^T B_k^-1 1| ≤ k/λ + C_ξ² S_k.
In particular all quantities are ≤C_ξ (1+S_k); the last crucial bilinear bound uses BOTH projections, not just one. No uniformity as μ tends to zero is claimed: for fixed nonzero μ the largeness requirement on k is finite and small k can be handled separately. Let H_k be this good centered norm event when μ≠0 and the sure event when μ=0.

## 3. Conditional product estimates and a useful integrated tail

For a row r of k iid entries ξ independent of B_k, write r=r_0+μ1^T with r_0 centered. On H_k and invertibility, define
Y_k(r)=1+||r B_k^-1|| + |r B_k^-1 1| 
if μ≠0, and Y_k(r)=1+||r B_k^-1|| if μ=0.
By independence and covariance σ² I,
E(||r_0 B_k^-1||² |B_k)=σ² S_k²,
E(|r_0 B_k^-1 1|² |B_k)=σ²||B_k^-1 1||²
for the nonzero-mean case. The deterministic mean terms are bounded by Section2. Thus
E(Y_k(r)² |B_k)≤C_ξ (1+S_k)².
Conditional Markov yields
P(Y_k(r)>t, H_k, B_k invertible)≤E[1_{H_k,B_k inv} min(1,C (1+S_k)²/t²)].
For t≥C√k, integrate the inverse tail of Section2:
E min(1,(S/t)²)=∫_0^1 P(S>t√u)du ≤∫_0^1 min(1,C√k/(t√u))du+Ck e^-ck ≤ C'√k/t+Ck e^-ck,
where S is set to zero on singularity and constants can be enlarged for 1+S. Thus
P(Y_k(r)>t, H_k, B_k invertible) ≤ C√k/t+Ck e^-ck.
This is stronger than using a worst-case row norm √k or simply maximizing all conditional row factors by an extra power of n. The tail bound uses no independence among different B_k.

Now for any η>0 and any fixed K exceeding all small-size requirements, union over K≤k<n with threshold t=M n^{3/2} gives
P(exists such k with B_k invertible and [S_k>t or (H_k and Y_k(r_{k+1})>t) or H_k^c]) ≤ C/M + C Σ_{k≥K} k e^-ck.
Here r_{k+1}=A_{k+1,[k]} is independent of B_k for each k; the union bound needs no joint independence. Choose K sufficiently large and M sufficiently large to make RHS<η. For k<K, finite support implies finitely many possible matrices; when invertible their inverse HS norms are bounded by a deterministic constant depending on ξ,K, and row norms/mean evaluations likewise bounded. Those constants are eventually below t for fixed K,M. Thus on E_n the simultaneous maximum of all S_k and all Y_k(r_{k+1}) is O_P(n^{3/2}), and on E_n and this high-probability good event all H_k hold for k≥K. We can let η→0 as usual for O_P. This directly handles potential singular small matrices: E_n already excludes them.

## 4. LU entries: conditional subGaussian projections

The source Lemma2.7 gives the exact formulas on E_n:
L_{ij}=A_{i,[j]} B_j^-1 e_j for i>j, L_{jj}=1;
U_{ij}=A_{ij}−A_{i,[i−1]} B_{i−1}^-1 A_{[i−1],j} for j≥i>1, U_{1j}=A_{1j}.
Here e_j is the last standard coordinate vector in dimension j. These formulas hold even when the final n×n matrix is singular because strict leading minors suffice.

For L, condition on B_j. The row A_{i,[j]} is independent of B_j for i>j, and its centered projection onto B_j^-1 e_j is subGaussian with scale C||B_j^-1 e_j||≤C S_j. The mean term μ1^T B_j^-1 e_j is zero for centered law and in the nonzero-mean case bounded by C(1+S_j) on H_j. Hoeffding or standard subGaussian projection bound gives probability ≤2n^{-5} for exceeding C_ξ √log(n+1) (1+S_j), on H_j and B_j invertible, for suitable C. For j<K use direct finite-support boundedness of all possible row projections when B_j invertible or adjust C_K. Union over ≤n² entries gives an error o(1). The event in Section3 therefore yields ||L||max = O_P(n^{3/2}√log(n+1)) on E_n.

For U row i=k+1, set q=(-r_{k+1} B_k^-1,1), a row of length k+1. Condition on B_k and r_{k+1}. For each j≥i, the column A_{[i],j} is independent of these conditioned entries (all its column indices exceed k), even at j=i. Then U_{ij}=q A_{[i],j}, whose centered part is a subGaussian projection at scale C||q||≤C Y_k(r_{k+1}). Its mean μ q1=μ(1-r_{k+1}B_k^-1 1) is automatically zero when μ=0; otherwise its absolute value is ≤C Y_k. Therefore for each such (i,j) the conditional probability of an absolute value larger than C_ξ √log(n+1)Y_k(r_{k+1}) is ≤2n^-5, whenever B_k is invertible. This does not condition on the strong-nonsingularity event; independence would not generally survive that conditioning. Rather, bound the ordinary bad event including the invertible-block check, and intersect with E_n afterwards. The n² union bound, source formula and Section3 give ||U||max = O_P(n^{3/2}√log(n+1)) on E_n. The first row boundedness is immediate.

On E_n with n≥2, A_{11}≠0. Since ξ has finite support with at least one nonzero value, the minimum positive magnitude of its support is positive, so ||A||max is bounded away from zero. Dividing the U bound by that denominator proves the claimed G_n 1_E_n estimate. Conditional statements on E_n and strong nonsingularity follow from source positive lower bound and the unconditional exceptional-event estimate. No overlooked possibility of zero denominator on E_n.

## 5. Prior gate and status

Direct current source arXiv2608.08998v1 checked, Theorem1.1 and explicit exponent prediction lines80–86; source Corollary2.6 and block formulas lines219–254. October2026 same-author arXiv2610.06785v1 checked directly, Theorem1.3 exact Gaussian inverse-exponential limit, and explicitly cites the earlier discrete result while analyzing Gaussian/Haar ensembles, not the present discrete theorem. Prior random-matrix estimates (Jain–Sah–Sawhney, Rudelson–Vershynin) and earlier Gaussian analyses Yeung–Chan and Sankar–Spielman–Teng are credited; the present refinement is their application to unpivoted random discrete LU via inverse HS rather than crude spectral-norm deterministic multiplication, conditional row/column estimates and rank-one mean geometry. Exact repository search 2608.08998 and author original title returned zero; current observed main earlier same session 2821d4df4d963d9f54128e82d48503f01b088591. Direct live World Research State catalog (13,537 papers) exact 2608.08998 zero, broader LU factorization four unrelated titles. Direct live Project Diderot library (326 papers) search LU factorization yielded unrelated factorization works only. Focused specialist web and current source queries no exact discrete 3/2 upper found. Priority remains provisional.

The theorem provides an upper exponent only. An independent lower bound requires rare lower small-ball and dependence control and is not part of this manuscript. The separate source Open Problem1.5 explicit constant 0.5% remains unaddressed. Auditors should independently verify the singular-value interlacing directions, applicability to arbitrary fixed nonzero mean, integrated weak-L1 tail, source strict-leading condition, and independence before (not after) conditioning on E_n.
