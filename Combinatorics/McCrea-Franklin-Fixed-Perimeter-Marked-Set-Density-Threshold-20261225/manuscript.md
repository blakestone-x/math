# Fixed-perimeter Franklin comparisons for arbitrary marked sets: exact density threshold, periodic prefactors, and critical oscillations

**Status.** Mathematically passed two independent internal reviews (research director and independent skeptical reviewer), including all arbitrary-set counting formulas, irreducibility/norm argument, fixed-period prefactor and nonperiodic discrepancy/oscillation. No machine-formal or external referee claim. Original proof frozen at SHA256 d4547c03e4390918e10a61d0b2893194fc5426397c5384fd6ae2a909f9951f6c (19,721 UTF-8 bytes); the mathematical text is unchanged. It addresses the related periodic marked-set question in the last paragraph of §9 of Marcus McCrea, *Fixed-perimeter Franklin statistics and an eventual inequality*, arXiv:2609.12005v2 (5 November 2026), also raised structurally in §8. It does NOT claim a new proof of the earlier Gray–Payne–Swisher–Watson fixed-j conjecture or McCrea's Conjecture 9.2 (the latter already has Cinna Davis's public proof and Lean formalization). The primary comparison below is for k≥3, as in McCrea's open-problem context. The nonperiodic critical analysis also applies to k=2.

## 1. Definitions and results

A nonempty partition has multiplicities m_i≥0 at positive integer part sizes, largest positive part s, and perimeter n=s+Σm_i−1. Fix an integer k≥2 and j≥0. Let D_{j,k}(n) count partitions of perimeter n with exactly j part sizes of multiplicity at least k. For a fixed set S⊆positive integers, let O_{j,S}(n) count partitions of perimeter n with exactly j distinct occurring part sizes in S (multiplicities positive, however large). This extends the source's O statistic from the multiples of k to arbitrary marked sets.

Put ρ=ρ_k∈(1/2,1) for the unique solution ρ+ρ²+...+ρ^k=1. Define
```
δ_k = 1 − log ρ / log(1−ρ).
```
It belongs to (0,1), since ρ>1/2 and both logs are negative. For k=2 it equals 1/2. Let δ∈[0,1] denote the asymptotic density of S, when it exists.

**Theorem 1 (all marked sets).** For fixed k≥2 and j≥0:

* If 0<δ<1, the exponential growth rate of O_{j,S} exists and is independent of j and the order of the marked positions:
  lim (1/n) log O_{j,S}(n)=−log σ_δ,
  where σ_δ∈(1/2,1) uniquely solves σ_δ=(1−σ_δ)^{1−δ}.
* Consequently, if δ>δ_k, then D_{j,k}(n)>O_{j,S}(n) eventually, and if δ<δ_k with |S|≥j then D_{j,k}(n)<O_{j,S}(n) eventually. If |S|<j then O is identically zero and D is eventually positive.
* At density zero and |S|≥j, the O growth rate is log 2. At density one, O is subexponential in the sense O≤exp(o(n)); this includes counts that vanish. The strict comparisons above therefore extend to both endpoints under the stated existence condition.
* For every k≥3, δ_k is irrational. In particular, every nontrivial periodic marked set has density different from δ_k. Thus for all periodic S, all fixed j, k≥3, the density threshold completely classifies the eventual strict inequality, and the nontrivial comparisons are exponentially separated.

**Theorem 2 (periodic prefactors).** Suppose S is periodic with period M, containing R marked positions per period, 0<R<M. Write σ=σ_{R/M}. Let
```
A(q)=q/(1−q), B(z,q)=q(1+zq/(1−q)),
w_i(z,q)=B(z,q) if i∈S, otherwise A(q),
P(z,q)=A(q)^{M−R} B(z,q)^R,
N(z,q)=Σ_{s=1}^M [Π_{i<s} w_i(z,q)] A(q) z^{1_{s∈S}}.
```
Here membership in S is evaluated on 1,…,M. Define P0=P(0,q), P1=[z]P, N0=N(0,q). Then
```
O_{j,S}(n) ~ [N0(σ) P1(σ)^j / (j! [σ P0'(σ)]^{j+1})] n^j σ^{-n}.
```
The prefactor is strictly positive. It depends on the location of the marked residues only through N0(σ); the exponential rate depends only on their density.

