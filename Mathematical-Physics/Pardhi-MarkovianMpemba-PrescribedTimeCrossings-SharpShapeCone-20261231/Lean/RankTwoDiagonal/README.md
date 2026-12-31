# Constructive rank-two diagonal budget

This Lean 4 companion to *Sharp crossing counts and prescribed-time inverse design for the Markovian Mpemba effect* checks the precise real rank-two Schur–Horn step in the manuscript's shape-constraint converse. The rank-two diagonal theorem is a classical consequence of Horn's real Schur–Horn theorem; the companion supplies a direct two-coordinate construction and a kernel-checked proof instead of assuming that theorem.

Let `c : ι → ℝ` be a finite coefficient list with at least two available indices, and let `a,b : ℝ`. The coordinate theorem `RankTwo.coordinate_budget_iff` states exactly

```
(∃ U V : ι → ℝ,
  (∀ k, (U k)^2 - (V k)^2 = c k) ∧
  ∑ k, (U k)^2 = a ∧ ∑ k, (V k)^2 = b ∧
  ∑ k, U k * V k = 0)
↔
(∑ k, c k = a-b) ∧
(∑ k, max (c k) 0) ≤ a ∧
(∑ k, max (-c k) 0) ≤ b.
```

(The source uses `pos` and `neg` definitions for the two maxima.) This statement includes vanishing eigenvalue magnitudes: nonnegativity of `a,b` follows from the budget or the witnessed squares. It has no unverified spectral axiom.

The construction uses the common surplus `T=a-∑pos(c)=b-∑neg(c)≥0`. Pick different coordinates `i,j`, and put surplus `t=T(T+|c_j|)/(2T+|c_i|+|c_j|)` at `i`, `T-t` at `j` and zero elsewhere; if the denominator vanishes put `t=0`. Then `0≤t≤T` and `t(t+|c_i|)=(T-t)(T-t+|c_j|)`. For the assigned surplus `s_k` set `U_k=sqrt(pos(c_k)+s_k)` and `W_k=sqrt(neg(c_k)+s_k)`. Flip the sign of `W_j` to obtain `V`; all pairwise products vanish outside `i,j`, while the two remaining terms cancel. The necessity uses termwise nonnegative squared coordinates. The proof handles the zero surplus/denominator cases explicitly.

The stronger theorem `RankTwo.realize_diagonal_iff` works in **any finite-dimensional real inner product space** `E`, with dimension equal to the length of `c`. Fix orthonormal eigenvectors `e,f` and positive eigenvalue magnitudes `a,b`. It states that an actual orthonormal basis `B : OrthonormalBasis ι ℝ E` exists with

```
∀ k, a*(inner ℝ (B k) e)^2 - b*(inner ℝ (B k) f)^2 = c k
```

if and only if the same three scalar budgets hold. The proof normalizes `U,V`, extends that orthonormal pair to a basis of the real coordinate space and simultaneously extends the fixed pair `e,f` to a basis of `E`; it composes the two basis-representation isometries to transport the coordinate standard basis. Parseval proves the reverse implication. In the Mpemba manuscript, `E` is the bath-orthogonal subspace, `e,f` are the two nonzero eigenvectors of the fixed preparation difference and `a,b` are the corresponding positive magnitudes. The formal theorem handles the full indefinite rank-two diagonal assignment, including zero coefficients from padding and arbitrary finite labels. The dimension-one trace-only and semidefinite spectral cases, spectral identification from the preparation difference, rate grouping, reversible-generator shift and prescribed-root/zero-count arguments are not claimed as formalized by this packet. They remain in the companion paper.

## Clean replay

Set `MATHLIB_ROOT` to the built Mathlib checkout at `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, and `LEAN_BIN` to Lean `4.30.0-rc1`. Run `./build.sh`. It checks exact source hashes, compiles a fresh `.olean` in a temporary directory and reruns all 11 local declaration axiom reports from a separate fresh-import file. Both reports must agree, with no warnings/errors or axioms outside `propext`, `Classical.choice`, `Quot.sound`. No `sorry`, `admit`, or native-decide proof is used.
