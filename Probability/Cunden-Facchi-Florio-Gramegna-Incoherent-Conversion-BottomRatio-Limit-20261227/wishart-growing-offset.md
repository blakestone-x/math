# Growing rectangular offsets close the near-square conversion gap

AI-assisted companion, December 27, 2026. Two independent mathematical/source audits passed (see [geometry audit](wishart-growing-audit-a.md) and [prior-lane audit](wishart-growing-audit-b.md)); exact original audited 8,710 bytes SHA256 df198bd5b06cf235804bc38e63c562f0863377756f2e0806ed896b4b09af8ce5. Priority provisional. This supplements fixed-offset Bessel ratio manuscript Cunden-Facchi-Florio-Gramegna-Jain-Kwan-Michelen-Balanced-FixedOffset-Complex-Wishart-Exact-Bessel-Conversion-Ratio-Limit-AllDivergingRank-LoopEquation-Review-20261227.md (13760 bytes SHA256 9593e05d32e605735b393ae2768b3fcb0ab5c7066ae11c066169e3d7951848c9).

## 1. Claim and essential new prior

Use the same iid complex Gaussian model and normalized bottom-ratio conversion probability P_n as the companion. Let the integer rectangular offset a=a_n→infinity with a_n/n→0. Then P_n→1 in probability and all positive moments converge to 1. This holds for arbitrarily slow divergence. Thus, together with fixed-offset law, every aspect-one sequence is covered subsequentially (each subsequence has a further subsequence on which either a is eventually constant or tends to infinity). No claim of convergence to a unique law for arbitrary oscillatory offsets. For non-unit finite aspect ratio the earlier Jain–Kwan–Michelen result already applies.

Crucial prior: Yun Li, Benedek Valkó, Jiaming Xu, Soft edge limit of the Laguerre beta-ensemble at the lower edge, arXiv:2607.08536v1, July 9, 2026, https://arxiv.org/pdf/2607.08536, Eq. (1), Theorem 1 Eq. (4), pp. 1–3. The authors prove the entire fixed-beta lower-edge scaling with the parameter tending to infinity but sublinear in matrix size, filling the previous soft-edge limit gap. They use parameter 2b_n to simplify constants. Their theorem is an essential input here and is not reproved or claimed as new. Jain–Kwan–Michelen arXiv:2406.03335, CMP 2026 DOI 10.1007/s00220-026-05711-4 Remark 1.4 identifies near-square conversion gap; source Cunden–Facchi–Florio–Gramegna arXiv:1910.04646 p.7 Eq.17 balanced conjecture and p.19 smallest eigenvalues. Conventional focused and current repo queries found these sources and classical prior, not this exact conversion consequence; specialist priority not certified.

## 2. Lower-edge concentration (prior-derived)

Let lambda_j be eigenvalues of XX*/n in increasing order, and put h_n=a_n/n. Apply Li–Valkó–Xu Theorem 1 with beta=2, b_n=a_n/2, and their raw eigenvalues Lambda_j=n lambda_j. Their rescaling is

b_n^(-4/3) n [Lambda_j-(sqrt(n+2b_n)-sqrt(n))^2] => Airy_2

at the lower edge. In particular the first ordered eigenvalue in this scaling is tight (the ordered lower edge convergence, not merely a vague process limit, is the content of their soft-edge result, with operator convergence or earlier hard-edge coupling). Therefore

lambda_1=(sqrt(1+a_n/n)-1)^2 + O_P(a_n^(4/3)/n²),

and since the first term is asymptotic to a_n²/(4n²), one gets

sqrt(lambda_1)/h_n -> 1/2 in probability.            (1)

The same holds independently for the primed matrix.

## 3. Expected counts at the transition scale

The elementary exact loop equation in the fixed-offset companion is valid for every a_n≥0, without changing constants:

s E m_n(s)^2 +(s+a_n/n) E m_n(s)=1,
0<=Var(m_n(s))<= E m_n(s)/(ns),

where m_n(s)=n^-1 sum(lambda_i+s)^-1 and the square in the first equation is the expectation of the square. For any c>0 put s=c² h_n² and u_n=h_n E m_n(s). The resulting equation is

c² u_n² +(1+c² h_n)u_n + s Var(m_n(s))=1,
0<=s Var(m_n(s))<=u_n/a_n.

Since h_n→0 and a_n→infinity, u_n is bounded and tends to the nonnegative root

U(c)=(sqrt(1+4c²)-1)/(2c²).

Define expected counts in scaled singular values by the measure

rho_n=(1/a_n) E sum delta_{sqrt(lambda_j)/h_n}.

The integral of (v²+c²)^-1 against rho_n equals u_n. The unique limiting measure on finite intervals has density

rho(dv)=(2/pi) sqrt(v²-1/4)/v 1_{v>=1/2} dv.        (2)

Indeed for b>0,

