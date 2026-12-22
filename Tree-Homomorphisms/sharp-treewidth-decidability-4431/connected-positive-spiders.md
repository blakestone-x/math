# co-∃R-completeness of homogeneous linear signed inequalities on connected positive spiders

Dec22. This strengthens [star polynomial complexity](star-co-etr-completeness.md) (polynomial star inequalities expand to disconnected forests) and signed forest co-∃R upper bound. Here the input is a LINEAR combination of CONNECTED trees, even highly symmetric positive spiders of identical order. No need to multiply density variables. Primary signed relation context BCNS §8; complexity source Schaefer–Štefankovič arXiv:2210.00571 Lemma2.8. Independent internal cold audit passed (exact Gram support, weighted homogeneity, explicit input size, polynomial existential membership). External priority remains provisional.

**Theorem.** The following validity problem is co-∃R-complete: given a finite rational linear combination Σ c_i t(S_i,U), where every S_i is a spider with all arm multiplicities even and at least three distinct arm lengths and all S_i in the instance have identical number of edges, decide whether it is nonnegative for EVERY bounded real symmetric kernel U. The same holds if kernels restricted to [-1,1], to PSD symmetric integral operators, or both. Every S_i is a connected positive tree, same number of vertices as one another. No claim for nonnegative graphon domain; PSD witnesses may have negative entries. No claim about complexity of comparison of just two individual spiders.

## 1. Exact monomial equivalence

Fix distinct positive integer lengths ℓ_1,...,ℓ_d, d≥3. Let P(X_1,...,X_d) be any real polynomial each of whose monomials has at least three distinct positive-exponent variables. For exponent vector α in a monomial, define spider S_α with α_i arms of length ℓ_i. Then for every symmetric kernel with operator T and constant e=1,
\[
       \sum_\alpha c_\alpha t(S_\alpha,U)
       =E P(T^{\ell_1}e,...,T^{\ell_d}e).
\]
If P≥0 for all real X then left side universally nonnegative.

Conversely if P(X)<0 at any real vector X, use the near-orthogonal spectral Gram family and one-distinguished-coordinate freedom of [large-support spider classification](../signed-spherical-and-spider-4436/spider-large-support.md). Fix sufficiently large positive R, with abstract diagonal PSD operator eigenvalues R^{ℓ_j}, j=0,...,d (ℓ0=0), constant-vector squared spectral mass proportional R^{−ℓ_j²}, normalized v_i=T_0^{ℓ_i}e_0/b_i, b_i=||T_0^{ℓ_i}e_0||>0. All offdiagonal Gram entries G_ij positive tiny, each mean to e_0 positive tiny, as proved there; Gram full rank. Prescribe one distinguished coordinate of v_i' equal to x_i=u X_i/b_i with e' coordinate u>0 sufficiently small. Zero x_i allowed: pair-private construction uses only small absolute bounds |x_i x_j|<G_ij/2, x_i²<1/4, so nothing requires x_i nonzero. Fill residual Gram by shared pair coordinates and private coordinates as in cited lemma; choose pair e' mass amplitudes η>0 tiny, recover private mean amplitudes positive, and fill leftover e' norm in blank coordinate. Thus all atom weights positive, exact Gram including e0, and outside distinguished coordinate at most two v_i nonzero. Finite PSD Gram realization yields bounded real symmetric operator kernel U with walk functions T^{ℓ_i}e taking exactly X_i at distinguished atom of mass u². At all other atoms, every P monomial vanishes since it uses ≥3 distinct variables. Therefore the displayed expression equals u²P(X)<0. This proves equivalence of universal signed (even PSD signed) inequalities with global polynomial nonnegativity for these monomial supports. It also shows why requiring at least three distinct arm lengths opens a large expressive class: residual pair support never contaminates the polynomial at the selected atom.

## 2. From global polynomial nonnegativity to equal-edge positive spiders

