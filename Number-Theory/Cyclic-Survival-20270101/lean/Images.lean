import Strip
import Positive

/-! The discrete method of images, with a finite counting proof of the
reflected trace. No spectral or analytic assumptions are needed. -/
namespace Images
open SurvivalCount Strip
noncomputable section

def C (n : Int) (k : Nat) (z : Int) :=
  total k (fun l => bit (l.sum % (2*n) = z % (2*n)))

theorem C_step (n : Int) (k : Nat) (z : Int) :
    C n (k+1) z = C n k (z-1) + C n k (z+1) := by
  unfold C
  rw [total]
  congr 1
  · apply total_congr
    intro l _
    rw [List.sum_cons,Int.add_comm,
      show z = z-1+1 by omega,Int.emod_add_cancel_right]
    rw [show z-1+1 = z by omega]
  · apply total_congr
    intro l _
    rw [List.sum_cons,Int.add_comm,
      show z = z+1+(-1) by omega,Int.emod_add_cancel_right]
    rw [show z+1+(-1) = z by omega]

theorem C_period (n : Int) (k : Nat) (z : Int) :
    C n k (z+2*n) = C n k z := by
  simp [C]

theorem C_base (n z : Int) (h : 0 < z) (hh : z < 2*n) : C n 0 z = 0 := by
  simp [C,total,bit,Int.emod_eq_of_lt (by omega : 0 ≤ z) hh,show 0 ≠ z by omega]

theorem C_gap (n z : Int) (h : -2*n < z) (hh : z < 2*n) :
    C n 0 z = bit (z=0) := by
  by_cases hn : z < 0
  · rw [← C_period, C_base _ _ (by omega) (by omega)]
    simp [bit,show z ≠ 0 by omega]
  · simp [C,total,bit,Int.emod_eq_of_lt (by omega : 0 ≤ z) hh,eq_comm]

theorem path_step (n x y : Int) (k : Nat) (hx : 0 < x) (hu : x < n) :
    Strip.paths n x y (k+1) =
    Strip.paths n (x-1) y k + Strip.paths n (x+1) y k := by
  unfold Strip.paths
  rw [total]
  simp [inside,hx,hu]

theorem path_boundary (n x y : Int) (k : Nat) (hx : x=0 ∨ x=n) :
    Strip.paths n x y k = 0 := by
  have hz (l : List Int) : bit (inside n x y l) = 0 := by
    rcases hx with h|h <;> subst x <;> cases l <;> simp [inside,bit]
  simp [Strip.paths,hz,total_zero]


theorem images (n x y : Int) (k : Nat) (hx : 0 ≤ x) (hu : x ≤ n)
    (hy : 0 < y) (hv : y ≤ n) :
    Strip.paths n x y k = C n k (y-x) - C n k (y+x) := by
  induction k generalizing x with
  | zero =>
    by_cases e : x=n
    · subst x
      rw [path_boundary _ _ _ _ (Or.inr rfl),show y+n=y-n+2*n by omega,C_period]
      omega
    rw [C_gap _ _ (by omega) (by omega),C_base _ _ (by omega) (by omega)]
    have eq : y-x=0 ↔ x=y := by omega
    by_cases ex : x=0
    · subst x; simp [Strip.paths,total,inside,bit,show y ≠ 0 by omega]
    simp [Strip.paths,total,inside,bit,eq,show 0 < x by omega,show x < n by omega]
  | succ k ih =>
    by_cases e : x=n
    · subst x
      rw [path_boundary _ _ _ _ (Or.inr rfl),show y+n=y-n+2*n by omega,C_period]
      omega
    by_cases f : x=0
    · subst x
      rw [path_boundary _ _ _ _ (Or.inl rfl)]
      simp
    rw [path_step _ _ _ _ (by omega) (by omega),
      ih (x-1) (by omega) (by omega), ih (x+1) (by omega) (by omega),
      C_step, C_step, show y-(x-1)=y-x+1 by omega,show y-(x+1)=y-x-1 by omega,
      show y+(x-1)=y+x-1 by omega,show y+(x+1)=y+x+1 by omega]
    omega


