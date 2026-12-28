import LiteralDecision

namespace X3CGraph
variable {m : ℕ} (elem : Occ m → Fin (3*m))

-- An explicit finite rational-comparison postprocessing of an exact solver result.
def decisionFromPay (z : CloneChain.CloneOwner (@literalLen m) → ℚ) : Bool :=
  decide ((Finset.univ.filter (fun c => z c ≠ 4)).Nonempty)

theorem decisionFromPay_true (z : CloneChain.CloneOwner (@literalLen m) → ℚ) :
    decisionFromPay z = true ↔ z ≠ equalPay (@literalLen m) := by
  simp only [decisionFromPay,decide_eq_true_eq,Finset.nonempty_iff_ne_empty]
  constructor
  · intro hn he
    apply hn
    ext c
    simp [he,equalPay]
  · intro hn he
    apply hn
    funext c
    by_contra hc
    have hmem : c∈Finset.univ.filter (fun c => z c≠4) := by
      change z c ≠ 4 at hc; simp [hc]
    rw [he] at hmem
    simp at hmem

theorem exact_solver_decides_cover (hm : 1≤m) (hsurj : Function.Surjective elem)
    (z : CloneChain.CloneOwner (@literalLen m) → ℚ)
    (hz : FiniteGame.IsNucleolus (expandedValue elem (CloneChain.sourceDen m) literalLen) z) :
    decisionFromPay z = true ↔ ExactCover elem := by
  rw [decisionFromPay_true]
  constructor
  · intro hn
    by_contra hN
    exact hn ((literal_NO_equal elem hm hsurj hN).2 z hz)
  · intro hE hz'
    subst z
    exact literal_YES_not_equal elem hm hsurj hE hz

end X3CGraph

#print axioms X3CGraph.decisionFromPay
#print axioms X3CGraph.decisionFromPay_true
#print axioms X3CGraph.exact_solver_decides_cover
