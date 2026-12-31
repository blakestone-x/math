import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic
namespace Guo
open scoped BigOperators Matrix
abbrev Vec (n : ℕ) := Fin n→ℝ
abbrev Mat (n : ℕ) := Matrix (Fin n) (Fin n) ℝ

structure Amp where
  a : ℝ
  b : ℝ
  c : ℝ
  d : ℝ
  e : ℝ
  f : ℝ
  g : ℝ
  h : ℝ

noncomputable def v1 (p : Amp) : Vec 8 := ![p.a,0,0,p.b,0,p.c,p.d,0]
noncomputable def v2 (p : Amp) : Vec 8 := ![0,p.e,p.f,0,p.g,0,0,p.h]
noncomputable def outer {n : ℕ} (u v : Vec n) : Mat n := fun i j=>u i*v j
noncomputable def R (p : Amp) : Mat 8 := outer (v1 p) (v1 p)+outer (v2 p) (v2 p)

def swapA (i j : Fin 8) : Fin 8 := Fin.ofNat 8 (4*(j.val/4)+i.val%4)
noncomputable def X (p : Amp) : Mat 8 := fun i j=>R p (swapA i j) (swapA j i)
noncomputable def proj010 : Mat 8 := fun i j=>if i=2 ∧ j=2 then 1 else 0
noncomputable def Y (p : Amp) (t : ℝ) : Mat 8 := X p+t • proj010

def oddIdx : Fin 4→Fin 8 := ![1,7,2,4]
def evenIdx : Fin 4→Fin 8 := ![0,6,3,5]
noncomputable def oddBlock (p : Amp) : Mat 4 :=
  !![p.e^2,p.b*p.c,p.e*p.f,p.a*p.c;
     p.b*p.c,p.h^2,p.b*p.d,p.g*p.h;
     p.e*p.f,p.b*p.d,p.f^2,p.a*p.d;
     p.a*p.c,p.g*p.h,p.a*p.d,p.g^2]
noncomputable def evenBlock (p : Amp) : Mat 4 :=
  !![p.a^2,p.f*p.g,p.a*p.b,p.e*p.g;
     p.f*p.g,p.d^2,p.f*p.h,p.c*p.d;
     p.a*p.b,p.f*p.h,p.b^2,p.e*p.h;
     p.e*p.g,p.c*p.d,p.e*p.h,p.c^2]
noncomputable def proj2 : Mat 4 := fun i j=>if i=2 ∧ j=2 then 1 else 0
noncomputable def yOdd (p : Amp) (t : ℝ) : Mat 4 := oddBlock p+t • proj2

theorem source_pt_odd (p : Amp) :
    (X p).submatrix oddIdx oddIdx=oddBlock p := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [X,R,outer,v1,v2,swapA,Fin.ofNat,oddIdx,oddBlock,Matrix.submatrix] <;> ring

theorem source_pt_even (p : Amp) :
    (X p).submatrix evenIdx evenIdx=evenBlock p := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [X,R,outer,v1,v2,swapA,Fin.ofNat,evenIdx,evenBlock,Matrix.submatrix] <;> ring

theorem source_pt_cross_zero (p : Amp) (i j : Fin 4) :
    X p (oddIdx i) (evenIdx j)=0 ∧ X p (evenIdx i) (oddIdx j)=0 := by
  fin_cases i <;> fin_cases j <;> norm_num [X,R,outer,v1,v2,swapA,Fin.ofNat,oddIdx,evenIdx]

theorem source_y_odd (p : Amp) (t : ℝ) :
    (Y p t).submatrix oddIdx oddIdx=yOdd p t := by
  ext i j
  have h := congrArg (fun M : Mat 4=>M i j) (source_pt_odd p)
  change X p (oddIdx i) (oddIdx j)=oddBlock p i j at h
  change X p (oddIdx i) (oddIdx j)+t*proj010 (oddIdx i) (oddIdx j)=oddBlock p i j+t*proj2 i j
  rw [h]
  fin_cases i <;> fin_cases j <;> norm_num [proj010,proj2,oddIdx,Fin.ext_iff]

theorem source_y_even (p : Amp) (t : ℝ) :
    (Y p t).submatrix evenIdx evenIdx=evenBlock p := by
  ext i j
  have h := congrArg (fun M : Mat 4=>M i j) (source_pt_even p)
  change X p (evenIdx i) (evenIdx j)=evenBlock p i j at h
  change X p (evenIdx i) (evenIdx j)+t*proj010 (evenIdx i) (evenIdx j)=evenBlock p i j
  rw [h]
  fin_cases i <;> fin_cases j <;> norm_num [proj010,evenIdx,Fin.ext_iff]