**Theorem 3 (critical sublinear discrepancy).** Suppose 0<δ<1, 0<α<1, and the cumulative number M_S(s)=|S∩[1,s]| satisfies
```
M_S(s)=δs+c s^α+o(s^α)
```
for c∈R. Put u=1−δ, σ=σ_δ, and
```
x_* = (1−σ)/(1−δσ) ∈(0,1),
L = log(1/(1−σ)) >0.
```
Then for every fixed j,
```
log O_{j,S}(n) = −n log σ − c x_*^α L n^α + o(n^α).
```
The same formula holds with c replaced by a bounded slowly varying real sequence c(s) satisfying sup_{a≤x≤b}|c(⌊xn⌋)−c(n)|→0 for all 0<a<b<∞, and cumulative error o(s^α); no positivity or convergence of c is required.

At δ=δ_k and any 0<α<1, choose a marked set with M_S(s)=floor(δ_k s+s^α) for all sufficiently large s. Then D>O eventually. Replacing plus by minus gives O>D eventually. There is also an explicit marked set with
```
M_S(s)=floor(δ_k s+s^α sin(log log s))
```
for all sufficiently large s, for which each strict comparison holds on infinitely many integer perimeters n. Thus the critical density does not determine eventual dominance once periodicity is dropped. The variation is exponentially large on the sublinear scale, not just a constant prefactor.

These definitions are literal for the two statistics in the source. Theorems 1 and 2 answer its periodic marked-set question for fixed k≥3. The critical result explains why extending such a characterization using density alone to all nonperiodic sets would be false.

## 2. Multiplicity statistic: a reference coefficient estimate

We provide the short derivation rather than relying on an asymptotic normalization. Write z to mark part sizes with multiplicity at least k and q to mark the perimeter. Each nonterminal size contributes
```
A_D(q)+z B_D(q),   A_D(q)=q+q²+...+q^k,
B_D(q)=q^{k+1}/(1−q).
```
The terminal size has positive multiplicity, hence contributes
```
N_D(q)+z C_D(q),    N_D(q)=q+...+q^{k−1},   C_D(q)=q^k/(1−q).
```
The product over sizes counts each nonterminal size with one q from the largest-part contribution, and the terminal with none, giving perimeter exactly n. Therefore
```
Σ_{n,j} D_{j,k}(n) z^j q^n = (N_D+z C_D)/(1−A_D−z B_D).
```
For j=0 the fixed-j generating function is N_D/(1−A_D). For j≥1 it is
```
N_D B_D^j/(1−A_D)^{j+1} + C_D B_D^{j−1}/(1−A_D)^j.
```
At the positive root ρ the first term has a pole of exact order j+1, and every other pole has larger modulus. To see uniqueness, if |q|≤ρ and A_D(q)=1 then 1≤A_D(|q|)≤1; equality in the triangle inequality forces q and q² to have the same argument and sum to a positive real, hence q=ρ. The root is simple since A_D'(ρ)>0. The possible pole q=1 lies strictly farther away.

Expansion of the finite rational function around ρ yields
```
D_{j,k}(n) ~ [N_D(ρ) B_D(ρ)^j / (j! [ρ A_D'(ρ)]^{j+1})] n^j ρ^{-n}.
```
This follows directly from [q^n](1−q/ρ)^{-j−1}=binom(n+j,j)ρ^{-n} and lower pole orders. In particular D is eventually positive, with log D=−n log ρ+O(log n). The result is the source's fixed-j estimate, not a novelty claim.

## 3. Arbitrary marked sets: exact largest-part counts

Let U(s)=s−M_S(s), and use binomial coefficients with out-of-range lower index interpreted as zero. For largest part s, a partition's total number of parts is T=n−s+1, which must be positive.

If s∉S, select j marked sizes from the M_S(s) marked positions below s. The chosen marked sizes and the size s each require at least one part; unmarked sizes other than s may have zero parts. The number of available multiplicity slots is U(s)+j. Subtracting these j+1 required parts, stars and bars gives the contribution
```
binom(M_S(s),j) binom(n−s+U(s)−1, U(s)+j−1),
```
provided T≥j+1 (otherwise zero). Here U(s)≥1 since s∉S.

If s∈S, choose j−1 additional marked sizes; the maximum itself is included. For j≥1, the contribution is
```
binom(M_S(s)−1,j−1) binom(n−s+U(s), U(s)+j−1)
```
provided T≥j (otherwise zero). When j=0 this case contributes zero. These formulas cover all s from 1 to n and sum to O_{j,S}(n). They are exact without periodicity.

