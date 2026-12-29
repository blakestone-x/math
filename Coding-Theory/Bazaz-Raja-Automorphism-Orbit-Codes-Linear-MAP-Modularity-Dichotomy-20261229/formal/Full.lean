import Mathlib.Tactic

namespace OrbitThresholdFormal

variable {t : ℕ}

def height (d v : Fin t → ℕ) (i : Fin t) := d i - v i

def idealThreshold (d v : Fin t → ℕ) : Prop :=
  ∀ (i j : Fin t) (r s : ℕ),
    r < d i → s < d j → v i ≤ r → r ≤ s → d j - s ≤ d i - r → v j ≤ s

theorem ideal_iff_monotone (d v : Fin t → ℕ) (hd : StrictMono d)
    (hv : ∀ i, v i ≤ d i) :
    idealThreshold d v ↔ Monotone v ∧ Monotone (height d v) := by
  constructor
  · intro h
    constructor
    · intro i j hij
      by_contra hn
      have hij' : i < j := lt_of_le_of_ne hij (by intro e; subst j; exact hn le_rfl)
      have hdd := hd hij'
      have h1 := hv i
      have h2 := hv j
      have hh := h j i (v j) (v i-1) (by omega) (by omega) le_rfl
        (by omega) (by omega)
      omega
    · intro i j hij
      unfold height
      by_contra hn
      have hij' : i < j := lt_of_le_of_ne hij (by intro e; subst j; exact hn le_rfl)
      have hdd := hd hij'
      have h1 := hv i
      have h2 := hv j
      have hh := h i j (v i) (v j-1) (by omega) (by omega) le_rfl
        (by omega) (by omega)
      omega
  · rintro ⟨hmv,hmh⟩ i j r s hr hs hvr hrs hds
    rcases le_total j i with hji|hij
    · exact (hmv hji).trans (hvr.trans hrs)
    · have hh := hmh hij
      unfold height at hh
      have h1 := hv i
      have h2 := hv j
      omega

def isMax (d v : Fin t → ℕ) (i : Fin t) (r : ℕ) : Prop :=
  r < d i ∧ v i ≤ r ∧
  ∀ (j : Fin t) (s : ℕ), s < d j → v j ≤ s → s ≤ r →
    d i-r ≤ d j-s → j=i ∧ s=r

theorem max_must_top (d v : Fin t → ℕ) (i : Fin t) (r : ℕ)
    (h : isMax d v i r) : r = v i := by
  have hvr := h.2.1
  have hh := h.2.2 i (v i) (lt_of_le_of_lt h.2.1 h.1) le_rfl h.2.1 (by omega)
  exact hh.2.symm

theorem max_top_iff (d v : Fin t → ℕ)
    (hmv : Monotone v) (hmh : Monotone (height d v)) (i : Fin t) :
    isMax d v i (v i) ↔
      0 < height d v i ∧
      (∀ j, j < i → height d v j < height d v i) ∧
      (∀ j, i < j → v i < v j) := by
  constructor
  · intro h
    refine ⟨by unfold height; exact Nat.sub_pos_of_lt h.1, ?_, ?_⟩
    · intro j hji
      have hh := hmh hji.le
      by_contra hn
      have he : height d v j = height d v i := le_antisymm hh (le_of_not_gt hn)
      have hj : v j < d j := by
        unfold height at he
        have hi := h.1
        omega
      have hmax := h.2.2 j (v j) hj le_rfl (hmv hji.le) (by
        unfold height at he
        omega)
      exact (ne_of_lt hji) hmax.1
    · intro j hij
      have hh := hmv hij.le
      by_contra hn
      have he : v i = v j := le_antisymm hh (le_of_not_gt hn)
      have hheight := hmh hij.le
      unfold height at hheight
      have hj : v j < d j := by have hi := h.1; omega
      have hmax := h.2.2 j (v j) hj le_rfl (by omega) (by omega)
      exact (ne_of_gt hij) hmax.1
  · rintro ⟨hpos,hleft,hright⟩
    unfold height at hpos
    refine ⟨by omega,le_rfl,?_⟩
    intro j s hs hvs hsr hds
    rcases lt_trichotomy j i with hji|rfl|hij
    · have hh := hleft j hji
      unfold height at hh
      omega
    · exact ⟨rfl,by omega⟩
    · have hh := hright j hij
      omega

