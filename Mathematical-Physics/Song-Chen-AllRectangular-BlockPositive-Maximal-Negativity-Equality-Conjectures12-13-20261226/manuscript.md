# Equality classification for maximal block-positive negativity: all rectangular dimensions and Song–Chen Conjectures 12 and 13

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical/source checks, [energy-audit.md](energy-audit.md) and [probability-audit.md](probability-audit.md). Frozen pre-status proof SHA-256 9aeda7c8b249b2ccd757c26a0710acac75f627dade15ac8cf022a8ecd8d5f97e. Historical candidate wording is pre-audit; internal mathematical audit now complete. No external peer review or first-priority claim. See [priority review](priority-screen.md) for explicit prior theorem credits.

Candidate, 26 December 2026. Source Zhiwei Song and Lin Chen, *Spectral characterizations of entanglement witnesses*, arXiv:2508.11308v2 (September 2025), https://arxiv.org/pdf/2508.11308v2, J. Math. Phys. 67, 072204 (July 2026), DOI10.1063/5.0302887. In the accessible arXiv v2 §III p7–8, the authors explicitly leave the rectangular NDEW negativity supremum and attainment open, state Conjecture 12 (nonattainment in square dimensions) and Conjecture 13 (rigidity of maximal dimension subspaces with bounded largest Schmidt coefficient). The final journal full text was not accessible in this search, so claims below refer to the verified arXiv v2 statements. They already establish the square NDEW supremum, the qubit-qudit case and three-by-three nonattainment; these are prior.

Important recent prior attribution: T. V. Kondra, P. Barrios Hita, J. Neumann, H. Kampermann and D. Bruß, *Fundamental limitations on entanglement extraction from purity*, arXiv:2605.29197 (May 2026), https://arxiv.org/pdf/2605.29197, Eq(8) and supplemental Lemma 1 Eqs(19)–(23), already prove the universal trace norm upper bound ||W||_1≤min(m,n) for all normalized block-positive W and explicitly describe it as resolution of the Song–Chen open bound. Thus the rectangular supremum value follows by combining that bound with the source's square examples embedded into rectangular systems, and is not claimed new. Also G. Mergen, *POVM-Matrix Bounds on Entanglement Witnesses and New Absolutely Separable Spectra*, draft preprint Dec.15 2026, https://www.gokhanmergen.com/agentic-information-theory/papers/absolute-separability-povm-bounds.html, explicitly states the sharper geometric-mean off-diagonal block bound obtained from the same two-by-two compression/Cauchy argument. We credit that exact bound too. Recent arXiv:2612.34897, Appendix A, cites Kondra's arithmetic-mean block estimate in another application. Our candidate contribution is **the full necessary-and-sufficient equality classification for the universal trace norm/negative-spectrum bound**, giving Conjectures 12 and 13 and all rectangular nonattainment, not the previously known inequality itself. Direct current ordinary literature and indexed specialist searches and Left to Solve GitHub issue and PR search for exact 2508.11308 found no equivalent equality classification. Exact internal default-branch repository source and author-topic queries zero at selection and freeze; priority provisional, no publication approval or independent review yet.

## 1. Statement

Fix integers 2≤m≤n and complex Hilbert spaces A=C^m, B=C^n. Let W be Hermitian, block-positive (⟨x⊗y,W(x⊗y)⟩≥0 for all x,y), and Tr W=1. Write negativity

 N(W)=Tr W_- = (||W||_1−1)/2,

where W_- is the positive negative part. Let F_m=Σ_{i,j=1}^m |i⟩⟨j|⊗|j⟩⟨i| be the swap on C^m⊗C^m. Partial transpose Γ_A means transposition on the first tensor factor in the chosen orthonormal basis.

**Theorem 1 (exact equality classification).** The universal bound N(W)≤(m−1)/2 has equality if and only if there are an integer r with 1≤r≤⌊n/m⌋, an isometry J:C^m⊗C^r→B, and a positive definite density matrix ρ on C^r (Trρ=1), such that

 W=(I_A⊗J)( (F_m/m)⊗ρ )(I_A⊗J)^*.                          (1)

