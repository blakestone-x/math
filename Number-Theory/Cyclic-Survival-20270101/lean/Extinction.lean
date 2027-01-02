import Multi

/-!
# Exact extinction criterion for all simultaneous modulus lists

The positive-product sector supplies explicit witnesses at sum T = 0 (even
length), or T = 3 (odd length at least five when 4 is absent).
-/

namespace Multi
open SurvivalCount Rotations
noncomputable section

theorem total_nonneg (n : Nat) (p : List Int → Prop) :
    0 ≤ total n (fun l => bit (p l)) := by
  induction n generalizing p with
  | zero => simp only [total,bit]; split <;> omega
  | succ n ih =>
    rw [total]
    exact Int.add_nonneg (ih (fun l => p (1::l))) (ih (fun l => p (-1::l)))

theorem zero_forces (n : Nat) (p : List Int → Prop)
    (hz : total n (fun l => bit (p l)) = 0) (l : List Int)
    (he : l.length = n) (hs : Signed l) : ¬ p l := by
  induction n generalizing p l with
  | zero =>
    have h : l = [] := List.eq_nil_of_length_eq_zero he
    subst l
    intro hl
    simp [total,bit,hl] at hz
  | succ n ih =>
    rw [total] at hz
    have hp := total_nonneg n (fun l => p (1::l))
    have hm := total_nonneg n (fun l => p (-1::l))
    cases l with
    | nil => simp at he
    | cons a l =>
      have hl : Signed l := fun b h => hs b (by simp [h])
      have hn : l.length = n := by simpa using he
      rcases hs a (by simp) with h|h <;> subst a
      · exact ih (fun l => p (1::l)) (by dsimp only; omega) l hn hl
      · exact ih (fun l => p (-1::l)) (by dsimp only; omega) l hn hl

theorem positive_as_total (n : Nat) {L : List Nat} (hne : L ≠ []) :
    positive n L = total n (fun l =>
      bit (0 < l.count (-1) ∧ allowed n L (l.count (-1)))) := by
  rw [← positive_count n hne]
  apply Positive.total_length
  intro l h hl
  subst n
  exact positive_word hne l hl

theorem no_positive {n : Nat} {L : List Nat} (hne : L ≠ []) :
    positive n L = 0 ↔ ∀ j, 0 < j → j ≤ n → ¬ allowed n L j := by
  rw [positive_as_total n hne]
  constructor
  · intro hz j hj hle ha
    let l : List Int := List.replicate j (-1) ++ List.replicate (n-j) 1
    have he : l.length = n := by simp [l]; omega
    have hs : Signed l := by
      intro b h
      simp [l,List.mem_replicate] at h
      omega
    have hc : l.count (-1) = j := by simp [l,List.count_append,List.count_replicate]
    apply zero_forces n _ hz l he hs
    rw [hc]
    exact ⟨hj,ha⟩
  · intro all
    conv => rhs; rw [← total_zero n]
    apply Positive.total_length
    intro l h _
    have hc : l.count (-1) ≤ l.length := List.count_le_length
    exact if_neg (fun e => all _ e.1 (by omega) e.2)

theorem four_test {F : Nat} (h : 3 ≤ F) (hne : F ≠ 4) : ¬ (F:Int) ∣ 4 := by
  by_cases ht : F = 3
  · subst F
    decide
  · exact small_not_dvd (by omega) (by omega) (by omega) (by omega)

theorem even_witness {n : Nat} (he : (n+1)%2 = 0)
    {L : List Nat} (hmin : ∀ F ∈ L, 3 ≤ F) :
    allowed n L ((n+1)/2) := by
  intro F hm
  have hf := hmin F hm
  unfold Positive.allowed
  dsimp only
  constructor <;> exact small_not_dvd (by omega) (by omega) (by omega) (by omega)

theorem odd_witness {n : Nat} (ho : (n+1)%2 = 1) (hb : 5 ≤ n+1)
    {L : List Nat} (hmin : ∀ F ∈ L, 3 ≤ F) (h4 : 4 ∉ L) :
    allowed n L ((n-2)/2) := by
  intro F hm
  have hf := hmin F hm
  unfold Positive.allowed
  dsimp only
  rw [show (n:Int)+1-2*((((n-2)/2):Nat):Int) = 3 by omega]
  exact ⟨four_test hf (fun e => h4 (e ▸ hm)),
    small_not_dvd (by omega) (by omega) (by omega) (by omega)⟩

theorem odd_obstruction {n : Nat} (ho : (n+1)%2 = 1)
    {L : List Nat} (hne : L ≠ []) (h : n+1 = 3 ∨ 4 ∈ L) :
    positive n L = 0 := by
  rw [no_positive hne]
  intro j hj hle ha
  rcases h with h3|h4
  · obtain ⟨F,hF⟩ := List.exists_mem_of_ne_nil L hne
    have hc := ha F hF
    unfold Positive.allowed at hc
    dsimp only at hc
    rcases (show j = 1 ∨ j = 2 by omega) with h|h
    · exact hc.2 ⟨0,by rw [Int.mul_zero]; omega⟩
    · exact hc.1 ⟨0,by rw [Int.mul_zero]; omega⟩
  · have hc := ha 4 h4
    unfold Positive.allowed at hc
    simp only [Int.dvd_iff_emod_eq_zero] at hc
    omega

/-- Corollary 1 for all lengths k ≥ 2 and every finite nonempty family. -/
theorem extinction_iff (k : Nat) (L : List Nat) (hk : 2 ≤ k)
    (hne : L ≠ []) (hmin : ∀ F ∈ L, 3 ≤ F) :
    count k L = 0 ↔ k%2 = 1 ∧ (k = 3 ∨ 4 ∈ L) := by
  cases k with
  | zero => omega
  | succ n =>
    rw [sectors n hne hmin]
    constructor
    · intro hz
      have hp : 0 ≤ positive n L := by
        rw [positive_as_total n hne]
        exact total_nonneg _ _
      have hm : 0 ≤ Assembly.negative n (effective L) :=
        total_nonneg n (fun l => Assembly.negCut (effective L) 0 (1::l))
      have hbad := (no_positive hne).mp (show positive n L = 0 by omega)
      have ho : (n+1)%2 = 1 := by
        by_cases he : (n+1)%2 = 0
        · exact False.elim (hbad ((n+1)/2) (by omega) (by omega) (even_witness he hmin))
        · omega
      refine ⟨ho, ?_⟩
      by_cases h3 : n+1 = 3
      · exact Or.inl h3
      · right
        exact Classical.byContradiction fun h4 =>
          hbad ((n-2)/2) (by omega) (by omega) (odd_witness ho (by omega) hmin h4)
    · rintro ⟨ho,h⟩
      rw [odd_obstruction ho hne h,Assembly.negative_odd _ _ ho,Int.add_zero]

end
end Multi
