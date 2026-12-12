import CountingTree

/-!
An actual-word invariant for primitive 201-avoiding ascent sequences.
The marked Dyck-pair enumeration using it is a separate classical argument.
-/
namespace A202062.PrimitiveDefect
open A202062.Counting

/-- No two consecutive entries are equal. -/
def Primitive : Word → Prop
  | [] => True
  | [_] => True
  | a :: b :: w => a ≠ b ∧ Primitive (b :: w)

def allowance (w : Word) : Nat := (legalBelow w).length

def highDrops : Word → Nat
  | a :: b :: w => highDrops (b :: w) + if a < b ∧ b = peak (b :: w) then 1 else 0
  | _ => 0

def lowDrops : Word → Nat
  | a :: b :: w => lowDrops (b :: w) + if a < b ∧ b < peak (b :: w) then 1 else 0
  | _ => 0

/-- A positive high last entry can be charged for one future high-to-low move. -/
def credit : Word → Nat
  | a :: w => if 0 < a ∧ a = peak (a :: w) then 1 else 0
  | [] => 0

/-- Excess allowed-set decrement: all decrements on high descents and
everything beyond the mandatory one on low descents. -/
def waste : Word → Nat
  | a :: b :: w =>
    waste (b :: w) + if a < b then
      allowance (b :: w) - allowance (a :: b :: w) -
        (if b < peak (b :: w) then 1 else 0)
      else 0
  | _ => 0

private theorem zero_legal (w : Word) : forbidden w 0 = false := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [forbidden, ih]

private theorem allowance_pos {w : Word} (h : 0 < peak w) : 0 < allowance w := by
  have z : 0 ∈ legalBelow w := mem_legalBelow.mpr ⟨h, zero_legal w⟩
  unfold allowance
  cases he : legalBelow w with
  | nil => rw [he] at z; simp at z
  | cons a l => simp

private theorem zero_peak_zero_rises (w : Word) (h : peak w = 0) : rises w = 0 := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    cases w with
    | nil => rfl
    | cons b t =>
      have e : a ≤ peak (a :: b :: t) := Nat.le_max_left _ _
      have e' : peak (b :: t) ≤ peak (a :: b :: t) := Nat.le_max_right _ _
      have f : b ≤ peak (b :: t) := Nat.le_max_left _ _
      have za : a = 0 := by omega
      have zb : b = 0 := by omega
      have z : rises (b :: t) = 0 := ih (by omega)
      rw [rises, z, za, zb]
      decide

private theorem length_filter_lt {l : List Nat} {p : Nat → Bool} {b : Nat}
    (hmem : b ∈ l) (hf : p b = false) : (l.filter p).length < l.length := by
  induction l with
  | nil => simp at hmem
  | cons a l ih =>
    simp only [List.mem_cons] at hmem
    rcases hmem with rfl | hmem
    · have hle := List.length_filter_le p l
      simp only [List.filter_cons, hf, Bool.false_eq_true, if_false, List.length_cons]
      omega
    · have hz := ih hmem
      cases ha : p a <;> simp only [List.filter_cons, ha, Bool.false_eq_true, if_false, if_true, List.length_cons] <;> omega

private theorem old_last_legal {b : Nat} {w : Word}
    (hw : Avoids (b :: w)) (hb : b < peak (b :: w)) : b ∈ legalBelow (b :: w) := by
  apply mem_legalBelow.mpr
  exact ⟨hb, by simpa [forbidden] using hw.2⟩

