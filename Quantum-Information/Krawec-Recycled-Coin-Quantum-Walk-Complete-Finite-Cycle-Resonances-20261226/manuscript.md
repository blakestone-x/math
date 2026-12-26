# Complete finite-cycle resonance classification of the recycled-coin quantum walk

Independently internally audited theorem, 26 December 2026. Source W. O. Krawec, *History dependent quantum walk on the cycle with an unbalanced coin*, Physica A 428 (2015), 319–331, DOI10.1016/j.physa.2015.02.061, arXiv:1411.6298v1, §III.B and §IV. The original conjecture that noninteger memory parameters always give uniform time-averaged position distributions was already refuted by TrueTuring, credited below. That work leaves the exact repaired characterization outside the exceptional resonance set open. We give a closed finite formula for the entire set for every cycle size and every real memory parameter, prove that all nontrivial listed resonances actually cause nonuniformity for some starting coin, and prove the original integer-parameter classification in full scope. No first-refutation or physical implementation claim.

## 1. Source model and classification

Let d be a positive integer, and define the source angle θ=π(1+φ)/4 with memory parameter φ∈[0,8), a=1/√2, c=cos θ, b=sin θ. The source 4×4 Fourier block (Equation 9) at momentum z=e^{2πik/d}, 0≤k<d, is
\[
B_z=\begin{pmatrix}
 a z & a z &0&0\\
 0&0&cz&bz\\
 a/z&-a/z&0&0\\
 0&0&b/z&-c/z
\end{pmatrix}.
\tag{1}
\]
It acts on the two coin states and is unitary, since swapping rows2 and3 produces the block diagonal coin matrices times unit-modulus phases. Starting at position0 with any unit internal coin vector ψ∈C⁴, let \(\bar p_\psi(n)\) be the limit of the time-averaged position probabilities over steps1,…,T as T→∞. This is the setting of the original conjecture, not arbitrary delocalized initial states. Say a parameter is universally uniform if \(\bar p_\psi(n)=1/d\) for every ψ and every position n.

For each pair of distinct nonantipodal d-th roots z,w, choose real arguments α,β and set \(m=(\alpha+\beta)/2,\ \delta=(\alpha-\beta)/2\). Nonantipodal means z+w≠0; in particular cos δ≠0. Define the real quadratic resonance condition
\[
\boxed{\quad (a^2+c^2+2ac\cos 2m)\cos^2\delta=\sin^2 2m.\quad}
\tag{2}
\]
It is independent of choices of arguments, and can equivalently be tested by explicit list values
\[
\boxed{\quad c=-a\cos 2m\ \pm |\sin 2m|\sqrt{\sec^2\delta-a^2}.\quad}
\tag{3}
\]
Both list expressions are real; only those lying in (−1,1) matter below.

**Theorem.**
- For d=1 or2, all parameters are universally uniform.
- For d≥3, c=±1 is universally uniform, while c=±a is not universally uniform.
- For d≥3, every other c∈(−1,1)\{−a,a} is not universally uniform iff there exists a pair of distinct nonantipodal d-th roots satisfying (2).
- In every nonuniform case there is at least one of the four computational basis coin vectors at position0 whose averaged return probability at position0 is strictly greater than 1/d.
- In particular, for integer φ∈{0,…,7} and d≥3 the nonuniform parameter set is exactly {0,2,4,6} if 12 does not divide d, and exactly {0,1,2,4,5,6} if 12 divides d. This integer substatement coexists with extra noninteger resonances in the full real parameter theorem.

Thus for every d, there is a completely explicit finite list of exceptional cosine values: add ±a for d≥3 and add the values (3) inside (−1,1) from all distinct nonantipodal pairs. Discard duplicates and map back by c=cos(π(1+φ)/4). The universally uniform parameters are exactly its complement (c=±1 excluded). The number of candidate cosine values is at most 2+2 binom(d,2) for d≥3 before removing duplicates and antipodal pairs, and the list uses only elementary trigonometric evaluations and square roots; it avoids solving all eigenvalue quartics. No mere sufficiency statement from eigenvalue distinctness: the proof below establishes necessity using actual nonzero coin overlaps at every included resonance.