By Schaefer–Štefankovič arXiv:2210.00571 Lemma2.8, deciding whether an explicitly given integer polynomial P₀ on R^n ever takes a negative value is ∃R-complete even total degree≤6 (Remark2.9 lowers to 4). Take such input, so universal weak nonnegativity is co-∃R-hard under polynomial-time many-one reductions. First set
\[
 R(Y_1,Z_1,...,Y_n,Z_n,M_1,M_2,M_3)
 =M_1^2 M_2^2 M_3^2 P_0(Y_1^2-Z_1^2,...,Y_n^2-Z_n^2).
\]
The map Y²−Z² is onto each real coordinate, marker variables M_j free. Thus R globally nonnegative iff P₀ globally nonnegative. Every monomial has even exponents in all variables and contains the three marker variables; degree at most 18. If zero polynomial, trivial valid instance. Assign distinct positive arm lengths ℓ_i=2,...,2n+4 to Y,Z,M variables, and reserve new variable t for arm length1. Let D be an even integer at least the maximum weighted degree Σ_i ℓ_i α_i of all monomials of R (e.g. 18 max ℓ_i, even). Form weighted-homogeneous polynomial
\[
          Q(t,X)=t^D R(X_1/t^{\ell_1},...,X_{2n+3}/t^{\ell_{2n+3}})
\]
by denominator-cleared expansion. Every monomial has t exponent D−Σℓ_iα_i≥0 EVEN, all other exponents even, contains three markers of distinct lengths, weighted degree D. For t≠0, even power t^D positive, so Q nonnegative iff R nonnegative; at t=0 the implication from universal R≥0 extends by continuity, and negative R witness gives negative Q at t=1. Thus global Q≥0 iff global P₀≥0.

Translate each Q monomial to connected spider as §1. All arms lengths positive integers, at least three distinct ones via marker factors, every multiplicity even, so every individual spider density nonnegative for every real kernel (integrand product of even powers), and also positive graph via reflection at center pairing equal arm branches. Number of edges exactly D, number of vertices D+1 for every spider. Signed universal nonnegativity equivalent to Q≥0 by §1, including if host restricted PSD. Since homogeneous cross-graph degree D, any strict negative witness scales positively into [-1,1], preserving PSD and sign. This gives all stated domains.

Reduction polynomial time: P₀ fixed degree≤6 explicit polynomial, replacing by squares expands at most a fixed factor per monomial and introduces only O(n) variables, markers/homogenizing each monomial constant arithmetic; D=O(n) and each spider explicitly O(n) vertices/edges. Rational coefficients (indeed integer) polynomial bitlength. Number of monomials polynomial in input size; combine duplicates optional. This is a polynomial-time many-one reduction.

## 3. Complexity upper bound and scope

Finite signed forest realization [finite forest realization](../signed-forest-finite-witness-4429/theorem.md) gives exact atom bound polynomial in total vertices of the explicit spider input. PSD restricted realization preserves PSD. Encode counterexample by existential real equations for weights, symmetric kernel, tree recursions and sum<0, and PSD weighted operator matrix via principal minors or a matrix-factorization existential constraint A=BBᵀ (the latter polynomial size; zero padded weights fine). For [-1,1] domain homogeneous scaling suffices. Thus validity co-∃R-complete.

This strengthens co-∃R hardness for homogeneous star-only polynomial expressions: there, expansion produces disconnected forests; here all input graphs connected, equal size, positive, each a spider with at least three arm lengths. Arbitrary real global polynomial negativity is exactly reflected by the signed density linear functional via finite PSD kernels. Unlike general graph hom-density inequalities (undecidable even even-cycle-only by companion), tree case decidable, with tight co-∃R classification already on this restricted linear class. Claims about nonnegative graphon hardness only in separate homogeneous star-polynomial note; for this connected spider reduction the constructed PSD kernel need not be entrywise nonnegative. No absolute priority or publication claim. 