A density with some zero eigenvalues gives the same formula after restricting its support to reduce r. Thus every extremizer is the partial transpose of a density operator and is a decomposable witness for m≥2. In square dimensions r=1 and all extremizers are local-unitary images of F_m/m.

The universal inequality is prior Kondra et al. (2026). Formula (1) is the new candidate classification. It also handles non-full-rank rectangular witnesses, and requires no assumption of optimality.

**Corollary 2 (Song–Chen Conjecture 12 and rectangular attainment).** In every dimension where nondecomposable entanglement witnesses exist (m=2,n≥4 or 3≤m≤n), the supremum of negativity over normalized NDEWs is (m−1)/2, but is never attained. The value follows from prior bound and source approximants, as explained below. Nonattainment is proved for every rectangle by Theorem 1, including the source's square conjecture.

**Corollary 3 (Song–Chen Conjecture 13).** For m≥2 let S⊂C^m⊗C^m be a complex subspace of dimension m(m−1)/2, each unit vector in S having largest Schmidt coefficient at most 1/√2. Then S is local-unitarily equivalent to the antisymmetric subspace. In fact every complex subspace with this largest-Schmidt bound has dimension at most m(m−1)/2; at equality the preceding conclusion holds. The latter maximal-dimension bound follows from the prior universal witness inequality, and the rigidity conclusion from Theorem 1. The m=1 trivial zero-dimensional subspace is also antisymmetric.

## 2. Block norm estimates and equality implications

In the standard basis of A write

 W=Σ_{i,j}|i⟩⟨j|⊗B_{ij},  A_i=B_{ii},  t_i=Tr A_i.

We have A_i≥0, B_{ji}=B_{ij}^*, t_i≥0, Σ_i t_i=1. Block positivity means for every vector y∈B the matrix (⟨y,B_{ij}y⟩)_{i,j} is positive semidefinite, because its quadratic form in x is exactly the product-vector expectation. Consequently for all y,

 |⟨y,B_{ij}y⟩|²≤⟨y,A_i y⟩⟨y,A_j y⟩.                  (2)

As in the independently established geometric-mean bound of Mergen, take a unitary U on B with eigenbasis y_k and eigenvalues of modulus 1. Then

 |Tr(U B_{ij})|
 ≤Σ_k |⟨y_k,B_{ij}y_k⟩|
 ≤Σ_k sqrt(⟨y_k,A_i y_k⟩⟨y_k,A_j y_k⟩)
 ≤√(t_i t_j),

by (2) and Cauchy–Schwarz. Supremum over unitaries is trace norm by polar decomposition, so

 ||B_{ij}||_1≤√(t_i t_j).                                  (3)

This includes diagonal blocks and zero t_i. The ordinary block triangle bound and Cauchy–Schwarz give

 ||W||_1≤Σ_{ij}||B_{ij}||_1≤(Σ_i√t_i)^2≤m.              (4)

This recovers prior universal bound and specifies a useful equality condition. If ||W||_1=m, all inequalities in (4) are equalities. Consequently t_i=1/m for all i, and for every i,j,

 ||B_{ij}||_1=1/m.                                         (5)

Let S be a Hermitian unitary sign of W, choosing sign +1 on zero eigenspace, so Tr(SW)=||W||_1=m. Let S_{ji}:B→B be its block from input i to output j. Because S is unitary, every block is an operator-norm contraction. Then

 m=Re Tr(SW)=Σ_{ij} Re Tr(S_{ji}B_{ij})
 ≤Σ_{ij}||B_{ij}||_1=m.

Equality of the finite sum forces equality of each summand. For each i,j, write a singular-value decomposition

 B_{ij}=Σ_{l=1}^{r_{ij}} s_l |u_l⟩⟨v_l|,  s_l>0,

