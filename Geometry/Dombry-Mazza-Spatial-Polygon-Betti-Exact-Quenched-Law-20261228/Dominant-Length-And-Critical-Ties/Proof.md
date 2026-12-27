# Spatial polygon Betti profiles: macroscopic-length subsequential classification and a nonuniversal zero-correlation endpoint

Candidate direct companion to exact13480B SHA0e24b1a48fb08f7692d98b19582cc72c5f81f99f7a1c20764eabd1a0bea70ae4, Proof.md Same underlying Hausmann–Knutson Cor4.3 exact topology, Dombry–Mazza Prop3.2 annealed diffuse finite-second central profile prior. No separate named count. Direct source and priority searches as in main; fresh searches "polygon space Betti dominant length limiting distribution" and exact 0809.2082 found source and standard chamber results, no matching deterministic classification or tied-light critical mixture. User repo exact zero hits before main freeze. 

## 1. Generic positive-correlation sequences with dominant atoms

Reuse notation n=N+1, longest length L, other normalized lengths a_{N,i}=ℓ_i/s_N sorted nonincreasing, s_N²=Σ other lengths², Σ a_{N,i}²=1. Assume
  ρ_N=N^-1/2 Σ a_{N,i}→ρ>0,  δ_N=L/s_N→δ<∞,
  a_{N,i}→a_i for every fixed i, with i beyond N interpreted zero.
These assumptions allow macroscopically large lengths (not Lindeberg), and include every convergent subsubsequence of arrays with ρ_N bounded away from0 and δ_N bounded, by coordinate compactness. All lengths positive and generic and strict polygon inequality assumed; latter automatic eventually with positive ρ and bounded δ. By Fatou Σ a_i²≤1. In fact κ²=1−Σ a_i²≥ρ²: for fixed j, contribution first j to ρ_N vanishes and Cauchy on tail gives (ρ_N−N^-1/2Σ_(i≤j)a_{N,i})²≤Σ_(i>j)a_{N,i}². Take N then j limits.

Let E_i independent Rademacher, G standard normal independent of standard normal T, all independent, and set
 W=Σ_i a_i E_i+√(κ²−ρ²)G,    V=ρT+W,    C=(−δ−W)/ρ.
The Rademacher series converges a.s. and L². Put
 J=E φ(C)>0,   H(x)=E Φ(−max(|x|,|C|)).
For x_{N,k}=2(k−(N−2)/2)/√N and even Betti b_k of polygon space as main, B=Σ b_k,
 sup_k |2^-N b_k−H(x_{N,k})|→0,  B/(2^N√N)→J,
 sup_k |(√N/2)b_k/B−H(x_{N,k})/(2J)|→0.
The scaled Betti degree converges to density H/(2J) in distribution and all absolute polynomial moments. Exact stochastic interpretation: sample C under its law tilted by φ(C)/J, then independently sample Rayleigh R conditioned on R≥|C|, then an independent uniform U∈[−1,1]. Limit is U R. Here R draw depends on C through truncation; no assertion of unconditional independence of R and C. A broad subsequential classification for bounded-longest positive-correlation arrays follows, not arbitrary δ_N→∞ or ρ_N→0.

### Proof

Under independent signs, as main T_N=N^-1/2Σ ε_i and V_N=Σ a_{N,i}ε_i. Choose deterministic j_N→∞ slowly, j_N/N→0 with Σ_(i≤j_N)a_{N,i}²→Σ a_i² and a_{N,j_N+1}→0. Existence by diagonal choice: for fixed j the finite square sum and next-coordinate converge; arrange |Σ_(i≤j)(a_{N,i}²−a_i²)|≤1/j, |a_{N,j+1}−a_{j+1}|≤1/j, j/N≤1/j for all N in the jth block; a_j→0. Top weighted sum converges L² to Σ a_i E_i under common-sign coupling, because truncated coefficient vector converges coordinatewise and in squared norm, hence strongly in ℓ² (inner product convergence by finite truncation and bounded norms). Top contribution to T_N goes to0 in L² by j_N/N→0. Residual independent-sign pair is bivariate Lindeberg array: each linear combination summand amplitude ≤|c1|/√N+|c2|a_{N,j_N+1}→0, residual variance of T→1, V→κ², covariance tail→ρ because removed sum ≤√(j_N/N). Thus jointly (T_N,V_N)⇒(T,V) as stated, including κ²=ρ². T independent of top Rademacher series as disjoint index blocks, and residual Gaussian admits covariance decomposition ρT+√(κ²−ρ²)G. Both T and V continuous marginal distributions: V contains ρT independent of W. Boundaries of threshold events therefore zero mass.

