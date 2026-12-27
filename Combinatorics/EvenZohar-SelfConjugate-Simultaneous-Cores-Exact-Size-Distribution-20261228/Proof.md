# Uniform self-conjugate simultaneous core partitions: exact half-Cramér–von Mises law and all fixed-index regimes

Independently internally audited proof, 28 December 2026. Primary prior Chaim Even-Zohar, *Sizes of simultaneous core partitions*, arXiv:2003.13671v2 https://arxiv.org/pdf/2003.13671, JCTA185 (2022), 105536: Theorem0.1 establishes Watson U² limit for ordinary uniform (s,t)-cores for all s,t→∞ in coprime pairs and resolves the Ekhad–Zeilberger challenge. This is prior. Physical pp2–3 mentions self-conjugate and other restricted families as possible further applications, not a literal named conjecture of their distribution. Here prove the different exact asymptotic size distribution of uniform **self-conjugate** simultaneous (s,t)-cores, in all doubly diverging and all one-fixed-index regimes, with convergence of every positive moment. A different limit despite the same exact finite means.

Mandatory prior: Victor Y. Wang, *Simultaneous core partitions: parameterizations and sums*, arXiv:1507.04290 https://arxiv.org/pdf/1507.04290, Proposition4.2 / Cor4.4 p12, Lemma4.10 p15, Cor6.4 and Proposition6.11 pp20–21 supply exact z/charge coordinates and reflection symmetry, used directly. Chen–Huang–Wang arXiv1405.2175 gives exact mean shared by ordinary and self-conjugate cores, already proving Armstrong's mean conjecture. Wang–Wang–Yang, *Moments about the mean of the size of a self-conjugate (s,t)-core partition*, Discrete Math341 (2018), 3029–3043 DOI10.1016/j.disc.2018.07.006, direct author preprint https://cfc.nankai.edu.cn/_upload/article/files/ca/07/264e89bc4d9bb418a6d91d482b90/11b8320f-e35d-4fa3-9297-bce52e25d8e6.pdf, Thms1.2–1.4 pp3–4 exact variance, third and fourth central moments, and Ehrhart theory. Hence the asymptotic variance and first four moments already follow from their formulas; no novelty claim for those constants individually. Recent arXiv2410.18596 bounded-perimeter uniform self-conjugate n-core normality is a different sample space, not this simultaneous uniform model. Direct current conventional searches for self-conjugate simultaneous cores size limiting distribution Cramér–von Mises/Brownian bridge identified moment papers and bounded-perimeter/strict-core results, not the present all-ratio law. Live repo source-ID search 2003.13671 empty on 27 Dec 2026; no matching exact result in source-specific direct searches. Priority provisional, no claim of a named conjecture resolved.

## 1. Exact limiting laws

For coprime positive integers s,t let X_{s,t} denote the size (number of cells) of a uniformly random self-conjugate partition having no hook length s or t. Put
  H_{s,t}=st(s+t)/2.
If min(s,t)→∞ with completely arbitrary relative rates, then
  X_{s,t}/H_{s,t} ⇒ J = (1/2) ∫_0^1 B^0(x)^2 dx
                      =_d Σ_{j≥1} Z_j²/(2π²j²),              (1)
where B^0 is standard Brownian bridge and Z_j iid N(0,1). Every positive real moment converges. In particular
  E exp(−u J) = (√u/sinh√u)^{1/2}, u≥0,
  E J=1/12, Var J=1/180.
The Laplace value at u=0 is 1 by continuity. All cumulants are
  κ_l(J)=(l−1)! ζ(2l)/(2π^{2l}), l≥1.
