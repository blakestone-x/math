# Sharp purity and negativity of every qubit–qudit tracial coupling, with complete parity-dependent equality

31 December 2026. Mathematical proof freeze. No external submission.

## 1. Main theorem and scope

A tracial coupling on C²⊗C^d, d≥2, is a density operator ρ with both maximally mixed marginals:

    Tr_B ρ=I_2/2,    Tr_A ρ=I_d/d.                     (1)

Write P(ρ)=Tr ρ² for purity, and ν(ρ)=(||ρ^(T_A)||_1−1)/2 for ordinary negativity. The fixed-marginal optimization of purity and entanglement is an established part of the quantum marginal problem. We prove the exact two maxima and, importantly, identify every equality case for both objectives in every qudit dimension.

**Theorem.** Over all tracial couplings (1),

    max ν(ρ) = floor(d/2)/d,                              (2)
    max P(ρ) = 2/d                      if d is even,
               (4d−3)/(2d²)              if d is odd.     (3)

The maximizers of (2) are exactly the maximizers of (3). Their complete classification up to local unitaries U_A⊗U_B is as follows.

(A) For d=2m even, a single orbit: choose an orthogonal decomposition of B into m two-dimensional subspaces B_i, each carrying a normalized Bell state Ψ_i∈C²⊗B_i. Then

    ρ_even=(2/d) Σ_(i=1)^m |Ψ_i><Ψ_i|.                   (4)

Its rank is m, and all its nonzero eigenvalues are 2/d.

(B) For d=2m+1 odd, precisely two orbits, distinguished by their distinct ranks and spectra.

    ρ_I=(2/d) Σ_(i=1)^m |Ψ_i><Ψ_i| + (I_2/(2d)) ⊗ |b><b|,           (5)

on B=B_1⊕⋯⊕B_m⊕Cb with all dim B_i=2 and b unit. Its rank is m+2; nonzero eigenvalues are 2/d (multiplicity m), and 1/(2d) (multiplicity two).

    ρ_II=(2/d) Σ_(i=1)^(m−1) |Ψ_i><Ψ_i| + (3/d) τ_3,               (6)

on B=B_1⊕⋯⊕B_(m−1)⊕B_0, where dim B_0=3 and the normalized state τ_3 is the rank-two qubit–qutrit universal-NOT subspace projection

    τ_3=V_0 V_0†/2,
    V_0 x = (1/sqrt3) Σ_(j=1)^3 σ_j x⊗|j>.                         (7)

Its rank is m+1; nonzero eigenvalues are 2/d (multiplicity m−1) and 3/(2d) (multiplicity two). The three σ_j are the standard Pauli matrices. The d=3 case of (6) has no Bell blocks. Other eigenvalues in each listed spectrum are zero.

In particular, for every odd d the purity-maximizing spectrum is not unique; there are exactly two spectra, each determining a single local-unitary class inside the tracial coupling set. The negativity-maximizing and purity-maximizing states coincide as sets, although they are different nonlinear objectives.

This is a separate, fixed-marginal theorem, not a solution of the unrestricted high-purity qubit–qutrit MEMS conjecture. It extends the companion all-state result through purity 1/2 only in the sense of identifying both of its P=1/2 equality orbits as tracial; the unrestricted P>1/2 problem is not touched. Tracial couplings are a restrictive class.

### Relevant preceding work

