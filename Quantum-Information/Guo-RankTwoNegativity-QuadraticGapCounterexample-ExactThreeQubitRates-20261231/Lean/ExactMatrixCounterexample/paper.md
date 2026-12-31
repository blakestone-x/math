# The quadratic negativity gap conjecture fails for rank-two three-qubit states

**Source and scope.** Yu Guo, *Negativity is not monogamous on mixed states*, arXiv:2612.10176v1 (7 December 2026), Appendix B §2, PDF p. 7, proposes that in fixed local dimensions throughout the rank-two sector there may be a uniform c>0 with Δ≥c N_AC², where Δ=N_A|BC−N_AB. Appendix B Proposition 3 (p. 6) proves the qualitative implication Δ=0 ⇒ N_AC=0 for rank-two states on 2⊗2⊗d. His Table I offers numerical evidence for the quadratic bound on 2⊗2⊗2. Here we disprove that quantitative conjecture already on 2⊗2⊗2, without contradicting the qualitative implication. We use Guo's convention N(ρ)=(||ρ^{T_A}||₁−1)/2, the sum of the magnitudes of negative eigenvalues. Guo's rank-three exact equality construction suggests our parameterized rank-three auxiliary family; the new result concerns rank two and the rate at which the gap vanishes. We do not claim first mixed-state nonmonogamy, or any rank-two violation of exact disentangling.

**Theorem.** There is a sequence of positive-semidefinite, trace-one, exactly rank-two three-qubit states ρ_L, integers L tending to infinity, for which

  N_AC(ρ_L) ≥ c₀ L^(−2) > 0,
  0 ≤ Δ(ρ_L) ≤ C₀ L^(−5)

for absolute positive constants c₀,C₀ and all sufficiently large L. In particular Δ/N_AC²→0, refuting the proposed uniform quadratic lower bound. In fact no positive bound Δ≥c N_AC^p can hold throughout this sector for any fixed 0<p<5/2. Each state has exact real algebraic entries.

## 1. Explicit state and auxiliary rank-three family

Use the computational basis |ijk⟩, i,j,k∈{0,1} labeling A,B,C. For L≥1 set

  x=L, r=1+1/L, a=4L, d=1, e=ax, h=dx,
  c=√(da x²/[r(1+L)]),
  b=−√(c²+(r−r^(−1))da x²),
  f=r c/x, g=b/(rx).

Here c is an amplitude, distinct from the proposed uniform constant. All square roots are of strictly positive values; all parameters are real algebraic (indeed c=2L²/(L+1) is rational). Define

  v₁=a|000⟩+b|011⟩+c|101⟩+d|110⟩,
  v₂=e|001⟩+f|010⟩+g|100⟩+h|111⟩,
  R=v₁v₁ᵀ+v₂v₂ᵀ, Z=Tr R, ρ_L=R/Z.

Their supports have distinct parity, so the nonzero v₁,v₂ are orthogonal and rank R=2. The stated normalization gives trace one.

Write X=R^{T_A}. Define positive parameters

  q₁=da x²/r−c²,
  q₀=q₁/(r²x²),
  t=(r²−r^(−2)) q₁/x²,

and P=|010⟩⟨010|. Then q₁>0 since c²=da x²/[r(1+L)], and q₀,t>0. Set Y=(R+tP)^{T_A}=X+tP, using that a computational-basis diagonal projection is unchanged by partial transpose.

We will show that Y has exactly two negative eigenvalues −q₀,−q₁, with corresponding orthonormal eigenvectors

  ξ⊗|0⟩, ξ⊗|1⟩, where ξ=(|01⟩−r|10⟩)/√(1+r²).

The construction makes the negative subspace entirely visible on AB. After removing just the tP term, the resulting exactly rank-two state retains this visibility to high order, although the AC marginal is non-PPT.

## 2. Exact partial-transpose algebra

For completeness, X has two 4×4 real-symmetric parity blocks. In the odd order (001,111,010,100) and even order (000,110,011,101) respectively, they are

  X_odd = [[e²,bc,ef,ac],
            [bc,h²,bd,gh],
            [ef,bd,f²,ad],
            [ac,gh,ad,g²]],

  X_even = [[a²,fg,ab,eg],
             [fg,d²,fh,cd],
             [ab,fh,b²,eh],
             [eg,cd,eh,c²]].