def leftFlag (d v : Fin t → ℕ) (i : Fin t) : Prop :=
  0 < height d v i ∧
    ∀ (hi : 0 < i.val), height d v ⟨i.val-1,by omega⟩ < height d v i

def rightFlag (v : Fin t → ℕ) (i : Fin t) : Prop :=
  ∀ (hi : i.val+1 < t), v i < v ⟨i.val+1,hi⟩

theorem leftFlag_iff (d v : Fin t → ℕ) (hmh : Monotone (height d v)) (i : Fin t) :
    leftFlag d v i ↔
      0 < height d v i ∧ (∀ j, j < i → height d v j < height d v i) := by
  constructor
  · rintro ⟨hp,hl⟩
    refine ⟨hp,?_⟩
    intro j hj
    have hj' : j.val < i.val := hj
    have hi : 0 < i.val := by omega
    have hle : j ≤ (⟨i.val-1,by omega⟩ : Fin t) := by
      change j.val ≤ i.val-1
      omega
    exact (hmh hle).trans_lt (hl hi)
  · rintro ⟨hp,hl⟩
    refine ⟨hp,?_⟩
    intro hi
    apply hl
    change i.val-1 < i.val
    omega

theorem rightFlag_iff (v : Fin t → ℕ) (hmv : Monotone v) (i : Fin t) :
    rightFlag v i ↔ (∀ j, i < j → v i < v j) := by
  constructor
  · intro h j hj
    have hj' : i.val < j.val := hj
    have hi : i.val+1 < t := by have hbound := j.isLt; omega
    have hle : (⟨i.val+1,hi⟩ : Fin t) ≤ j := by change i.val+1 ≤ j.val; omega
    exact (h hi).trans_le (hmv hle)
  · intro h hi
    exact h _ (by change i.val < i.val+1; omega)

theorem maximal_local (d v : Fin t → ℕ)
    (hmv : Monotone v) (hmh : Monotone (height d v)) (i : Fin t) (r : ℕ) :
    isMax d v i r ↔ r = v i ∧ leftFlag d v i ∧ rightFlag v i := by
  rw [leftFlag_iff d v hmh, rightFlag_iff v hmv]
  constructor
  · intro h
    have he := max_must_top d v i r h
    subst r
    have hh := (max_top_iff d v hmv hmh i).mp h
    exact ⟨rfl,⟨hh.1,hh.2.1⟩,hh.2.2⟩
  · rintro ⟨rfl,⟨hp,hl⟩,hr⟩
    exact (max_top_iff d v hmv hmh i).mpr ⟨hp,hl,hr⟩


section Recurrence

variable {C : Type*} [SemilatticeInf C] [OrderTop C]

def predecessors (d delta w : ℕ) (L : Bool) : Finset ℕ :=
  (Finset.range (d+1)).filter (fun v =>
    v ≤ w ∧ w ≤ v+delta ∧ L = decide (w < v+delta))

def endpoint (d w : ℕ) : Finset ℕ :=
  (Finset.range (d+1)).filter (· = w)

def window (d delta w : ℕ) : Finset ℕ :=
  (Finset.range (d+1)).filter (fun v => v < w ∧ w < v+delta)

theorem window_integer_bounds (d delta w v : ℕ) :
    v ∈ window d delta w ↔ v ≤ d ∧
      (w:ℤ)-(delta:ℤ)+1 ≤ (v:ℤ) ∧ (v:ℤ) ≤ (w:ℤ)-1 := by
  simp only [window,Finset.mem_filter,Finset.mem_range]
  omega

theorem endpoint_eq (d w : ℕ) :
    endpoint d w = if w ≤ d then {w} else ∅ := by
  ext v
  by_cases h : w ≤ d <;> simp [endpoint,h]

theorem pred_zero_eq (d delta w : ℕ) :
    predecessors d delta w false =
      if delta ≤ w ∧ w ≤ d+delta then {w-delta} else ∅ := by
  ext v
  by_cases h : delta ≤ w ∧ w ≤ d+delta <;>
    simp [predecessors,h] <;> omega

theorem pred_one_eq (d delta w : ℕ) (hd : 0 < delta) :
    predecessors d delta w true = endpoint d w ∪ window d delta w := by
  ext v
  simp [predecessors,endpoint,window,eq_comm]
  omega

def step (d delta w : ℕ) (L : Bool) (Q Z : ℕ → C) : C :=
  (predecessors d delta w L).inf (fun v => if v=w then Q v else Z v)