K. R. Parthasarathy (2005) proved rank ≤sqrt(d_A²+d_B²−1) for extreme fixed-marginal states; we credit and reprove the simple dimension count needed below. S. Kanmani and S. V. M. Satyanarayana (2021) constructed a rank-two entangled tracial qubit–qutrit state as an extreme coupling, among other rank results. Their rank-two state is automatically in the orbit (7), as the purification argument below shows, so the rank-two example itself is prior. Maaz Khan and Subhadip Mitra, arXiv:2603.03887, supplement qubit–qutrit budget geometry, explicitly report the B_L=0 upper purity budget B_NL=2, i.e. P=1/2, in d=3. We credit that value independently of its derivation. D. Dey, S. Jana and S. Nayak, *Tightness of rank bounds for extremal tracial couplings*, Hexagon 2610.00489v2, Theorems 5.10 and 5.15 already construct minimal-Schmidt-rank extreme tracial couplings for the entire qubit–qudit family, and obtain full Parthasarathy rank tightness in these unequal dimensions. No first rank attainment or first state construction is claimed. Our contribution is the all-d parity-dependent maximal purity formula and complete coincident equality sets of the two objectives on the whole tracial coupling set, not a classification of all extreme points. The proof of the odd-dimensional obstruction below is independent of those construction theorems.

## 2. Elementary spectral reduction for negativity

For all 2×d matrices X, the qubit reduction identity holds:

    (σ_y⊗I_d) X^(T_A) (σ_y†⊗I_d)
        = I_2⊗Tr_A X−X.                                 (8)

To see it, use σ_y Y^T σ_y†=Tr(Y)I_2−Y on every qubit matrix unit Y and extend linearly in the B-operator coefficients. In particular if ρ obeys (1), its partial-transpose eigenvalues are exactly 1/d−λ_i, where λ_i are the eigenvalues of ρ. It follows that

    ν(ρ)=Σ_(λ_i>1/d)(λ_i−1/d).                          (9)

Also every eigenvalue obeys

    λ_i≤2/d.                                             (10)

For a normalized eigenvector ψ with eigenvalue λ, use ρ≥λ|ψ><ψ|, take Tr_A, and note that ψ_B has rank≤2 and its largest eigenvalue is at least 1/2. From λψ_B≤I_d/d we obtain (10). Equality λ=2/d forces ψ_B to have spectrum (1/2,1/2,0,…,0), so ψ is a Bell vector on A⊗a two-dimensional B-support.

Let k be the integer number of eigenvalues strictly larger than 1/d. Equations (9)–(10) and trace normalization give

    ν(ρ)≤min{k/d, 1−k/d}≤floor(d/2)/d.                  (11)

When d=2m, equality of the rightmost bound is possible only at k=m and requires all k eigenvalues to be 2/d and all other eigenvalues zero. For d=2m+1, equality is possible only at k=m or k=m+1:

- k=m: requires each of the top m eigenvalues to equal 2/d (saturation of the first bound in the minimum).
- k=m+1: requires all other eigenvalues zero (saturation of the second bound). Then rankρ=m+1.

The classification and attainment of these cases will be shown in Section 4. Notice that equations (8)–(11) themselves require only the B tracial marginal; the additional A marginal is crucial for equality classification and the odd-dimensional maximal purity. The bound (11) on negativity is a direct consequence of elementary prior rank/partial-transpose identities; no novelty is claimed for those ingredients.

## 3. A sharp odd-dimensional purity obstruction

For even d, (10) gives the simple bound P≤2/d, with equality if and only if all nonzero eigenvalues equal 2/d. This already gives the same spectrum as negativity equality. For odd d, the analogous naive bound is not sharp. We use purification, a rank bound and a parity–deficit inequality.

### 3.1. Maximum purity is attained only at extreme couplings

The tracial coupling set is nonempty, compact and convex. The function ρ↦Trρ² is strictly convex on Hermitian matrices: for 0<t<1, difference between the convex average of the two purities and the purity of the convex average is t(1−t)||ρ−σ||_2². Hence any maximizer is extreme, since otherwise at least one of two distinct components of its nontrivial convex decomposition has larger purity.

Every extreme ρ has rank r≤floor(sqrt(d²+3))=d for d≥2 (Parthasarathy). For the elementary argument, the real vector space of Hermitian perturbations supported on ranρ has dimension r². The map assigning the two partial traces has range dimension at most 4+d²−1 because their total traces must agree. If r²>4+d²−1, a nonzero Hermitian perturbation H supported on ranρ with both partial traces zero exists. For sufficiently small t>0, ρ±tH are PSD, since ρ is positive definite on its range, and satisfy the same trace and marginals, contradicting extremality. The floor identity follows from d²+3<(d+1)² for d≥2.