with orthonormal left and right singular vectors. Since Re⟨v_l,S_{ji}u_l⟩≤1, equality of the positive weighted sum implies Re⟨v_l,S_{ji}u_l⟩=1 for each. Hence S_{ji} u_l=v_l by the contraction property and equality of Cauchy–Schwarz. Unitarity of S on the full tensor space then gives

 S(e_i⊗u_l)=e_j⊗v_l,                                      (6)

since the j-th component already has full norm one and all other components must vanish.

Denote R_i=im A_i (the positive support), nonzero by (5). For i=j take the spectral decomposition of A_i as the SVD with u_l=v_l, so (6) proves

 S(e_i⊗z)=e_i⊗z for z∈R_i.                                (7)

If i≠j, equations (6) and (7) and preservation of inner products by S show each left singular vector u_l of B_{ij} is orthogonal to R_i (the corresponding images lie in input blocks j and i), and each right singular vector v_l is orthogonal to R_j (apply to the adjoint block, or use S^{-1}=S). Therefore

 im B_{ij}⊂R_i^⊥,    im B_{ij}^*⊂R_j^⊥.                   (8)

This is the central use of the equality in the global triangle bound, beyond the prior norm estimate.

## 3. Positivity forces the opposite support inclusions and orthogonality

For i≠j and y∈R_i^⊥, the right side of (2) is zero. Hence ⟨y,B_{ij}y⟩=0 for every such y. Complex polarization of the quadratic form yields

 P_{R_i^⊥} B_{ij} P_{R_i^⊥}=0.

The first inclusion of (8) says P_{R_i^⊥}B_{ij}=B_{ij}; thus B_{ij} annihilates R_i^⊥, giving im B_{ij}^*⊂R_i. Applying the same argument to B_{ji}=B_{ij}^* gives im B_{ij}⊂R_j. Combining with (8),

 im B_{ij}⊂R_j∩R_i^⊥,
 im B_{ij}^*⊂R_i∩R_j^⊥.                                 (9)

Importantly the individual supports are those of the *opposite* diagonal block: this is the transpose structure necessary for the extremizers.

Fix i≠j. The SVD vectors in (6) now satisfy u_l∈R_j∩R_i^⊥ and v_l∈R_i∩R_j^⊥. They are orthogonal across the two spaces. Put y=u_l+v_l in (2). Since B_{ij}v_l=s_l u_l and B_{ij}u_l=0 (u_l⊥R_i), its left side is s_l². Also A_i u_l=A_j v_l=0. Therefore

 s_l≤sqrt(a_l b_l),    a_l=⟨v_l,A_i v_l⟩, b_l=⟨u_l,A_j u_l⟩.

Summing and using (5), Cauchy–Schwarz, and orthonormality of each singular family gives

 1/m=Σ_l s_l≤Σ_l√(a_l b_l)
     ≤sqrt( (Σ_l a_l)(Σ_l b_l) )
     ≤sqrt(Tr A_i Tr A_j)=1/m.                             (10)

Both sums of diagonal expectations are therefore the full trace of the respective positive operator. For example if V=span{v_l}⊂R_i, then Tr[(I−P_V)A_i]=0 implies A_i^{1/2}(I−P_V)=0 (using squared Hilbert–Schmidt norm), so R_i⊂V. Consequently V=R_i. Similarly span{u_l}=R_j. In particular

 R_i⊥R_j,  dim R_i=dim R_j=r_{ij}.

This holds for every distinct pair, so all m supports R_i are pairwise orthogonal, of a common positive dimension r≤⌊n/m⌋.

## 4. Partial transpose is positive, and all maximizers have the asserted form

Let Q=W^{Γ_A}, whose (i,j)-block equals B_{ji}. By (9), B_{ji} maps R_j into R_i and annihilates R_j^⊥; the diagonal blocks A_i obey the same support condition. Hence Q is a Hermitian operator supported on the subspace

 №=⊕_{i=1}^m e_i⊗R_i.