Exact main short-subset coefficient identity (11) gives uniform profile by same monotone CDF approximation:
 H(x)=P(T≤x,V<−δ)−P(T≥−x,V<−δ).
Condition on W (equivalently C) and use T independent. With x≥0,
 P(T≤x,T<C)−P(T≥−x,T<C)
 =Φ(min(x,C))+Φ(min(−x,C))−Φ(C)
 =Φ(−max(x,|C|)).
By symmetry same for negative x. This checks both signs of the random threshold explicitly; H nonnegative. The exact main total identity (10) and UI (variance of T_N=1) gives
 B/(2^N√N)→−E[T1_{T<C}]=Eφ(C)=J.
No cancellation problem since J>0 for every finite C. Uniform local formula now immediate. All polynomial moments from main deterministic Gaussian tail (the same Hoeffding upper on raw b_k and Poincaré duality), since normalization J is strictly positive.

For fixed c, the conditional R≥|c| Rayleigh law has density 1_{r≥|c|}r exp(−r²/2+c²/2). Mixing uniform interval gives density √(π/2)e^(c²/2)Φ(−max(|x|,|c|)) = Φ(−max(|x|,|c|))/(2φ(c)). Thus φ(C)-tilted C yields H/(2J). No extra assumptions. This reduces to the main Gaussian-plus-Rayleigh law when all a_i=0, δ=0, and ρ>0. Distinct macroscopic sequences not covered by main or Dombry–Mazza iid theorem.

## 2. Sharp nonuniversality when ρ_N→0 despite Lindeberg

The main theorem requires ρ>0; it cannot simply be extended by declaring Gaussian whenever ρ_N→0 even if L/s_N→0. Give exact generic triangular families and a continuum of endpoint limit laws.

Take m,l positive odd integers with m→∞, l/m→∞, l/m²→c∈[0,∞] along sequence. Polygon length n=m+l+1 has m+1 heavy unit lengths (one distinguished longest) and l light lengths ε=l^(-2); eventually lε<1/4. All lengths are rational, positive, strict polygon inequality. Genericness: total signed heavy sum is even integer; if nonzero absolute≥2 dominates all light sums; if zero, signed light sum ε times odd integer cannot be0. In particular all topological formulas apply. Other sum of squares s_N²=m+lε²∼m, δ_N=1/s_N→0, ρ_N=(m+lε)/(√(m+l)s_N)∼√(m/l)→0. Thus exactly the zero-correlation Lindeberg endpoint.

Write N=m+l, j=(m−1)/2, H=sum independent m heavy signs (not including distinguished longest), W=sum independent l light signs. Short event H+ε W<−1 is precisely disjoint union
 {H≤−3} ∪ {H=−1,W<0}.
H odd and light total <1/4. The two components have an exact POSITIVE polynomial decomposition below, not an asymptotic signed split.

Let Q_H(u)=Σ_(h≤(m−3)/2) binom(m,h)u^h, and Q_l(u)=Σ_(w≤(l−1)/2) binom(l,w)u^w. Short-subset polynomial Q=Σ a_j u^j is
 Q(u)=Q_H(u)(1+u)^l + binom(m,j)u^j Q_l(u).
Use exact topology
 P(u)=Σ b_k u^k = (Q(u)−u^(N−1)Q(u^-1))/(1−u).
The first contribution factors as
 P_A(u)=(1+u)^l · [Q_H(u)−u^(m−1)Q_H(u^-1)]/(1−u)
       =(1+u)^l P_heavy(u),
where P_heavy is actual spatial polygon Betti polynomial with m unit edges and distinguished edge length 3/2. This heavy polygon has m+1 edges, is generic (signed heavy odd integer ±3/2 cannot be0), strict polygon inequality for m≥3, and precisely short event H<−3/2 ⇔H≤−3. Thus P_A nonnegative, and normalized degree law is sum of independent Bin(l,1/2) and actual heavy-space half-degree. P_heavy degree m−2 and center (m−2)/2, so P_A center (N−2)/2.

