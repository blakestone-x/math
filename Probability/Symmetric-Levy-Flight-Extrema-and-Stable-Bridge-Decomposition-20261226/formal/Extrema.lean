import Std

/- Strict strip lemma for the signed rotations in the walk manuscript. -/
namespace Extrema
variable {α : Type} [LT α]

def Strip (C : Nat → α) (n i : Nat) : Prop :=
  C i < C (i+n) ∧
    ∀ d : Nat, 0 < d → d < n → C i < C (i+d) ∧ C (i+d) < C (i+n)

def Bottom (C : Nat → α) (n i : Nat) : Prop :=
  ∀ d : Nat, 0 < d → d < 2*n → C i < C (i+d)

structure Reflection (α : Type) [LT α] where
  flip : α → α
  inv : ∀ x, flip (flip x) = x
  rev : ∀ x y, flip x < flip y ↔ y < x

theorem Reflection.left (R : Reflection α) (x y : α) :
    x < R.flip y ↔ y < R.flip x := by
  have h := R.rev (R.flip x) y
  rwa [R.inv] at h

variable {n : Nat} {C : Nat → α} (R : Reflection α)
  (anti : ∀ i, C (i+n) = R.flip (C i))

include anti

theorem strip_iff_bottom (hn : 0 < n) (i : Nat) :
    Strip C n i ↔ Bottom C n i := by
  constructor
  · intro h d hd hd'
    by_cases hlt : d < n
    · exact (h.2 d hd hlt).1
    by_cases he : d = n
    · subst d
      exact h.1
    have hh := (h.2 (d-n) (by omega) (by omega)).2
    rw [anti i, R.left, ← anti (i+(d-n))] at hh
    rwa [show i + (d - n) + n = i + d by omega] at hh
  · intro h
    refine ⟨h n hn (by omega), ?_⟩
    intro d hd hd'
    refine ⟨h d hd (by omega), ?_⟩
    rw [anti i, R.left, ← anti (i+d), Nat.add_assoc]
    exact h (d+n) (by omega) (by omega)

theorem period (i : Nat) : C (i+2*n) = C i := by
  rw [show i+2*n = i+n+n by omega, anti, anti, R.inv]

theorem bottom_iff_global (i : Nat) (hi : i < 2*n) :
    Bottom C n i ↔ ∀ k : Nat, k < 2*n → k ≠ i → C i < C k := by
  constructor
  · intro h k hk hne
    by_cases hik : i < k
    · have hh := h (k-i) (by omega) (by omega)
      rwa [show i+(k-i)=k by omega] at hh
    · have hh := h (k+2*n-i) (by omega) (by omega)
      rwa [show i+(k+2*n-i)=k+2*n by omega, period R anti k] at hh
  · intro h d hd hd'
    by_cases hb : i+d < 2*n
    · exact h (i+d) hb (by omega)
    · have hh := h (i+d-2*n) (by omega) (by omega)
      rw [← period R anti (i+d-2*n),
          show i+d-2*n+2*n=i+d by omega] at hh
      exact hh

theorem strip_iff_minimum (hn : 0 < n)
    (asym : ∀ x y : α, x < y → ¬ y < x)
    (m : Nat) (hm : m < 2*n)
    (minimal : ∀ k : Nat, k < 2*n → k ≠ m → C m < C k)
    (i : Nat) (hi : i < 2*n) : Strip C n i ↔ i = m := by
  rw [strip_iff_bottom R anti hn, bottom_iff_global R anti i hi]
  constructor
  · intro h
    apply Classical.byContradiction
    intro he
    exact asym (C m) (C i) (minimal i hi he) (h m hm (by omega))
  · intro he
    subst i
    exact minimal

omit anti in
theorem pick_one (w : Nat → Nat) (m b : Nat) (hm : m < b) :
    ((List.range b).map fun i => if i = m then w i else 0).sum = w m := by
  induction b with
  | zero => omega
  | succ b ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    by_cases he : b = m
    · subst b
      have hz : ∀ l : List Nat, (∀ i ∈ l, i < m) →
          (l.map fun i => if i = m then w i else 0).sum = 0 := by
        intro l
        induction l with
        | nil => simp
        | cons x l ihl =>
          intro hl
          have hx : x ≠ m := Nat.ne_of_lt (hl x (by simp))
          have hr := ihl (fun i hi => hl i (by simp [hi]))
          simp only [List.map_cons, List.sum_cons, ite_eq_right hx, hr, Nat.zero_add]
      rw [hz _ (fun _ hi => List.mem_range.mp hi)]
      simp
    · rw [ih (by omega)]
      simp [he]

open Classical in
theorem signed_rotation_count (hn : 0 < n)
    (asym : ∀ x y : α, x < y → ¬ y < x)
    (m : Nat) (hm : m < 2*n)
    (minimal : ∀ k : Nat, k < 2*n → k ≠ m → C m < C k)
    (w : Nat → Nat) :
    ((List.range (2*n)).map fun i => if Strip C n i then w i else 0).sum = w m := by
  rw [← pick_one w m (2*n) hm]
  apply congrArg List.sum
  apply List.map_congr_left
  intro i hi
  simp only [strip_iff_minimum R anti hn asym m hm minimal i (List.mem_range.mp hi)]

#print axioms strip_iff_bottom
#print axioms bottom_iff_global
#print axioms strip_iff_minimum
#print axioms signed_rotation_count

end Extrema