Thus for proving the upper bound on maximal purity and deriving all its equality spectra, it suffices to assume rankρ≤d. Purify ρ on an auxiliary system R=C^d (padding with unused modes if the rank is smaller). Since the B marginal of the tripartite pure state is I_d/d, its complementary AR marginal equals Π/d for a rank-d orthogonal projector Π on C²⊗C^d, by the Schmidt decomposition across B|AR. The A marginal condition yields Tr_R Π=d I_2/2. Define

    X=2Π−I_(2d),        T=Tr_A Π,        A=(Tr_A X)/2=T−I_d.

Then X is Hermitian and unitary, Tr_R X=0, Tr X=0, while A is Hermitian with trace zero and spectrum inside [−1,1]. Indeed 0≤Π≤I_(2d) implies 0≤T≤2I_d by taking Tr_A. The R marginal equals T/d and has the same nonzero spectrum as ρ, by Schmidt decomposition across R|AB. Consequently

    P(ρ)=Tr T²/d² = [d+Tr A²]/d².                       (12)

We will prove Tr A²≤d−3/2 when d is odd.

### 3.2. The parity–deficit lemma

**Lemma.** Let d be odd. For any Hermitian unitary X on C²⊗C^d with Tr_R X=0, put A=Tr_A X/2. Then

    Tr A²≤d−3/2.                                        (13)

Equality requires the spectrum of A to consist of two copies of +1/2 or two copies of −1/2, and all remaining eigenvalues in {−1,1}, with multiplicities fixed by Tr A=0. We prove the necessity of precisely these spectra; the attainment needed here will be furnished by tracial coupling constructions.

Proof. Diagonalize A by a unitary on R, which preserves all hypotheses. In the resulting qutrit/qudit-coordinate ordering regard X as a d×d block matrix of 2×2 blocks. Let the diagonal block X_ii=a_i I_2+b_i·σ with b_i∈R³, where a_i is the i-th eigenvalue of A. We have a_i∈[−1,1], Σ a_i=0, Σ b_i=0 (the Pauli coordinates of Tr_R X=0), and compression of the Hermitian unitary X to this two-dimensional coordinate subspace has operator norm at most one. Its eigenvalues a_i±|b_i| therefore lie in [−1,1], so

    |b_i|≤s_i:=1−|a_i|∈[0,1].                         (14)

From X²=I and Hermiticity, the trace of the ii block of X² gives

    1=a_i²+|b_i|²+Σ_(j≠i) ||X_ij||_2²/2.

Thus r_i:=1−a_i²−|b_i|²≥0 equals Σ_(j≠i)e_ij with nonnegative symmetric e_ij=||X_ij||_2²/2=e_ji. In particular r_i≤Σ_(j≠i)r_j. Set

    S=Σ_i s_i,      D=Σ_i(1−a_i²)=2S−Σ_i s_i².

Since d is odd, choose σ_i∈{−1,1} with a_i=σ_i(1−s_i) (arbitrary sign if a_i=0). The condition Σ a_i=0 implies

    Σ_i σ_i = Σ_i σ_i s_i.

The left side is an odd integer and hence has absolute value at least one. Therefore S≥1. Also D≥S, since 2s_i−s_i²≥s_i. If D>3/2 there is nothing to prove. Suppose D≤3/2; then

    1≤S≤3/2,     z:=max_i s_i ≥ (Σ_i s_i²)/S
                                  = (2S−D)/S ≥1/2.      (15)

Choose an index i with s_i=z; necessarily z∈[1/2,1]. The triangle relation on r_i gives

    2(2z−z²) ≤ D+|b_i|²−Σ_(j≠i)|b_j|²
                = D+2 Σ_(j<k; j,k≠i) b_j·b_k
                ≤ D+(S−z)²−Σ_(j≠i) s_j².               (16)

