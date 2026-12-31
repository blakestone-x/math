import Lee.Antichain
namespace Lee
set_option linter.unusedSimpArgs false

theorem find_drop {n : ℕ} {lam x : State} (hx : admissible n lam x)
    (i : ℕ) (hi : i<n) (hp : 0<x i) :
    ∃ k, i≤k ∧ k<n ∧ x k=x i ∧ x (k+1)<x k := by
  have h : ∀ d≤n, ∀ i, n-i=d → i<n → 0<x i →
      ∃ k, i≤k ∧ k<n ∧ x k=x i ∧ x (k+1)<x k := by
    intro d
    induction d with
    | zero => intro hd i he hi; omega
    | succ d ih =>
      intro hd i he hi hp
      by_cases hlt : x (i+1)<x i
      · exact ⟨i,le_rfl,hi,rfl,hlt⟩
      · have hmono := hx.2.1 i (i+1) (by omega)
        have heq : x (i+1)=x i := by omega
        have hi' : i+1<n := by
          by_contra! hc
          have hz := hx.2.2 (i+1) hc
          omega
        obtain ⟨k,hik,hkn,hkx,hkd⟩ := ih (by omega) (i+1) (by omega) hi' (by omega)
        exact ⟨k,by omega,hkn,hkx.trans heq,hkd⟩
  exact h (n-i) (by omega) i rfl hi hp

theorem recover_ideal {n : ℕ} {lam x : State} (hx : admissible n lam x) (a : Cell) :
    inIdeal n x a ↔ ∃ b∈maximalCells n x, coordLE a b := by
  rcases a with ⟨i,j⟩
  constructor
  · rintro ⟨hi,hj⟩
    change i<n at hi
    change j<x i at hj
    obtain ⟨k,hik,hkn,heq,hkd⟩ := find_drop hx i hi (by simpa using (show 0<x i by omega))
    refine ⟨(k,x k-1),(maximalCells_iff hx _).mpr ((maximal_iff hx _).mpr ?_),?_⟩
    · change k<n ∧ x k-1+1=x k ∧ x (k+1)<x k
      exact ⟨hkn,by omega,hkd⟩
    · change i≤k ∧ j≤x k-1
      exact ⟨hik,by omega⟩
  · rintro ⟨b,hb,hab⟩
    exact ideal_downclosed hx ((maximalCells_iff hx b).mp hb).1 hab

theorem maximal_injective {n : ℕ} {lam x y : State} (hx : admissible n lam x)
    (hy : admissible n lam y) (h : maximalCells n x=maximalCells n y) : x=y := by
  funext i
  by_cases hi : i<n
  · have he : ∀ j, j<x i ↔ j<y i := by
      intro j
      have h1 := recover_ideal hx (i,j)
      have h2 := recover_ideal hy (i,j)
      rw [h] at h1
      have he := h1.trans h2.symm
      simpa [inIdeal,hi] using he
    by_contra hc
    rcases lt_or_gt_of_ne hc with hlt | hgt
    · have hh := (he (x i)).mpr hlt
      omega
    · have hh := (he (y i)).mp hgt
      omega
  · rw [hx.2.2 i (by omega),hy.2.2 i (by omega)]

#print axioms Lee.find_drop
#print axioms Lee.recover_ideal
#print axioms Lee.maximal_injective

end Lee
