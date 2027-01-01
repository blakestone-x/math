import Forward
namespace Compact
open List
variable {U W B A C V Y : List Int} {c : Int} {n m : Nat}

theorem constant_qty (n : Nat) (c t : Int) :
    qty (List.replicate n c) t = if t ≤ c then (n:Int) else 0 := by
  induction n with
  | zero => simp [qty]
  | succ n ih =>
    rw [List.replicate_succ,qty,ih]; split <;> omega

theorem count_bound (A : List Int) (t : Int) : qty A t ≤ (A.length:Int) := by
  induction A with
  | nil => simp [qty]
  | cons x A ih => rw [qty,List.length_cons]; split <;> omega

theorem full_count (A : List Int) : ∃ t, qty A t = (A.length:Int) := by
  induction A with
  | nil => exact ⟨0,by simp [qty]⟩
  | cons x s ih =>
    obtain ⟨t,h⟩ := ih
    have z := anti s (min t x) t (by omega)
    have k := count_bound s (min t x)
    refine ⟨min t x,?_⟩
    rw [qty,List.length_cons,if_pos (show min t x ≤ x by omega)]
    omega

theorem uniform_needs (S : List Int) (n : Nat) (c : Int) :
    Fits (qty (List.replicate n c)) (qty S) ↔ (n:Int) ≤ qty S c := by
  constructor
  · intro h
    simpa [constant_qty] using h c
  · intro h t
    rw [constant_qty]
    split
    · next k => have := anti S t c k; omega
    · exact nonneg S t

theorem uniform_slots (S : List Int) (n : Nat) (c : Int) :
    Fits (qty S) (qty (List.replicate n c)) ↔ S.length ≤ n ∧ (∀ x ∈ S, x ≤ c) := by
  constructor
  · intro h
    obtain ⟨t,k⟩ := full_count S
    have z := h t
    rw [constant_qty] at z
    constructor
    · split at z <;> omega
    · intro x m
      obtain ⟨l,r,e⟩ := List.append_of_mem m
      have a := h x
      rw [e,qplus,qty,if_pos (Int.le_refl _),constant_qty] at a
      have := nonneg l x
      have := nonneg r x
      split at a <;> omega
  · rintro ⟨le,f⟩ t
    rw [constant_qty];split
    · have := count_bound S t; omega
    · next ht =>
      have a : ∀ s : List Int, (∀ x ∈ s, x ≤ c) → qty s t ≤ 0 := by
        intro s
        induction s with
        | nil => intro; exact Int.le_refl _
        | cons x s ih =>
          intro k
          have := k x (by simp)
          have := ih (fun y m => k _ (by simp [m]))
          rw [qty,if_neg (show ¬ t ≤ x by omega)];omega
      exact a S f

theorem uniform_join (C W : List Int) (m : Nat) (c : Int) :
    Run false (.supply B C (.stop (List.replicate m c) A)) W ↔
      (m:Int) ≤ qty W c + qty C c := by
  rw [Run,Run,pay_iff,uniform_needs,qplus,Int.add_comm]

theorem uniform_union (le : m ≤ n)
    (s : White (qty (B++List.replicate n c)) (qty U) = qty W) :
    Run false (.request B (.stop (List.replicate m c) A)) W ↔
      U.length ≤ n-m ∧ (∀ x ∈ U, x ≤ c) := by
  rw [Run]
  simp only [Run,pay_iff]
  rw [paid_then,←uniform_slots]
  unfold Fits
  rw [←s]
  unfold White
  constructor <;> intro k t <;> have f := k t <;>
    simp only [qplus,constant_qty] at f ⊢ <;> split at f <;> split <;> omega

/-- On a union, the alternative placement of red slots has exactly
the same unused capacity at every level as actual white consumption. -/
theorem union_dual (s : White (qty (B++A)) (qty U) = qty W) (p : Pay true B W Y)
    (q : Pay true U A V) : qty Y = qty V := by
  have h := pay_rem p
  rw [←s] at h
  have a := (union_identity (U:=qty U) (D:=qty (B++A)) (A:=qty A)
    (B:=qty B) (Q:=qty Y) (by intro t;rw [qplus];omega)).mp h
  have b := pay_rem q
  funext t
  obtain ⟨x,xt,e⟩ := (a t).2
  obtain ⟨z,zt,f⟩ := (b t).2
  have := (a t).1 z zt
  have := (b t).1 x xt
  omega

theorem join_dual (s : White (qty (B++A)) (qty U) = qty W) (p : Scan (B++C) U V)
    (q : Scan (C++W) A Y) : qty V = qty Y :=
  unique_red (join_scan s p) (scan_red q)
end Compact
#print axioms Compact.uniform_join
#print axioms Compact.uniform_union
#print axioms Compact.join_dual
#print axioms Compact.union_dual