At d=12 the earlier TrueTuring golden-ratio cosine \(a(\sqrt5-1)/2\) is the positive choice of (3) from z=1,w=e^{iπ/3}; our classification includes this credited witness. At d divisible by 12 the integer-parameter resonance c=0 is distinct from that noninteger witness.

## 2. Exact relation between uniformity and cross-block eigenspaces

Let \(P_z(\lambda)\) denote the orthogonal eigenspace projection of B_z for eigenvalue λ (zero if not present). Each matrix is unitary, so all eigenspaces orthogonal within one block, even if an eigenvalue has multiplicity. Fourier inversion of the source Eq10–15 gives amplitude at position n and time t
\[
\frac1d\sum_{z^d=1} z^n B_z^t\psi
=\frac1d\sum_\lambda\lambda^t\sum_z z^n P_z(\lambda)\psi.
\]
The sum over λ is over the finite union of all eigenvalues. Squared norm and Cesàro average use the finite geometric-sum identity for unequal unit complex eigenvalues, giving
\[
\bar p_\psi(n)=\frac1{d^2}\sum_\lambda
\left\|\sum_z z^n P_z(\lambda)\psi\right\|^2.
\tag{4}
\]
In particular all these limits exist. If \(P_z(\lambda)P_w(\lambda)=0\) for every distinct z,w and every λ, all cross terms vanish and the sum of diagonal terms is Σ_z||ψ||²=d, so (4) is uniform.

Conversely if one cross product is nonzero, sum the return averages at n=0 over an orthonormal basis e_j, j=1,…,4:
\[
\sum_{j=1}^4\bar p_{e_j}(0)=\frac4d+
\frac1{d^2}\sum_\lambda\sum_{z\ne w}
\operatorname{tr}(P_z(\lambda)P_w(\lambda)).
\tag{5}
\]
Every trace in the second sum is a nonnegative real equal to \(\|P_z(\lambda)P_w(\lambda)\|_{\mathrm{HS}}^2\), by projection idempotence and cyclicity of trace. A nonzero product makes it positive. Therefore some e_j has return average greater than 1/d. This proves exact equivalence between universal uniformity and cross-eigenspace orthogonality, and establishes the basis witness statement. The mean-ergodic principle and the single-witness argument in prior TrueTuring are credited; here it will handle all resonances.

If w=−z, then \(B_w=-B_z\) directly from (1). A shared eigenvalue λ corresponds to a λ-eigenspace of B_z and a (−λ)-eigenspace of B_z, which are orthogonal because λ has unit modulus and cannot equal −λ. Thus antipodal pairs never obstruct uniformity, regardless of parameters. For d=2 these are the only distinct pairs; d=1 has none. This proves the first theorem bullet. Henceforth all pairs under consideration are distinct and nonantipodal.

## 3. Characteristic polynomial and exact common eigenvalue condition

The characteristic polynomial of (1) is
\[
p_z(X)=X^4-(az-c/z)X^3+(a/z-cz)X-1.
\tag{6}
\]
Here trace is az−c/z, determinant −1 (row swap yields product of two determinant−1 unitary blocks, phases cancel), and coefficient of X is minus the sum of triple eigenvalue products, equal to −det(B_z)tr(B_z^{-1})=conjugate trace because B_z is unitary. The coefficient of X² is sum of the six principal 2×2 minors; only the row-column pairs (1,4) and (2,3) contribute, with values −ac and ac, cancelling. Thus (6) is exact including all signs and all parameters.