/-- Actual-word budget: total moves, high-state credit and exact debit of
allowed lower letters. This applies to every valid primitive word. -/
theorem budgets {w : Word} (hn : w ≠ []) (hv : Valid w) (hp : Primitive w) :
    w.length = 1 + rises w + highDrops w + lowDrops w ∧
    highDrops w + credit w ≤ rises w ∧
    allowance w + lowDrops w + waste w = peak w := by
  induction w with
  | nil => contradiction
  | cons a t ih =>
    cases t with
    | nil =>
      have ha : a = 0 := hv.1
      subst a
      decide
    | cons b w =>
      have hvt : Valid (b :: w) := ⟨hv.1.1, hv.2.1⟩
      have hpt : Primitive (b :: w) := hp.2
      have hab : a ≠ b := hp.1
      obtain ⟨hl, hc, hd⟩ := ih (by simp) hvt hpt
      simp only [List.length_cons] at hl
      have hbp : b ≤ peak (b :: w) := Nat.le_max_left _ _
      by_cases hba : b < a
      · have ha : peak (b :: w) ≤ a := by
          by_cases he : peak (b :: w) ≤ a
          · exact he
          · have hmem : a ∈ legalBelow (b :: w) :=
              mem_legalBelow.mpr ⟨by omega, hv.2.2⟩
            have hh := low_le_last hmem
            omega
        have hpa : peak (a :: b :: w) = a := Nat.max_eq_left ha
        have hA : allowance (a :: b :: w) =
            allowance (b :: w) + (a - peak (b :: w)) := by
          unfold allowance
          rw [legalBelow_high ha]
          simp
        have ha0 : 0 < a := by omega
        have hnot : ¬ a < b := by omega
        simp only [List.length_cons, rises, highDrops, lowDrops, waste,
          hba, hnot, false_and, if_true, if_false]
        have hcredit : credit (a :: b :: w) = 1 := by
          simp [credit, hpa, ha0]
        rw [hA, hpa, hcredit]
        exact ⟨by omega, by omega, by omega⟩
      · have hlt : a < b := by omega
        have hltp : a < peak (b :: w) := by omega
        have hpa : peak (a :: b :: w) = peak (b :: w) :=
          Nat.max_eq_right (by omega)
        have hA : allowance (a :: b :: w) ≤ allowance (b :: w) := by
          unfold allowance
          rw [legalBelow_low hltp]
          exact List.length_filter_le _ _
        have cnew : credit (a :: b :: w) = 0 := by
          unfold credit
          simp [hpa, Nat.ne_of_lt hltp]
        by_cases hhigh : b = peak (b :: w)
        · have hb0 : 0 < b := by omega
          have hlow : ¬ b < peak (b :: w) := by omega
          have cold : credit (b :: w) = 1 := by
            change (if 0 < b ∧ b = peak (b :: w) then 1 else 0) = 1
            exact if_pos ⟨hb0,hhigh⟩
          have ch : a < b ∧ b = peak (b :: w) := ⟨hlt,hhigh⟩
          have cl : ¬ (a < b ∧ b < peak (b :: w)) := fun e => hlow e.2
          rw [cold] at hc
          simp only [List.length_cons, rises, highDrops, lowDrops, waste,
            if_neg hba, if_pos hlt, if_pos ch, if_neg cl, if_neg hlow,
            hpa, cnew]
          exact ⟨by omega, by omega, by omega⟩
        · have hlow : b < peak (b :: w) := by omega
          have hmem := old_last_legal hvt.2 hlow
          have hAf : allowance (a :: b :: w) < allowance (b :: w) := by
            unfold allowance
            rw [legalBelow_low hltp]
            exact length_filter_lt hmem (by simp [Nat.not_le.mpr hlt])
          have ch : ¬ (a < b ∧ b = peak (b :: w)) := fun e => hhigh e.2
          have cl : a < b ∧ b < peak (b :: w) := ⟨hlt,hlow⟩
          simp only [List.length_cons, rises, highDrops, lowDrops, waste,
            if_neg hba, if_pos hlt, if_neg ch, if_pos cl, if_pos hlow,
            hpa, cnew]
          exact ⟨by omega, by omega, by omega⟩

/-- The published primitive length bound, now for the same actual words
as the all-length Lean counting theorem. -/
theorem primitive_length_le {w : Word} (hv : Valid w) (hp : Primitive w)
    (hk : 0 < rises w) : w.length ≤ 3 * rises w := by
  have hn : w ≠ [] := by intro h; subst w; contradiction
  have hM : 0 < peak w := by
    by_cases e : 0 < peak w
    · exact e
    · have h := zero_peak_zero_rises w (by omega)
      omega
  have hA := allowance_pos hM
  have hK := peak_le_rises hv.1
  obtain ⟨hL, hH, hD⟩ := budgets hn hv hp
  omega

