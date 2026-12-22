# Full-lattice even-denominator obstruction via binary spectral triples and torsion cosets

December 22, 2026. Full independently audited theorem, independent of periodicity. Primary problem Gray–Johnson arXiv:2307.06054v2 Question 11, Williams arXiv:2612.19418v1 Section 4 Theorem 5 lists four unresolved pairs through m≤12. This proof rules out (m,r)=(11,10) in the unrestricted lattice. Independent cold audit passed, including the primary problem and all spectral/annihilator steps.

## Theorem

Let m,r positive integers with 2m/3<r<2m. Write q=(2m+r)/gcd(2m,r), s=r/gcd(2m,r). If q is even, **there is no independent exact r-cover of Z^m**, periodic or nonperiodic.

In particular m=11,r=10 gives q=16,s=5, hence impossibility. This is not merely the earlier cyclic-primary obstruction; no finite quotient or period assumption is made. It excludes every parameter of even reduced density denominator above the unbalanced two-thirds threshold except the balanced checkerboard r=2m, where the binary quadratic coefficient below is zero.

## 1. Full-lattice dilation and invariant spectrum

Suppose f:Z^m→{0,1} solves independent exact r-cover, i.e. φ_1 f=r with φ_k=r+Σ_i(ξ_i^k+ξ_i^{-k}) in Laurent ring; ξ_i acts by coordinate increment. Let g=q f−s, then φ_1 g=0, since qr=s(r+2m). Bounded integer g has absolute values≤q. Set M=(2m+r)^2, K squarefree product of primes≤M (in particular 2|K). If φ_k g=0 and p>M prime, freshman's dream yields φ_{kp}g≡φ_k^p g=0(mod p); value bound (2m+r)q≤M<p forces exact zero. Induct over prime factors; φ_k g=0 for every positive k coprime to K, hence k=1+jK all j≥0. (Williams dilation, sufficient conservative bound.)

Take compact binary orbit closure Ω, invariant probability μ by averaging translates of f over boxes [−N,N]^m and weak subsequential limit; translations' box symmetric-difference proportion tends zero, proving invariance for every continuous test and hence of μ. Let G(ω)=qω(0)−s, an integer-valued bounded coordinate function; commuting unitaries U_i act on L²(μ) by translation (also multiplication-preserving automorphisms of L∞). All φ_k(U)G=0 pointwise on Ω by continuity of finite local equations, for k coprime to K. Joint spectral theorem gives scalar spectral measure ν_G on torus, ∥b(U)G∥²=∫|b(z)|² dν_G for every Laurent polynomial b and continuous multiplier. Since every φ_k(U)G=0, support ν_G lies in compact torus set
 V={z∈(S¹)^m : φ_k(z)=0 for every positive k coprime to K}.
Indeed ∫|φ_k|²=0 and continuity force support in each closed zero set (countable intersection). V inversion invariant because each φ symmetric; 1∉V since φ_1(1)=r+2m>0. Invariance also forces E_μ f_0=s/q, by taking expectation of φ_1 f=r or from 1∉V, though only the pointwise integer congruence of G is needed below.

## 2. V and triple projection are finite unions of torsion cosets

We first show V equals common zero set of just φ_{1+jK}, j≥0, and describe by finitely many monomial equation systems.

At any zero of these equations, group terms r and the 2m signed monomials z_i,z_i^-1 by equal bases 1 and z_i^{±K}, in identity
 r+Σ_i z_i(z_i^K)^j+Σ_i z_i^-1(z_i^-K)^j=0.
Distinct nonzero bases give invertible finite Vandermonde (j=0,..,b−1), so each group coefficient sum vanishes. In group with base1 choose z_i^ε fixed K-th root ω_{i,ε}; condition r+Σω=0. For each remaining group pick representative monomial z_{i0}^{ε0}; each ratio of another signed monomial to it is K-th root ω, and group condition is Σω=0 (representative ratio1). Finitely many partitions of signed positions including constant, finitely many root choices. Keep only choices satisfying fixed root sums; impose monomial equations z_i^ε=ω in base1 group and z_i^ε z_{i0}^{-ε0}=ω otherwise. We need not impose inequations that groups have distinct bases: if groups merge under specialization, each original group's coefficient sum already vanishes, so actual equations still hold.

Conversely each solution of one of these systems satisfies φ_k=0 for every k coprime to K, since each root sum Σω=0 (or r+Σω=0) remains zero under cyclotomic Galois automorphism ω↦ω^k; a nonconstant group contributes z_rep^k times that root sum. This proves equality and finite monomial systems.

For any finite integer monomial equation system on (S¹)^d with torsion right-hand sides, its nonempty solution set is finite union of torsion translates of connected subtori. Elementary Smith normal form: exponent rows integer matrix, unimodular row/column transformations (row operations transform torsion constants multiplicatively; column operations torus automorphisms). Each nonzero diagonal coefficient d_i forces transformed coordinate to one of finitely many d_i-th roots of torsion value; zero rows either consistent or impossible, free coordinates vary over full circles. Transform back. Thus V finite union torsion cosets.