These formulas follow by swapping i,i' in the matrix entry R_{ijk,i'j'k'}; any nonzero entry keeps the parity of its row and column equal since the swap changes both by the same parity. The added tP changes only the third diagonal entry of X_odd.

The amplitude definitions imply

  ef=r ac, bd=r gh, ab=r eg, fh=r cd,
  g²+q₀=da/r, f²+t+q₀=r da,
  c²+q₁=da x²/r, b²+q₁=r da x², eh=da x².

For example the first identities follow by e=ax, h=dx, f=rc/x, g=b/(rx). For the q₀ identities insert b²=c²+(r−r^−1)da x² into g²=b²/(r²x²), obtaining q₀=da/r−g²; the definition of t then gives f²+t+q₀=r da. All identities are exact. Consequently the vector (0,0,1,−r) in Y_odd is an eigenvector with eigenvalue −q₀, and that same vector in Y_even=X_even has eigenvalue −q₁.

There are no further negative eigenvalues of either X or Y. Indeed the partial transpose of a pure (possibly unnormalized) state on 2⊗D has at most one negative eigenvalue: by a Schmidt decomposition, its eigenvalues include the two nonnegative squared Schmidt coefficients, a pair ± their product when both are nonzero, and zeros. For Hermitian matrices the negative inertia of a sum is at most the sum of negative inertias, by intersecting nonnegative spectral subspaces and applying the min-max characterization. Thus X, being the sum of two such partial transposes, has at most two negative eigenvalues. Adding the positive semidefinite tP cannot increase negative inertia, so Y has at most two. Its two explicit strictly negative eigenvectors prove it has precisely two, one in each parity block. All other eigenvalues in both parity blocks of Y are nonnegative.

The negative part of Y is

  Y₋=|ξ⟩⟨ξ|⊗(q₀|0⟩⟨0|+q₁|1⟩⟨1|).

Its positive part is supported on (ξ⊥)⊗C². Taking the partial trace over C preserves positivity and gives the exact eigenvalue −(q₀+q₁) on ξ and a positive semidefinite restriction to ξ⊥. In particular, the negative trace of Y equals that of Tr_C Y, and the normalized auxiliary rank-three state has exactly equal global and AB negativity. This step does not rely on any numerical eigensolver.

## 3. Removing the diagonal term: rigorous second-order upper bound

Let α=|⟨010|ξ⊗0⟩|²=1/(1+r²). In the even block X=Y and its unique negative eigenvalue remains −q₁. In the odd block X=Y−tP and its least eigenvalue is −q₀−s for some s≥tα, by the Rayleigh quotient at ξ⊗0. X has precisely two negative eigenvalues since both original negative eigenvalues persist and the preceding rank bound permits no others. Thus the global unnormalized negative trace is q₀+q₁+s.

For t<q₀ (which holds for all sufficiently large L, shown below), we bound s from above. In the odd block decompose into span{ξ⊗0} and its orthogonal complement. Let e₀=|010⟩; its component in the negative direction has squared norm α, and let w be its component in the complement, with ||w||²=1−α. Relative to this orthogonal sum, Y_odd is diag(−q₀,B) with B≥0. At the eigenvalue −q₀−s of Y_odd−t e₀e₀ᵀ the complementary block after subtracting the eigenvalue satisfies

  B−t wwᵀ+(q₀+s)I ≥ (q₀−t)I > 0.

Schur complementation (the complementary block is invertible) gives exactly

  s=tα+t² α wᵀ[B−t wwᵀ+(q₀+s)I]^(−1)w.

In particular

  tα ≤ s ≤ tα+t²/(q₀−t).                          (1)

Taking Tr_C in X=Y−tP gives Tr_C X=Tr_C Y−t|01⟩⟨01|, so evaluating its Rayleigh quotient at ξ yields an eigenvalue no greater than −q₀−q₁−tα. Therefore its unnormalized negative trace is at least q₀+q₁+tα. Positivity and trace-preservation of partial trace give the usual trace-norm monotonicity on Hermitian matrices, and normalizing both X and Tr_C X by the same Z gives 0≤Δ. Combining this lower bound with (1) gives

  0 ≤ Δ(ρ_L) ≤ (s−tα)/Z ≤ t²/[Z(q₀−t)].            (2)

