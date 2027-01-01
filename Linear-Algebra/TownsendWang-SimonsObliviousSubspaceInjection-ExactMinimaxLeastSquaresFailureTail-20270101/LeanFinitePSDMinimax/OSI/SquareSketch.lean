import OSI.Extremizer
open scoped BigOperators Matrix
namespace OSI

noncomputable def coeff (α x y : ℝ) :=
  1/(Real.sqrt (α+x+y)+Real.sqrt α)
noncomputable def activeSketch {d : ℕ} (α x y : ℝ) (j : Fin d) (sign : Bool) :
    Matrix (Idx d) (Idx d) ℝ :=
  fun i k => (if i=k then Real.sqrt α else 0)+coeff α x y*amp x y j sign i*amp x y j sign k
noncomputable def fillerSketch {d : ℕ} (α cA cR : ℝ) : Matrix (Idx d) (Idx d) ℝ :=
  fun i k => if i=k then Real.sqrt (α+(if i.isSome then cA else cR)) else 0

theorem coeff_identity {α x y : ℝ} (ha : 0<α) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    2*Real.sqrt α*coeff α x y+coeff α x y^2*(x+y)=1 := by
  have hs := Real.sq_sqrt ha.le
  have ht := Real.sq_sqrt (show 0 ≤ α+x+y by positivity)
  have H : Real.sqrt (α+x+y)+Real.sqrt α  ≠ 0 := by
    exact (add_pos_of_nonneg_of_pos (Real.sqrt_nonneg _) (Real.sqrt_pos.2 ha)).ne'
  unfold coeff
  field_simp [H]
  nlinarith

theorem amp_norm {d : ℕ} {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (j : Fin d) (sign : Bool) :
    (∑ k,amp x y j sign k^2)=x+y := by
  have hsx := Real.sq_sqrt hx
  have hsy := Real.sq_sqrt hy
  rw [Fintype.sum_option]
  have h1 : (amp x y j sign none)^2=y := by cases sign <;> simp [amp,hsy]
  have h2 : (∑ k : Fin d,amp x y j sign (some k)^2)=x := by
    calc
      _ = ∑ k : Fin d, if k=j then x else 0 := by
        apply Finset.sum_congr rfl
        intro k _
        by_cases h : k=j <;> simp [amp,h,hsx]
      _ = _ := by simp
  rw [h1,h2]; ring

theorem active_square_gram {d : ℕ} {α x y : ℝ} (ha : 0<α) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (j : Fin d) (sign : Bool) (i k : Idx d) :
    (∑ l,activeSketch α x y j sign i l*activeSketch α x y j sign k l) =
      activeGram α x y j sign i k := by
  classical
  let z := amp x y j sign
  let a := Real.sqrt α
  let h := coeff α x y
  have hi := coeff_identity ha hx hy
  have hz := amp_norm hx hy j sign
  have ha' := Real.sq_sqrt ha.le
  unfold activeSketch activeGram
  change (∑ l,((if i=l then a else 0)+h*z i*z l)*((if k=l then a else 0)+h*z k*z l)) =
    (if i=k then α else 0)+z i*z k
  calc
    _ = ∑ l,((if i=l then if k=l then a^2 else 0 else 0)+
          ((if i=l then a*h*z k*z l else 0)+(if k=l then a*h*z i*z l else 0))+
          h^2*z i*z k*(z l)^2) := by
      apply Finset.sum_congr rfl
      intro l _
      split <;> split <;> simp_all <;> ring
    _ = (if i=k then a^2 else 0)+((a*h*z k*z i)+(a*h*z i*z k))+
          h^2*z i*z k*(∑ l,(z l)^2) := by
      simp only [Finset.sum_add_distrib,Finset.mul_sum]
      simp [eq_comm]
    _ = _ := by
      change a^2=α at ha'
      change 2*a*h+h^2*(x+y)=1 at hi
      change (∑ l,z l^2)=x+y at hz
      rw [ha',hz]
      linear_combination (z i*z k)*hi

theorem filler_square_gram {d : ℕ} {α cA cR : ℝ}
    (ha : 0 ≤ α) (hA : 0 ≤ cA) (hR : 0 ≤ cR) (i k : Idx d) :
    (∑ l,fillerSketch α cA cR i l*fillerSketch α cA cR k l)=fillGram α cA cR i k := by
  classical
  have h : 0 ≤ α+(if i.isSome then cA else cR) := by split <;> linarith
  have hs := Real.sq_sqrt h
  unfold fillerSketch fillGram
  calc
    _ = ∑ l, if i=l then (if k=l then (α+(if i.isSome then cA else cR)) else 0) else 0 := by
      apply Finset.sum_congr rfl
      intro l _
      by_cases h1 : i=l <;> by_cases h2 : k=l <;> simp_all [←sq]
    _ = _ := by
      by_cases h : i=k
      · simp [h]
      · simp [h,Ne.symm h]
end OSI

#print axioms OSI.coeff_identity
#print axioms OSI.amp_norm
#print axioms OSI.active_square_gram
#print axioms OSI.filler_square_gram