def acIndex (i : Fin 4) (b : Fin 2) : Fin 8 :=
  Fin.ofNat 8 (4*(i.val/2)+2*b.val+i.val%2)
def abIndex (i : Fin 4) (k : Fin 2) : Fin 8 :=
  Fin.ofNat 8 (2*i.val+k.val)
noncomputable def trB (M : Mat 8) : Mat 4 :=
  fun i j=>∑ b : Fin 2,M (acIndex i b) (acIndex j b)
noncomputable def trC (M : Mat 8) : Mat 4 :=
  fun i j=>∑ k : Fin 2,M (abIndex i k) (abIndex j k)
def acEven : Fin 2→Fin 4 := ![0,3]
def acOdd : Fin 2→Fin 4 := ![1,2]

noncomputable def acBlock (p : Amp) : Mat 2 :=
  !![p.a^2+p.f^2,p.b*p.d+p.e*p.g;
     p.b*p.d+p.e*p.g,p.c^2+p.h^2]
noncomputable def acOther (p : Amp) : Mat 2 :=
  !![p.b^2+p.e^2,p.a*p.c+p.f*p.h;
     p.a*p.c+p.f*p.h,p.d^2+p.g^2]

theorem source_ac_block (p : Amp) : (trB (X p)).submatrix acEven acEven=acBlock p := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [trB,acIndex,acEven,Matrix.submatrix,X,R,outer,v1,v2,swapA,Fin.ofNat,acBlock,Fin.sum_univ_two] <;> ring

theorem source_ac_other (p : Amp) : (trB (X p)).submatrix acOdd acOdd=acOther p := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [trB,acIndex,acOdd,Matrix.submatrix,X,R,outer,v1,v2,swapA,Fin.ofNat,acOther,Fin.sum_univ_two] <;> ring

theorem source_ac_cross (p : Amp) (i j : Fin 2) :
    trB (X p) (acEven i) (acOdd j)=0 ∧ trB (X p) (acOdd i) (acEven j)=0 := by
  fin_cases i <;> fin_cases j <;> norm_num [trB,acIndex,acEven,acOdd,X,R,outer,v1,v2,swapA,Fin.ofNat,Fin.sum_univ_two]

noncomputable def dot {n : ℕ} (u v : Vec n) : ℝ := ∑ i,u i*v i
noncomputable def normSq {n : ℕ} (u : Vec n) : ℝ := dot u u
noncomputable def quadratic {n : ℕ} (M : Mat n) (u : Vec n) : ℝ := dot u (M.mulVec u)

theorem outer_mulVec {n : ℕ} (v w u : Vec n) (i : Fin n) :
    (outer v w).mulVec u i=v i*dot w u := by
  unfold Matrix.mulVec dotProduct outer dot
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  ring

theorem source_rank_two_range (p : Amp) (u : Vec 8) (i : Fin 8) :
    (R p).mulVec u i=v1 p i*dot (v1 p) u+v2 p i*dot (v2 p) u := by
  unfold R
  rw [Matrix.add_mulVec]
  exact congrArg₂ (·+·) (outer_mulVec _ _ _ _) (outer_mulVec _ _ _ _)

theorem source_rank_two_psd (p : Amp) (u : Vec 8) :
    quadratic (R p) u=(dot (v1 p) u)^2+(dot (v2 p) u)^2 := by
  change (∑ i,u i*(R p).mulVec u i)=(dot (v1 p) u)^2+(dot (v2 p) u)^2
  simp only [source_rank_two_range,mul_add,Finset.sum_add_distrib]
  have h (v : Vec 8) : (∑ i,u i*(v i*dot v u))=(dot v u)^2 := by
    unfold dot
    rw [pow_two,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [h,h]

end Guo

#print axioms Guo.source_pt_odd
#print axioms Guo.source_pt_even
#print axioms Guo.source_pt_cross_zero
#print axioms Guo.source_y_odd
#print axioms Guo.source_y_even
#print axioms Guo.source_ac_block
#print axioms Guo.source_ac_other
#print axioms Guo.source_ac_cross
#print axioms Guo.outer_mulVec
#print axioms Guo.source_rank_two_range
#print axioms Guo.source_rank_two_psd
