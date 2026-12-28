import Mixing

/-! Finite mixing bound for arbitrary observable events. -/
namespace Pixel

def centered (D : Int) (f : Int → Int) (x : Int) := D*f x - total D.toNat f

theorem centered_periodic {D : Int} {f : Int → Int} (p : periodic D f) :
    periodic D (centered D f) := by
  intro x
  rw [centered,p,centered]

theorem centered_zero {D : Int} (hd : 0 < D) (f : Int → Int) :
    total D.toNat (centered D f) = 0 := by
  unfold centered
  rw [total_sub,total_mul,total_const, Int.toNat_of_nonneg (by omega : 0 ≤ D),Int.sub_self]

theorem walk_centered {D : Int} (hd : 0 < D) {f : Int → Int} (p : periodic D f)
    (P Q : Int) (hs : List Int) :
    walk P Q hs (centered D f) = centered D (walk P Q hs f) := by
  induction hs with
  | nil => rfl
  | cons h hs ih =>
    funext x
    rw [walk,walk,ih]
    unfold centered
    rw [advance_total hd (walk_periodic p _ _ _)]
    unfold advance
    simp only [Int.mul_sub,Int.add_mul,Int.mul_add,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
    omega

theorem single_energy {D : Int} (hd : 0 < D) {f : Int → Int} (p : periodic D f)
    (x : Int) : f x * f x ≤ energy D f := by
  have lo := partial_energy 1 D.toNat (by omega) (fun i => f (i+x))
  rw [total_shift hd (f := fun i => f i*f i) (periodic_square p) x] at lo
  simpa [total,energy] using lo

theorem energy_indicator {D : Int} (hd : 0 < D) (f : Int → Int)
    (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1) :
    energy D (centered D f) ≤ D*(D*D) := by
  let n := D.toNat
  have l := total_le (n := n) (f := fun _ => 0) (g := f)
    (fun x _ _ => (hf x).1)
  have u := total_le (n := n) (f := f) (g := fun _ => 1)
    (fun x _ _ => (hf x).2)
  rw [total_const,Int.mul_zero] at l
  rw [total_const,Int.mul_one] at u
  have hn : (n : Int) = D := Int.toNat_of_nonneg (by omega)
  rw [hn] at u
  dsimp only [n] at u l
  have b (x : Int) : (centered D f x).natAbs ≤ D := by
    have hi := hf x
    have e : f x = 0 ∨ f x = 1 := by omega
    unfold centered
    rcases e with e|e <;> rw [e] <;> simp only [Int.mul_zero,Int.mul_one] <;> omega
  have k := total_le (n := n) (f := fun x => centered D f x * centered D f x)
    (g := fun _ => D*D) (fun x _ _ => by
      dsimp only
      rw [← Int.natAbs_mul_self' (centered D f x)]
      exact Int.mul_le_mul (b x) (b x) (by omega) (by omega))
  rw [total_const,hn] at k
  exact k

theorem pow_nonneg (x : Int) (h : 0 ≤ x) (n : Nat) : 0 ≤ x^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Int.pow_succ]; exact Int.mul_nonneg ih h

theorem event_mixing {D P Q : Int} (hd : 0 < D) (hp : 0 ≤ P) (hq : 0 ≤ Q)
    (hs : List Int) (steps : ∀ h ∈ hs, unitStep D h)
    {f : Int → Int} (p : periodic D f) (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1)
    (x : Int) :
    let err := D*walk P Q hs f x - (P+Q)^hs.length*total D.toNat f
    (D*D)^hs.length * (err*err) ≤
      contraction D P Q ^ hs.length * (D*(D*D)) := by
  dsimp only
  have c := iterate_contraction hd hp hq hs steps (centered_periodic p) (centered_zero hd f)
  have l := Int.mul_le_mul_of_nonneg_left
    (single_energy hd (walk_periodic (centered_periodic p) P Q hs) x)
    (pow_nonneg _ (square_nonneg D) hs.length)
  have u := Int.mul_le_mul_of_nonneg_left (energy_indicator hd f hf)
    (pow_nonneg _ (contraction_nonneg hd hp hq) hs.length)
  have b := Int.le_trans (Int.le_trans l c) u
  rw [walk_centered hd p,centered,walk_total hd p] at b
  exact b

end Pixel
