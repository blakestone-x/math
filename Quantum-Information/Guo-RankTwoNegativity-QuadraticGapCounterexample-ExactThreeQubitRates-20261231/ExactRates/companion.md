# Exact asymptotic rates in the rank-two counterexample

Companion to the frozen 11,797-byte baseline proof SHA256 3fbae44c5efa06fa64f3e37a282bd3f4550037cbb75b1be528d826960b74ba16. Every symbol below has the meaning and exact value assigned there. This supplies the leading constants for that explicit family, not a claim that the exponent 5/2 is universally optimal.

**Proposition.** The rank-two three-qubit states ρ_L in the baseline theorem satisfy

  Δ(ρ_L) ~ (1/2)L^(−5),
  N_AC(ρ_L) ~ ((√889−21)/32)L^(−2).

In particular Δ/N_AC^(5/2) tends to the finite positive value (1/2)[32/(√889−21)]^(5/2). This strengthens the baseline upper bound to an exact asymptotic along its witness family.

**Proof.** In the odd block use the orthonormal basis of the two-dimensional middle subspace spanned by |010⟩,|100⟩ given by ξ⊗0=(|010⟩−r|100⟩)/√(1+r²) and χ=(r|010⟩+|100⟩)/√(1+r²). The component w of |010⟩ perpendicular to ξ⊗0 in the baseline's Schur argument is w=√(1−α)χ, α=1/(1+r²). Recall t→16, q₀/L→4, q₁/L³→4, α→1/2, and Z/L⁴→16.

On the positive orthogonal complement to ξ⊗0 in Y_odd, write B in the order (001,111,χ). By the explicit parity matrix and the identities of §2,

  B = [[D,u], [uᵀ,bχ]],
  D=[[e²,bc],[bc,h²]],
  u=√(1+r²)(ac,gh)ᵀ,
  bχ=(r+r^−1)da−q₀.

The last equality follows by subtracting the negative eigenvalue −q₀ from the trace of the 2×2 block on 010,100: the trace there is f²+t+g²=(r+r^−1)da−2q₀. Also bχ/L→4.

The exact Schur equation (1) of the baseline gives

  s−tα=t²α(1−α) Gχχ,

where G=[B−t wwᵀ+(q₀+s)I]^(−1). Positivity there has already been proved, and (1) implies s=O(1). Write E=D+(q₀+s)I₂. It is positive definite as a principal block of G^−1. A second Schur complement gives

  Gχχ = 1/[ bχ−t(1−α)+q₀+s−uᵀE^−1u ].

To bound the correction, put T=diag(L²,L). We have T^−1 E T^−1→diag(16,1), since e/L²=4, h/L=1, bc=O(L²), q₀=O(L), s=O(1). In particular its inverse is uniformly bounded for large L. Further T^−1 u is bounded since ac=O(L²) and gh=O(L). Thus

  uᵀE^−1u=(T^−1u)ᵀ(T^−1ET^−1)^−1(T^−1u)=O(1).

After dividing the denominator of Gχχ by L, we obtain limit 8; hence L Gχχ→1/8. Consequently

  L(s−tα)→16²×(1/2)×(1/2)/8=8.                  (A)

For the AB marginal, the matrix Tr_C Y has one negative eigenvalue −Q with Q=q₀+q₁∼4L³ and positive semidefinite complement, by §2. Removing t|01⟩⟨01| preserves one negative eigenvalue (it cannot have two: the matrix is the partial transpose of a two-qubit state). A direct elementary proof of this last fact is that any complex two-dimensional subspace of C²⊗C² contains a nonzero product vector: identify vectors with 2×2 matrices, and a two-dimensional linear pencil has a singular nonzero member since its homogeneous quadratic determinant vanishes over C (including the case it vanishes identically). The partial transpose of a PSD state is nonnegative on every product vector, so cannot be negative definite on such a subspace.

The same calculation as baseline §3, now with spectral gap Q instead of q₀ and with |01⟩ having the same squared overlap α with ξ, shows that the magnitude of the single negative eigenvalue of Tr_C X is Q+s_AB, where

  0≤s_AB−tα≤t²/(Q−t)=O(L^−3).

By (A), L(s−s_AB)→8. The exact negative eigenvalue counts give Δ=(s−s_AB)/Z, and Z/L⁴→16 yields L⁵Δ→8/16=1/2.

Finally the other 2×2 block of Tr_B X, on (01,10), is

  K'_L=[[b²+e²,ac+fh],[ac+fh,d²+g²]].

Its top-left entry is positive, and the Schur complement of that entry tends to 13−4=9 because b²+e²∼16 L⁴, (ac+fh)/L²→8, and d²+g²→1+12=13. Hence K'_L is positive definite for all sufficiently large L. The sole negative eigenvalue then comes from K_L, whose least eigenvalue divided by L² tends to (21−√889)/2 as in baseline §4. Dividing by Z and using Z/L⁴→16 proves L² N_AC→(√889−21)/32. QED.
