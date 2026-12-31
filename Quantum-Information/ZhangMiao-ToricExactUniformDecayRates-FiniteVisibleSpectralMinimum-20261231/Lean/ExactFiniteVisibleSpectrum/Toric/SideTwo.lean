import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace Toric
open scoped BigOperators
set_option linter.unusedSectionVars false

abbrev V2 := Fin 2 × Fin 2
abbrev E2 := V2 × Bool
abbrev S2 := V2 → Bool

def tail2 (e : E2) : V2 := e.1
def head2 (e : E2) : V2 :=
  if e.2 then (1-e.1.1,e.1.2) else (e.1.1,1-e.1.2)

def toggle2 (s : S2) (e : E2) : S2 :=
  fun v => if v=tail2 e ∨ v=head2 e then !s v else s v

def rate2 (A H B : ℝ) (s : S2) (e : E2) : ℝ :=
  match s (tail2 e),s (head2 e) with
  | false,false => A
  | true,true => B
  | _,_ => H

def sign2 (e : E2) : ℝ := if e.2 ∧ e.1.1=1 then -1 else 1

def Q2 (A H B : ℝ) (f : S2 → ℝ) (s : S2) : ℝ :=
  ∑ e : E2, rate2 A H B s e * (sign2 e * f (toggle2 s e)-f s)

def column (u v : Bool) : S2 := fun x => if x.1=0 then u else v

def bit (b : Bool) : ℕ := if b then 1 else 0

def occupied (u v : Bool) : Fin 3 := ⟨bit u+bit v,by cases u <;> cases v <;> decide⟩

def lumpNeg (A H B : ℝ) (g : Fin 3 → ℝ) (j : Fin 3) : ℝ :=
  ![8*A*g 0-4*A*g 1,
    (2*A+2*B+4*H)*g 1-2*B*g 0-2*A*g 2,
    8*B*g 2-4*B*g 1] j

theorem horizontal_pair (x y : Fin 2) (s : S2) :
    toggle2 s ((x,y),true) = toggle2 s ((1-x,y),true) := by
  funext v
  fin_cases x <;> fin_cases y <;> simp [toggle2,tail2,head2,or_comm]

theorem vertical_pair (x y : Fin 2) (s : S2) :
    toggle2 s ((x,y),false) = toggle2 s ((x,1-y),false) := by
  funext v
  fin_cases x <;> fin_cases y <;> simp [toggle2,tail2,head2,or_comm]

theorem toggle_column_vertical (u v : Bool) (x y : Fin 2) :
    toggle2 (column u v) ((x,y),false) = if x=0 then column (!u) v else column u (!v) := by
  funext ⟨a,b⟩
  fin_cases x <;> fin_cases y <;> fin_cases a <;> fin_cases b <;>
    cases u <;> cases v <;> decide

@[simp] theorem fin3_mk2 (h : 2<3) : (⟨2,h⟩:Fin 3)=2 := rfl

theorem source_side2_lump (A H B : ℝ) (f : S2 → ℝ) (g : Fin 3 → ℝ)
    (hf : ∀ u v, f (column u v) = g (occupied u v)) (u v : Bool) :
    -Q2 A H B f (column u v) = lumpNeg A H B g (occupied u v) := by
  have hH0 : toggle2 (column u v) ((1,0),true) = toggle2 (column u v) ((0,0),true) :=
    horizontal_pair 1 0 _
  have hH1 : toggle2 (column u v) ((1,1),true) = toggle2 (column u v) ((0,1),true) :=
    horizontal_pair 1 1 _
  rw [Q2]
  simp only [Fintype.sum_prod_type,Fintype.sum_bool,Fin.sum_univ_two]
  rw [hH0,hH1]
  simp only [toggle_column_vertical,hf]
  cases u <;> cases v <;>
    norm_num [rate2,sign2,tail2,head2,column,occupied,bit,lumpNeg] <;> simp [hf,occupied,bit] <;> ring



noncomputable def diagWeight (A B : ℝ) : Fin 3 → ℝ :=
  ![B,Real.sqrt (2*A*B),A]