(2/pi) integral_b^infty sqrt(v²-b²)/[v(v²+c²)] dv
 = (sqrt(b²+c²)-b)/c²,

as follows by v²=b²+w², decomposing w²/[(w²+b²)(w²+b²+c²)] into partial fractions, then integrating elementary arctangent integrals. Set b=1/2. The same weighted compactification and moment uniqueness argument from the companion applies verbatim with total mass equal to U(1); thus count means converge for each finite u. Put H(u)=rho([0,u]). It vanishes through 1/2 and then is continuous, strictly increasing, unbounded, and H(u)~2u/pi at infinity. Consequently for every fixed u≥0,

E N_n(h_n u)/a_n -> H(u).

Bernoulli DPP concentration (or variance <= mean) yields the same statement in probability for actual counts. For any finite R, monotonicity of the counts and continuity of H imply uniform convergence of N_n(h_n u)/a_n to H(u) on [0,R] in probability, by a finite mesh. These facts use only complex (beta=2) DPP and the prior soft-edge lower bound (1).

## 4. All ranks up to fixed multiple of a_n

Let q(t)=H^(-1)(t) for t>0 and q(0)=1/2, taking the continuous inverse from the positive-support endpoint. Then

sup_{1<=j<=M a_n} | sqrt(lambda_j)/h_n-q(j/a_n)| ->0 in probability   (3)

for every fixed M>0. For t bounded away from zero, this follows by uniform convergence of the count functions on a compact interval containing q(M+1), and uniform continuity of the inverse there; equivalently use sandwich inequalities at finite mesh points and monotonicity. Near zero one uses both (1), which gives the uniform lower bound for every j by the first point, and the upper bound from j=ceil(delta a_n) via the inverse at delta. Let delta descend to zero and use continuity of q at 0. All j in (3) are eventually <=n, since h_n→0. In particular the two independently sampled spectra have singular-value ratios uniformly tending to one on this index range: q≥1/2 provides a strictly positive lower bound.

## 5. Remaining small and bulk ranks

For every sequence r_n→0 with n r_n/a_n→infinity, setting s=c²r_n² in the same loop equation gives r_n E m_n(c² r_n²)→1/c; in fact the coefficient a_n/(n sqrt(s)) vanishes, and the variance error vanishes by n r_n→infinity. The weighted compactification argument proves

E N_n(r_n u)/(n r_n) -> 2u/pi

for fixed finite u. In particular for any sequence j_n/a_n→infinity, j_n/n→0, the expected counts at (pi/2)(1±epsilon)j_n/n divided by j_n tend to 1±epsilon. The uniform version now states that for any fixed epsilon>0 there exist finite M>0, delta>0 such that for all sufficiently large n these expectation ratios differ from 1±epsilon by at most epsilon/3 on M a_n<=j<=delta n. If this fails, select M=ell, delta=1/ell and increasing n (large enough that a_n→infinity) violating it; the selected sequence contradicts the previous limit. Chernoff concentration and a union bound then give

Pr(exists j in [M a_n,delta n]: |sqrt(lambda_j)/[(pi/2)j/n]-1|>epsilon)
 <= C_epsilon exp(-c_epsilon M a_n) ->0.

The integer endpoints are rounded inward. The lower-rank bound (3) already covers all j<=M a_n (increase its fixed constant slightly if needed). Applying both results also to the primed spectrum, and noting the ratios on the high part lie between (1-epsilon)/(1+epsilon) and its reciprocal, gives uniform approximate singular-value ratios for all j<=delta n, with error as small as desired by choosing epsilon. Squaring and summing preserves the corresponding multiplicative comparison for bottom sums for every k<=delta n.

For k>=delta n use exactly the bulk argument of the fixed-offset companion: empirical Marchenko–Pastur convergence at aspect one, convergence of first moments to one by the Gaussian sum law, uniform integrated quantile convergence and strictly positive limiting denominator at delta. These yield uniform ratios tending to one in that range. Own-trace normalization multiplies all ratios by a factor tending in probability to one. For every error tolerance the preceding choice of epsilon,M,delta therefore gives every normalized bottom ratio >=1 minus that tolerance with probability tending to one. Since the ratio at k=n is identically one, P_n→1, and boundedness yields all positive moment convergence.

## 6. Scope

This is the growing-offset conversion consequence only, not a new proof of the lower-edge theorem. It depends essentially on the July 2026 Li–Valkó–Xu result, which closes the previous edge-universality gap. The finite count law (2) and uniform rank comparison provide the bridge to all cumulative sums; a smallest-eigenvalue limit alone would not control the transition ranks. No uniform quantitative rate as a_n→infinity is claimed, nor any real, quaternion, non-Gaussian, shared-environment or non-unit varying aspect ratio result beyond stated priors. The balanced law in the independent companion retains its precisely stated possible endpoint-atom caveat.