Here the equality uses Σ b_j=0, and the last inequality uses (14) and pairwise Cauchy–Schwarz. Substitute Σ_(j≠i)s_j²=2S−D−z² to obtain

    D ≥ S−S²/2+(2+S)z−2z².                              (17)

For S∈[1,3/2] and z∈[1/2,1], the right side is nondecreasing in S: its derivative is 1−S+z≥0, and it is strictly larger than its value at S=1 if S>1. At S=1 it equals (1/2)+3z−2z², which is ≥3/2 for z∈[1/2,1], since the difference factors as (2z−1)(1−z). We conclude D≥3/2, proving (13).

If D=3/2, equality in (17) forces S=1, and z∈{1/2,1}. But Σ s_i²=2S−D=1/2 rules out z=1. Therefore z=1/2. Since Σ s_i²≤(1/2)Σ s_i=1/2, equality forces every nonzero s_i=1/2. Their number is two. In the signed-defect equality Σ σ_i=Σ σ_i s_i the right side now consists of two terms of magnitude 1/2, and it must be an odd integer; therefore the two signs coincide. All other a_i have magnitude one, and the two defect eigenvalues are both +1/2 or both −1/2 as claimed. No extra assumptions about the offdiagonal blocks were made. QED.

### 3.3. Consequence for purity and equality spectra

Combining (12)–(13) proves P(ρ)≤[2d−3/2]/d²=(4d−3)/(2d²) for extreme states, thus as an upper bound on the global maximum.

If equality occurs, it must be at an extreme state, and the lemma classifies the spectrum of A. With d=2m+1, if the two defect eigenvalues are both −1/2, trace zero forces m eigenvalues +1 and m−1 eigenvalues −1 among the remaining entries. Thus T=I+A has eigenvalues 2 (m times), 1/2 (twice), and 0 (m−1 times). The nonzero eigenvalues of ρ are T/d's nonzero eigenvalues, exactly the spectrum of (5). If the two defects are both +1/2, trace zero forces m−1 eigenvalues +1 and m eigenvalues −1 among the remaining entries. T has eigenvalues 2 (m−1 times), 3/2 (twice), and 0 (m times). This gives precisely the spectrum of (6). This equality argument is about unordered spectra; Section 4 shows the complete local-unitary classification inside the original coupling set.

For each of these spectra the purity indeed equals (4d−3)/(2d²). Construction below verifies they actually occur, which also validates the use of “equality” for maxima. The auxiliary projection and parity lemma are the principal upper-bound mechanism, rather than an ansatz that restricts the rank to its minimum or presupposes a block structure.

## 4. All equality states and explicit attainment

We use two elementary structural observations that apply to any tracial coupling.

### 4.1. Peeling eigenvectors of maximal allowed eigenvalue

Let ψ_1,…,ψ_k be orthonormal eigenvectors corresponding to all or any k eigenvalues 2/d. Each ψ_i is Bell on A⊗B_i for a two-dimensional B-support, by (10). The B partial trace of their contribution to ρ is

    (1/d) Σ_(i=1)^k P_(B_i) ≤ I_d/d,

where P_(B_i) are orthogonal projections. A family of orthogonal projections whose sum is ≤I has mutually orthogonal ranges: for a unit vector b in one range, the corresponding expectation of its projection equals one, leaving every other nonnegative projection expectation equal to zero. Thus the B_i are mutually orthogonal.

The remaining positive semidefinite component of ρ has B marginal exactly (1/d)P_(B_rem), where B_rem is the orthogonal complement of their ranges, and is supported in A⊗B_rem. Indeed for b⊥B_rem the expectation of Tr_A remainder in b is zero. It is a sum of nonnegative expectations of the remainder on a qubit basis tensored with b; each is zero, and a PSD matrix with zero quadratic form at a vector annihilates that vector. This proves the support assertion for the whole orthogonal complement.

