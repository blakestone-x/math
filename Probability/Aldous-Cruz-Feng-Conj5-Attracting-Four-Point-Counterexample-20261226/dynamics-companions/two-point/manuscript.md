# Complete two-point dynamics of the Aldous–Cruz–Feng stationary mapping, with an exact phase transition and a correction to Table 1

Research companion manuscript, 26 December 2026. Independently internally audited; priority and external peer review remain pending. This is a substantive adjacent resolution within the same finite-metric stationary-mapping research program, not a second claimed resolution of Conjecture 5.

## Abstract

Aldous, Cruz and Feng (arXiv:2403.18153 §4) explicitly ask for an analytic description of the stationary-law iteration on the two-point space. Their numerical study identifies three qualitative behaviors, with additional unstable fixed points for some order statistics. We prove an exhaustive classification for every 1≤j≤k, k≥2, by reducing the fixed-point equation to a reciprocal-antisymmetric polynomial with at most three positive roots. We give an exact binomial criterion for each regime, prove the additional fixed points are repelling and characterize every basin, including the neutral central-derivative case. This corrects one entry of their Table 1 (k=8,j=7). We also determine the large-k transition location through its next constant and the noncentral threshold asymptotics both for fixed interior order-statistic proportions and for a fixed number of excluded upper ranks.

## 1. Scope and sources

David J. Aldous, Madelyn Cruz and Shi Feng, *Markov chains and mappings of distributions on compact spaces II: Numerics and Conjectures*, arXiv:2403.18153, https://arxiv.org/pdf/2403.18153, §4 (pp9–12) derives the two-state stationary distribution and its fixed point equation (12), says the authors have not tried to find analytical solutions, and describes three observed types (i)–(iii), then Table 1 for k≤9. We prove the complete analytic answer for the exact model in this section. The earlier main manuscript gives the independent four-point counterexample to the distinct all-finite-space Conjecture 5.

Conventional literature search 26 December 2026 for exact title, authors, two-point binomial fixed point critical threshold, analytical classification and stationary distribution mapping found the original and companion work, and no matching analytic solution. The ordinary repo exact source gate is documented in the main manuscript. Specialist archives were not exhaustively checked, no first-priority claim. The stationary-law equation, known p=0,1/2,1 fixed points, and numerical discovery of other fixed points are expressly credited to the original authors.

## 2. Exact theorem and transition criterion

On S={a,b}, write p=θ(a)∈[0,1]. Fix integer k≥2 and 1≤j≤k. Let
    Q(p)=P(Bin(k,p)≤j−1).
At state a, the jump to b occurs precisely if fewer than j samples are a, with probability Q(p). At state b, the jump to a has probability Q(1−p). The stationary map Γ is hence exactly the source Eq(12):
    Γ(p)=Q(1−p)/[Q(p)+Q(1−p)].
These quantities are positive for 0<p<1; endpoint definitions give Γ(0)=0, Γ(1)=1. Reflection symmetry Γ(1−p)=1−Γ(p) gives Γ(1/2)=1/2. On the interior,
    Q'(p)=−k binom(k−1,j−1) p^(j−1)(1−p)^(k−j)<0,       (1)
from differentiating and telescoping the binomial CDF, so Γ is strictly increasing on (0,1). Define the finite rational quantity
    β_(k,j)=k binom(k−1,j−1)/Σ_{v=0}^{j−1} binom(k,v).     (2)
We will verify Γ'(1/2)=β_(k,j).

**Theorem 1.** For every fixed k,j precisely the following cases hold:
- Type (i): j<k and β_(k,j)≥1. Only three fixed points 0,1/2,1. Every p<1/2 iterates to 0; every p>1/2 iterates to 1. Central fixed point repels from both sides (with derivative 1 allowed at an exact equality, not asserted to occur). Endpoints attract with derivative 0.
- Type (ii): j=k. Only three fixed points, every p∈(0,1) iterates to 1/2, which is strictly attracting. Endpoints repel with derivative k.
- Type (iii): j<k and β_(k,j)<1. Exactly five fixed points 0,p_*,1/2,1−p_*,1 with a unique p_*∈(0,1/2). The two new fixed points repel with derivative >1. Endpoints attract with derivative 0; 1/2 strictly attracts. Initial p∈(0,p_*) converges to 0, p∈(p_*,1−p_*) to 1/2, and p∈(1−p_*,1) to 1; all fixed initial values remain fixed.

No other periodic or limit behaviors occur. The theorem completely classifies the original numerical types including the possible derivative-one boundary, and specifies p_* by a unique positive root below 1 of an explicit integer polynomial. It also corrects Table 1's k=8,j=7 entry, which is type (iii) not type (ii).