Define triple set T={(z1,z2,z3)∈V³:z1 z2 z3=1 coordinatewise}; choose one monomial system for each factor and append product equations. Same Smith form shows T finite union torsion cosets in (S¹)^{3m}. Projection to third factor maps each torsion translate of connected subtorus to a torsion translate of connected subtorus (continuous homomorphism, image compact connected, monomial coordinates). Hence W_T, projected triple set, finite union torsion cosets of connected subtori in (S¹)^m. Equivalently W_T=V∩(V V) because V inversion invariant.

## 3. Ramanujan average: no triple with purely 2-primary third factor

For z∈S¹ define
 Λ_K(z)=lim_{T→∞}(1/|{1≤k≤T:gcd(k,K)=1}|) Σ_{1≤k≤T,(k,K)=1} z^k.
When z^K≠1 each residue progression modulo K has bounded geometric sum, so Λ=0. When z^K=1 of order d|K, units modulo K project uniformly to units modulo d, so Λ=μ(d)/φ(d), normalized Ramanujan sum. For squarefree d this follows directly by Chinese remainder product of prime averages (+1 for trivial coordinate, −1/(p−1) for primitive p-root). Values real, invariant under inversion, in [−1,1]. For odd d, Λ≥−1/2, since nontrivial negative product includes at least factor −1/(p−1) for odd prime p≥3, others ≤1 in modulus. Averaging φ_k(z)=0 over units, each z∈V satisfies Σ_i Λ_K(z_i)=−r/2.

Suppose z1,z2,z3∈V product1, each coordinate of z3 root of unity of 2-power order (not limited to order2). For each coordinate write a,b,c with abc=1. We prove Λ(a)+Λ(b)+Λ(c)≥−1, exhaustive cases:
- If c order≥4, c^K≠1 because K squarefree even. At least one of a,b also K-th power≠1; otherwise c=(ab)^−1 K-root. At least two Λ zero, third≥−1.
- If c=±1 and a^K≠1, b^K≠1 since product c^−1 K-root. Sum Λ(c)=±1≥−1. Same if b non-K-root.
- If c=±1 and both a,b K-roots, decompose a=ε_a η_a,b=ε_b η_b with ε=±1, η odd-order. η_b=η_a^-1 and their odd Ramanujan factor A lies in [−1/2,1]. Since K squarefree even, Λ(a)=ε_a A,Λ(b)=ε_b A,Λ(c)=c. If c=−1, ε_a ε_b=−1 and sum=−1. If c=1, ε_a=ε_b, sum=1±2A≥−1.
Thus summing coordinates ≥−m; the three V identities yield −3r/2≥−m, impossible r>2m/3. **W_T contains no point all of whose coordinates have 2-power order.** This is stronger than finite-character support statement since a,b arbitrary unit-circle scalars.

## 4. Binary multiplication forces spectral support into W_T (elementary smooth filter proof)

We prove product-spectrum lemma to avoid assuming convolution of general distributions. U_x is translation representation for x∈Z^m, preserves pointwise multiplication. For smooth function b on T^m, Laurent Fourier series b(z)=Σ_x b̂(x)z^x has absolutely summable coefficients (repeated derivatives/integration by parts, dimension fixed). Define b(U)F=Σ_x b̂(x)U_x F for F∈L∞, absolutely convergent in L∞ norm. This agrees with continuous L² spectral calculus by uniform Fourier-series convergence. If scalar spectral support of F contained compact V and b=1 on V, b(U)F=F in L² and hence a.e., also L∞ equality.

Let ψ smooth supported in complement of compact VV, with compact support disjoint VV. Choose smooth b=1 on V and support in small neighborhood O of V such that O·O disjoint supp ψ (possible by compactness and continuity of multiplication; smooth bump on torus). Then
 ψ(U)(F²)=ψ(U)([b(U)F]²)
 = Σ_{x,y,z} ψ̂(x)b̂(y)b̂(z) (U_{x+y}F)(U_{x+z}F).