It is block-positive, because partial transpose of a block-positive W preserves block positivity (replace x by coordinatewise conjugate in the product expectation).

For any ζ=Σ_i e_i⊗z_i∈№, let y=Σ_i z_i and x=Σ_i e_i. Since R_i are mutually orthogonal, the orthogonal projection of x⊗y onto № is ζ. As Q is supported on №,

 ⟨ζ,Qζ⟩=⟨x⊗y,Q(x⊗y)⟩≥0.

Thus Q≥0 on № and vanishes on its orthogonal complement, proving Q≥0 in the full bipartite space. In particular W is a decomposable witness. This step does not rely on classifying positive maps or Jordan morphisms.

We sharpen to a complete characterization. Factor Q=TT^* on the full tensor space, e.g. T=Q^{1/2}, with block rows T_i mapping the common domain into R_i. The diagonal blocks give T_i T_i^*=A_i, so im T_i=R_i and ||T_i||_{HS}²=1/m. Its off-diagonal blocks T_i T_j^*=B_{ji} satisfy ||T_i T_j^*||_1=1/m. Since R_i all have the same finite dimension r, trace norm duality for T_i T_1^*:R_1→R_i gives a unitary V_i:R_1→R_i with

 Re Tr_{R_1}(V_i^* T_i T_1^*)=1/m.

This is the Hilbert–Schmidt inner product of T_1 and V_i^*T_i after cycling the trace between rectangular spaces. Both have equal squared norm 1/m, so equality of Cauchy–Schwarz, or expansion of their squared difference, implies T_i=V_i T_1. Choose V_1 identity. Consequently for all i,j,

 Q_{ij}=V_i A_1 V_j^*.

Identify R_1 with C^r, set ρ=m A_1 on that support (positive definite, trace 1), and define the isometry J:C^m⊗C^r→B by J(e_i⊗z)=V_i z. It is an isometry because the ranges R_i are orthogonal and the V_i unitary between supports. For Ω_m=m^{-1/2}Σ_i e_i⊗e_i,

 Q=(I⊗J)(|Ω_m⟩⟨Ω_m|⊗ρ)(I⊗J)^*.

Taking Γ_A yields (1), since (|Ω_m⟩⟨Ω_m|)^{Γ_A}=F_m/m and the output isometry commutes with transpose of the first factor.

Conversely, given any r,J,ρ in (1), the displayed Q is positive trace one; its partial transpose W is block-positive. The eigenvalues of F_m/m are +1/m on the symmetric subspace of dimension m(m+1)/2 and −1/m on the antisymmetric subspace of dimension m(m−1)/2. Tensoring with positive ρ multiplies eigenvalues by its nonnegative eigenvalues, and isometric embedding leaves nonzero spectra unchanged. Therefore ||W||_1= m Trρ=m and N(W)=(m−1)/2. This proves the if-and-only-if classification, with no omitted extrema. In square size n=m, r=1, ρ=1, J is unitary and W is a local-unitary image of F_m/m.

## 5. Nondecomposable supremum and nonattainment in every dimension

For m=2,n≥4, the source arXiv v2 Theorem 11(vii) establishes the NDEW negativity supremum (m−1)/2. For m=n≥3 the same theorem gives this supremum, proved by explicit extremizing sequences in its Appendix B. For m≥3 and n>m, embed any square normalized NDEW W_0 in C^m⊗C^n using an isometry V:C^m→C^n on second factor,

 W=(I⊗V) W_0(I⊗V)^*.

It remains normalized and block-positive, with the same nonzero positive and negative spectra. If W were decomposable, write W=P+Q^{Γ_A} with P,Q≥0 (equivalent to transpose on the other factor by full transpose of Q). Compressing along I⊗V commutes with Γ_A and would make W_0 decomposable, contradiction. Thus the square NDEW approximants embedded in any rectangle give the same supremum lower bound. Combined with the prior all-dimensional upper bound (Kondra et al.), this establishes the supremum as a direct prior-derived consequence. For m=n=2 and m=2,n=3 the NDEW class is empty, by the PPT=separable criterion in those dimensions; no erroneous supremum of an empty class is asserted.