First suppose c≠±a; this section may include c=±1, but overlaps at the latter are handled separately. For distinct z,w put \(P=zw\), \(S=z+w\ne0\). A common unit eigenvalue λ is nonzero; subtract (6) at the two roots, using \(z^{-1}-w^{-1}=-(z-w)/P\), to obtain
\[
(aP+c)\lambda^2+(a+cP)=0.
\tag{7}
\]
Since |P|=1 and c is real with |c|≠a, both coefficients aP+c and a+cP are nonzero. Hence
\[
\lambda^2=-\frac{a+cP}{aP+c}.
\tag{8}
\]
The fraction has unit modulus, since the squared magnitudes of numerator and denominator agree. To find the remaining condition, write (6) as
\[
p_z(\lambda)=\lambda^4-1+z(-a\lambda^3-c\lambda)+z^{-1}(c\lambda^3+a\lambda).
\]
Relation (7) gives \(-a\lambda^3-c\lambda=(c\lambda^3+a\lambda)/P\). Moreover
\[
c\lambda^2+a=\frac{P(a^2-c^2)}{aP+c},\qquad
\lambda^4-1=\frac{(a^2-c^2)(1-P^2)}{(aP+c)^2}.
\]
Substitution then yields
\[
p_z(\lambda)=\frac{a^2-c^2}{(aP+c)^2}
\left(1-P^2+\lambda S(aP+c)\right).
\tag{9}
\]
The coefficient is nonzero. Thus for common eigenvalues of this nonantipodal pair one must have
\[
\lambda=\frac{P^2-1}{S(aP+c)}.
\tag{10}
\]
Conversely if the right side of (10) squares to (8), then (7) and (9) hold, so p_z and p_w both vanish at that nonzero λ and it is a unit eigenvalue. There is no missing sign choice since (10) specifies λ itself. Squaring is therefore safe precisely when imposing (10) afterwards; no extraneous common-root candidates arise.

The resulting algebraic equation is
\[
(P^2-1)^2=-(a+cP)(aP+c)S^2.
\tag{11}
\]
Using \(P=e^{2im}\), \(S=2e^{im}\cos\delta\), the left side equals \(-4P^2\sin^2 2m\), the right side equals \(-4P^2(a^2+c^2+2ac\cos2m)\cos^2\delta\), proving the equivalence between (11) and (2). In particular P²≠1 when (2) holds in this setting: if P²=1 then sin2m=0, but \(a^2+c^2+2ac\cos2m=|aP+c|^2>0\) and cosδ≠0. Thus (10) never vanishes under (2). Completing square in c gives (3).

This proves exact common-eigenvalue existence for all nonexceptional coefficient values c≠±a. It does not yet presume common eigenvalues imply nonuniformity, since their eigenspaces might be orthogonal; this is the next step.

## 4. Nonzero overlaps for every listed nontrivial resonance

Suppose |c|<1, so the second coin is not diagonal (b≠0). Let u be a nonzero λ-eigenvector of B_z. Its first coordinate u_1 cannot vanish: the first row equation then forces u_2=0, the third row forces u_3=0 (since λ≠0), and the fourth row is \((\lambda z+c)u_4=b u_3\). Because |λz|=1>|c|, that forces u_4=0, a contradiction. The first row also gives
\[
u_2=(\lambda/(az)-1)u_1.
\tag{12}
\]
Likewise for an eigenvector v of B_w with the same λ. Use the standard Hermitian inner product, conjugate-linear in the first variable. Let p=\(\bar u_1v_1+\bar u_2v_2\) be the inner product on the first two coin coordinates and q the inner product on the last two. Since \(B_z=D(z/w)B_w\) with \(D(r)=\operatorname{diag}(r,r,r^{-1},r^{-1})\), unitarity and B_z u=λu imply
\[
\lambda\langle u,v\rangle=\langle u,B_zv\rangle
=\lambda\langle u,D(z/w)v\rangle.
\]
Here the opening equality also follows from \(B_z^*u=\bar\lambda u\) and conjugate-linearity in the first argument. With r=z/w≠1 we get \((r-1)p+(r^{-1}-1)q=0\), hence q=rp. Therefore
\[
\langle u,v\rangle=(1+r)p.
\tag{13}
\]
For nonantipodal z,w, 1+r≠0.

Using (12), the fact |z|=|w|=|λ|=1 and a²=1/2 gives
\[
\begin{aligned}
p/(\bar u_1 v_1)
&=1+(z/(a\lambda)-1)(\lambda/(aw)-1)\\
&=2+2z/w-z/(a\lambda)-\lambda/(aw).
\end{aligned}
\]
Since \(\bar u_1 v_1\ne0\),
\[
p=0\ \Longleftrightarrow\ 2a\lambda S=P+\lambda^2.
\tag{14}
\]
For c≠±a satisfying the common-root relations, (8) and (10) yield
\[
 P+\lambda^2
=\frac{a(P^2-1)}{aP+c}
=a\lambda S.
\]
Equations (14) and this identity would force aλS=0, impossible. Thus p≠0 and (13) gives nonzero full coin overlap. This holds for every nonzero eigenvector from each block at that shared eigenvalue; no simple-eigenvalue assumption. By §2 such an overlap gives nonuniformity. Conversely without the quadratic resonance there are no common eigenvalues for a nonantipodal pair by §3; antipodal cases were already harmless, so uniformity follows. This proves the core generic branch of the theorem.

