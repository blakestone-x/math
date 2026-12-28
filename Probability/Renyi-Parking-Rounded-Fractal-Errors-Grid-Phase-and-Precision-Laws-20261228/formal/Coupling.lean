import PhaseSums

/-! A sharp bound for every subset of observed gap pairs. -/
namespace Pixel

def periodicRead (D x y u : Int) : Int × Int :=
  ((u+x)/D - u/D, (u+x+y)/D - (u+x)/D)

theorem periodic_agrees {D x y u : Int} (h : 0 ≤ u) (k : u < D) :
    periodicRead D x y u = observe D x y u := by
  simp [periodicRead,observe,Int.ediv_eq_zero_of_lt h k]

theorem periodic_read {D : Int} (hd : 0 < D) (x y u : Int) :
    periodicRead D x y (u+D) = periodicRead D x y u := by
  have flip (a : Int) : (a+D)/D = a/D + 1 := by
    rw [Int.add_ediv_of_dvd_right (Int.dvd_refl D), Int.ediv_self (by omega : D ≠ 0)]
  have e : u+D+x = u+x+D := by omega
  have f : u+x+D+y = u+x+y+D := by omega
  simp only [periodicRead, e, f, flip, Prod.mk.injEq]
  omega

def eventCount (D x y : Int) (E : Int × Int → Bool) : Nat :=
  count D.toNat (fun u => E (observe D x y u))

def eventAt (D x y : Int) (E : Int × Int → Bool) (u : Int) : Int :=
  if E (periodicRead D x y u) then 1 else 0

theorem event_shift {D : Int} (hd : 0 < D) (x y t : Int) (E : Int × Int → Bool) :
    (eventCount D x y E : Int) = total D.toNat (fun u => eventAt D x y E (u+t)) := by
  have per : ∀ u, eventAt D x y E (u+D) = eventAt D x y E u := by
    intro u
    simp [eventAt,periodic_read hd]
  rw [total_shift hd per, eventCount, count_as_total]
  apply total_eq
  intro u h k
  simp [eventAt, periodic_agrees h (by omega : u < D)]

def motion (D x t u : Int) : Int :=
  (((u+x+t)/D - (u+x)/D).natAbs : Int)

theorem event_motion (D x y a b t u : Int) (E : Int × Int → Bool) :
    (eventAt D (x+a) (y+b) E (u+t) - eventAt D x y E u).natAbs ≤
    motion D 0 t u + motion D x (a+t) u + motion D (x+y) (a+b+t) u := by
  have e₀ : u+0+t = u+t := by omega
  have e₁ : u+t+(x+a) = u+x+(a+t) := by omega
  have e₂ : u+t+(x+a)+(y+b) = u+(x+y)+(a+b+t) := by omega
  have e₃ : u+x+y = u+(x+y) := by omega
  by_cases h : periodicRead D (x+a) (y+b) (u+t) = periodicRead D x y u
  · unfold eventAt motion
    rw [h]; omega
  have em : ¬ ((u+t)/D = u/D ∧ (u+x+(a+t))/D = (u+x)/D ∧
             (u+(x+y)+(a+b+t))/D = (u+(x+y))/D) := by
    rintro ⟨h₀,h₁,h₂⟩
    apply h
    unfold periodicRead
    rw [e₁, show u+x+(a+t)+(y+b) = u+(x+y)+(a+b+t) by omega,e₃,h₀,h₁,h₂]
  unfold motion eventAt
  rw [e₀,Int.add_zero]
  split <;> split <;> omega

theorem event_shift_cost {D : Int} (hd : 0 < D) (x y a b t : Int)
    (E : Int × Int → Bool) :
    ((eventCount D (x+a) (y+b) E : Int) - eventCount D x y E).natAbs ≤
      t.natAbs + (a+t).natAbs + (a+b+t).natAbs := by
  let f (u : Int) := eventAt D (x+a) (y+b) E (u+t) - eventAt D x y E u
  let g (u : Int) := motion D 0 t u + motion D x (a+t) u + motion D (x+y) (a+b+t) u
  have pos : total D.toNat f ≤ total D.toNat g := by
    apply total_le
    intro u _ _
    have e : (f u).natAbs ≤ g u := event_motion D x y a b t u E
    omega
  have neg : total D.toNat (fun u => 0 - f u) ≤ total D.toNat g := by
    apply total_le
    intro u _ _
    have e : (f u).natAbs ≤ g u := event_motion D x y a b t u E
    omega
  have hg : total D.toNat g =
      (t.natAbs : Int) + (a+t).natAbs + (a+b+t).natAbs := by
    unfold g
    rw [total_add,total_add]
    unfold motion
    rw [floor_motion hd,floor_motion hd,floor_motion hd]
  have hf : total D.toNat f =
      (eventCount D (x+a) (y+b) E : Int) - eventCount D x y E := by
    rw [event_shift hd _ _ t,event_shift hd x y 0]
    simp only [f,Int.add_zero,total_sub]
  have hz : ∀ n, total n (fun _ => 0) = 0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [total,ih]; rfl
  rw [total_sub, hz] at neg
  omega

def median (a b : Int) : Int := a+b-max 0 (max a b)-min 0 (min a b)

theorem median_cost (a b : Int) :
    let m := median a b
    ((-m).natAbs : Int) + (a+ -m).natAbs + (b+ -m).natAbs = diameter a b := by
  unfold median diameter
  dsimp
  omega

theorem sharp_bound {D : Int} (hd : 0 < D) (x y a b : Int)
    (E : Int × Int → Bool) :
    (((eventCount D (x+a) (y+b) E : Int) - eventCount D x y E).natAbs : Int) ≤
      min D (diameter a (a+b)) := by
  have e := event_shift_cost hd x y a b (-(median a (a+b))) E
  have m := median_cost a (a+b)
  have e₁ : eventCount D (x+a) (y+b) E ≤ D.toNat := count_bound _ _
  have e₂ : eventCount D x y E ≤ D.toNat := count_bound _ _
  omega

theorem alignment_exact {D : Int} (hd : 0 < D) (m h a b : Int) :
    let E (q : Int × Int) := decide (q = (m,h))
    (eventCount D (m*D) (h*D) E : Int) - eventCount D (m*D+a) (h*D+b) E =
      min D (diameter a (a+b)) := by
  change (count D.toNat (hits D (m*D) (h*D) m h) : Int)
    - count D.toNat (hits D (m*D+a) (h*D+b) m h) = _
  rw [count_eq_mass hd, count_eq_mass hd]
  have z : diameter 0 0 = 0 := by decide
  have s := diameter_formula a (a+b)
  have nn : 0 ≤ diameter a (a+b) := by omega
  unfold mass tent
  rw [Int.add_mul, show m*D - m*D = 0 by omega, show m*D+h*D-(m*D+h*D) = 0 by omega,z,
      show m*D+a-m*D = a by omega,show m*D+a+(h*D+b)-(m*D+h*D)=a+b by omega]
  omega

end Pixel