noncomputable def M2 (A H B : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  ![![8*A,-Real.sqrt (8*A*B),0],
    ![-Real.sqrt (8*A*B),2*A+2*B+4*H,-Real.sqrt (8*A*B)],
    ![0,-Real.sqrt (8*A*B),8*B]]

theorem sqrt_ratio (A B : ℝ) (hA : 0<A) (hB : 0<B) :
    Real.sqrt (8*A*B) = 2*Real.sqrt (2*A*B) := by
  have hs : (Real.sqrt (8*A*B))^2 = 8*A*B := Real.sq_sqrt (by positivity)
  have ht : (Real.sqrt (2*A*B))^2 = 2*A*B := Real.sq_sqrt (by positivity)
  nlinarith [Real.sqrt_nonneg (8*A*B),Real.sqrt_nonneg (2*A*B)]

theorem sum_fin3 (x : Fin 3 → ℝ) : (∑ i,x i) = x 0+x 1+x 2 := by
  rw [Fin.sum_univ_succ,Fin.sum_univ_two]
  change x 0+(x 1+x 2)=_
  ring

theorem M2_apply (A H B : ℝ) (x : Fin 3 → ℝ) :
    (M2 A H B).mulVec x =
      ![8*A*x 0-Real.sqrt (8*A*B)*x 1,
        -Real.sqrt (8*A*B)*x 0+(2*A+2*B+4*H)*x 1-Real.sqrt (8*A*B)*x 2,
        -Real.sqrt (8*A*B)*x 1+8*B*x 2] := by
  funext i
  fin_cases i <;> simp [M2,Matrix.mulVec,dotProduct,sum_fin3,sub_eq_add_neg]

theorem source_side2_conjugate (A H B : ℝ) (hA : 0<A) (hB : 0<B) (x : Fin 3 → ℝ) :
    (fun i => diagWeight A B i * lumpNeg A H B (fun j => x j/diagWeight A B j) i) =
      (M2 A H B).mulVec x := by
  let s := Real.sqrt (2*A*B)
  have hs : 0 < s := Real.sqrt_pos.2 (by positivity)
  have hsq : s^2 = 2*A*B := Real.sq_sqrt (by positivity)
  rw [M2_apply,sqrt_ratio A B hA hB]
  funext i
  fin_cases i
  · change B*(8*A*(x 0/B)-4*A*(x 1/s)) = 8*A*x 0-2*s*x 1
    field_simp [hB.ne',hs.ne']
    nlinarith [congrArg (fun t : ℝ => A*x 1*t) hsq]
  · change s*((2*A+2*B+4*H)*(x 1/s)-2*B*(x 0/B)-2*A*(x 2/A)) =
      -(2*s)*x 0+(2*A+2*B+4*H)*x 1-2*s*x 2
    field_simp [hA.ne',hB.ne',hs.ne']
    ring
  · change A*(8*B*(x 2/A)-4*B*(x 1/s)) = -(2*s)*x 1+8*B*x 2
    field_simp [hA.ne',hs.ne']
    nlinarith [congrArg (fun t : ℝ => B*x 1*t) hsq]

@[simp] theorem vec3_last (a b c : ℝ) : (![a,b,c]:Fin 3 → ℝ) 2 = c := rfl

def dot3 (x y : Fin 3 → ℝ) : ℝ := ∑ i,x i*y i

theorem source_side2_rayleigh_strict (A H B : ℝ) (hA : 0<A) (hB : 0<B) :
    ∃ x : Fin 3 → ℝ, 0 < dot3 x x ∧
      dot3 x ((M2 A H B).mulVec x) < 8*A * dot3 x x := by
  let c := Real.sqrt (8*A*B)
  let d := 2*A+2*B+4*H-8*A
  have hc : 0<c := Real.sqrt_pos.2 (by positivity)
  let eps := c/(|d|+1)
  have hden : 0 < |d|+1 := by positivity
  have he : 0<eps := div_pos hc hden
  have heq : eps*(|d|+1)=c := (div_mul_cancel₀ c hden.ne')
  have hd : d≤|d| := le_abs_self d
  have hde : d*eps < 2*c := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hd) he.le]
  refine ⟨![1,eps,0],?_,?_⟩
  · norm_num [dot3,sum_fin3]
    positivity
  · rw [M2_apply]
    norm_num [dot3,sum_fin3]
    change (8*A-c*eps)+eps*(-c+(2*A+2*B+4*H)*eps) < 8*A*(1+eps*eps)
    nlinarith [mul_neg_of_neg_of_pos (sub_neg.mpr hde) he]


#print axioms Toric.horizontal_pair
#print axioms Toric.vertical_pair
#print axioms Toric.toggle_column_vertical
#print axioms Toric.fin3_mk2
#print axioms Toric.source_side2_lump
#print axioms Toric.sqrt_ratio
#print axioms Toric.sum_fin3
#print axioms Toric.M2_apply
#print axioms Toric.source_side2_conjugate
#print axioms Toric.vec3_last
#print axioms Toric.source_side2_rayleigh_strict

end Toric