For the tie contribution, N−1−j=j+l, giving
 P_B(u)=binom(m,j)u^j · R_l(u),
 R_l(u)=[Q_l(u)−u^l Q_l(u^-1)]/(1−u).
R_l has degree l−1, coefficients exactly Σ_(w≤min(k,l−1−k)) binom(l,w), k=0..l−1: for k≤(l−1)/2 the reflected cumulative sum vanishes, first complete; symmetry from numerator antisymmetric around l/2 after division. Thus P_B positive symmetric and centered j+(l−1)/2=(N−2)/2 exactly. Total P=P_A+P_B and normalized Betti law is positive mixture with weights P_A(1),P_B(1). No sign issue or loss of masses.

### Component totals and all moments

Main Lindeberg theorem applies to heavy polygon (m unit others, distinguished3/2), ρ=1, δ→0. Therefore
 P_A(1)=2^l P_heavy(1)∼2^N√m/√(2π).
Heavy centered degree divided by √m has all moments converging, so after scaling instead by √N with l/m→∞ its contribution vanishes in all L^p. Bin(l,1/2) centered and scaled by 2/√N converges standard normal in all moments by CLT and Gaussian Hoeffding tails. Thus normalized P_A law at scale x_{N,k} tends G standard normal in all absolute polynomial moments.

Tie total by differentiation at u=1:
 R_l(1)=Σ_(w≤(l−1)/2)(l−2w)binom(l,w)=2^l E[−W1_{W<0}].
Binomial CLT and bounded normalized variance imply E[−W1_{W<0}]∼√l/√(2π), and central binomial count binom(m,j)∼2^m sqrt(2/(π m)). Hence
 P_B(1)∼2^N √(l/m)/π,
 P_B(1)/P_A(1)∼√(2/π) √l/m.
Normalized R_l degree centered (l−1)/2 and scaled 2/√l has uniform raw profile 2^-l coefficient→Φ(−|x|) from uniform binomial CDF CLT, reflected index shift O(l^-1/2). Its total normalization above gives density √(π/2)Φ(−|x|) (the X1 uniform-Rayleigh law), and Gaussian tail bound from binomial CDF gives all polynomial moments. Scaling 2/√N equivalent since l/N→1, translation j exactly centers P_B. Therefore normalized tie law tends X1 in all moments.

Conclude exact mixture limit for original tied family:
 Law X_N ⇒ (1−p_c) Law G + p_c Law X1,
 p_c=√(2c/π)/(1+√(2c/π)), with p_0=0,p_∞=1.
Convergence in all absolute polynomial moments, and total
 B∼2^N[√m/√(2π)+√(l/m)/π].
In particular c=∞ gives non-Gaussian X1 even though ρ_N→0 and L/s_N→0; c=0 gives Gaussian; critical finite positive c yields nontrivial mixture. All c realizable by odd integer choices with l/m→∞ (e.g. l≈m^(3/2), c=0; nearest odd to c m² for finite positive; l≈m³ for c=∞). Its variance=1−p_c/3. Fourth cumulant positive for p_c>0: E X1⁴=8/5, hence κ4=(3(1−p)+8p/5)−3(1−p/3)²=(4p/15)+p(1−p)/3. Thus non-Gaussian in every positive tie fraction.

For a contrasting NO-TIE family using exactly same m,l,ε and only distinguished length changed to3/2, all signs nonzero: heavy signed sum odd integer ±3/2 has absolute≥1/2, light absolute<1/4. Polygon inequality, same limiting ρ_N→0,L/s_N→0. Short event solely H≤−3 and P(u)=P_A(u) exactly. Hence always Gaussian with total ∼2^N√m/√(2π) independent of c. For c=∞ the normalized degree law and total order both differ from tie family despite same limiting Lindeberg and correlation ratios. This is a genuine arithmetic boundary phenomenon, not a technical gap in main proof.

## 3. Scope and source

This companion does not classify every ρ_N→0 length array or unbounded δ_N. It gives full subsequential positive-ρ bounded-longest classification, plus explicit full critical tied-vs-no-tie endpoint phase families. It does not alter the main exact source correction, crediting Dombry–Mazza Prop3.2 prior and Hausmann–Knutson chamber count. Weighted generic rational examples correspond to standard polygon reductions; no claim of resolving all blowup stages or arbitrary GIT singular quotients. Two independent cold mathematical and source audits passed; priority provisional.