By Theorem 1 every block-positive extremizer is decomposable, so no NDEW can attain the supremum. This includes every rectangle and, in particular, the verified v2 source Conjecture 12 for all m≥3. This nonattainment conclusion is stronger than the previous square 3×3 case in the source. It follows from a complete equality structural theorem, not a claim that near-extremizers are impossible.

## 6. Subspace rigidity and the exact dimension bound

Let S⊂C^m⊗C^m be a complex subspace of dimension k, with orthogonal projector P_S, and suppose every unit vector in S has largest Schmidt coefficient ≤1/√2. The largest Schmidt coefficient is precisely the maximum absolute overlap with a product of unit vectors (standard singular-value decomposition of the associated coefficient matrix). Hence this condition is equivalent to

 ⟨x⊗y,P_S(x⊗y)⟩≤1/2

for every unit x,y, since the square root of the projection norm equals maximum absolute overlap over unit vectors in S. Therefore Z=I−2P_S is block-positive.

If k>0, Z is a nonzero Hermitian block-positive operator with eigenvalues −1 on S and +1 on its complement, so TrZ=m²−2k must be strictly positive. For completeness, for a nonzero block-positive Hermitian operator this strict trace positivity follows from integration of its continuous nonnegative product expectation over independent Haar unit vectors, whose average is TrZ/m². If trace were zero, the expectation would vanish everywhere (full support Haar product measure), and the product rank-one projectors linearly span the real Hermitian tensor matrices by polarization, forcing Z=0. Thus k<m²/2. Normalize W=Z/(m²−2k). Its negativity is k/(m²−2k). The universal bound (prior) yields

 k/(m²−2k)≤(m−1)/2,
 2k≤(m−1)(m²−2k),
 k≤m(m−1)/2.

This is the sharp dimension bound (the antisymmetric subspace attains it, as below). For equality k=m(m−1)/2, W=(I−2P_S)/m is block-positive trace one and has maximum negativity. The square case of Theorem 1 gives W=(I⊗U)(F_m/m)(I⊗U)^* for a unitary U. Therefore

 P_S=(I⊗U)(I−F_m)/2 (I⊗U)^*,

which is the orthogonal projection onto the local-unitary image of the antisymmetric subspace. This proves the exact verified v2 source Conjecture 13 in every dimension. For completeness, an antisymmetric vector has coefficient matrix A with A^T=−A. For any unit right vector v, set a=Av, and if a nonzero choose u=overline{a}/||a||. Then v^T A v=0 and u⊥v (since conjugate inner product u^*v=a^T v/||a||=v^T A v/||a||=0). Also |v^T A u|=||a|| by skew symmetry. Hence ||A u||≥||A v||. The Frobenius squared norm is at least ||A v||²+||A u||²≥2||A v||² using two orthonormal inputs. Taking sup v gives ||A||_op≤||A||_F/√2. This proves the known converse/no larger bound needed, without assuming singular-value pairing.

## 7. Scope and prior

The universal norm/negative-spectrum bound is already proved in full dimensions by Kondra et al., and the sharper geometric-mean separate-block bound appears in the independently authored Mergen December note. The numerical supremum alone was therefore not new by the time of this work. This manuscript contributes only the equality structure/no-NDEW attainment, and resulting maximal-subspace rigidity. The square m=3 attainment case is source prior. The exact source version is 2508.11308v2; final journal full text unavailable to verify whether statements were renumbered or updated. Indexed conventional and exact specialist searches as well as direct Left-to-Solve issue/PR source ID found no equivalent all-dimensional equality theorem, but first priority not established. No claim about the independent source's unknown infima of largest eigenvalue or Frobenius squared norm, absolute PPT vs absolute separability, distillability, or physical implementation. No external acceptance, submission or publication.