For 0<δ<1 let u=1−δ. Uniformly over integers 1≤s≤n, the density assumption implies U(s)=us+o(n). Indeed for s large the discrepancy is bounded by εs, and the finite smaller s are absorbed by o(n). For all nonzero contributions, the logarithm of the second binomial is
```
H(n−s,U(s)) + O_j(log(n+1)),
H(t,v)=(t+v)log(t+v)−t log t−v log v,
```
with 0 log 0=0. The estimate follows from Stirling with O(log(n+1)) error at all indices (including 0), since the binomial's two indices differ from t and v by bounded integers depending only on j and the terminal type. Equivalently, changing integer arguments by fixed amounts changes their factorial log by O_j(log(n+1)). The first binomial lies between 1 and n^j in nonzero terms. Thus the log of each nonzero term is H(n−s,U(s))+O_j(log(n+1)). Upper bounds are valid even if terminal feasibility fails, by ignoring that contribution. Summing over at most n terms adds O(log n) to the maximum log. No lower bound is asserted for a zero term.

The homogeneity H(nt,nv)=nH(t,v) and uniform continuity on the compact nonnegative range of t,v imply uniformly in s
```
n^{-1} H(n−s,U(s)) = F_δ(s/n)+o(1),
F_δ(x)=H(1−x, u x)
      =(1−δx)log(1−δx)−(1−x)log(1−x)−u x log(u x).
```
The continuous function F_δ vanishes at both endpoints, and is strictly positive inside. To find its unique maximum, for interior x put p=(1−x)/(1−δx). Then 1−p=u x/(1−δx), and
```
F_δ'(x)=log p − u log(1−p).
```
The function p(x) strictly decreases from 1 to 0, whereas log p−u log(1−p) strictly increases with p, ranging from −∞ to +∞. Hence F has a unique interior maximizer x_* where p=σ solving σ=(1−σ)^u. Solving for x_* gives (1−σ)/(1−δσ). Its value is
```
F_δ(x_*)=−(1−x_*)log σ−u x_* log(1−σ)=−log σ.
```
In the final equality use logσ=u log(1−σ).

For the lower bound choose an unmarked integer s with s/n→x_*. Such a choice always exists: any fixed relative neighborhood of x_* contains u times its length plus o(n) unmarked integers by the density assumption, and u>0. Since δ>0, M_S(s)→∞, so all chosen j marked sizes exist. Since x_*<1, T≥j+1 eventually. This term is nonzero, and the uniform log estimate gives the lower limit matching the upper. This proves the interior case of Theorem 1.

At δ=0 with |S|≥j, use the same argument with u=1, σ=1/2, x_*=1/2. The chosen unmarked terminal exists by density one of the complement, and M_S(s)≥j eventually even if S is finite. The lower estimate still holds. At δ=1, U(s)=o(n) uniformly, so sup_s H(n−s,U(s))=o(n), giving an O upper bound exp(o(n)), irrespective of zero terms. If |S|<j then no partition satisfies the count.

The map δ↦σ is strictly increasing on [0,1): for 0≤δ₁<δ₂<1, at σ_{δ₁}, (1−σ)^{1−δ₂}>(1−σ)^{1−δ₁}=σ, so the unique zero for δ₂ lies strictly to its right. At δ=δ_k, σ=ρ. Comparison with §2 proves both strict sides and the endpoint assertions.

## 4. Why periodic equality of exponents is impossible for k≥3

The polynomial f(X)=X^k−X^{k−1}−...−1 is monic integral with constant −1. We recall its elementary irreducibility argument in full. Multiplying by X−1 gives
```
(X−1)f(X)=X^{k+1}−2X^k+1.
```
For r>1 sufficiently near 1, r^k(2−r)>1 because its derivative at 1 is k−1>0. On |z|=r, |z^k(z−2)|≥r^k(2−r)>1. Rouché's theorem says that z^k(z−2)+1 has exactly k roots inside this circle, since z^k(z−2) has the k roots at zero and z=2 is outside for r<2. The only unit-circle root of the former polynomial is z=1: its equation implies |2−z|=1 for |z|=1, forcing z=1. The root at 1 is simple since f(1)=1−k≠0. Taking r down to 1 shows f has k−1 roots strictly inside the unit circle and one outside, counting multiplicities. More explicitly, the counts for all sufficiently small r and the finite root set leave no other unit-circle roots or roots in a fixed annulus near it. If f factored in Q[X], Gauss's lemma would give monic nonconstant integral factors. At least one factor would have all roots strictly inside the unit circle, hence nonzero integer constant of modulus <1, impossible because f(0)=−1. Therefore f is irreducible.

