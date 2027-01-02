import Bridge

/-!
# Binomial evaluation for all moduli in the positive-product sector

For k=n+1, the independent coordinates are the n signs after the initial +1.
Both the actual cut predicate and the binomial expression below work for any
integer modulus F. No asymptotics or search bounds are involved.
-/

namespace Positive

open SurvivalCount Rotations
noncomputable section

/-! ## Pascal coefficients and a binomial transform -/

/-- The usual Pascal recursion, extended by zero above the diagonal. -/
def choose : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => choose n j + choose n (j+1)

theorem total_length {n : Nat} {f g : List Int → Int}
    (h : ∀ l, l.length = n → Signed l → f l = g l) : total n f = total n g := by
  induction n generalizing f g with
  | zero => exact h [] rfl (by simp [Signed])
  | succ n ih =>
    rw [total,total]
    congr 1
    · apply ih; intro l eq hl; apply h; simp [eq]; simpa [Signed] using hl
    · apply ih; intro l eq hl; apply h; simp [eq]; simpa [Signed] using hl

theorem multiplicity (n j : Nat) :
    total n (fun l => bit (l.count (-1) = j)) = choose n j := by
  induction n generalizing j with
  | zero => cases j <;> simp [total,bit,choose]
  | succ n ih =>
    rw [total]
    cases j with
    | zero =>
      simp only [List.count_cons_of_ne (by decide : (1 : Int) ≠ -1), List.count_cons_self,
        Nat.succ_ne_zero]
      rw [ih]
      simp [choose, show bit False = 0 by simp [bit], total_zero]
      cases n <;> rfl
    | succ j =>
      simp only [List.count_cons_of_ne (by decide : (1 : Int) ≠ -1), List.count_cons_self,
        Nat.succ.injEq]
      rw [ih, ih, choose, Int.add_comm]

theorem scale (n : Nat) (g : List Int → Int) (a : Int) :
    total n (fun l => g l * a) = total n g * a := by
  induction n generalizing g with
  | zero => rfl
  | succ n ih =>
    rw [total,total,Int.add_mul,ih (fun l => g (1::l)),ih (fun l => g (-1::l))]

theorem sum_miss (js : List Nat) (i : Nat) (f : Nat → Int) (h : i ∉ js) :
    (js.map (fun j => bit (i = j) * f j)).sum = 0 := by
  induction js with
  | nil => rfl
  | cons a l ih =>
    have ha : i ≠ a := fun e => h (List.mem_cons.mpr (Or.inl e))
    have hl : i ∉ l := fun e => h (List.mem_cons.mpr (Or.inr e))
    rw [List.map_cons,List.sum_cons,ih hl]
    simp [bit,ha]

theorem sum_hit (js : List Nat) (i : Nat) (f : Nat → Int)
    (hd : js.Nodup) (hi : i ∈ js) :
    (js.map (fun j => bit (i = j) * f j)).sum = f i := by
  induction js with
  | nil => simp at hi
  | cons a l ih =>
    rw [List.map_cons,List.sum_cons]
    obtain ⟨ha,hl⟩ := List.nodup_cons.mp hd
    rcases List.mem_cons.mp hi with h | h
    · subst a
      rw [sum_miss l i f ha]
      simp [bit]
    · have hn : i ≠ a := by intro e; subst a; contradiction
      rw [ih hl h]
      simp [bit,hn]

theorem sum_collect (js : List Nat) (n : Nat) (f : Nat → Int) :
    total n (fun l => (js.map (fun j => bit (l.count (-1) = j) * f j)).sum) =
      (js.map (fun j => choose n j * f j)).sum := by
  induction js with
  | nil => simp [total_zero]
  | cons j l ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [total_add,scale n (fun l => bit (l.count (-1) = j)),multiplicity,ih]