If d=2m and k=m, there is no remainder, and all such states are locally equivalent to (4): choose the orthogonal decomposition of B and rotate each B_i independently to send its Bell vector to a fixed standard Bell vector with any fixed common qubit basis. This local unitary on B is legitimate even though the qubit factor is shared, because a maximally entangled vector on A⊗B_i can be written relative to the fixed A basis with an orthonormal B_i basis.

If d=2m+1 and k=m, B_rem is a line Cb. Each of the k eigenvectors contributes I_2/d to the A marginal. The remaining A marginal must be I_2/2−(m/d)I_2=I_2/(2d), so the remaining component is exactly (I_2/(2d))⊗|b><b|. This is (5), with the stated spectrum, and the same local-unitary argument proves uniqueness of its orbit.

Consequently (4) captures all even-dimensional equality states of both objectives (from Sections 2,3), and (5) captures the odd-dimensional negativity equality branch k=m and the odd-dimensional purity equality spectrum having m eigenvalues 2/d.

### 4.2. The minimum-rank odd coupling

Let d=2m+1 and suppose rankρ=m+1=:r. This is the minimum possible rank: each pure state's B marginal has rank at most two, so a rank-r density's B marginal has rank≤2r, and (1) has full B rank d. The following stronger fact is useful: **every** rank-r tracial coupling in odd d has the single orbit (6).

Purify ρ on R=C^r. The AR marginal of the purification is Π/d for a rank-d projection on a space of dimension 2r=d+1, so Π=I_(2r)−|φ><φ| for a unit vector φ∈C²⊗C^r. The A marginal condition implies

    I_2/2 = [r I_2−Tr_R|φ><φ|]/d,
    hence φ_A=I_2/2.

Thus φ is maximally entangled with an embedded two-dimensional R-support, by its Schmidt decomposition. All such φ are equivalent by a local unitary on A and R. Therefore all such AR marginals are equivalent by these local unitaries, and all their purifications on the minimum dimension B=d differ by an additional unitary on B. This is the elementary uniqueness of purifications of a density matrix on a fixed minimum purifying space, following from a Schmidt decomposition. Tracing R removes the local R unitary, so all original AB states of rank r lie in a single AB local-unitary orbit. Their nonzero eigenvalues can also be read off directly: their R marginal is

    (2I_r−φ_R)/d,

where φ_R has eigenvalues 1/2,1/2,0,…,0. Hence the AB spectrum is 2/d (r−2=m−1 times) and 3/(2d) (twice), as asserted.

To identify the orbit explicitly, take the block model (6). The Pauli isometry V_0 of (7) has V_0†V_0=I_2 and its normalized range projection τ_3 has A marginal I_2/2 and B_0 marginal I_3/3: the latter follows from Tr(σ_i σ_j†)=2δ_ij and the former from Σ_j σ_j σ_j†=3I_2. It has rank two and nonzero spectrum (1/2,1/2). Thus (6) is a tracial coupling: each Bell block gives B density (1/d)I_2 and A density I_2/d, and the final qutrit block contributes B density I_3/d and A density (3/(2d))I_2. The trace is one, and rank is (m−1)+2=m+1. It must be the unique minimum-rank orbit just proved. In d=3 this directly identifies the Kanmani–Satyanarayana rank-two tracial example (the primary abstract guarantees it has both tracial marginals and rank two), without needing its explicit matrix.

This orbit covers all odd-dimensional negativity equality states in the k=m+1 branch from Section 2 (they have rank m+1), and all odd-dimensional purity equality states with the second equality spectrum from Section 3.

### 4.3. Attainment, coincident maximizers and endpoint dimensions

The displayed constructions (4), (5), (6) have the required tracial marginals by direct block sums as above. Their spectra give ν exactly floor(d/2)/d by (9): (4) has k=m eigenvalues 2/d; (5) has k=m of size 2/d, remainder below 1/d; (6) has k=m+1 nonzero eigenvalues all greater than 1/d. Their purities attain the respective bounds of Section 3. This proves both maxima and the precise coincidence of equality classes.

