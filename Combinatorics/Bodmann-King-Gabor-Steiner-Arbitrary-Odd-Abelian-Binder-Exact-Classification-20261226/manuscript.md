# Gabor–Steiner binders over every finite odd abelian group

**Audit status (26 December 2026).** Two independent cold audits passed; see prior and attribution note. Original frozen audited source SHA256: `45d66629b0b5a31c38f71d0b64bc6ad472849f2e5a98345f2169d0d14ca0a672`. This editorial status update does not alter the mathematical proofs; no external peer review or settled novelty claimed.

**Additional prior credit:** Albouy arXiv:0809.3220, Eq. 18 and 34/36, DOI10.1088/1751-8113/42/7/072001 already counts cyclic Lagrangian submodules and the exact pair incidence (equivalent to the divisor formula below). Those arithmetic results are prior, as is the finite-field classification of Fickus–Lake arXiv:2302.08879. The arbitrary noncyclic odd abelian transfer and classification are the candidate distinct advance.

## Scope and prior

Bodmann and King, arXiv:1811.11513v2, §5, Lemma 5.2 gives the explicit triple phase of their Gabor–Steiner ETF indexed by G×G for arbitrary product G of odd cyclic groups. Theorem 4.12 identifies binder blocks by the negative triple condition and the required block size N=|G|. Their finite-field conjecture 5.12 and affine-geometry question are PRIOR STOP: Fickus and Lake, arXiv:2302.08879v2, Theorem 4.5 and Remark 4.7 (LAA 2025, DOI 10.1016/j.laa.2025.07.023) give the affine Lagrangian classification and correct pair parameter in all finite-field dimensions; the original conjectured parameter fails in dimension ≥3. The result below is the extension to arbitrary odd abelian groups, including non-elementary primary groups. Standard finite character duality and Lagrangian geometry are credited. Bodmann–King Proposition 5.4 and Corollary 5.7 already cover certain product/non-BIBD cases. Conventional searches for composite/non-elementary Gabor–Steiner binders, Lagrangian subgroups and self-annihilating binders found no exact general ETF statement; no first-priority claim. Repository source ID search returned zero. Indexed aiXiv/TrueTuring searches did not identify overlap.

## Theorem

Let G be any nontrivial finite abelian group of odd order N. The binder of the Bodmann–King Gabor–Steiner ETF consists exactly of affine cosets of self-annihilating subgroups H of
\[
V=G\oplus\widehat G,\qquad
\omega((x,\chi),(y,\psi))=\psi(x)/\chi(y).
\]
The directions H are in bijection with pairs (K,b), where K≤G and b is a symmetric bicharacter K×K→U(1), via
\[
H_{K,b}=\{(x,\chi): x\in K,\ \chi|_K=b(x,\cdot)\}.
\]
If K has cyclic-factor orders n_1,…,n_r, put
\[
S(K)=\prod_{1\le i\le j\le r}\gcd(n_i,n_j).
\]
The number of directions is L=Σ_{K≤G}S(K), the number of binder blocks is NL, and every point belongs to exactly L blocks. The binder is a balanced incomplete block design if and only if G is elementary abelian over one odd prime. For a cyclic G=C_m the exact number of blocks is mσ_1(m). Explicit pair parameters and general computable formulas appear below.

## Proof: all binder blocks are affine

Choose a product presentation G=⊕_i C_{m_i}. The source's triple phase for distinct indices (k,κ), (tilde k,tilde κ), (hat k,hat κ) is minus the product of roots of unity with exponent
\[
[k_i(\hat\kappa_i-\tilde\kappa_i)+\tilde k_i(\kappa_i-\hat\kappa_i)+\hat k_i(\tilde\kappa_i-\kappa_i)]/2
\]
in the primitive m_i-th root. Identify the character attached to κ by χ_κ(k)=∏_i ζ_{m_i}^{k_iκ_i/2}; 2 is a unit modulo m_i. By expanding the differences, this phase is −ω(v_2−v_1,v_3−v_1) or its inverse in the bicharacter factor (depending on the ordering convention); the condition that it equals −1 is identical in either orientation. Thus Theorem 4.12 of the source says a set of N indices is a binder block precisely when every distinct triple has ω(v_2−v_1,v_3−v_1)=1.

Fix v_0 in such a block S. The elements of S−v_0 are pairwise ω-orthogonal; repeated or zero elements satisfy this automatically by alternation. Their generated subgroup H is isotropic by bilinearity. The pairing ω is nondegenerate, since an element orthogonal to both G and its dual must have both coordinates trivial. For any subgroup H of V, |H^⊥|=|V|/|H| by restriction of finite characters. For completeness, every character of a subgroup extends to the ambient finite abelian group: adjoin an element x, choose the least positive r with rx in the subgroup, choose an r-th root of the prescribed character at rx, and extend multiplicatively to the subgroup generated with x; consistency follows from the definition of r. Repeat to exhaust the group. Therefore restriction is surjective, with kernel the annihilator. Since H⊂H^⊥, |H|≤N. But S−v_0⊂H has N elements. Consequently |H|=N, H=H^⊥, and S=v_0+H. Conversely a coset of such H has exactly N elements and every triple phase equals −1. This proves exact classification.

