import Mai.Telescope
open scoped BigOperators
namespace Mai
variable {d N : ℕ}

theorem adjacent_binary_CP (g : Fin d→Fin (N+1)→ℝ) (hg : ∀ r i,0<g r i)
    (h : ∀ j : Fin N,BinaryMoment d (rawMoment g j.castSucc j.succ)) : FiniteCP g := by
  classical
  have hnorm (j : Fin N) : BinaryMoment d (ratioMoment g j) :=
    normalized_binary g hg j (h j)
  choose T inst w a b hw ha hb he using hnorm
  letI (j : Fin N) : Fintype (T j) := inst j
  let G := baseProduct g (Fin.last N)
  let Z : ((j : Fin N)→T j)→Fin (N+1)→ℝ :=
    fun s i=>∏ j,if i≤j.castSucc then a j (s j) else b j (s j)
  let W : ((j : Fin N)→T j)→ℝ := fun s=>G*∏ j,w j (s j)
  have hG : 0<G := base_positive g hg _
  refine ⟨(j : Fin N)→T j,inferInstance,W,Z,?_,?_,?_⟩
  · intro s
    exact mul_nonneg hG.le (Finset.prod_nonneg (fun j _=>hw j (s j)))
  · intro s i
    apply Finset.prod_nonneg
    intro j hj
    by_cases h : i≤j.castSucc
    · rw [if_pos h]; exact ha j (s j)
    · rw [if_neg h]; exact hb j (s j)
  · intro f hf
    have hcuts : ∀ j : Fin N, ∃ k≤d,∀ r,f r≤j.castSucc ↔ r.val<k :=
      fun j=>monotone_cut_prefix f hf j
    choose k hk hkf using hcuts
    let R : (j : Fin N)→T j→ℝ :=
      fun j s=>w j s*(∏ r : Fin d,if f r≤j.castSucc then a j s else b j s)
    have hR (j : Fin N) : ∑ s,R j s=ratioMoment g j (k j) := by
      rw [←he j (k j) (hk j)]
      apply Finset.sum_congr rfl
      intro s hs
      change w j s*(∏ r : Fin d,if f r≤j.castSucc then a j s else b j s)=_
      rw [←cutProduct_eq (d:=d) (a j s) (b j s) (k j) (hk j)]
      congr 1
      apply Finset.prod_congr rfl
      intro r hr
      by_cases h : f r≤j.castSucc
      · rw [if_pos h,if_pos ((hkf j r).mp h)]
      · rw [if_neg h,if_neg (fun hh=>h ((hkf j r).mpr hh))]
    calc
      (∑ s,W s*(∏ r,Z s (f r))) = G * ∑ s : ((j : Fin N)→T j),∏ j,R j (s j) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro s hs
        unfold W Z R
        rw [Finset.prod_comm,Finset.prod_mul_distrib,mul_assoc]
      _=G*(∏ j,∑ s,R j s) := by rw [Fintype.prod_sum]
      _=G*(∏ j,ratioMoment g j (k j)) := by simp_rw [hR]
      _=orderProduct g f := grid_cut_product g hg f k hkf

theorem finite_ordered_grid_iff_adjacent_binary (g : Fin d→Fin (N+1)→ℝ) (hg : ∀ r i,0<g r i) :
    FiniteCP g ↔ ∀ j : Fin N,BinaryMoment d (rawMoment g j.castSucc j.succ) := by
  constructor
  · intro h j
    apply CP_binary g h
    exact Nat.le_succ _
  · exact adjacent_binary_CP g hg

theorem finite_ordered_grid_iff_all_binary (g : Fin d→Fin (N+1)→ℝ) (hg : ∀ r i,0<g r i) :
    FiniteCP g ↔ ∀ x y : Fin (N+1),x≤y→BinaryMoment d (rawMoment g x y) := by
  constructor
  · exact CP_binary g
  · intro h
    apply adjacent_binary_CP g hg
    intro j
    exact h j.castSucc j.succ (Nat.le_succ _)

end Mai

#print axioms Mai.adjacent_binary_CP
#print axioms Mai.finite_ordered_grid_iff_adjacent_binary
#print axioms Mai.finite_ordered_grid_iff_all_binary
