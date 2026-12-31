# Frequency-group isolation: broader all-dimensional no-cancellation

Companion to base10926B. Retain ordered strictly disjoint hull 1D self-similar factors K_i, all 0<D_i<1, with lattice base ρ_i canonical if factor lattice. Group lattice factors by commensurability of their logarithmic periods 2|logρ_i|: i,j in same group iff their ratio is rational. Different groups may have arbitrary collective rational dependencies; only pairwise commensurability matters. Nonlattice factors not in groups.

## Theorem
The full Euclidean product F is Minkowski measurable if and only if every lattice frequency-group subproduct is Minkowski measurable (all nonlattice factors always measurable). Therefore:
- If any group contains a lattice factor j whose other group members have total codimension ∑_{i∈group,i≠j}(1−D_i)<2, F is not Minkowski measurable; includes every nonempty group of size≤3, regardless number of other groups or nonlattice factors.
- If a group consists of repeated copies of the identical lattice set (translations/reflections allowed), then F is not Minkowski measurable, regardless group size.
- In particular complete iff all factors nonlattice holds in any dimension whenever every commensurability group has size≤3, and all Cartesian powers of every 1D lattice Cantor set in the base class fail to be measurable.
No assertion that arbitrary heterogeneous commensurate groups of size≥4 are always nonmeasurable (if codimension condition fails).

We also record the following general Tauberian relation, with no self-similarity: for any nonempty compact A⊂R^m and k≥1 integer, A^k is Minkowski measurable iff A is, and if dim_M A=D and content M then
 dim_M A^k=kD,    M(A^k)=M^k Γ(1+(m−D)/2)^k/Γ(1+k(m−D)/2).
More generally products of measurable factors are measurable with summed dimensions and the corresponding product of Gamma factors over the total Gamma factor. If every factor but one is measurable and total product measurable, the remaining factor is measurable. The statement includes positive-volume and zero-dimensional cases via nonnegative exponents in the Tauberian theorem.

## 1. Heat-distance transform and classical Tauberian criterion
For compact nonempty A⊂R^m let V_A(r)=Leb_m(A_r), and
 L_A(λ)=∫_{R^m} exp(−λ dist(x,A)^2) dx, λ>0.
This finite positive integral is Laplace–Stieltjes transform of the nondecreasing right-continuous function W_A(u)=V_A(√u), u≥0, taking W_A(0−)=0 (so includes atom if A has positive volume). Tail growth at most C(1+u^{m/2}) since A bounded, so transform finite. The classical Karamata Abelian–Tauberian theorem for Laplace–Stieltjes transforms (at zero by reciprocal scale version; Bingham–Goldie–Teugels, Regular Variation, Thm1.7.1) for nonnegative exponent a gives equivalence
 W_A(u)∼M u^a (u↓0)  iff  L_A(λ)∼M Γ(1+a) λ^{−a} (λ↑∞),
for M>0, including a=0. Thus for a=(m−D)/2 this is equivalent to Minkowski measurability at dimension D (positive finite content and dimension automatically follows from asymptotic). No hidden signed measure or Tauberian regularity assumption: W monotone, right-continuous, nonnegative and transform finite. Abelian can also follow by integration by parts. For product in Euclidean direct sum, squared distances add and Fubini gives exact
 L_{∏ A_i}(λ)=∏_i L_{A_i}(λ).
Consequently the general product claims above follow by multiplying positive asymptotics, or taking positive kth roots when all factors identical. When one factor remaining unknown, dividing gives power asymptotic; exponent for remaining factor must be in [0,m_i/2] because L_{A_i} is bounded above for λ≥1 by L(1), and lower by point Gaussian integral π^{m_i/2}λ^{-m_i/2} centered at any point of A_i. This completes all claimed general Tauberian consequences. Classical Karamata credited, not first Tauberian theorem.

## 2. Periodic asymptotics of individual lattice transforms
For K_i in base class set a_i=(1−D_i)/2>0 and write t=logλ. By base distance density representation, with ε=e^{-t/2},
 e^{a_i t} L_{K_i}(e^t)=∫_0^∞ e^{-u²} ε^{D_i}H_i(ε u) du.      (A)
If nonlattice, base small-s asymptotic and dominated convergence show this tends to constant C_i=M(K_i)Γ(1+a_i) (also the Abelian half above).