This argument avoids a perturbative assumption about any small positive eigenvalues and avoids assuming an unproved uniform eigenvector expansion.

## 4. AC negativity and asymptotics of the exact parameters

The unnormalized AC reduced partial transpose Tr_B X has an invariant 2×2 block indexed by (00,11), namely

  K_L = [[a²+f², bd+eg],
         [bd+eg, c²+h²]].

Indeed the two AC coherences before partial transpose are ac+fh between 00 and 11, and bd+eg between 01 and 10; their positions interchange under partial transpose on A. The remaining entries are diagonal or belong to the other 2×2 block. All formulas follow by direct tracing in the vectors above.

As L→∞, the exact amplitudes satisfy r→1, a/L=4, e/L²=4, h/L=1, c/L→2, b/L→−√12, f→2, g→−√12. Also

  q₁/L³→4, q₀/L→4, t→16, Z/L⁴→16.

For the first limits of q, use q₁=4 L³/r−c², q₀=q₁/(r² L²). For t use L(r²−r^−2)→4 and q₁/L³→4. The trace limit follows because e²=16L⁴ and every other squared amplitude is O(L²). In particular q₀−t>0 for all sufficiently large L, validating (1).

Entrywise convergence of the rescaled AC block gives

  K_L/L² → K∞=[[16,−4√12], [−4√12,5]].

The determinant of K∞ is 80−192=−112<0. Its unique negative eigenvalue is (21−√889)/2, as follows from its trace 21 and determinant −112. By eigenvalue continuity there exists k>0 such that the least eigenvalue of K_L is at most −k L² for all sufficiently large L (one may take k=(√889−21)/4). Since K_L is an invariant block of Tr_B X, the AC negativity after normalization is at least kL²/Z. With Z/L⁴→16 this is bounded below by c₀L^−2 for some c₀>0. On the other hand t remains bounded, q₀−t grows linearly in L, and Z grows proportionally to L⁴, so (2) gives Δ≤C₀L^−5.

It follows for every fixed 0<p<5/2 that

  0≤Δ/(N_AC^p) ≤ (C₀/c₀^p)L^(2p−5)→0.

In particular the conjectured quadratic case p=2 is false. Since the AC negativity is strictly positive for all large L, and Guo's qualitative rank-two theorem applies, Δ is strictly positive there. There is no violation of qualitative disentangling. This is a complete asymptotic disproof of the proposed uniform bound, with explicit fixed-dimensional rank-two states and no numerical assumption. QED.

## 5. Prior distinction and limits

Guo's Proposition 3 explicitly resolves exact equality for rank two when A and B are qubits; his Appendix B §2 asks the stronger quadratic gap bound. The example in §II of his paper has exact equality at rank three. We parameterize that mechanism and remove the auxiliary diagonal term with a controlled second-order residual, unlike asserting exact equality at rank two.

Zixuan He, *Mixed-state limits of negativity monogamy and tensor-copy activation*, WRS-P006314-v1 (10 December 2026), https://worldresearchstate.com/research/papers/WRS-P006314/v/1/, proves the sharp coefficient 1/k in all fixed powered-negativity inequalities, via a different symmetric rank-two family whose pair/global negativity ratios approach one near zero, and gives a rank-seven exact equality example for failed tensor-copy activation. That result establishes that no uniform exponent alone restores monogamy even in rank two; it is not the quantitative gap inequality Δ≥c N_AC², which compares the *absolute* loss in one cut with a power of negativity in another cut. In its k=2 example at u=L², t=L³, trace Z∼L⁴, global and pair unnormalized negative magnitudes ∼L have a bounded nonzero difference (by its equation (5)); so Δ/N_AC² is of order L², not a counterexample to the quadratic gap. He’s antecedent is credited; no priority claim for rank-two powered monogamy violations is made.

The present proof rules out exponents below 5/2, but does not claim that 5/2 is optimal, does not prove a positive bound at any higher exponent, and does not address exact rank-two disentangling in arbitrary local dimensions. Existing own-repository source ID 2612.10176 search yielded zero results; WRS 14,045-entry register returned the He papers on negativity and no direct match to this quadratic gap disproof. Direct historical/current/author searches returned Guo's original conjecture and He’s related result but no exact counterexample to the gap inequality. Specialist priority review remains prudent.