Ordinary non-self-conjugate Watson U² limit is Σ_j (Z_j²+Z'_j²)/(4π²j²), mean 1/12 and variance 1/360. Thus the self-conjugate law has double ordinary limiting variance at same scaling, consistent with the existing exact variance formulas, not a newly derived finite-variance identity.

If one parameter stays fixed a≥1 and the other b→∞ through coprime values, then
  X_{a,b}/H_{a,b} ⇒ J_a=(1/2) Σ_{j=1}^{floor(a/2)} (Y_(j)−(2j−1)/a)²,       (2)
where Y_(1)≤…≤Y_(floor(a/2)) are order statistics of floor(a/2) iid Uniform[0,1] variables. The empty sum for a=1 is zero. This holds along both odd/even varying-index subsequences with no parity dependence. Again every positive moment converges. Equations (1),(2), symmetry in s,t, and the trivial constant-parameter finite family describe all divergent parameter subsequences (if min(s,t) does not tend∞, extract a fixed smaller a). As a→∞, J_a⇒J with all moments by the same empirical/quantile bridge argument, or concrete Dirichlet-spacing representation below; this consistency is optional and proved in §5.

## 2. Exact charge reduction, all parities by choosing odd index

At least one of the two coprime integers is odd; swap s,t if necessary so t=2r+1 odd. Set m=floor(s/2), q=r+1, ε=s−2m∈{0,1}. Use Wang's t-charge coordinates a_{t,i}, indexed modulo t, with sum t(t−1)/2 and a_{t,i}≡i mod t. Let κ=(s+1)(t−1)/2, integer. Then source Prop4.2 / Cor4.4 gives
  z_i = [a_{t,si+κ}−a_{t,s(i+1)+κ}+s]/t.
Self-conjugacy is a_{t,i}+a_{t,−1−i}=t−1, source Cor6.4. Prop6.11 identifies all self-conjugate simultaneous cores exactly with uniform weak compositions (u_0,…,u_r) of m into q parts:
  z_0=2u_0+ε, z_j=z_{−j}=u_j, 1≤j≤r.
This parameterization includes required congruences and is a bijection, not a weighted count or conditioning assumption. Uniformity follows simply by choosing a uniform composition. Define
  d_i=(a_{t,si+κ}−(t−1)/2)/t.
Then d_{i+1}−d_i=s/t−z_i. Because s+2κ≡−1 mod t, reflection gives d_{1−i}=−d_i. Fixed point r+1 modulo t satisfies 1−(r+1)≡r+1, so d_{r+1}=0. Therefore for i=1,…,r,
  d_i=Σ_{j=i}^r(u_j−s/t).
The remaining r coordinates are their negatives, namely indices 1−i. Wang Lemma4.10 exactly gives size
  |λ|=−(t²−1)/24 +(1/(2t))Σ_{i mod t}(a_{t,i}−(t−1)/2)²
      = t Σ_{i=1}^r d_i²−(t²−1)/24.                    (3)
This is the key exact bridge quadratic; no approximate path-area formula. Use exchangeability of uniform composition to reverse the order of the first r chosen parts, so equivalently
  X_{s,t} =_d t Σ_{j=1}^r (C_j−j s/t)²−(t²−1)/24,    (4)
where C_j=U_1+…+U_j for a uniform composition (U_1,…,U_q) of m. Here C_q=m and q=r+1. This formula holds for t=1 with no summands and X=0, and m=0 likewise size0 after cancellation. It handles every coprime pair by choosing odd t. No limit has yet been taken.

## 3. Uniform composition bridge under arbitrary joint rate

We prove the following full triangular law for uniform compositions: let m,q→∞ arbitrarily, D²=m+m²/q. For grid points x_j=j/q, j=0,…,q, linearly interpolate G_{m,q}(x_j)=(C_j−m j/q)/D. Then G_{m,q}⇒B^0 in uniform-path topology and sup-norm has uniformly bounded moments of every positive order. In particular integrated quadratic functionals converge in every moment.

Exact representation: take E_1,…,E_q iid Exp(1), S_j=Σ_{i≤j}E_i and p_i=E_i/S_q; independently take m iid Uniform[0,1] variables. Conditional on p, let U_i count the uniforms in the contiguous interval of length p_i in order, so cumulative C_j=m F_m(S_j/S_q) with F_m empirical cdf. Dirichlet(1,…,1) density (q−1)! on simplex and multinomial mass imply unconditional
 P(U=u)=m!/(∏u_i!)·(q−1)! ∫_simplex ∏p_i^{u_i}dp
       =m!(q−1)!/(m+q−1)!,
which is exactly uniform over all weak compositions. Independence of original E's and uniforms is exact.

Let G_q^E(x)=piecewise linear S_j/S_q, x_j=j/q. By standard functional CLT for centered exponentials and S_q/q→1, the process
  L_q(x)=√q(G_q^E(x)−x)
converges uniformly in law to standard Brownian bridge. Indeed it equals [(S_floor interpolation−qx)/√q − x(S_q−q)/√q]/(S_q/q). Hence G_q^E→id uniformly in probability. The independent empirical process M_m(u)=√m(F_m(u)−u) converges to standard Brownian bridge in usual D[0,1] uniform-limit formulation (Donsker empirical-process theorem). Its limit is continuous, so asymptotic uniform equicontinuity gives M_m∘G_q^E−M_m→0 in sup norm in probability. More explicitly choose any η>0, bound the difference by empirical modulus over |x−y|≤η whenever ||G_q^E−id||∞≤η, then let η↓0 using tightness with continuous limit. Interpolation of the values on grid x_j likewise differs by o_P(1) from the empirical process under this modulus since q→∞. Original E's and uniforms independent, therefore L_q and M_m converge jointly to independent bridges.

At the grid values, exact decomposition
 (C_j−m x_j)/D = [√m/D] M_m(G_q^E(x_j)) + [m/(√q D)] L_q(x_j).     (5)
The coefficients are nonnegative and sum of their squares is 1. For any subsequence of m,q a further subsequence has both coefficients converge (including 0 or 1); linear combination of two independent standard bridges with these limiting weights is standard bridge since covariance multiplies by the sum of squares. Thus all sequences have the same limit. This argument is uniform across arbitrarily small or large m/q and does not require restricting the ratio away from zero or infinity.

For moments, Dvoretzky–Kiefer–Wolfowitz (standard uniform empirical cdf bound) gives P(||M_m||∞>u)≤2e^{−2u²}, hence uniform moments of every order. For L_q, on S_q≥q/2,
  ||L_q||∞ ≤ (2/√q)(max_{j≤q}|S_j−j|+|S_q−q|).
For p≥2, Doob's maximal L^p inequality and standard independent centered-sum moment bound (Rosenthal, all exponential moments exist) give E max_{j≤q}|S_j−j|^p≤C_p q^{p/2}. On S_q<q/2, ||L_q||∞≤√q deterministically, and Chernoff E e^{-E_i}=1/2 gives P(S_q<q/2)≤(e^{1/2}/2)^q, so all normalized moments uniformly bounded. Thus via (5) and bounded weights every p-moment of interpolated G_{m,q} sup-norm uniformly bounded; for p<2 use Jensen. This closes all-moment transfer, not merely second moments. No limit theorem for conditioning on rare total count needed.

## 4. Applying the bridge to sizes

For min(s,t)→∞ choose odd t as above so r,q,m→∞. Recenter C_j in (4) by m j/q rather than j s/t. For j≤r,
  |j(s/t−m/q)| = j(s+ε t)/[t(t+1)] ≤ C(1+s/t).
Since D²=m(1+m/q) ∼ s(1+s/t)/2, the normalized discrepancy is bounded by C√(1/s+1/t)→0 uniformly, regardless of aspect ratio. Consequently linear interpolation of (C_j−j s/t)/D converges to standard bridge with all sup moments bounded. We need only j≤r=q−1; terminal discrepancy at q also o(1). The Riemann sum (1/r)Σ_{j=1}^r ((C_j−j s/t)/D)² converges in distribution to ∫_0^1 B^0(x)²dx, with all positive moments: the mesh→0 and path laws tight with continuous limit, so uniform moduli plus ||·||∞ give Riemann error o_P(1) (e.g. coupling subsequences by Skorokhod in C[0,1]); uniform higher sup moments give UI of any fixed power of sum. The prefactor is
  t r D²/H_{s,t} = 2r D²/[s(s+t)]→1/2
because r/t→1/2. The subtracted baseline (t²−1)/(24 H_{s,t})≤1/(12s)→0. Formula (4) therefore gives (1) jointly all moments. Standard KL representation of bridge covariance min(x,y)−xy has orthonormal sine eigenfunctions √2 sin(jπx) and eigenvalues (πj)^−2, hence the squared L² norm gives the weighted chi-squares. Euler sinh product gives stated Laplace transform; for cumulants log MGF = −(1/2)Σ_j log(1−u/(π² j²)), so κ_l=(l−1)! ζ(2l)/(2π^{2l}). In particular variance equals ζ(4)/(2π⁴)=1/180. WWY author preprint Thm1.2 has for both odd s,t variance st(s−1)(t−1)(s+t)(2s+2t+3)/1440, and for s odd, t even variance st(s−1)(s+t)(s+t+1)(2t−3)/1440; each divided by H² tends 1/180 for min→∞. Exact Armstrong self-conjugate mean (s−1)(t−1)(s+t+1)/24 likewise gives 1/12. These moment checks explicitly prior.

## 5. Fixed-index regimes and parity independence

Let a fixed s=a, t→∞ odd. Then m=floor(a/2) fixed, q→∞. The same exponential coupling has G_q^E→id uniformly in probability (or a.s. under common iid E's by SLLN). Conditional counts C_j can be represented with fixed m independent Uniform points, so C_j tends at every argument x distinct from those points to N_m(x)=# points≤x when j/q→x. Because C_j bounded by m and j a/t bounded by a, the Riemann sums of squared differences converge in law (and moments by boundedness) to ∫_0^1(N_m(x)−(a/2)x)²dx: for a.s. no ties and every x except those finite points, piecewise constant interpolation converges pointwise in probability under coupling, and dominated integral convergence follows either in probability or by extracting almost sure subsequences. Here j a/t=(j/q)(a q/t)→(a/2)x uniformly. Formula (4) has
 t r/H_{a,t}→1/a, (t²−1)/(24H_{a,t})→1/(12a).
Hence normalized size limit is
  a^-1 [ ∫_0^1(N_m(x)−k x)² dx −1/12 ], k=a/2.      (6)
In terms of uniform order statistics Y_j,
 N_m(x)²=Σ_{j=1}^m (2j−1)1_{x≥Y_j},
 and N_m(x)=Σ1_{x≥Y_j}. Integrating and completing squares gives
 ∫(N_m(x)−k x)² dx =
  k Σ_{j=1}^m (Y_j−(2j−1)/(2k))²
  + k²/3 + m²−km − m(4m²−1)/(12k).
The last four terms equal 1/12 both k=m (a even) and k=m+1/2 (a odd), by direct multiplication. When a=1, m=0, k=1/2, constant k²/3=1/12, also works. Thus (6) equals J_a in (2) exactly. All moments converge because these normalized sizes are bounded uniformly in large t (from (4) with fixed m and a).

If t→∞ even and a fixed, coprimality forces a odd. Swap names so odd charge-index t=a=2r+1 fixed and s grows. Then m=floor(s/2)→∞ and q=r+1 fixed, while the exact Dirichlet-multinomial representation gives C_j/m→P_1+…+P_j, Dirichlet(1,…,1) cumulative proportions. The vector of q−1=r cumulative proportions has exactly the law of ordered r iid Uniform values, by uniform simplex spacings (Jacobian1). Uniformly bounded C_j/s guarantees all moment convergence. Now (4) normalized gives
 2 Σ_{j=1}^r (C_j/s−j/a)² + o(1)
 ⇒ (1/2) Σ_{j=1}^r (Y_(j)−2j/a)²,
as m/s→1/2 and baseline vanishes. Reflect order statistics Y_(j)→1−Y_(r+1−j), same joint law; since 1−2(r+1−j)/a=(2j−1)/a, this is exactly (2). This also works for a=1 whose sum is empty. No parity subsequence remains. Every divergent coprime sequence either has min→∞ or has a fixed-min subsequence; these formulas describe all such possible limits. They do not assert a common law when alternating different fixed indices.

For consistency J_a→J as a→∞, use representation (6) with m=floor(a/2)→∞. Write N_m(x)−(a/2)x=√m M_m(x)+(m−a/2)x. Then J_a= (m/a)∫ (M_m(x)+(m−a/2)x/√m)² dx−1/(12a). Empirical Donsker and uniform all moments by DKW give half-bridge limit with all moments. This agrees with the unrestricted two-growing-index result but was not used to assume uniformity in joint rates.

This proof supplies complete self-conjugate asymptotic size laws of the stated uniform model, not ordinary Watson discovery, not new first four moments, and not a result for random bounded-perimeter or arbitrary simultaneous multi-core partitions. Prior source coordinates and statistical process theorems explicitly credited. Both independent cold audits passed; see Audit-A.md and Audit-B.md; no external publication.