## 3. Reciprocal polynomial and Descartes bound

For 0<p<1 put z=p/(1−p)>0. Then
    pQ(p)−(1−p)Q(1−p)= P(z)/(1+z)^(k+1),
    P(z)=Σ_{v=0}^{j−1} binom(k,v)(z^(v+1)−z^(k−v)).      (3)
Thus fixed points correspond exactly to positive roots of P(z). More precisely
    Γ(p)−p=−P(z)/[(1+z)^(k+1)(Q(p)+Q(1−p))].            (4)
The polynomial satisfies P(z)=−z^(k+1)P(1/z), so roots are reciprocal and z=1 is always a root.

For integer exponent e∈[1,k], its coefficient is
    1{e≤j} binom(k,e−1)−1{e≥k−j+1} binom(k,e).
If j<k, the first-only range (if any) has positive coefficients and the second-only range negative coefficients; both are nonempty at e=1,k respectively. If their supports overlap, on the overlap the sign equals that of binom(k,e−1)−binom(k,e), negative when 2e<k+1 and positive when 2e>k+1, with zero at equality. Thus in increasing order of exponents, ignoring zero coefficients, there are at most the signs +,−,+,−, i.e. at most three sign changes. If supports do not overlap there is just one sign change. For j=k the entire range is overlap and the signs are −,+, hence exactly one sign change (k≥2). Descartes' rule of signs therefore bounds positive roots counted with multiplicity by three for j<k, and one for j=k. Polynomial is never identically zero since coefficient at e=1 is 1 for j<k and 1−k for j=k.
 
At z=1 the root is simple unless the first derivative vanishes. Indeed the analytic function e^(−(k+1)x/2)P(e^x) is odd in x by reciprocal antisymmetry, so its zero at x=0 has odd finite order. The order equals that of P at z=1 because z=e^x locally invertible and the multiplying exponential nonzero. If P'(1)=0 the multiplicity is therefore at least three. In that case the entire positive root budget for j<k is exhausted by the central root; there can be no extra roots. This treats the possible exact equality case rigorously.

## 4. Root count and global dynamics

Differentiate the stationary ratio at p=1/2, or differentiate directly using (1) and Q(1−p)=Q(p) there. It gives
    Γ'(1/2)=−Q'(1/2)/(2Q(1/2))
            = k binom(k−1,j−1)/Σ_{v<j} binom(k,v)=β_(k,j).
Equation (4), with P(1)=0 and z'(1/2)=4>0, implies
    sign P'(1) = sign(1−β_(k,j)).
For j<k, P(z)>0 for positive z sufficiently close to zero by its coefficient 1 at e=1.

If β>1 then P'(1)<0, so P(z)>0 also just left of 1. Any additional root in (0,1) would have a reciprocal root >1. The three-root bound implies there can be only one such lower root counted with multiplicity, thus it must be simple. But a simple root changes sign, contradicting positive/nonzero signs at both ends of (0,1). Hence no additional root and P(z)>0 throughout (0,1). If β=1 the multiplicity argument in §3 excludes all further positive roots and the same positivity follows. Equation (4) then gives Γ(p)<p for all 0<p<1/2. Strict monotonicity of Γ and fixed 0,1/2 ensure iterates stay in (0,1/2) and decrease to a limit; continuity forces a fixed point, necessarily 0. Reflection gives the upper basin. In particular even a possible derivative-one central fixed point is repelling in this dynamical sense, not attracting from either side.

If β<1 then P'(1)>0, so P(z)<0 just left of 1. Its positive sign near zero forces at least one root z_*∈(0,1). The reciprocal root above 1 and central root exhaust the Descartes budget, hence all three simple. There are no others. Therefore P changes sign from positive to negative at z_*, with P'(z_*)<0. Equation (4) gives Γ'(p_*)−1>0 at p_*=z_*/(1+z_*), so the lower extra fixed point is strictly repelling; by reflection so is the upper. The sign also gives Γ(p)<p on (0,p_*) and Γ(p)>p on (p_*,1/2). Strict monotonicity and fixed endpoints keep the iterates within each interval; monotone bounded convergence and continuity force limits 0 and 1/2 respectively. Reflection proves all claimed basins. In all cases Γ'(1/2)=β>0, strictly attracting when β<1.