For c=±a the same eigenvector argument (12)–(14) holds since |c|<1, but the characteristic polynomial instead has shared flat eigenvalues. Namely writing T_z=az-c/z, when c=a, T_z is purely imaginary and
\[
p_z(X)=(X^2+1)(X^2-T_zX-1);
\]
hence ±i are eigenvalues at every z. When c=−a, T_z is real and
\[
p_z(X)=(X^2-1)(X^2-T_zX+1);
\]
hence ±1 at every z. In either branch take any distinct nonantipodal pair (exists for d≥3) and the pair of shared eigenvalues λ and −λ. Their vanishing-overlap condition (14) has the same right side P+λ² and opposite nonzero left sides ±2aλS. It cannot hold for both. Choose whichever eigenvalue gives p≠0; (13) then yields nonzero full overlap. Thus c=±a is indeed nonuniform for some basis coin when d≥3.

## 5. Diagonal second coin c=±1

If c=±1, b=0. The fourth coordinate is invariant with scalar eigenvalue −c/z; its orthogonal first-three-coordinate complement carries the 3×3 unitary block with characteristic polynomial
\[
Q_z(X)=X^3-az X^2+acX-cz.
\tag{15}
\]
This follows either by expansion, or dividing (6) by \(X+c/z\). For distinct z,w, if λ were common to their first-three blocks, subtracting (15) gives \(a\lambda^2+c=0\). Hence |λ²|=|c|/a=√2>1, contrary to unit modulus. The one-dimensional fourth-coordinate scalar eigenvalues at distinct z,w are also distinct. The only possible cross-mode equality therefore joins one scalar eigenvalue to an eigenvalue in the orthogonal first-three subspace; these projections have zero product. Even if a block were to have a coincident scalar and three-dimensional-block eigenvalue, this decomposition of the projections still shows zero product, since no same-subspace eigenvalue matches across modes. Thus every cross product vanishes and §2 proves universal uniformity. This completes all real c cases.

## 6. Exact arithmetic classification at c=0

For c=0, the generic criterion (2) reduces to \(2\sin^2 2m=\cos^2\delta\), equivalently
\[
2\cos4m+\cos2\delta=1.
\tag{16}
\]
Put \(\omega=e^{4im}=P^2\) and \(\xi=e^{2i\delta}=z/w\); both are roots of unity of order dividing d. Set x=ω+ω^{-1}=2cos4m and y=ξ+ξ^{-1}=2cos2δ. Then (16) says \(2x+y=2\). Both x,y are algebraic integers in the cyclotomic field of d-th roots. Every automorphism of that field takes y into [−2,2], so every conjugate of x lies in [0,2]. In particular all values \(x_t=2\cos(2π t/N)\) with t coprime to N, where N is the order of ω, lie in [0,2]: the restriction map from Galois automorphisms of the d-th cyclotomic field onto those of the N-th cyclotomic field is surjective (equivalently, invertible residues modulo d surject onto invertible residues modulo each divisor N, by CRT on prime powers). As t ranges, a primitive ω may be written with any such residue in its exponent.