/-- An exact reusable defect decomposition for actual primitive words. -/
theorem defect_budget {w : Word} (hv : Valid w) (hp : Primitive w)
    (hk : 0 < rises w) :
    3 * rises w - w.length =
      (rises w - highDrops w) +
      (rises w - peak w) + (allowance w - 1) + waste w := by
  have hn : w ≠ [] := by intro h; subst w; contradiction
  have hM : 0 < peak w := by
    by_cases e : 0 < peak w
    · exact e
    · have h := zero_peak_zero_rises w (by omega)
      omega
  have hA := allowance_pos hM
  have hK := peak_le_rises hv.1
  have hm := primitive_length_le hv hp hk
  obtain ⟨hL, hH, hD⟩ := budgets hn hv hp
  omega

/-- Exactly one of the four compressed defects contributes at the next
primitive coefficient. No type counting is claimed by this theorem. -/
theorem defect_one_cases {w : Word} (hv : Valid w) (hp : Primitive w)
    (hk : 0 < rises w) (hlen : w.length + 1 = 3 * rises w) :
    let A := rises w - highDrops w
    let B := rises w - peak w
    let C := allowance w - 1
    let D := waste w
    (A = 1 ∧ B = 0 ∧ C = 0 ∧ D = 0) ∨
    (A = 0 ∧ B = 1 ∧ C = 0 ∧ D = 0) ∨
    (A = 0 ∧ B = 0 ∧ C = 1 ∧ D = 0) ∨
    (A = 0 ∧ B = 0 ∧ C = 0 ∧ D = 1) := by
  dsimp only
  have h := defect_budget hv hp hk
  omega


/-- Executable primitive-word test, for the actual duplicate-free word list. -/
def primitiveFlag : Word → Bool
  | a :: b :: w => decide (a ≠ b) && primitiveFlag (b :: w)
  | _ => true

theorem primitiveFlag_iff (w : Word) : primitiveFlag w = true ↔ Primitive w := by
  induction w with
  | nil => simp [primitiveFlag, Primitive]
  | cons a t ih =>
    cases t with
    | nil => simp [primitiveFlag, Primitive]
    | cons b w => simp only [primitiveFlag, Primitive, Bool.and_eq_true, decide_eq_true_eq, ih]

/-- Actual primitive words refined simultaneously by length and ascents. -/
def primitiveWords (n k : Nat) : List Word :=
  (words n).filter fun w => primitiveFlag w && decide (rises w = k)

theorem mem_primitiveWords {w : Word} {n k : Nat} :
    w ∈ primitiveWords n k ↔ w.length = n ∧ Valid w ∧ Primitive w ∧ rises w = k := by
  simp [primitiveWords, mem_words, primitiveFlag_iff, and_assoc]

theorem primitiveWords_nodup (n k : Nat) : (primitiveWords n k).Nodup := by
  unfold primitiveWords
  exact List.Pairwise.filter _ (words_nodup n)

/-- The actual primitive bivariate coefficient at length n and ascents k. -/
def primitiveCoeff (n k : Nat) : Nat := (primitiveWords n k).length

theorem primitiveCoeff_zero_of_large {n k : Nat} (hk : 0 < k) (h : 3 * k < n) :
    primitiveCoeff n k = 0 := by
  unfold primitiveCoeff
  suffices hnil : primitiveWords n k = [] by simp [hnil]
  cases e : primitiveWords n k with
  | nil => rfl
  | cons a t =>
    have ha : a ∈ primitiveWords n k := by rw [e]; simp
    have ⟨hl,hv,hp,hr⟩ := mem_primitiveWords.mp ha
    have hb := primitive_length_le hv hp (by omega : 0 < rises a)
    omega

theorem enumerated_defect_budget {w : Word} {n k : Nat}
    (h : w ∈ primitiveWords n k) (hk : 0 < k) :
    3 * k - n = (k - highDrops w) + (k - peak w) +
      (allowance w - 1) + waste w := by
  have ⟨hl,hv,hp,hr⟩ := mem_primitiveWords.mp h
  simpa only [hl,hr] using defect_budget hv hp (by omega : 0 < rises w)

#print axioms primitive_length_le
#print axioms defect_budget
#print axioms defect_one_cases
#print axioms primitiveWords_nodup
#print axioms primitiveCoeff_zero_of_large
#print axioms enumerated_defect_budget
end A202062.PrimitiveDefect
