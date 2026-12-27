# Exact triangular Betti law at every proportional symmetric Hassett blowup stage

Candidate same-program theorem, pending independent audit. This sharpens the broad non-Gaussian bound from the earlier geometric transition companion. It does not cover sublinear growing collision cutoffs or even n.

## 1. Source and statement

Choi–Kiem, arXiv2601.08369v2 https://arxiv.org/html/2601.08369v2 §5.3 following Fig7 asks which stage of the blowup sequence from Y_n=(P¹)^n//SL₂ to overline M0,n gives Gaussian Betti behavior and geometric reason. Kiem–Moon arXiv1002.2461v2 https://arxiv.org/pdf/1002.2461 Thm1.1 identifies stages, odd n=2m+1, k=1,...,m−2, r=m+1−k, symmetric rational weights 1/r<ε≤1/(r−1). Prior geometry and exact additive nest-motive decomposition Li Li arXiv math/0611459 Thm3.1 p9, Thm4.1 p20 https://arxiv.org/pdf/math/0611459 fully credited. Previous companion 20875B SHA8340a220c6e371b84a6899725e278fa825203811b5747ff2f11e142f81986c65 [fixed-cutoff proof](../Fixed-Late-Gaussian/Proof.md) establishes the exact building-set formula and fixed r CLT (dependency). Earlier exact first-wall formula and broad variance obstruction 12967B SHA8f24df7ed4c4b4708f9d9ad90cb11575579c129fc6e611282c7150080b843258. Here all proportional stages have precise limit, not merely exclusion. Source and direct prior screens as in same-program companions; fresh search for proportional Hassett triangular Betti limits no matching theorem. Exact 1002.2461, Kiem Moon Betti, Choi Kiem transition live repo search no earlier match before main. No separate named count or external priority claim.

For any prescribed sequence odd n=2m+1→∞ and collision cutoff integer 3≤r_n≤m with r_n/n→α∈(0,1/2], let K_n be random cohomological half-degree weighted by normalized even Betti counts of actual symmetric Hassett stage Y_{n,r_n}=overline M0,n·ε. Then
  (K_n−(n−3)/2)/n ⇒ α(U_1+U_2),                        (1)
where U_i independent uniform[-1/2,1/2]. Convergence in every absolute polynomial moment; in particular Var K_n/n²→α²/6. At first wall α=1/2 gives prior exact triangular normalized m-scale and n²/24 variance. All proportional stage limits non-Gaussian, and their limiting shape universal triangular modulo scale. The geometric reason: asymptotically almost every Betti-count contribution (in positive nested-diagonal decomposition) consists of exactly two separate nontrivial root components, each a chain of nested large collision sets, plus a tight number of singleton root groups. Each chain has one minimal collision block size exactly r_n with probability→1, whose twist is uniform integer of width r_n−2. All other twists and residual GIT core vanish after n-scaling. No interpolation claim in r_n=o(n).

## 2. Exact positive forest framework

Recall companion fixed-r §2 establishes for every n,r (finite formula independent of asymptotic regime):
 P_{Y_{n,r}}(u)=Σ_F P_{core(F)}(u) ∏_{internal S∈F}(u+...+u^(d_S−2)).
Forest F consists of laminar internal cluster subsets S with r≤|S|≤m, singleton leaves all labels, d_S immediate child count including singleton children. Only d_S≥3 contribute nonzero; center/core is weighted GIT of maximal block sizes + singleton groups of total n labels, all ≤m, at least3 groups, smooth generic and nonempty. Its total Betti B_core for k groups satisfies 1≤B_core≤k2^k by HK polygon formula as companion. Each term positive, so normalized degree law is a mixture with weights total term masses. Conditional on each forest, individual twist uniforms and core degree independent (product polynomial), total centered exactly (n−3)/2 because sum internal(d_S−1) = n−k, core mean (k−3)/2. Even cohomology via HK and Li. This is an exact finite combinatorial use of established prior decomposition; no asymptotic independence claim needed.

Call a minimal internal cluster with no internal child a MINIMAL leaf (distinct from ordinary singleton leaves). Let Q count these over whole forest, and b count nontrivial root components (each containing at least one such minimal leaf); b≤Q, and Q≤floor(n/r) because these sets disjoint, each size≥r. Since α>0, Q bounded by constant Q0 for all sufficiently large n. Components with Q=0 are precisely singleton roots. Let l count singleton root groups, so core has b+l groups. We divide Betti mass by n! for counting labeled forest, keeping positive coefficients.

## 3. Exact single-minimal-leaf chain enumeration