For j=k the one-root Descartes bound and coefficient 1−k<0 imply P(z)<0 on (0,1). Thus Γ(p)>p for 0<p<1/2 and all such iterates converge to 1/2; reflection gives the other half. Formula (2) gives β=k/(2^k−1)<1 for k≥2, as claimed. Finally, for j<k, as p↓0,
    Q(p)→1, Q(1−p)∼binom(k,k−j+1)p^(k−j+1),
so Γ(p)∼binom(k,k−j+1)p^(k−j+1), with exponent≥2 and endpoint derivative zero. For j=k the exponent is 1 with coefficient k, giving repelling endpoint, and reflection applies at p=1. This proves Theorem 1 completely.

## 5. Exact correction to the numerical table

The source Table 1 (p12) lists k=8,j=7 as type(ii). In fact 
    β_(8,7)=8 binom(7,6)/Σ_{v=0}^6 binom(8,v)=56/247<1,
and j<k. Theorem 1 therefore proves type(iii), with a noncentral repelling p_*. For reproducibility and an explicit interval, evaluate (3) after multiplying P(a/b) by b^(k+1), equivalently
    R(a,b)=Σ_{v=0}^6 binom(8,v)(a^(v+1)b^(8−v)−a^(8−v)b^(v+1)).
At a=44,b=956 this integer is 579864578816250196525056>0; at a=45,b=955 it is −185769413339683113281250<0. Thus p_*∈(0.044,0.045); numerical approximation 0.0447603994 is explanatory only. The root's existence and uniqueness require no numerical solution. All other type entries for k=2,...,9 agree with corrected classification; the original table's listed type(ii) k=8 includes both j=7 and j=8, but only j=8 is type(ii). The authors' useful numerical type classification is thus exact in principle, with this one missed small threshold.

A complete short integer certificate for table types and the bracketing inequalities is:
    from math import comb
    for k in range(2,10):
        row=[]
        for j in range(1,k+1):
            S=sum(comb(k,v) for v in range(j))
            B=k*comb(k-1,j-1)
            row.append("II" if j==k else "III" if B<S else "I")
        print(k,row)
    def R(a,b):
        return sum(comb(8,v)*(a**(v+1)*b**(8-v)
                   -a**(8-v)*b**(v+1)) for v in range(7))
    assert R(44,956)>0>R(45,955)
This supplements the exact proof; no floating-point arithmetic is necessary.

## 6. Sharp transition rank as k grows

Let j_c(k) be the smallest j∈{1,...,k} with β_(k,j)<1 (exists since j=k). Then β≥1 at all lower j, and β<1 at all j≥j_c(k). To see this, for j≤(k+1)/2 binomial coefficients up to j−1 are increasing, so
    Σ_{v<j} binom(k,v) ≤ j binom(k,j−1)
                          ≤ (k−j+1) binom(k,j−1)
                           = k binom(k−1,j−1).
Beyond that half-range, the numerator binom(k−1,j−1) is decreasing, while denominator strictly increases, so β strictly decreases there. Thus the threshold is unique and exact. The j_c threshold includes j=k of type(ii) and any earlier j with type(iii).

**Theorem 2.** As k→∞,
    j_c(k)=(k+1)/2 + (1/2) sqrt[(k−1)(log k−log(2π)+o(1))]. (5)
In particular j_c(k)/k→1/2. This exact statement is for the two-point transition only; the source's separate broader-space heuristic near 0.7 was explicitly not offered as universal, and is not addressed here. For all sufficiently large k, type(iii) occupies the full set j_c(k)≤j<k.

Proof: write n=k−1, m=j−1, x=m−n/2=j−(k+1)/2. Then
    β=(k/2) P(Bin(n,1/2)=m)/P(Bin(k,1/2)≤m).            (6)
For x=O(sqrt(k log k)), Stirling's formula uniformly gives
    P(Bin(n,1/2)=n/2+x)=sqrt[2/(π n)] exp(−2x²/n+o(1)).
To detail the uniform error, writing y=x/n=o(1), entropy expansion at 1/2 is log2−2y²+O(y⁴) with cancellation of odd powers by symmetry; errors in exponent are O(x⁴/n³)=O(log² k/k)→0. Stirling prefactor relative error is O(1/n+y²)→0 as both counts linear. Thus formula holds for either allowed parity. If x/√k→∞, the denominator in (6) tends to one by Chebyshev, since m−k/2=x−1/2. For x=c√(k log k)+O(1) at fixed c>0 this yields β=k^(1/2−2c²+o(1))/√(2π). Comparing c<1/2 and c>1/2 proves
    j_c(k)−(k+1)/2∼(1/2)√(k log k).