theorem step_zero (d delta w : ℕ) (hd : 0 < delta) (Q Z : ℕ → C) :
    step d delta w false Q Z =
      if delta ≤ w ∧ w ≤ d+delta then Z (w-delta) else ⊤ := by
  unfold step
  rw [pred_zero_eq]
  by_cases h : delta ≤ w ∧ w ≤ d+delta
  · have hn : w-delta ≠ w := by omega
    simp [h,hn]
  · simp [h]

theorem step_one (d delta w : ℕ) (hd : 0 < delta) (Q Z : ℕ → C) :
    step d delta w true Q Z =
      (if w ≤ d then Q w else ⊤) ⊓ (window d delta w).inf Z := by
  unfold step
  rw [pred_one_eq d delta w hd,Finset.inf_union]
  congr 1
  · rw [endpoint_eq]
    by_cases h : w ≤ d <;> simp [h]
  · apply Finset.inf_congr rfl
    intro v hv
    have hlt : v < w := ((Finset.mem_filter.mp hv).2).1
    simp [ne_of_lt hlt]

theorem window_gap_one_empty (d w : ℕ) : window d 1 w = ∅ := by
  ext v
  simp [window]

end Recurrence

theorem gap_feasibility {d delta v w : ℕ} (hv : v ≤ d) (hw : w ≤ d+delta) :
    (v ≤ w ∧ d-v ≤ d+delta-w) ↔ v ≤ w ∧ w ≤ v+delta := by omega

theorem gap_flag {d delta v w : ℕ} (hv : v ≤ d) (hw : w ≤ d+delta) :
    d-v < d+delta-w ↔ w < v+delta := by omega

def Qvalue (D : ℕ → Bool → WithTop ℝ) (v : ℕ) : WithTop ℝ :=
  D v false ⊓ D v true

def Zvalue (D : ℕ → Bool → WithTop ℝ) (q : ℝ) (v : ℕ) : WithTop ℝ :=
  D v false ⊓ (D v true + ↑q)

def exactStep (d delta w : ℕ) (L : Bool) (D : ℕ → Bool → WithTop ℝ)
    (q U : ℝ) : WithTop ℝ :=
  ↑U + (((predecessors d delta w L) ×ˢ ({false,true} : Finset Bool)).inf
    (fun p => if p.1=w ∨ p.2=false then D p.1 p.2 else D p.1 p.2 + ↑q))

theorem exactStep_reduced (d delta w : ℕ) (L : Bool)
    (D : ℕ → Bool → WithTop ℝ) (q U : ℝ) :
    exactStep d delta w L D q U =
      ↑U + step d delta w L (Qvalue D) (Zvalue D q) := by
  unfold exactStep step
  rw [Finset.inf_product_left]
  congr 1
  apply Finset.inf_congr rfl
  intro v hv
  by_cases he : v=w <;> simp [Finset.inf_insert,Finset.inf_singleton,he,Qvalue,Zvalue]

theorem exactStep_zero (d delta w : ℕ) (hd : 0 < delta)
    (D : ℕ → Bool → WithTop ℝ) (q U : ℝ) :
    exactStep d delta w false D q U =
      ↑U + (if delta ≤ w ∧ w ≤ d+delta then Zvalue D q (w-delta) else ⊤) := by
  rw [exactStep_reduced,step_zero d delta w hd]

theorem exactStep_one (d delta w : ℕ) (hd : 0 < delta)
    (D : ℕ → Bool → WithTop ℝ) (q U : ℝ) :
    exactStep d delta w true D q U =
      ↑U + ((if w ≤ d then Qvalue D w else ⊤) ⊓
        (window d delta w).inf (Zvalue D q)) := by
  rw [exactStep_reduced,step_one d delta w hd]


#print axioms gap_feasibility
#print axioms gap_flag
#print axioms exactStep_reduced
#print axioms exactStep_zero
#print axioms exactStep_one
#print axioms window_integer_bounds
#print axioms endpoint_eq
#print axioms pred_zero_eq
#print axioms pred_one_eq
#print axioms step_zero
#print axioms step_one
#print axioms window_gap_one_empty
#print axioms ideal_iff_monotone
#print axioms max_must_top
#print axioms max_top_iff
#print axioms leftFlag_iff
#print axioms rightFlag_iff
#print axioms maximal_local
end OrbitThresholdFormal
