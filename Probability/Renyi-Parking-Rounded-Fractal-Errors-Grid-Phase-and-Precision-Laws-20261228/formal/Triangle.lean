import SharedPhase

/-! The two cumulative readings occupy at most three adjacent corners.
    The readout argument h is the difference of the second and first. -/
namespace Pixel

def corner (D x y i j : Int) :=
  mass D x y (x/D+i) ((x+y)/D+j-(x/D+i))

theorem corner_formula (D x y i j : Int) :
    corner D x y i j = tent D (x%D-i*D) ((x+y)%D-j*D) := by
  have a := Int.emod_add_ediv x D
  have b := Int.emod_add_ediv (x+y) D
  rw [Int.mul_comm D] at a b
  unfold corner mass
  rw [show x/D+i+((x+y)/D+j-(x/D+i))=(x+y)/D+j by omega,
    Int.add_mul,Int.add_mul _ j]
  congr 1 <;> omega

theorem corner_support {D x y i j : Int} (hd : 0 < D)
    (hit : 0 < corner D x y i j) :
    (i=0 ∨ i=1) ∧ (j=0 ∨ j=1) := by
  have base (r a : Int) (lo : 0 ≤ r) (hi : r < D)
      (cond : -D < r-a*D ∧ r-a*D < D) : a=0 ∨ a=1 := by
    by_cases b : 0 ≤ a
    · by_cases c : a ≤ 1
      · omega
      · have := Int.mul_le_mul_of_nonneg_right (show 2 ≤ a by omega) (by omega : 0 ≤ D)
        omega
    · have := Int.mul_le_mul_of_nonneg_right (show a ≤ -1 by omega) (by omega : 0 ≤ D)
      omega
  rw [corner_formula,tent,diameter_formula] at hit
  constructor
  · apply base (x%D) i (Int.emod_nonneg _ (by omega)) (Int.emod_lt_of_pos _ hd)
    omega
  · apply base ((x+y)%D) j (Int.emod_nonneg _ (by omega)) (Int.emod_lt_of_pos _ hd)
    omega

theorem corners {D : Int} (hd : 0 < D) (x y : Int) :
    let r := x%D
    let s := (x+y)%D
    (corner D x y 0 0 : Int) = D-max r s ∧
    (corner D x y 1 0 : Int) = max 0 (r-s) ∧
    (corner D x y 0 1 : Int) = max 0 (s-r) ∧
    (corner D x y 1 1 : Int) = min r s := by
  have r₁ := Int.emod_nonneg x (by omega : D ≠ 0)
  have r₂ := Int.emod_lt_of_pos x hd
  have s₁ := Int.emod_nonneg (x+y) (by omega : D ≠ 0)
  have s₂ := Int.emod_lt_of_pos (x+y) hd
  simp only [corner_formula,tent,diameter,Int.zero_mul,Int.one_mul]
  refine ⟨?_,?_,?_,?_⟩ <;> omega

theorem three_atoms {D : Int} (hd : 0 < D) (x y : Int) :
    corner D x y 1 0 = 0 ∨ corner D x y 0 1 = 0 := by
  obtain ⟨_,a,b,_⟩ := corners hd x y
  omega

theorem partition {D : Int} (hd : 0 < D) (x y : Int) :
    corner D x y 0 0 + corner D x y 1 0 +
    corner D x y 0 1 + corner D x y 1 1 = D.toNat := by
  obtain ⟨a,b,c,d⟩ := corners hd x y
  omega

theorem marginal_counts {D : Int} (hd : 0 < D) (x y : Int) :
    (corner D x y 1 0 : Int) + corner D x y 1 1 = x%D ∧
    (corner D x y 0 1 : Int) + corner D x y 1 1 = (x+y)%D := by
  obtain ⟨a,b,c,d⟩ := corners hd x y
  omega

theorem subdivision {D H t : Int} (hd : 0 < D) (hh : 0 < H)
    (lo : 0 ≤ t) (hi : t < H) (x : Int) :
    (H*x+t)/(H*D) = x/D := by
  have a := Int.mul_le_mul_of_nonneg_left (Int.emod_nonneg x (by omega : D ≠ 0))
    (by omega : 0 ≤ H)
  have b := Int.mul_le_mul_of_nonneg_left
    (show x%D + 1 ≤ D by have := Int.emod_lt_of_pos x hd; omega) (by omega : 0 ≤ H)
  have c := congrArg (fun z => H*z) (Int.emod_add_ediv x D)
  dsimp only at c
  rw [Int.mul_add,← Int.mul_assoc H D,Int.mul_comm (H*D)] at c
  rw [Int.mul_add,Int.mul_one] at b
  rw [Int.ediv_eq_iff_of_pos (Int.mul_pos hh hd)]
  omega

theorem subdivision_read {D H t : Int} (hd : 0 < D) (hh : 0 < H)
    (lo : 0 ≤ t) (hi : t < H) (x y u : Int) :
    observe (H*D) (H*x) (H*y) (H*u+t) = observe D x y u := by
  have a : H*u+t+H*x = H*(u+x)+t := by rw [Int.mul_add]; omega
  have b : H*(u+x)+t+H*y = H*(u+x+y)+t := by rw [Int.mul_add H (u+x) y]; omega
  unfold observe
  rw [a,b,subdivision hd hh lo hi,subdivision hd hh lo hi]

end Pixel