For lattice factor, let ρ=ρ_i, gap limit G_τ of base (3), τ∈[ρ,1], and define
 P̃(τ)=∫_0^∞ e^{-u²}G_τ(u)du.
This is strictly positive and finite by G_τ(u)≍u^{-D_i}, constants uniform in τ. It is continuous in τ by DCT: step cutoff j_l(u;τ) fails local stability only at countably many u where τu/a_l is a power of ρ; for fixed limit τ these make a null set. Uniform bound C e^{-u²}u^{-D_i} integrable. Moreover P̃(ρ)=P̃(1) exactly since j_l(u;ρ)=j_l(u;1)+1, multiplying phase prefactor ρ^{D_i}=z0 cancels the increase in z0^{-j_l}. Thus with period T_i=2|logρ_i| define positive continuous T_i-periodic function
 P_i(t)=P̃(exp(−(t−T_i floor(t/T_i))/2)).
Then
 e^{a_i t} L_{K_i}(e^t) − P_i(t)→0 as t→∞.                      (B)
Proof: if not choose contrary sequence t_k→∞, extract convergent phase τ_k∈[ρ,1] with limit τ. By base density limit (3), ε_k^{D_i}H_i(ε_k u)→G_τ(u) a.e. and is bounded by C(1+u^{-D_i}) for ε_k≤1: small argument bound C s^{-D_i}, above fixed cutoff H finite/monotone, hence H(s)≤C(1+s^{-D_i}) globally. DCT in (A) gives P̃(τ) along subsequence; continuity gives P_i(t_k)→P̃(τ), contradiction. This proves full asymptotic difference, not merely pointwise phase sequences.

P_i itself is nonconstant: otherwise (B) and Tauberian criterion would give 1D Minkowski measurability, contradicted by classical 1D lattice theorem (Kombrink–Winter 2018/2020, also directly follows from base density jump and derivative of hypothetical monomial). No claim all P_i have equal phases.

## 3. Frequency group isolation
For any finite product of the factors, Minkowski dimension sum already proved by base tube sandwich. Let a=Σ_i a_i>0. Equation (B), nonlattice constant asymptotic and exact product factorization imply
 e^{a t}L_F(e^t) − (∏_{i nonlat} C_i) ∏_{i lat} P_i(t)→0.
All P_i are positive continuous periodic, bounded above and below positive. Thus F Minkowski measurable iff product ∏P_i(t) converges to a positive constant as t→∞ (by Tauberian criterion). Equivalently H(t)=Σ_{i lat} log P_i(t) tends to a constant c.

For each commensurability group G, H_G=Σ_{i∈G}log P_i has a common period L_G (choose any positive common integer multiple of finitely many commensurable T_i). Distinct groups' chosen L_G have irrational ratios, hence their frequency lattices (2π/L_G)Z intersect only at zero.
Suppose H(t)→c. For each nonzero ω, the mean
 lim_{R→∞} (1/R)∫_0^R H(t)e^{-iωt}dt =0
because replace H by H−c, whose bounded values tend zero, hence Cesàro absolute average→0; constant contributes zero. For any continuous periodic function with period L, that mean equals its Fourier coefficient at ω when ω∈(2π/L)Z, and zero otherwise (split integral over full periods and sum geometric progression, remaining bounded length). Fix group G and ω=2πk/L_G for integer k≠0. Other groups contribute zero since frequencies disjoint. Thus every nonzero Fourier coefficient of H_G vanishes. By uniqueness of Fourier coefficients for continuous periodic functions (Fejér means converge uniformly, for example), H_G is constant.

Conversely if every H_G constant, their sum constant and product normalized transform tends constant; full F Minkowski measurable. For each group alone asymptotics (B) show H_G constant iff its subproduct Minkowski measurable: if subproduct measurable then H_G tends constant, hence as periodic function equals constant; if constant then Tauberian yields measurable. This proves exact grouped equivalence. No collective torus density hypothesis or absence of rational relations among >2 frequencies is used; pairwise noncommensurability suffices.

The no-cancellation cusp in base §4 applies to any group with ≥2 members meeting stated codimension bound; singleton group fails by classical lattice result. A group of repeated identical factors up to translations or reflections has identical L(λ), so fails by general power criterion irrespective cardinality. This proves announced all-dimensional sufficient criterion. Mixed commensurate groups of larger size/codimension remain open under this method.