Its reciprocal up to sign is g(X)=X+X²+...+X^k−1. The positive root ρ has degree k, is an algebraic integer and a unit, with absolute field norm 1. Moreover
```
Norm_{Q(ρ)/Q}(1−ρ)=g(1)=k−1.
```
If δ_k=R/M rational with integers 0<R<M, then ρ^M=(1−ρ)^{M−R}. Taking absolute norms gives 1=(k−1)^{M−R}, impossible for k≥3. This proves irrationality and exact periodic separation. It avoids all equality-of-leading-constant ambiguities in the related open question at these moduli. At k=2 the same norm obstruction is absent and indeed ρ²=1−ρ; the present periodic strict-side theorem deliberately does not assert a universal comparison for arbitrary half-density periodic marks.

## 5. Periodic prefactors

Suppose now 0<R<M. At any nonterminal size i the permitted multiplicity contributes A(q) when unmarked, and B(z,q)=q+z q²/(1−q) when marked (zero multiplicity unmarked, all positive multiplicities marked). At the terminal size the contribution is A(q) without an extra q, multiplied by z if the size is marked. Multiplying all previous nonterminal weights and then the terminal gives the finite within-period numerator N of Theorem 2. Summing over any number of full preceding periods yields the exact bivariate rational function
```
Σ_{n,j} O_{j,S}(n) z^j q^n = N(z,q)/(1−P(z,q)).
```
The zero-mark part is
```
P0(q)=q^M/(1−q)^{M−R},   P1(q)=R P0(q) q/(1−q).
```
Its positive root equation P0(σ)=1 is precisely σ=(1−σ)^{1−R/M}, and P0'(σ)>0. For uniqueness in the closed disc of radius σ, use the positive coefficients of P0 in every degree M,M+1,… (because M−R≥1). Equality in |P0(q)|≤P0(|q|)≤1 forces consecutive powers q^M and q^{M+1} to align and the value to be positive, hence q=σ. Again all q=1 singularities lie farther away.

Expand the denominator as a formal power series in z:
```
1/(1−P)=Σ_{h≥0} (P−P0)^h/(1−P0)^{h+1}.
```
The fixed coefficient [z^j] has highest pole order j+1 from h=j only, with numerator N0 P1^j. The other terms have lower pole order because P−P0 is divisible by z. Here P1(σ)>0 and N0(σ)>0 because at least one terminal residue is unmarked, and all preceding w_i(0,σ)>0. The local expansion in 1−q/σ now proves the prefactor formula exactly as in §2, with possible lower-order error O(n^{j−1}σ^{-n}) for j≥1 and exponentially smaller error for j=0. This also shows how residue ordering affects the prefactor only. The cases R=0 or R=M follow from §3 and are not claimed to have this pole formula.

## 6. Quantitative critical discrepancies and oscillation

Suppose M_S(s)=δ s+c(s)s^α+o(s^α), with c(s)=c constant or the bounded slowly varying sequence specified in Theorem 3. Put c_n=c(n). For s/n in an arbitrary compact subinterval K of (0,1), the assumption and boundedness give uniformly
```
U(s)=u s−c_n s^α+o(n^α).
```
At x=s/n∈K, H(n−s,v) has first v-derivative log((n−s+v)/v), and second derivative 1/(n−s+v)−1/v, of absolute value O_K(1/n) when v stays within o(n) of us. Taylor expansion therefore gives, uniformly on K,
```
H(n−s,U(s)) = nF_δ(x)−c_n x^α n^α log((1−δ x)/(u x))+o(n^α),
```
because n^{2α−1}=o(n^α). Write W(x)=x^α log((1−δx)/(u x)). This is continuous near x_*, and W(x_*)=x_*^α L.

First choose an unmarked s with s−nx_*=o(n^α). Existence follows from the cumulative formula: for any ε>0, the interval of integers with |s−nx_*|≤ε n^α contains 2u ε n^α+o(n^α) unmarked integers. To check the error, the endpoint c(s) values both equal c_n+o(1), and their s^α both equal (nx_*)^α+o(n^α), so their discrepancy difference is o(n^α). Since this holds for each fixed ε, take the nearest unmarked integer, which then has the stated o(n^α) distance. The earlier feasibility arguments ensure its contribution is positive for n sufficiently large. By smoothness, bounded second derivative of F near x_*, and F'(x_*)=0, we have n(F(s/n)−F(x_*))=o(n^{2α−1})=o(n^α). Its log count is therefore nF(x_*)−c_n W(x_*)n^α+o(n^α), furnishing the lower bound.