## Proof: directions and enumeration

Let K be the projection of H to G and J the kernel of that projection, viewed as a subgroup of the character dual. Isotropy gives J⊂ann(K), while the order formula gives |J|=N/|K|=|ann(K)|. Hence J=ann(K). For each x∈K choose (x,χ)∈H. The restriction χ|_K is independent of the choice because two lifts differ by an element of J. The resulting map from K to its dual is a homomorphism by subgroup closure. Its evaluation b(x,y)=χ(y) is symmetric by isotropy. Conversely any symmetric bicharacter b gives the subgroup H_{K,b}, isotropic by symmetry, with N elements because restrictions extend and each fibre has N/|K| elements. This construction recovers the original H, proving bijectivity.

For cyclic generators e_i of K, the entries b(e_i,e_j) have order dividing gcd(n_i,n_j). Every choice of these roots for i≤j, mirrored by symmetry, extends uniquely by bilinearity to K. There are S(K) choices. Each H has exactly N cosets, and an affine coset recovers its subgroup by taking differences. Every point belongs to one coset for each H. For cyclic G=C_m there is one subgroup of each order d|m and S(C_d)=d, giving the explicit claimed block count.

## Exact pair counts

By translation invariance, pair incidence is the number of H containing the nonzero difference (x,χ). From the bijection, this is
\[
\sum_{\substack{K\le G\\x\in K}}\#\{b\text{ symmetric}:b(x,\cdot)=\chi|_K\}.
\]
This is an exact finite prescription with ordinary integer linear algebra. Write x=Σ_i u_i e_i and χ|_K(e_j)=exp(2π i y_j/n_j). Put g_ij=gcd(n_i,n_j). The entries b(e_i,e_j)=exp(2π i a_ij/g_ij), with symmetric a_ij modulo g_ij, must satisfy
\[
\sum_i (n_j/g_{ij})u_i a_{ij}\equiv y_j\pmod{n_j}.
\]
Let M be the lattice generated in Z^r by the columns n_j e_j, the diagonal columns u_i e_i, and for i<j the columns (n_i/g_ij)u_j e_i+(n_j/g_ij)u_i e_j. Then y∈M is the exact solvability test. The image of evaluation has order |K|/[Z^r:M], so the number of solutions equals S(K)[Z^r:M]/|K| if y∈M and zero otherwise. This follows because the evaluation homomorphism has a common fibre size for every value in its image. Smith normal form computes the integer indices and membership. The trivial subgroup uses the empty lattice with index one.

In the cyclic case take standard coordinates x,y modulo m, where y specifies χ_y(z)=exp(2πiyz/m). (This dual choice may differ from the source κ by the invertible factor 1/2.) The exact pair parameter is
\[
\lambda(x,y)=\sum_{\substack{d\mid m,\ (m/d)\mid x\\ \gcd(xd/m,d)\mid y}}\gcd(xd/m,d).
\]
Indeed K order d has generator m/d; in that basis x corresponds to xd/m and the character to y modulo d. A symmetric bicharacter has one parameter a modulo d, so the congruence (xd/m)a=y mod d has exactly gcd(xd/m,d) solutions when divisible and none otherwise. Convention gcd(0,d)=d covers all zero-coordinate cases.

## BIBD characterization

If G is elementary abelian of dimension d over an odd prime p, V is the 2d-dimensional symplectic vector space. The self-annihilating subgroups are exactly Lagrangians. For each nonzero difference, the line generated by it lies in precisely L_{d-1} Lagrangians, where L_j is the number of Lagrangians in symplectic dimension 2j. This is the exact perpendicular-quotient correspondence. Double count (nonzero vector, containing Lagrangian): L_j(p^j−1)=(p^{2j}−1)L_{j−1}, with L_0=1. Hence L_j=∏_{i=1}^j(p^i+1). This is exactly the credited Fickus–Lake prior finite-field case.

If some cyclic primary direct factor has order p^e with e≥2, choose its generator g and let v=(g,1), w=(pg,1), both nonzero. Every subgroup H containing v contains w. Let K be the subgroup replacing that direct factor by pC_{p^e}, retaining all other factors. Then H_{K,1}=K×ann(K) contains w but not v. Thus the number of blocks containing the pair difference w strictly exceeds that for v. The binder is not balanced.

Otherwise G has square-free exponent. If at least two distinct primes p,q divide N, choose nonzero elements g_p,g_q in the respective primary components, and put v_p=(g_p,1), v_q=(g_q,1). Every H containing v_p+v_q contains v_p by Chinese remainder multiplication (take an integer congruent to 1 subject to the order of v_p, and 0 subject to the order of v_q). But H_{K,1}, where K is the p-primary component, contains v_p and not v_p+v_q. Thus pair counts again differ strictly. The remaining groups are precisely the elementary abelian single-prime groups.

## Interpretation

The new scope is the complete binder geometry and arithmetic for the entire original finite odd abelian family; it is not a new proof of the original finite-field conjecture, which was already resolved in 2025. No expert review or Lean certification is claimed.
