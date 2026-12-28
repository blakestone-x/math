import PhaseOrbit

/-! Digits are listed from fine to coarse. Each digit comes from three
    bits. A rational shift in pixel units has numerator A, denominator D.
    Both are integer parameters. -/
namespace Pixel

abbrev Column := Bool × Bool × Bool

def bit (a : Bool) : Int := if a then 1 else 0
def dx (c : Column) : Int := bit c.2.1 - bit c.1
def dy (c : Column) : Int := bit c.2.2 - bit c.2.1

def code (B : Int) (f : Column → Int) : List Column → Int
  | [] => 0
  | z::zs => f z + B*code B f zs

def phase (D B A : Int) (f : Column → Int) (zs : List Column) : Int :=
  (A * code B f zs) % D

def pairPhase (D B A : Int) (zs : List Column) : Int × Int :=
  (phase D B A dx zs, phase D B A dy zs)

theorem code_append (B : Int) (f : Column → Int) (u v : List Column) :
    code B f (u++v) = code B f u + B^u.length * code B f v := by
  induction u with
  | nil => simp [code]
  | cons a u ih =>
    rw [List.cons_append,code,ih,code,List.length_cons,Int.pow_succ, Int.mul_add]
    rw [Int.mul_comm (B^u.length) B,Int.mul_assoc,Int.add_assoc]

theorem phase_append (D B A : Int) (f : Column → Int) (u v : List Column) :
    phase D B A f (u++v) =
    (phase D B A f u + coefficient D B A u.length * code B f v)%D := by
  have pair (x y : Int) : (x%D*y)%D = (x*y)%D := by
    rw [Int.mul_emod (x%D) y, Int.mul_emod x y, Int.emod_emod]
  unfold phase coefficient
  rw [code_append, Int.mul_add, ← Int.mul_assoc A, Int.emod_add_emod,
      Int.add_emod _ ((_ % D)*_),Int.add_emod (A * code B f u) (A*B^u.length * code B f v),
      pair]

theorem phase_locked {D B A : Int} (f : Column → Int) (u v : List Column)
    (h : coefficient D B A u.length = 0) :
    phase D B A f (u++v) = phase D B A f u := by
  rw [phase_append,h,Int.zero_mul,Int.add_zero]
  exact Int.emod_emod _ _

theorem lock_iff (D B A : Int) (u : List Column) :
    (∀ v, pairPhase D B A (u++v) = pairPhase D B A u) ↔
    coefficient D B A u.length = 0 := by
  constructor
  · intro hall
    have key := congrArg Prod.fst (hall [(false,true,true)])
    change phase _ _ _ dx _ = phase _ _ _ dx _ at key
    rw [phase_append,show code B dx [(false,true,true)] = 1 by simp [code,dx,bit],Int.mul_one] at key
    have z : (phase D B A dx u + coefficient D B A u.length)%D =
        (phase D B A dx u)%D := key.trans (Int.emod_emod _ _).symm
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,show phase D B A dx u +
      coefficient D B A u.length - phase D B A dx u = coefficient D B A u.length by omega] at z
    unfold coefficient at *
    rwa [Int.emod_emod] at z
  · intro h v
    unfold pairPhase
    rw [phase_locked dx u v h,phase_locked dy u v h]

theorem phase_congr {D B A : Int} {u u' : List Column}
    (f : Column → Int)
    (h : phase D B A f u = phase D B A f u')
    (e : coefficient D B A u.length = coefficient D B A u'.length)
    (v : List Column) :
    phase D B A f (u++v) = phase D B A f (u'++v) := by
  rw [phase_append,phase_append,h,e]

theorem swap_blocks {D B A : Int} (f : Column → Int)
    (u v w z : List Column)
    (h : coefficient D B A (u++v).length = coefficient D B A u.length)
    (k : coefficient D B A (u++w).length = coefficient D B A u.length) :
    phase D B A f (u++v++w++z) = phase D B A f (u++w++v++z) := by
  apply phase_congr
  · rw [phase_append,phase_append D B A f (u++w),h,k,phase_append,phase_append D B A f u w,
        Int.emod_add_emod,Int.emod_add_emod,Int.add_right_comm]
  · simp only [List.length_append]
    rw [Nat.add_right_comm]

theorem detuning_mod (D B A H c : Int) (f : Column → Int)
    (u v : List Column) (h : coefficient D B A u.length = 0) :
    phase (D*H) B (A*H+c) f (u++v) =
    (H * phase D B A f u + c * code B f (u++v)) % (D*H) := by
  rw [← phase_locked f u v h]
  let z := code B f (u++v)
  have dec := Int.ediv_add_emod (A*z) D
  have hm := congrArg (fun t => H*t) dec
  dsimp only at hm
  rw [Int.mul_add, ← Int.mul_assoc H D, Int.mul_comm H D] at hm
  change ((A*H+c)*z)%(D*H) = (H*((A*z)%D) + c*z)%(D*H)
  rw [Int.add_mul,Int.mul_comm A H,Int.mul_assoc H A,← hm]
  rw [show D*H*(A*z/D)+H*((A*z)%D)+c*z = H*((A*z)%D)+c*z+D*H*(A*z/D) by omega]
  exact Int.add_mul_emod_self_left _ _ _

theorem integral_ratio (D B A : Int) (f : Column → Int)
    (u : List Column) (h : D ∣ A) : phase D B A f u = 0 := by
  have hz : coefficient D B A ([] : List Column).length = 0 := by
    rw [coefficient_zero_iff]
    simpa using h
  have k := phase_locked f [] u hz
  simpa [phase,code] using k

end Pixel