theorem binomial (n : Nat) (f : Nat → Int) :
    total n (fun l => f (l.count (-1))) =
      ((List.range (n+1)).map (fun j => choose n j * f j)).sum := by
  rw [← sum_collect]
  apply total_length
  intro l h _
  apply Eq.symm
  apply sum_hit _ _ _ List.nodup_range
  have hc : l.count (-1) ≤ l.length := List.count_le_length
  exact List.mem_range.mpr (by omega)

/-! ## Positive-product cuts -/

/-- The count at k=n+1. The first sign of the prefix list is fixed to +1. -/
def survivors (n : Nat) (F : Int) : Int :=
  total n (fun l => bit ((-1 : Int) ∈ l ∧ Survives (stream (1::l)) (n+1) F))

def allowed (n : Nat) (F : Int) (j : Nat) : Prop :=
  let T := (n : Int) + 1 - 2 * j
  ¬ F ∣ T + 1 ∧ ¬ F ∣ T - 1

/-- Sum for j = 1,...,n, with k = n+1. -/
def formula (n : Nat) (F : Int) : Int :=
  ((List.range n).map (fun i => choose n (i+1) * bit (allowed n F (i+1)))).sum

theorem signed_sum (l : List Int) (hl : Signed l) :
    l.sum = (l.length : Int) - 2 * (l.count (-1) : Int) := by
  induction l with
  | nil => simp
  | cons b l ih =>
    have t : Signed l := fun a h => hl _ (by simp [h])
    specialize ih t
    rcases hl b (by simp) with e|e <;> subst b <;>
      simp only [List.sum_cons,List.length_cons,List.count_cons_self,
        List.count_cons_of_ne (by decide : (1 : Int) ≠ -1)] <;> omega

theorem mixed_tail (l : List Int) (hm : (-1 : Int) ∈ l) :
    Mixed (stream (1::l)) (l.length+1) := by
  have h0 : 0 < (1::l).length := by simp
  obtain ⟨i,hi,e⟩ := List.mem_iff_getElem.mp hm
  have h1 : i+1 < (1::l).length := by simp [hi]
  refine ⟨⟨0, by omega, ?_⟩, ⟨i+1, by omega, ?_⟩⟩
  · rw [stream_entry _ _ h0]; rfl
  · rw [stream_entry _ _ h1]; exact e

theorem positive_cuts (l : List Int) (hl : Signed l)
    (hm : (-1 : Int) ∈ l) (F : Int) :
    Survives (stream (1::l)) (l.length+1) F ↔ allowed l.length F (l.count (-1)) := by
  have hs : IsSigned (stream (1::l)) := stream_signed (by simpa [Signed] using hl)
  have ht : IsTwisted (stream (1::l)) (l.length+1) 1 := by
    intro i
    rw [Int.one_mul]
    exact stream_periodic (1::l) i
  have hw : window (stream (1::l)) 0 (l.length+1) =
      (l.length : Int) + 1 - 2 * (l.count (-1) : Int) := by
    have e := list_sum_window (stream (1::l)) 0 (1::l).length
    rw [← List.range_eq_range', stream_range, List.sum_cons, signed_sum l hl,
       List.length_cons] at e
    omega
  rw [positive_criterion hs ht (mixed_tail l hm), hw]
  rfl

theorem count (n : Nat) (F : Int) : survivors n F = formula n F := by
  let f := fun j => bit (0 < j ∧ allowed n F j)
  have eq : survivors n F = total n (fun l => f (l.count (-1))) := by
    unfold survivors
    apply total_length
    intro l h hl
    dsimp only [f]
    subst n
    rw [List.count_pos_iff]
    by_cases hm : (-1 : Int) ∈ l
    · rw [positive_cuts l hl hm]
    · simp [hm]
  rw [eq, binomial, List.range_succ_eq_map, List.map_cons, List.sum_cons, List.map_map]
  have hz : f 0 = 0 := by simp [f,bit]
  have hp : ∀ i : Nat, f (i+1) = bit (allowed n F (i+1)) := by
    intro i
    dsimp only [f]
    rw [and_iff_right (show 0 < i+1 by omega)]
  simp [hz,hp,formula,Function.comp_def]

end
end Positive