One nontrivial root component with only one minimal internal leaf necessarily a chain of internal nodes, each non-minimal has exactly one internal child plus q≥2 singleton children (d=q+1≥3). Minimal leaf has c≥r singleton children and weight at u=1 equal c−2. Define
 γ_r=(r−2)/r!,   B_r(z)=Σ_{c≥r}(c−2)z^c/c!,
 A(z)=Σ_{q≥2}(q−1)z^q/q!=(z−1)e^z+1,
 C(z)=1/(1−A(z))=e^(−z)/(1−z)=Σ_{j≥0} c_j z^j.         (2)
Coefficient c_j=Σ_{i=0}^j (-1)^i/i!; c0=1,c1=0, and 1/3≤c_j≤1 for every j≥2 by alternating partial sum. In particular all feasible j have coefficient between1/3 and1. The total number of decorated labeled chains of size s divided by s!, call q_{r,s}, is exactly
 q_{r,s}=[z^s]B_r(z) C(z)=Σ_{c=r}^s (c−2)/c! · c_{s−c}. (3)
Proof: choose label set for minimal leaf and then ordered sequence of singleton attachment groups; each group of size q contributes weight q−1, unordered labels within group factorial denominator. There is no extra ordering of a singleton group or of internal child (unique). The bottom size c choices weight c−2. Formula is exact by exponential labeled product.

Uniform estimates as r→∞:
 B_r(1)≤C γ_r, B_r tail c>r is O(γ_r/r) by ratio of consecutive terms. Thus q_{r,s}≤Cγ_r for all s. If s−r=0 or≥2 then q_{r,s}≥γ_r/3 by taking c=r. These bounds do not require s−r growing. For marked bottom size >r, coefficient sum in (3) bounded Cγ_r/r uniformly.

## 4. Two separate chains lower mass and upper tail

For forests with b=Q=2 (two nontrivial roots, one minimal leaf each), both root components are chains as above. Exact mass divided by n! is
 (1/2) Σ_{s1,s2∈[r,m], l=n−s1−s2≥1}
   q_{r,s1} q_{r,s2} · B_core(s1,s2,1^l)/l!.             (4)
Artificial order of two distinct label root sets divides by2, regardless equal sizes. Singleton root groups unordered divide by l!, label count n! factors as multinomial across components. Core weights depend only sizes, not internal tree. l≥1 because n=2m+1. Lower choose s1=s2=m except when m−r=1, choose both m−1=r. This ensures c_{s−r}≥1/3 and residual l=1 or3, so exact positive B_core≥1. Therefore total divided mass ≥c γ_r² uniformly. No hidden parity requirement or missing stable core (two large groups + at least one singleton, each block ≤m).

Upper for any residual l: at most l ordered size pairs since s1≤m, s1≥m+1−l, and s2 determined; each q≤Cγ_r; B_core≤(l+2)2^(l+2). Therefore for l>L total divided mass over two chains bounded
 C γ_r² Σ_{l>L} l(l+2)2^(l+2)/l!.
Since denominator all forests at least c γ_r², residual l tight on two-chain component. Upper mass with either bottom size >r bounded O(γ_r²/r) by (3) marked tail bound, same summable l factor. Thus conditional or global within this component both bottom sizes exactly r with probability→1.

## 5. All other forests negligible: factorial dominance

We give a uniform bound for all allowed Q up to Q0, including components with branching among internal children.

For a nontrivial forest strip out all singleton leaves temporarily, leaving rooted internal-node forest with Q terminal nodes. Contract every stretch of nodes having exactly one internal child into a unary stretch on each skeleton edge or above each skeleton root. Remaining branch nodes have at least two internal children, hence at most Q−b such nodes, so skeleton has ≤2Q vertices and ≤2Q stretches, and finitely many ordered skeleton shapes depending only on Q0 (artificial ordering overcounts unordered children, acceptable upper bound). At each terminal node minimal block of c≥r singleton leaves, total EGF B_r(z). At each unary stretch the contribution of singleton attachment groups is C(z) by (2). At a branch with d≥2 internal children and q singleton children, require d+q≥3; factor
 P_d(z)=Σ_{q≥max(0,3−d)} (d+q−2) z^q/q!
has nonnegative coefficients and finite value at1 bounded uniformly d≤Q0. All counts over assignable singleton labels divide by factorial group sizes: for any fixed plane skeleton, multinomial allocation gives n! times EGF products, and every actual decorated unordered forest counted at least once. Bounding by plane skeleton introduces only finitely many skeleton choices, not a factorial in n. Unary stretches still arbitrary lengths but C(z) coefficients bounded1. If b roots given residual l singleton groups, coefficient of z^(n−l) in product of Q leaf factors, finitely many branch factors and ≤2Q unary stretch factors is at most C_{Q0}(n+1)^(2Q0) γ_r^Q, by nonnegative convolution, evaluating leaf+branch factors at1 (B_r(1)≤Cγ_r) and summing bounded C coefficients with ≤(n+1)^(2Q0) index choices. Ignoring root maximum size and internal cluster cap only enlarges upper bound. Extra root singleton groups contribute 1/l!, core weight ≤(b+l)2^(b+l); sum over l is finite uniformly b≤Q0. Thus for Q≥3 all forests divided mass ≤poly(n) γ_r^Q; summing finitely many Q gives O(poly(n)γ_r³)=o(γ_r²), since γ_r factorial decays for r≥c n. This handles arbitrary branching and label-size restrictions without exact skeleton counts.