For the upper bound, select a maximizing nonzero largest-size term; one exists since the lower term is positive eventually. Its s/n tends to x_* by the uniqueness of the continuous maximum and the uniform first-order estimates in §3 (the selected term has log/n→F(x_*)). Thus it eventually lies in some fixed K compactly inside (0,1), so the Taylor estimate applies. Since F(s/n)≤F(x_*), W(s/n)→W(x_*) and c_n is bounded, its log is at most nF(x_*)−c_n W(x_*)n^α+o(n^α). The sum over n possibilities adds O(log n)=o(n^α), giving the upper bound. Fixed j also contributes only O_j(log n). This proves Theorem 3.

To realize the prescribed cumulative counts, let g(s)=δ s±s^α or g(s)=δs+s^α sin(log log s) for sufficiently large real s. Each has derivative δ+o(1), so for large integers s the increments g(s+1)−g(s) lie strictly between 0 and 1. Hence the floor increments are 0 or 1, and the floor at a sufficiently large starting integer s0 lies between 0 and s0. Choose any prefix of s0 positions with exactly floor g(s0) marks and thereafter use these floor increments, defining a fixed subset S of the positive integers. All three sets have density δ. For the oscillatory one, sup_{a≤x≤b}|sin(log log(xn))−sin(log log n)|→0, since log log(xn)−log log n=O_{a,b}(1/log n); the integer rounding introduces vanishing additional error. Thus the theorem applies. At δ=δ_k we have σ=ρ. Comparison to log D=−n logρ+O(log n) proves the opposite eventual signs for ±, and the oscillatory example has opposite signs for integer subsequences where sin(log log n) tends to 1 and −1. Such subsequences exist by taking the nearest integers to exp(exp(π/2+2πm)) and exp(exp(3π/2+2πm)); rounding changes the phase by o(1). Both signs are strict for all sufficiently late terms of these subsequences. The conclusion concerns fixed j and a single fixed marked set, not a sequence of sets depending on n.

## 7. Scope, prior and verification

Primary source: Marcus McCrea, *Fixed-perimeter Franklin statistics and an eventual inequality*, arXiv:2609.12005v2, https://arxiv.org/abs/2609.12005v2, §§2–5 and related open problem at end of §9 (printed pp. 12–13). The earlier fixed-j theorem and its exact coefficient machinery are McCrea's. Cuthbertson, arXiv:2609.17389, independently resolves the earlier fixed-j Franklin comparison. Gray, Payne, Swisher and Watson, *Fixed perimeter analogues of some partition results*, Discrete Math. 349 (2026), 114968, DOI 10.1016/j.disc.2025.114968, arXiv:2502.12394, supplies the original definitions and exact k=2 identity. Their separate modulus tipping-point conjecture and critical cancellation are not new here: MathDB presents a simple pole comparison, and Zixuan He, WRS-P001051-v1 (1 December 2026), DOI 10.5281/zenodo.24700522, gives complete exact critical cancellation. McCrea Conj9.2's linear-density j/n crossover has a public complete proof and Lean development by Cinna Davis, https://itsdavis.com/solved-conjectures/results/mccrea-single-crossover/ ; our question keeps j fixed and changes the set of marked sizes, not j/n.

Conventional indexed searches for the exact related periodic marked-set question and density threshold returned the original McCrea source, not the classification here. Internal repository code search exact source ID 2609.12005 returned no results. The direct WRS registry screen also returned zero results for the exact source ID 2609.12005, `periodic marked sets Franklin perimeter`, and `McCrea marked part sizes`. Cinna Davis's Conjecture 9.2 proof was directly confirmed and credited above; the distinct related question is not claimed there. These are specific provisional negative search results, not definitive priority certification. The elementary polynomial irreducibility argument uses classical Rouché and Gauss, and the coefficient method uses only classical Stirling and rational poles. The new claimed content is the full all-periodic density criterion at k≥3 and prefactor for any period, extension to all asymptotic-density sets, irrational threshold via field norm, and exact critical sublinear discrepancy and oscillation. No novelty for existing special cases or extra claim about arbitrary periodic half-density k=2, no formal verification label. An independent finite regression checker (included separately as `checker.js`) passed all 254 periodic marked sets of periods 1–7, 58,674 exact count/series/brute comparisons on perimeters through 11, and 2,794 partition totals. Finite regression is not the proof.
