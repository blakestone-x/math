import Smoothing
import PhaseOrbit

/-! A two-stage estimate for any sequence of invertible Bernoulli steps. -/
namespace Pixel

theorem unit_mul {D a b : Int} (ha : unitStep D a) (hb : unitStep D b) :
    unitStep D (a*b) := by
  obtain ⟨r,s,e⟩ := ha
  obtain ⟨t,u,h⟩ := hb
  refine ⟨r*t,s*t*b+u,?_⟩
  have w := congrArg (fun i => i*t*b) e
  dsimp only at w
  rw [Int.one_mul] at w
  rw [← h,← w]
  simp only [Int.mul_add,Int.add_mul,Int.mul_assoc,Int.mul_left_comm, Int.mul_comm]
  omega

theorem unit_pow {D a : Int} (ha : unitStep D a) (j : Nat) :
    unitStep D (a^j) := by
  induction j with
  | zero =>
    rw [Int.pow_zero]
    exact ⟨1,0,by simp⟩
  | succ j ih => rw [Int.pow_succ]; exact unit_mul ih ha

theorem unit_residue {D a : Int} (ha : unitStep D a) :
    unitStep D (a%D) := by
  obtain ⟨r,s,e⟩ := ha
  refine ⟨r,s+r*(a/D),?_⟩
  have w := congrArg (fun i => r*i) (Int.emod_add_ediv a D)
  dsimp only at w
  rw [Int.mul_add] at w
  rw [← e, ← w]
  simp only [Int.mul_add,Int.add_mul,Int.mul_assoc,Int.mul_left_comm, Int.mul_comm]
  omega

theorem unit_coefficient {D A B : Int} (ha : unitStep D A)
    (hb : unitStep D B) (j : Nat) : unitStep D (coefficient D B A j) :=
  unit_residue (unit_mul ha (unit_pow hb j))

theorem walk_append (P Q : Int) (u v : List Int) (f : Int → Int) :
    walk P Q (u++v) f = walk P Q u (walk P Q v f) := by
  induction u with
  | nil => rfl
  | cons h u ih => rw [List.cons_append,walk,ih,walk]

theorem smoothed_event {D P Q : Int} (hd : 0 < D) (hp : 0 ≤ P) (hq : 0 ≤ Q)
    (u v : List Int) (steps : ∀ h ∈ u++v, unitStep D h)
    {f : Int → Int} (p : periodic D f) (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1)
    (x : Int) :
    let err := D*walk P Q (u++v) f x - (P+Q)^(u++v).length*total D.toNat f
    let m := (P+Q)*(P+Q)
    (D*D)^v.length * (P*Q*(u.length : Int)*(err*err)) ≤
      m^(u.length+1)*(D*(contraction D P Q ^ v.length * (D*(D*D)))) := by
  let c := centered D f
  let z := walk P Q v c
  let m := (P+Q)*(P+Q)
  have n : 0 ≤ m := square_nonneg _
  have pe : periodic D z := walk_periodic (centered_periodic p) _ _ _
  have cz : total D.toNat z = 0 := by
    unfold z c
    rw [walk_total hd (centered_periodic p),centered_zero hd,Int.mul_zero]
  have a := smoothing hd hp hq u (fun h e => steps h (by simp [e])) pe cz x
  have nn : 0 ≤ m*(D*energy D (walk P Q u z)) :=
    Int.mul_nonneg n (Int.mul_nonneg (by omega) (total_square_nonneg _ _))
  have l : P*Q*(u.length : Int)*(walk P Q u z x*walk P Q u z x) ≤
      m^(u.length+1)*(D*energy D z) := by
    change _ + m*(D*energy D (walk P Q u z)) ≤ m^(u.length+1)*(D*energy D z) at a
    omega
  have ce := iterate_contraction hd hp hq v (fun h e => steps h (by simp [e]))
    (centered_periodic p) (centered_zero hd f)
  have c₁ := Int.mul_le_mul_of_nonneg_left (energy_indicator hd f hf)
    (pow_nonneg _ (contraction_nonneg hd hp hq) v.length)
  have c₂ := Int.le_trans ce c₁
  have ll := Int.mul_le_mul_of_nonneg_left l (pow_nonneg _ (square_nonneg D) v.length)
  have ur := Int.mul_le_mul_of_nonneg_left (Int.mul_le_mul_of_nonneg_left c₂
    (by omega : 0 ≤ D)) (pow_nonneg _ n (u.length+1))
  rw [Int.mul_left_comm ((D*D)^v.length) (m^(u.length+1)),
      Int.mul_left_comm ((D*D)^v.length) D] at ll
  have all := Int.le_trans ll ur
  have he : walk P Q u z x =
      D*walk P Q (u++v) f x - (P+Q)^(u++v).length*total D.toNat f := by
    unfold z c
    rw [← walk_append,walk_centered hd p,centered,walk_total hd p]
  rw [he] at all
  exact all

end Pixel