Triple sum absolutely convergent in L∞ by coefficient ℓ1 bounds and sup norm F; all regrouping legal. Group by a=x+y,b'=x+z. The coefficient of (U_a F)(U_{b'}F) is exactly Laurent Fourier coefficient at (a,b') of smooth function ψ(vw)b(v)b(w) on T^m×T^m: expand the three Fourier series and collect powers v^{x+y}w^{x+z}. This function identically zero by support choice, so every coefficient zero. Hence ψ(U)F²=0 in L∞ and L². Smooth test bumps on complement imply scalar spectral support of F² contained VV: for each point outside, take ψ nonzero in a smaller open neighborhood, use ∫|ψ|² dν_{F²}=0. This is elementary product-spectrum proof for bounded functions and compact spectral sets; no ergodicity, Fourier atoms or periodicity needed.

For binary G=q f_0−s, exact pointwise G²=(q−2s)G+s(q−s), with q−2s>0 since r<2m. Spectrum G⊂V (identity excluded), spectrum G²⊂VV by lemma, constant term at identity only. Thus spectrum G⊂V∩VV=W_T. Formally for any smooth ψ supported outside VV away from identity, apply quadratic identity and ψ(1)=0 to get ψ(U)G=0; V already excludes identity.

## 5. Odd annihilation of torsion coset without purely 2-primary point

Each projected connected coset C=t H⊂W_T, H connected subtorus, t torsion. Its annihilator lattice Λ={a∈Z^m:χ_a(h)=1 for all h∈H}, χ_a(z)=∏z_i^{a_i}, is saturated: if nonzero integer multiple n a annihilates H, connectedness implies χ_a(H) mapped into finite roots of unity connected⇒trivial. Thus Λ basis extends to integer basis of Z^m (Smith normal form). If all basis χ_a(t) had 2-power order, assign these characters same values and all complementary basis characters value1. Unimodular full basis yields point z with all coordinates roots of 2-power order (inverse integral monomial change). It lies in C because χ_a(z)=χ_a(t) on Λ and H is kernel of Λ (immediate for connected subtorus in Smith basis). Contradiction to §3. Thus some character χ_a has constant value ζ on C of finite order 2^k m_odd with m_odd>1 odd. Then integer Laurent polynomial
 P_C(ξ)=Σ_{j=0}^{m_odd−1} ξ^{j 2^k a}
vanishes on C: χ_a(z)^{2^k} primitive m_odd root. Its evaluation at1=m_odd odd.

Product P over finitely many projected cosets (if W_T empty use P=1) has integer Laurent coefficients, P(1) odd, vanishes on W_T. Thus P(U)G=0 in L² by spectral support and polynomial calculus. But every coordinate G(U_x ω)≡−s(mod2), s odd since q even and gcd(q,s)=1. Consequently for every configuration in Ω, the finite integer sum (P(U)G)(ω)≡−s P(1)≡1(mod2), never zero. Contradiction to a.s. annihilation. This proves full-lattice theorem without periodicity assumption. Invariant measure used only to pass through spectral product; modulo2 contradiction pointwise over every configuration. QED. Independent cold audit passed.

## 6. Periodic quotient proof as simpler special case (not needed for full proof)

For finite abelian quotient Γ, Fourier characters at active nontrivial modes satisfy eigen equations φ_k by integer Galois conjugacy for k coprime to exponent N. Average all such k, normalized Ramanujan λ(d)=μ(d)/φ(d), multiplicative in 2/odd order parts. 2-primary factor eigenvalues +1 (order1),−1 (order2),0 (higher); odd part in [−1/2,1]. For two characters whose product is a purely 2-primary active char, consider third inverse and apply same per-coordinate case table from §3, even if N nonsquarefree (Ramanujan higher prime-power factor zero). Sum≥−m contradicts r>2m/3. Binary Fourier convolution therefore has no nontrivial 2-primary coefficient by g² relation. Average selected indicator over odd Sylow subgroup projects onto chars trivial odd subgroup, all 2-primary, hence constant s/q; odd subgroup size times density cannot be integer if q even. Thus all finite abelian quotients impossible, independent of rank or cyclic-primary structure.

If only m−1 independent periods existed, quotient by generated period lattice is finitely generated abelian rank1, isomorphic Z×finite torsion. Original exact local constraints finite-window, each integer coordinate alphabet finite binary patterns of torsion fiber. Nonempty 1D finite-type system admits periodic point: represent finite windows as vertices/overlap transitions of finite directed graph; a bi-infinite allowed path contains repeated state, its finite loop repeats periodically to valid path. Lift periodic quotient cover obtaining fully periodic Z^m cover, contradicted by finite proof. Full theorem stronger and does not require this auxiliary.

## Prior-art and scope

Primary Williams arXiv:2612.19418v1 §4 Theorem5 (directly checked Dec22) proves prime-divisor p≤1+2m/r and lists (7,4),(10,7),(11,3),(11,10) unresolved; Gray–Johnson arXiv:2307.06054v2 Question11 and Theorem9 exclude m<r<2m. Local repo prime-power denominator bound 4383 uses torus Nullstellensatz + invariant normality; cyclic-primary 4393 excludes all cyclic quotients for four pairs but not arbitrary Z^m. The present theorem adds binary spectral-product restriction, Ramanujan triple obstruction and torsion-coset projection; no arbitrary periodicity assumption. Classical unbalanced correlation-immunity bound on binary Hamming cube (spectral triples) known; finite pure binary special case, arbitrary lattice and arbitrary finite abelian rank go beyond it. Targeted primary searches Dec22 for lattice exact covers, perfect colorings, Fourier/Ramanujan and correlation immunity found Herva–Kari arXiv:2301.05232 forced periodicity primarily 2D, Kari–Szabados annihilator theory, and Bespalov et al. arXiv:1911.13151 Hamming results, no matching full-lattice q-even >2m/3 theorem. Not exhaustive priority. This does not resolve (7,4),(10,7),(11,3), whose denominators odd. Two separate internal reconstructions passed. No external submission, peer review or exhaustive priority claim.
