import SharedPhase

/-! Summation over a pixel, invariance under cyclic shifts, and moments. -/
namespace Pixel

def total : Nat → (Int → Int) → Int
  | 0, _ => 0
  | n+1, f => total n f + f n

theorem total_eq {n : Nat} {f g : Int → Int}
    (e : ∀ u : Int, 0 ≤ u → u < n → f u = g u) :
    total n f = total n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total,total,ih (fun u a b => e u a (by omega)),e n (by omega) (by omega)]

theorem total_le {n : Nat} {f g : Int → Int}
    (e : ∀ u : Int, 0 ≤ u → u < n → f u ≤ g u) :
    total n f ≤ total n g := by
  induction n with
  | zero => exact Int.le_refl _
  | succ n ih =>
    rw [total,total]
    have h₁ := ih (fun u a b => e u a (by omega))
    have h₂ := e n (by omega) (by omega)
    omega

theorem count_as_total (n : Nat) (f : Int → Bool) :
    (count n f : Int) = total n (fun u => if f u then 1 else 0) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total,count,Int.natCast_add,ih]
    by_cases h : f n <;> simp [h]

theorem total_add (n : Nat) (f g : Int → Int) :
    total n (fun u => f u + g u) = total n f + total n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [total, ih]; omega

theorem total_sub (n : Nat) (f g : Int → Int) :
    total n (fun u => f u - g u) = total n f - total n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [total, ih]; omega

theorem total_shift_one (n : Nat) (f : Int → Int) :
    total n (fun u => f (u+1)) = total n f + f n - f 0 := by
  induction n with
  | zero => simp [total]
  | succ n ih => simp only [total, ih, Int.natCast_succ]; omega

theorem int_all {P : Int → Prop} (start : P 0)
    (step : ∀ x : Int, P (x+1) ↔ P x) (x : Int) : P x := by
  have both (n : Nat) : P n ∧ P (-(n : Int)) := by
    induction n with
    | zero => simp [start]
    | succ n ih =>
      constructor
      · rw [Int.natCast_succ, step]; exact ih.1
      · apply (step _).mp
        rw [show -(↑(n+1) : Int)+1 = -(n : Int) by omega]
        exact ih.2
  by_cases h : 0 ≤ x
  · simpa [Int.toNat_of_nonneg h] using (both x.toNat).1
  · have h' : 0 ≤ -x := by omega
    simpa [Int.toNat_of_nonneg h'] using (both (-x).toNat).2

theorem total_shift {D : Int} (hd : 0 < D) {f : Int → Int}
    (per : ∀ u, f (u+D) = f u) (x : Int) :
    total D.toNat (fun u => f (u+x)) = total D.toNat f := by
  apply int_all (P := fun z => total D.toNat (fun u => f (u+z)) = total D.toNat f) _ _ x
  · simp
  intro z
  have e : (fun u : Int => f (u+(z+1))) = fun u => f (u+1+z) := by
    funext u
    congr 1
    omega
  dsimp only
  rw [e,total_shift_one D.toNat (fun u => f (u+z)),Int.toNat_of_nonneg (by omega : 0 ≤ D),
    Int.add_comm D z,per,Int.zero_add]
  simp

theorem floor_total {D : Int} (hd : 0 < D) (x : Int) :
    total D.toNat (fun u => (u+x)/D) = x := by
  apply int_all (P := fun z => total D.toNat (fun u => (u+z)/D) = z) _ _ x
  · have h : total D.toNat (fun u => (u+0)/D) = total D.toNat (fun _ => 0) := by
      apply total_eq
      intro u a b
      exact Int.ediv_eq_zero_of_lt (by omega) (by omega)
    rw [h]
    suffices ∀ n : Nat, total n (fun _ => 0) = 0 from this _
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [total,ih]; rfl
  intro z
  have e : (fun u : Int => (u+(z+1))/D) = fun u => (u+1+z)/D := by
    funext u
    rw [show u+(z+1) = u+1+z by omega]
  dsimp only
  rw [e,total_shift_one D.toNat (fun u => (u+z)/D),
    Int.toNat_of_nonneg (by omega : 0 ≤ D), Int.zero_add, Int.add_ediv_of_dvd_left (Int.dvd_refl D),
    Int.ediv_self (by omega : D ≠ 0)]
  omega

theorem first_mean {D : Int} (hd : 0 < D) (x y : Int) :
    total D.toNat (fun u => (observe D x y u).1) = x :=
  floor_total hd x

theorem second_mean {D : Int} (hd : 0 < D) (x y : Int) :
    total D.toNat (fun u => (observe D x y u).2) = y := by
  simp only [observe, Int.add_assoc, total_sub, floor_total hd]
  omega

theorem sum_mean {D : Int} (hd : 0 < D) (x y : Int) :
    total D.toNat (fun u => (observe D x y u).1 + (observe D x y u).2) = x+y := by
  rw [total_add, first_mean hd, second_mean hd]

theorem floor_motion {D : Int} (hd : 0 < D) (x a : Int) :
    total D.toNat (fun u => (((u+x+a)/D - (u+x)/D).natAbs : Int)) = a.natAbs := by
  by_cases h : 0 ≤ a
  · have e : ∀ u, (((u+x+a)/D - (u+x)/D).natAbs : Int) = (u+(x+a))/D - (u+x)/D := by
      intro u
      have h' := Int.ediv_le_ediv hd (show u+x ≤ u+x+a by omega)
      rw [Int.natAbs_of_nonneg (by omega), Int.add_assoc]
    simp only [e, total_sub, floor_total hd]; omega
  · have e : ∀ u, (((u+x+a)/D - (u+x)/D).natAbs : Int) = (u+x)/D - (u+(x+a))/D := by
      intro u
      have h' := Int.ediv_le_ediv hd (show u+x+a ≤ u+x by omega)
      rw [← Int.add_assoc]
      omega
    simp only [e, total_sub, floor_total hd]; omega

end Pixel