theorem unique_target (n : Nat) (hn : 0 < n) (s : Int) (hp : ((n:Int)-s)%2=0) :
    ((List.range n).map (fun i : Nat =>
       bit (s % (2*n) = ((n:Int)-2*i) % (2*n)))).sum = 1 := by
  let a := ((n:Int)-s)/2
  have ha : 2*a=(n:Int)-s := by unfold a; omega
  have h0 := Int.emod_nonneg a (by omega : (n:Int) ≠ 0)
  have h1 := Int.emod_lt_of_pos a (by omega : (0:Int) < n)
  let j := (a%n).toNat
  have hj : j ∈ List.range n := List.mem_range.mpr (by unfold j; omega)
  have hh := Positive.sum_hit (List.range n) j (fun _ => (1:Int)) List.nodup_range hj
  simp only [Int.mul_one] at hh
  rw [← hh]
  congr 1
  apply List.map_eq_map_iff.mpr
  intro i hi
  have hi' := List.mem_range.mp hi
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,
    show s - ((n:Int)-2*i) = 2*((i:Int)-a) by omega,
    Int.mul_emod_mul_of_pos _ _ (by decide : (0:Int)<2)]
  have h : 2*(((i:Int)-a)%n) = 0 ↔ j=i := by
    have e := Int.emod_eq_emod_iff_emod_sub_eq_zero (m:=(i:Int)) (n:=(n:Int)) (k:=a)
    rw [Int.emod_eq_of_lt (by omega) (by omega)] at e
    unfold j
    omega
  rw [h]


theorem exchange (k : Nat) (js : List Nat) (f : Nat → List Int → Int) :
    (js.map (fun j => total k (f j))).sum =
      total k (fun l => (js.map (fun j => f j l)).sum) := by
  induction js with
  | nil => simp [total_zero]
  | cons j js ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [total_add,ih]

theorem sum_first (n k : Nat) (hn : 0 < n) (he : n%2=0) (hk : k%2=0) :
    ((List.range n).map (fun i : Nat => C n k ((n:Int)-2*i))).sum = 2^k := by
  unfold C
  rw [exchange k _ (fun i l => bit (l.sum % (2*n) = ((n:Int)-2*i) % (2*n)))]
  have ho : total k (fun _ => 1) = 2^k := by
    clear hk
    induction k with
    | zero => rfl
    | succ k ih => rw [total,ih,Int.pow_succ]; omega
  rw [← ho]
  apply Positive.total_length
  intro l hl hs
  apply unique_target n hn
  rw [Positive.signed_sum l hs,hl]
  omega


theorem sum_offset (js : List Nat) (f : Nat → Int) (a : Int) :
    (js.map (fun i => f i - a)).sum = (js.map f).sum - (js.length:Int)*a := by
  induction js with
  | nil => simp
  | cons j js ih =>
    simp only [List.map_cons,List.sum_cons,ih,List.length_cons,Int.natCast_add,
      Int.natCast_one,Int.add_mul,Int.one_mul]
    omega

theorem trace_images (n k : Nat) (hn : 0 < n) (he : n%2=0) (hk : k%2=0) :
    Strip.trace n k = 2^k - (n:Int)*C n k n := by
  unfold Strip.trace
  rw [← sum_first n k hn he hk]
  have h := sum_offset (List.range n) (fun i => C n k ((n:Int)-2*i)) (C n k n)
  rw [List.length_range] at h
  rw [← h]
  congr 1
  apply List.map_eq_map_iff.mpr
  intro i hi
  have := List.mem_range.mp hi
  rw [images _ _ _ _ (by omega) (by omega) (by omega) (by omega),
      show (n:Int)-i-i=n-2*(i:Int) by omega,show (n:Int)-i+i=n by omega]

def obstruction (n k : Nat) : Int :=
  ((List.range (k+1)).map (fun j => Positive.choose k j *
    bit (((k:Int)-2*j) % (2*n) = (n:Int) % (2*n)))).sum

theorem trace_binomial (n k : Nat) (hn : 0 < n) (he : n%2=0) (hk : k%2=0) :
    Strip.trace n k = 2^k - (n:Int)*obstruction n k := by
  rw [trace_images n k hn he hk]
  unfold obstruction C
  rw [← Positive.binomial k (fun j => bit (((k:Int)-2*j) % (2*n) = (n:Int) % (2*n)))]
  congr 2
  apply Positive.total_length
  intro l hl hs
  rw [Positive.signed_sum l hs,hl]

end
end Images