For remaining Q=2,b=1 (two leaves inside one root component), same coefficient bound ≤poly(n)γ_r² for each root size s≤m. Here core is ONE heavy weight s with l=n−s singleton groups. For ordinary core short-subset count (HK), distinguished heavy cluster weight s, short iff j+s≤m, i.e. j≤T=m−s. Thus
 B_core(s,1^l)=Σ_{j≤T}(l−1−2j)binom(l,j)
              ≤l(T+1) binom(l,T),
and dividing by l! gives ≤l(T+1)/[T!(m+1)!], since l=m+1+T and binomial increasing for j≤T<l/2. Sum over s corresponds distinct T≥0, l≤n, so divided total ≤poly(n)γ_r² · C n/(m+1)! =o(γ_r²). This uses exact one-heavy core formula, not loose generic bound.

For Q=b=1, exact chain coefficient q_{r,s}≤Cγ_r, and same one-heavy core bound gives divided total ≤C n γ_r/(m+1)!. Relative to γ_r², ≤C (n/(r−2)) r!/(m+1)! =O(1/n), since r≤m and r∼α n. Thus negligible uniformly including α=1/2 and r=m−O(1).

For Q=0 base Y_n mass B_{n,0}/n!≤C 2^n√n/n! as previous polygon theorem. Relative to γ_r², ≤ C 2^n√n (m!)²/[n! (r−2)²] = O(n^-2) by central binomial Stirling n!/(m!)²=(m+1)binom(n,m) and r∼αn. Hence also negligible. Combining, asymptotically all normalized Betti-count weight lies on Q=b=2, exactly two independent chains, with residual l tight and each bottom size r with probability→1. This proves the claimed geometric dominance, not only asymptotic order.

## 6. Higher chain decorations negligible on n scale

Conditional on chain size s and bottom size c, let j=s−c be number of attached singleton labels in unary stretches (j≠1 since c1=0). The ordered group sizes q_1,...,q_h≥2 with sum j have probability proportional to ∏ p_q where p_q=(q−1)/q!, conditional normalization c_j. Indeed multinomial label allocations cancel common j! and decoration counts exactly q−1. These p_q sum1 (A(1)=1). Coefficients c_j from (2) are renewal mass weights (empty step sequence allowed). For each composition, higher node decoration independent uniform on {1,...,q−1} given group sizes, centered variance ≤q²/12. Expected sum q_i² under composition law is exactly
  (1/c_j) Σ_{q≤j} q² p_q Σ_{a=0}^{j−q} c_a c_{j−q−a}
 ≤3(j+1)Σ_{q≥2} q² p_q = O(j+1),
because splitting at any chosen group gives predecessor and successor sequences, c≤1 and c_j≥1/3 for all feasible j. For j=0 this expectation zero directly. Thus centered total higher decorations on a chain has variance O(n) uniformly conditional on its size and bottom (all conditional means zero after centering). Dividing by n makes L² negligible.

Core centered degree range ≤(l+2−3)/2 in two-chain sector, l tight, so divided by n negligible in probability. Each minimal-leaf twist is uniform integers 1,...,c−2, centered at (c−1)/2. With probability→1 both c=r, hence scaled by n they converge jointly independently to α U_1, α U_2 (conditional independence from product weights; equivalently conditional characteristic functions converge uniformly for c=r, other cases negligible). Total correct centering (n−3)/2 checked in §2. Slutsky proves (1). Bounded support of global centered scaled degree in [−1/2,1/2] gives all absolute polynomial moments including variance. The limiting triangular distribution is thus (α−|x|)/α² on |x|≤α (zero outside), with variance α²/6. At α=1/2 exactly matches previous first wall formula. For arbitrary r_n with positive liminf r_n/n, subsequences with distinct α have corresponding different scales but same normalized shape.

## 7. Scope

This proves exact all-proportional regime and mechanism of two minimal chains; complements fixed r Gaussian theorem with explicit ν_r and earlier variance lower. It does not classify sublinear r_n→∞ (remaining genuinely nontrivial crossover), or even n singular start, or unordered quotient. Prior source topology and Chow motive formula credited; new asymptotic positive mass dominance, renewal control and exact triangular law require independent audit before any claim.