In particular j_c<k eventually, and x at the threshold satisfies the regime just justified. To sharpen the constant, note the adjacent ratio
    β_(k,j+1)/β_(k,j)=(k−j)/j * Σ_{v<j}binom(k,v)/
                                   Σ_{v<j+1}binom(k,v).
At j=j_c−1 both factors tend to one. First since j/k→1/2. Second because both sums divided by 2^k tend one (positive deviations above √k), also directly from Chebyshev. By threshold definition β_(j_c−1)≥1>β_(j_c), these adjacent ratios→1 imply β_(j_c)→1 (and β_(j_c−1)→1), hence logβ_(j_c)→0. Taking logarithms of (6) with the uniform local approximation at the threshold gives
    0 = (1/2)log k−(1/2)log(2π)−2x²/(k−1)+o(1).
This rearranges to (5), taking the positive root. Integer rounding is absorbed in the stated o(1) inside the logarithmic quantity, as justified by the adjacent ratio argument.

## 7. Location of the repelling threshold in two useful regimes

For each type(iii) pair let p_*=p_*(k,j). Its defining relation is
    Q(1−p_*)/Q(p_*)=p_*/(1−p_*).                         (7)
We establish two complementary asymptotic formulas.

**Theorem 3(a).** If j_k/k→q∈(1/2,1), then eventually type(iii), and
    p_* = 1−j_k/k
          + sqrt[q(1−q)/k] Φ^−1((1−q)/q)
          + o(k^−1/2),                                   (8)
where Φ is the standard normal CDF.

Proof: eventual type(iii) by (5) and j_k<k eventually. For each fixed real c define p(c)=1−j_k/k+c/√k, lying in (0,1/2) for large k. Then Q(p(c))→1 by law of large numbers (its binomial mean is asymptotically (1−q)k<qk). Meanwhile Q(1−p(c))=P(Bin(k,j_k/k−c/√k)≤j_k−1). Its standardized threshold from its binomial mean is 
    (c√k−1)/sqrt[k(1−p(c))p(c)] → c/sqrt[q(1−q)].
Triangular binomial CLT applies since success probabilities tend to q∈(0,1) (e.g. uniform Berry–Esseen over a compact interior interval), yielding Q(1−p(c))→Φ(c/sqrt[q(1−q)]). Also p(c)/(1−p(c))→(1−q)/q. Thus the sign of the difference in (7) at p(c) is eventually strictly negative when c<c0:=sqrt[q(1−q)]Φ^−1((1−q)/q), and strictly positive when c>c0. By Theorem 1 the difference is negative below unique p_* and positive above it, since its sign equals that of Γ(p)−p. For every fixed ε>0, candidates c0−ε and c0+ε therefore bracket p_* for large k. Let ε↓0, proving (8).

**Theorem 3(b).** For fixed integer r≥1 and j=k−r, eventually type(iii), with
    p_* ∼ [(r+1)!]^(1/r) k^(−(r+1)/r).                    (9)

Proof: eventual type(iii) by (5). For a fixed c>0 put p(c)=c[(r+1)!]^(1/r) k^(−(r+1)/r), so kp(c)→0. Here Q(p(c))→1 (in fact binomial count is zero with probability→1). The other factor Q(1−p(c)) equals P(Bin(k,p(c))≥r+1). It is asymptotic to binom(k,r+1)p(c)^(r+1): its first summand has factor (1−p)^(k−r−1)→1 as kp→0, and ratios of successive masses in this upper tail are bounded above by kp/[(r+2)(1−p)]→0, so remaining summands negligible. Therefore
    [Q(1−p(c))/Q(p(c))]/[p(c)/(1−p(c))]
      ∼ binom(k,r+1)p(c)^r → c^r.
For c<1 ratio eventually <1, for c>1 >1, and the root/sign characterization again brackets p_* between these candidates. This proves (9). Notice that j=k itself is entirely different (type(ii) and no extra root), so r≥1 restriction essential.

## 8. Scope and verification

This manuscript fully answers the source's analytic two-point fixed-point and dynamics question, including its numerical types, table correction and transition asymptotics. Its proof uses only binomial identities, strict monotonicity, Descartes' rule of signs, elementary asymptotic estimates and continuity. It does not classify dynamics on three or more points, and it is not a separate claimed disproof of the already addressed Conjecture 5. The previously published formula and numerical discovery of the three regimes remain credited. No definitive novelty, external peer-review or formal verification claim. Independent internal audits checked coefficient sign pattern/reciprocity, possible neutral equality, rational table bracket, exact threshold monotonicity, Stirling precision, triangular CLT and fixed deficit regime.