Use elementary root-of-unity sums. The sum of all \(x_t\) over reduced residues is \(2\mu(N)\), where μ is the Möbius function, by the usual cyclotomic/Ramanujan sum (inclusion–exclusion). If μ(N)=−1, nonnegativity is contradicted. If μ(N)=0, all x_t=0, hence ω=i or−i and N=4. Remaining μ(N)=1 means N squarefree with an even number of prime factors, including N=1. Since 0≤x_t≤2, each \(x_t^2\le2x_t\) and \(\sum x_t^2\le4\). On the other hand
\[
\sum_{(t,N)=1}x_t^2=2\varphi_{\rm E}(N)+2 c_N(2),
\]
where \(\varphi_{\rm E}\) is Euler's totient and \(c_N(2)=\sum_{(t,N)=1}e^{4πit/N}\) is the Ramanujan sum (the inverse-exponent sum is the same real number). For squarefree N with μ(N)=1, \(c_N(2)=1\) if N odd, and \(c_N(2)=-1\) if N even: in the odd case multiplication by2 permutes reduced residues; in the even case N=2N' with N' odd squarefree, the reduced residues correspond bijectively to those mod N', and μ(N')=−1. Thus \(2\varphi_{\rm E}(N)-2\le4\), so \(\varphi_{\rm E}(N)\le3\). With μ(N)=1 and squarefree N this forces N=1 or6: if odd N>1, at least two distinct odd primes give totient at least 2·4; if even N>1, the odd factor contains at least one odd prime, and any one ≥5 or multiple odd primes gives totient at least4, leaving only N=2·3. This proves the exhaustive list N∈{1,4,6} without a numerical cutoff.

When N=1, x=2 and y=−2, so ξ=−1 and z,w antipodal, excluded. When N=4, x=0 and y=2, so ξ=1 and z=w, excluded. Thus N=6, giving x=1 and y=0, i.e. ξ has order4. Since \(\omega=P^2\) has order6, P has order12 (if ord(P)=r then ord(P²)=r/gcd(r,2); only r=12 works). As P is a d-th root this requires 12|d. Conversely for 12|d take \(z=e^{i\pi/3}, w=e^{-i\pi/6}\). They are distinct nonantipodal d-th roots, \(P=e^{i\pi/6}\) and \(z/w=i\), so x=1,y=0, establishing (16). By §4 every such resonance yields a basis witness. Thus c=0 is nonuniform iff 12 divides d.

The original integer φ correspond exactly as follows: φ=0,2,4,6 yield c=±a, φ=1,5 yield c=0, φ=3,7 yield c=−1,+1, respectively. The preceding branches prove the full integer statement for any d≥3. The d≤2 universal case is explicitly separate. Other real parameters may be nonuniform and are exactly enumerated by (3). In particular the finite formula applies to every rational or irrational φ, but we do not separately characterize rational φ over *all unbounded* d simultaneously beyond this finite-d formula.

## 7. Primary source, prior, verification scope

- W. O. Krawec, arXiv1411.6298v1, https://arxiv.org/pdf/1411.6298 , Eq9 gives exactly (1), Eqs12–19 use initial localization at position0 and time averaging. §III.B and IV conjecture the restricted integer nonuniformity sets and all-other-real parameter universal uniformity, based on grid φ=m/10 and cycle sizes through300. The source already derives the spectral time-average formula; we credit that and do not claim novelty of Fourier transform. Source also discusses extra initial-state-specific observations and mixing times, which are not answered here.
- TrueTuring, *A resonant memory parameter refutes Krawec's recycled-coin uniformity conjecture*, https://www.trureturing.org/research/krawec-2015-recycled-coin-uniformity-refutation/ , accessible released result with Lean proof. Exact golden-ratio c at d=12 and nonzero overlap refute original real conjecture; their page also argues a further family d≥12, which is credited and not claimed new here. Their concluding open scope explicitly leaves the repaired conjecture outside the resonant set undecided. Our theorem identifies the entire finite-d set by an explicit pairwise quadratic, proves its universal-uniform complement and every included nonuniformity via actual overlaps, and supplies the complete integer classification. We do not claim the first counterexample nor any particular new isolated witness already given in that work.
- All needed algebra beyond the source block and Cesàro spectral decomposition appears above: elementary characteristic coefficients, pairwise elimination and overlap, finite root-of-unity arithmetic. No numerical tolerance, eigenvalue simulation, or hidden generic simple-spectrum assumption enters the proof. Standard cyclotomic automorphism and Ramanujan sums (derived by inclusion-exclusion) are not new. The bounded conventional searches (26 Dec 2026) for source exact ID, character polynomial, resonance classification, and all-cycle uniformity found the original and TrueTuring but no matching complete finite-d formula; exact repository source-ID search returned zero. Priority remains provisional, independent internal mathematical audits passed; no external peer review or Lean verification of this manuscript. No empirical/hardware or general memory-length claim.
