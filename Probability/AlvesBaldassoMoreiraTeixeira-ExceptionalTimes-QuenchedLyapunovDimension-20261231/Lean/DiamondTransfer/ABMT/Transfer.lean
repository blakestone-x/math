import ABMT.Reach

namespace ABMT
open scoped BigOperators

def start {v m : ℕ} (E : Seed v m) (e : Fin m) (col : Fin 3) : Finset (Fin v) :=
  if col = 0 then {(E e).1} else if col = 1 then {(E e).2} else {(E e).1,(E e).2}

/-- Row class (left only, right only, both). The dead class contributes zero. -/
def rowMatch {v m : ℕ} (E : Seed v m) (a b : Fin v) (e : Fin m)
    (ω : Config m) (row col : Fin 3) : Prop :=
  let S := reached E e ω (start E e col)
  if row = 0 then a ∈ S ∧ b ∉ S
  else if row = 1 then a ∉ S ∧ b ∈ S
  else a ∈ S ∧ b ∈ S

instance {v m : ℕ} (E : Seed v m) (a b : Fin v) (e : Fin m)
    (ω : Config m) (row col : Fin 3) : Decidable (rowMatch E a b e ω row col) := by
  unfold rowMatch
  infer_instance

def openCount {m : ℕ} (ω : Config m) : ℕ :=
  (Finset.univ.filter (fun i => ω i = true)).card

theorem openCount_lt {m : ℕ} (e : Fin m) (ω : Config m) (h : ω e = false) :
    openCount ω < m := by
  unfold openCount
  have hc : (Finset.univ.filter (fun i : Fin m => ω i = true)) ⊂ Finset.univ := by
    apply Finset.ssubset_iff_subset_ne.mpr
    refine ⟨Finset.subset_univ _,?_⟩
    intro he
    have hm : e ∈ Finset.univ.filter (fun i : Fin m => ω i = true) := by rw [he]; simp
    simp [h] at hm
  simpa using Finset.card_lt_card hc

def configs {v m : ℕ} (E : Seed v m) (a b : Fin v) (e : Fin m)
    (row col : Fin 3) : Finset (Config m) :=
  Finset.univ.filter (fun ω => ω e = false ∧ rowMatch E a b e ω row col)

/-- Exact Bernoulli probability of the row event with the marked edge deleted.
All 2^(m−1) configurations are included once. -/
noncomputable def transfer {v m : ℕ} (E : Seed v m) (a b : Fin v) (p : ℝ)
    (e : Fin m) (row col : Fin 3) : ℝ :=
  ∑ ω ∈ configs E a b e row col, p^(openCount ω) * (1-p)^(m-1-openCount ω)

def count {v m : ℕ} (E : Seed v m) (a b : Fin v) (e : Fin m)
    (row col : Fin 3) (k : Fin m) : ℕ :=
  ((configs E a b e row col).filter (fun ω => openCount ω = k.val)).card

theorem transfer_count {v m : ℕ} (E : Seed v m) (a b : Fin v) (p : ℝ)
    (e : Fin m) (row col : Fin 3) :
    transfer E a b p e row col =
      ∑ k : Fin m, (count E a b e row col k : ℝ) * p^k.val * (1-p)^(m-1-k.val) := by
  unfold transfer count
  rw [← Finset.sum_fiberwise_of_maps_to (t := Finset.range m)
    (g := openCount) (by
      intro ω hω
      exact Finset.mem_range.mpr (openCount_lt e ω (Finset.mem_filter.mp hω).2.1))]
  rw [← Fin.sum_univ_eq_sum_range]
  apply Finset.sum_congr rfl
  intro k _
  rw [← nsmul_eq_mul, ← Finset.sum_const, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro ω hω
  rw [(Finset.mem_filter.mp hω).2]

theorem transfer_nonneg {v m : ℕ} (E : Seed v m) (a b : Fin v) {p : ℝ}
    (hp : 0 ≤ p) (hp1 : p ≤ 1) (e : Fin m) (row col : Fin 3) :
    0 ≤ transfer E a b p e row col := by
  unfold transfer
  exact Finset.sum_nonneg fun _ _ => mul_nonneg (pow_nonneg hp _) (pow_nonneg (sub_nonneg.mpr hp1) _)

#print axioms ABMT.openCount_lt
#print axioms ABMT.transfer_count
#print axioms ABMT.transfer_nonneg

end ABMT