For d=2, (4) is simply the ordinary pure Bell orbit. No use of the odd lemma is necessary. This case, including the stronger statement that every extreme qubit-qubit tracial coupling is a maximally entangled pure state, is classical (Parthasarathy). For d=3 the two equality orbits are exactly the two unrestricted P=1/2 MEMS equality orbits identified in the companion note; the present proof shows they are tracial, as well as certifying the tracial maximum in every qudit dimension d. For odd d≥3 the two ranks m+2 versus m+1 show the classes are distinct, and both rank possibilities are within d. This completes the theorem.

## 5. Sources, scope, and independent-audit request

- K. R. Parthasarathy, *Extremal quantum states in coupled systems*, Annales de l'Institut Henri Poincaré, Probabilités et Statistiques 41 (2005), 257–268. DOI 10.1016/j.anihpb.2003.10.009; primary https://www.numdam.org/item/10.1016/j.anihpb.2003.10.009.pdf . Rank upper bound Corollary p. 261, classical d=2 extreme-state classification Thm3.1.
- S. Kanmani and S. V. M. Satyanarayana, *Extremal states of qubit-qutrit system with maximally mixed marginals*, Phys. Lett. A 385 (2021), 126978, DOI 10.1016/j.physleta.2020.126978; primary https://www.sciencedirect.com/science/article/pii/S0375960120308458 . Direct publisher abstract and introduction inspected; rank-two tracial entangled state is already constructed there, as well as a rank-three separable extreme state. We prove its rank-two orbit is necessarily type II, without asserting access to the full paywalled matrix derivation. We do not assert that the rank-three separable construction attains either optimum.
- M. Khan and S. Mitra, *Kinematic budget of quantum correlations*, arXiv:2603.03887, supplement on qubit-qutrit budget geometry, explicitly states the maximum nonlocal budget B_NL=2 at B_L=0, i.e. P=1/2 since B=6P−1. Primary arXiv mirror https://arxiv.cnoctave.top/pdf/2603.03887#page=14 ; direct author companion repository https://github.com/mitra-subhadip/Kinematic-Budget-of-Quantum-Correlations . This d=3 value is credited; the independent parity-deficit proof does not assume the source's rank-two envelope ansatz.
- D. Dey, S. Jana and S. Nayak, *Tightness of rank bounds for extremal tracial couplings*, Hexagon 2610.00489v2, primary https://hexagonmath.org/pdf/2610.00489v2 . Actual Theorems 5.10 and 5.15 establish minimum Schmidt-rank attainment, and Corollary 4.3 establishes maximal extremal rank attainment along unequal qubit-qudit dimensions. The paper is about extrema of rank, not potency of purity or negativity, and searches of its actual full text for purity and negativity return no occurrences. No rank existence claim is novel here.
- The Pauli universal-NOT channel is classical (Bužek–Hillery–Werner, Phys. Rev. A 60 (1999), R2626, DOI 10.1103/PhysRevA.60.R2626). The state formula (7) is credited as a known orbit in d=3.
- Companion: *Global low- and middle-purity qubit–qutrit MEMS, with complete equality and the midpoint non-X orbit*, 31 December 2026. This establishes global unrestricted P≤1/2 and all-purity one-negative-witness results, and the midpoint equality classification. The present result concerns only maximally mixed marginals and makes no claim on unrestricted high purity.

Historical and rolling-current source searches for maximum purity and negativity with unequal tracial marginals, all qubit–qudit dimensions and odd dimension, found the above explicit precedents and adjacent results for absolutely separable/APPT states (different constraint) and two-qubit Bloch geometry. No exact all-odd-d parity purity formula or coincident equality orbit classification was located. Same-repository exact Kanmani DOI search zero before companion release; latest companion explicitly credited. Independent prior and mathematical cold check requested. The even case, d=2, d=3 value and minimal-rank orbit antecedents are expressly acknowledged; the strongest scope is exact odd arbitrary dimension purity upper bound and complete equality classification for both objectives.
