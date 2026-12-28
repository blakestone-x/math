import PhaseSums

/-! Dithering identity. Two independent uniform gap offsets and a
    common uniform origin give exactly the three independent position
    residues. Statements concern full finite sums, for arbitrary tests. -/
namespace Pixel

theorem residue_sum {D : Int} (hd : 0 < D) (x : Int) (f : Int → Int) :
    total D.toNat (fun u => f ((u+x)%D)) = total D.toNat f := by
  have per : ∀ u : Int, f ((u+D)%D) = f (u%D) := by
    intro u
    rw [show u+D = u+1*D by simp,Int.add_mul_emod_self]
  rw [total_shift hd (f := fun u => f (u%D)) per]
  apply total_eq
  intro u h k
  rw [Int.emod_eq_of_lt h (by omega : u < D)]

theorem independent_residues {D : Int} (hd : 0 < D) (x y : Int)
    (F : Int → Int → Int → Int) :
    total D.toNat (fun u => total D.toNat (fun a => total D.toNat (fun b =>
       F u ((u+(x+a))%D) ((u+(x+a)+(y+b))%D)))) =
    total D.toNat (fun u => total D.toNat (fun v => total D.toNat (fun w => F u v w))) := by
  apply total_eq
  intro u _ _
  have swap (a : Int) : u+(x+a) = a+(u+x) := by omega
  have cell (a : Int) :
      total D.toNat (fun b =>
          F u ((u+(x+a))%D) ((u+(x+a)+(y+b))%D)) =
      total D.toNat (fun w => F u ((a+(u+x))%D) w) := by
    rw [← swap a, ← residue_sum hd (u+(x+a)+y) (F u ((u+(x+a))%D))]
    apply total_eq
    intro b _ _
    rw [show u+(x+a)+(y+b) = b+(u+(x+a)+y) by omega]
  simp only [cell]
  apply residue_sum hd (u+x) (fun v => total D.toNat (fun w => F u v w))

def residuals (D x y u : Int) : Int × Int :=
  (x-(observe D x y u).1*D, y-(observe D x y u).2*D)

theorem residual_formula (D u x y : Int) :
    residuals D x y u = ((u+x)%D-u,(u+x+y)%D-(u+x)%D) := by
  have a := Int.ediv_add_emod (u+x) D
  have b := Int.ediv_add_emod (u+x+y) D
  simp only [residuals,observe,Prod.mk.injEq, Int.sub_mul]
  rw [Int.mul_comm ((u+x)/D),Int.mul_comm ((u+x+y)/D)]
  omega

theorem dither_identity {D : Int} (hd : 0 < D) (x y : Int)
    (F : Int × Int → Int) :
    total D.toNat (fun u => total D.toNat (fun a => total D.toNat (fun b =>
       F (residuals D (x+a) (y+b) u)))) =
    total D.toNat (fun u => total D.toNat (fun v => total D.toNat (fun w =>
       F (v-u,w-v)))) := by
  rw [← independent_residues hd x y (fun u v w => F (v-u,w-v))]
  apply total_eq
  intro u h k
  apply total_eq
  intro a _ _
  apply total_eq
  intro b _ _
  rw [residual_formula]

theorem single_hit (n : Nat) (x : Int) :
    total n (fun u => if u = x then 1 else 0) =
      if 0 ≤ x ∧ x < n then 1 else 0 := by
  induction n with
  | zero => rw [total]; split <;> omega
  | succ n ih => rw [total,ih]; split <;> split <;> split <;> omega

theorem hit_product (n : Nat) (x y : Int) :
    total n (fun v => total n (fun w => if v=x ∧ w=y then 1 else 0)) =
      if (0 ≤ x ∧ x < n) ∧ (0 ≤ y ∧ y < n) then 1 else 0 := by
  have z : total n (fun _ => 0) = 0 := by
    induction n with
    | zero => rfl
    | succ n ih => rw [total,ih]; rfl
  by_cases hy : 0 ≤ y ∧ y < n
  · simp only [hy,and_true]
    rw [← single_hit n x]
    apply total_eq
    intro v _ _
    by_cases hv : v = x
    · simp [hv,single_hit,hy]
    · simp [hv,z]
  · simp only [if_neg hy,hy,and_false,if_false]
    refine Eq.trans ?_ z
    apply total_eq
    intro v _ _
    by_cases hv : v = x
    · simp [hv,single_hit,hy]
    · simp [hv,z]

theorem triple_mass {D : Int} (hd : 0 < D) (x y : Int) :
    total D.toNat (fun u => total D.toNat (fun v => total D.toNat (fun w =>
       if (v-u,w-v) = (x,y) then 1 else 0))) =
    (tent D x (x+y) : Int) := by
  have e : mass D x y 0 0 = tent D x (x+y) := by simp [mass]
  rw [← e, ← count_eq_mass hd, count_as_total]
  apply total_eq
  intro u _ _
  have p (v w : Int) : ((v-u,w-v) = (x,y)) ↔ (v=u+x ∧ w=u+x+y) := by
    rw [Prod.mk.injEq]; omega
  simp only [p,hit_product,hits,decide_eq_true_eq,observe_iff hd,Int.zero_mul,Int.zero_add,
    Int.toNat_of_nonneg (by omega : 0 ≤ D)]

theorem residual_mass {D : Int} (hd : 0 < D) (x y i j : Int) :
    total D.toNat (fun u => total D.toNat (fun a => total D.toNat (fun b =>
       if residuals D (x+a) (y+b) u = (i,j) then 1 else 0))) =
    (tent D i (i+j) : Int) := by
  rw [dither_identity hd x y (fun t => if t = (i,j) then 1 else 0),triple_mass hd]

end Pixel
