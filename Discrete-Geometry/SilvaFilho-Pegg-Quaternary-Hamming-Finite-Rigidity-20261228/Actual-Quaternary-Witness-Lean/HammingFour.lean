import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic
open Finset
namespace HammingFour
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096
abbrev Vertex := Fin 4 × Fin 4

def signVec (i : Fin 4) : Fin 3→ℤ :=
  fun k => if i.val=0 ∨ i.val=k.val+1 then 1 else -1

def cross (x y : Fin 3→ℤ) : Fin 3→ℤ :=
  fun k => if k.val=0 then x 1*y 2-x 2*y 1
    else if k.val=1 then x 2*y 0-x 0*y 2 else x 0*y 1-x 1*y 0

def coord (v : Vertex) (k : Fin 3) : ℤ×ℤ :=
    if v.1=v.2 then (26*signVec v.1 k,0)
    else (9*(signVec v.1 k+signVec v.2 k),4*cross (signVec v.2) (signVec v.1) k)

def ΔA (a b : Vertex) (k : Fin 3) := (coord a k).1-(coord b k).1
def ΔB (a b : Vertex) (k : Fin 3) := (coord a k).2-(coord b k).2

def U (a b : Vertex) : ℤ := ∑ k, ((ΔA a b k)^2+3*(ΔB a b k)^2)
def V (a b : Vertex) : ℤ := ∑ k, 2*ΔA a b k*ΔB a b k

def adj (a b : Vertex) : Prop := a≠b ∧ (a.1=b.1 ∨ a.2=b.2)
instance (a b : Vertex) : Decidable (adj a b) := by unfold adj; infer_instance

theorem exact_pairs : ∀ a b : Vertex, adj a b ↔ U a b=1800 ∧ V a b=0 := by decide

theorem exact_noncollision : ∀ a b : Vertex, a≠b→ U a b≠0 := by decide

theorem actual_edge_count : ((univ : Finset (Vertex×Vertex)).filter fun p => adj p.1 p.2).card=96 := by decide

theorem actual_nonedge_count : ((univ : Finset (Vertex×Vertex)).filter fun p => p.1≠p.2 ∧ ¬adj p.1 p.2).card=144 := by decide

def evalRad (p : ℤ×ℤ) : ℝ := p.1+p.2*Real.sqrt 3

def point (v : Vertex) (k : Fin 3) : ℝ := evalRad (coord v k)/Real.sqrt 1800

def distSq (a b : Vertex) : ℝ := ∑ k : Fin 3, (point a k-point b k)^2

theorem distSq_formula (a b : Vertex) :
    distSq a b=((U a b:ℝ)+(V a b:ℝ)*Real.sqrt 3)/1800 := by
  unfold distSq U V
  push_cast
  rw [sum_mul,← sum_add_distrib,div_eq_mul_inv,sum_mul]
  apply sum_congr rfl
  intro k hk
  unfold point evalRad ΔA ΔB
  push_cast
  rw [← sub_div,div_pow,Real.sq_sqrt (by norm_num : (0:ℝ)≤1800)]
  rw [← div_eq_mul_inv]
  congr 1
  ring_nf
  rw [Real.sq_sqrt (by norm_num : (0:ℝ)≤3)]
  ring

theorem radical_zero (u v : ℤ) : (u:ℝ)+(v:ℝ)*Real.sqrt 3=0 ↔ u=0 ∧ v=0 := by
  constructor
  · intro h
    by_cases hv : v=0
    · subst v; norm_num at h; exact ⟨h,rfl⟩
    · have hi : Irrational (Real.sqrt 3) := by exact_mod_cast (Nat.Prime.irrational_sqrt (by norm_num : Nat.Prime 3))
      have hvr : (v:ℝ)≠0 := by exact_mod_cast hv
      have he : Real.sqrt 3 = -((u:ℝ)/(v:ℝ)) := by
        rw [← neg_div]
        apply (eq_div_iff hvr).2
        linarith
      exfalso
      apply hi
      refine ⟨-((u:ℚ)/(v:ℚ)),?_⟩
      push_cast
      exact he.symm
  · rintro ⟨rfl,rfl⟩
    simp

theorem exact_unit_distance (a b : Vertex) : distSq a b=1 ↔ adj a b := by
  rw [distSq_formula,exact_pairs]
  constructor
  · intro h
    have h' : ((U a b-1800:ℤ):ℝ)+(V a b:ℝ)*Real.sqrt 3=0 := by push_cast; linarith
    obtain ⟨hu,hv⟩ := (radical_zero _ _).mp h'
    exact ⟨by omega,hv⟩
  · rintro ⟨hu,hv⟩
    rw [hu,hv]
    norm_num

theorem exact_distinct_points : Function.Injective point := by
  intro a b h
  by_contra hn
  have hz : distSq a b=0 := by simp [distSq,congrFun h]
  rw [distSq_formula] at hz
  have hh : (U a b:ℝ)+(V a b:ℝ)*Real.sqrt 3=0 := by linarith
  exact exact_noncollision a b hn ((radical_zero _ _).mp hh).1

def mixA (i j : Fin 4) (k : Fin 3) : ℤ :=
    (coord (i,j) k).1-(coord (i,0) k).1-(coord (0,j) k).1+(coord (0,0) k).1

def mixB (i j : Fin 4) (k : Fin 3) : ℤ :=
    (coord (i,j) k).2-(coord (i,0) k).2-(coord (0,j) k).2+(coord (0,0) k).2

theorem exact_mixed : ∃ i j : Fin 4, ∃ k : Fin 3, mixA i j k≠0 ∨ mixB i j k≠0 := by decide

theorem nonadditive : ¬ ∃ (f g : Fin 4→Fin 3→ℝ), ∀ i j k, point (i,j) k=f i k+g j k := by
  rintro ⟨f,g,h⟩
  obtain ⟨i,j,k,hm⟩ := exact_mixed
  have hh : point (i,j) k-point (i,0) k-point (0,j) k+point (0,0) k=0 := by
    rw [h,h,h,h]
    ring
  have he : ((mixA i j k:ℝ)+(mixB i j k:ℝ)*Real.sqrt 3)/Real.sqrt 1800=0 := by
    unfold point evalRad at hh
    unfold mixA mixB
    push_cast
    linear_combination hh
  have hz : (mixA i j k:ℝ)+(mixB i j k:ℝ)*Real.sqrt 3=0 :=
    (div_eq_zero_iff.mp he).resolve_right (Real.sqrt_ne_zero'.mpr (by norm_num))
  exact hm.elim (fun ha=>ha ((radical_zero _ _).mp hz).1) (fun hb=>hb ((radical_zero _ _).mp hz).2)


def branch (c t : ℝ) (a : Vertex) (k : Fin 3) : ℝ :=
    if a.1=a.2 then 2*(2+c)/3*(signVec a.1 k:ℝ)
    else c*((signVec a.1 k:ℝ)+(signVec a.2 k:ℝ)) +
      t*(cross (signVec a.2) (signVec a.1) k:ℝ)

theorem sum3 (f : Fin 3→ℝ) : (∑ k,f k)=f 0+f 1+f 2 := by
  rw [show (univ : Finset (Fin 3))={0,1,2} by decide]
  simp only [sum_insert (by decide : (0:Fin 3)∉({1,2}:Finset (Fin 3))),
    sum_insert (by decide : (1:Fin 3)∉({2}:Finset (Fin 3))),sum_singleton]
  ring

def coeff0 (a : Vertex) (k : Fin 3) : ℤ := if a.1=a.2 then 4*signVec a.1 k else 0
def coeff1 (a : Vertex) (k : Fin 3) : ℤ := if a.1=a.2 then 2*signVec a.1 k else 3*(signVec a.1 k+signVec a.2 k)
def coeff2 (a : Vertex) (k : Fin 3) : ℤ := if a.1=a.2 then 0 else 3*cross (signVec a.2) (signVec a.1) k

theorem branch_coeff (c t : ℝ) (a : Vertex) (k : Fin 3) :
    branch c t a k=((coeff0 a k:ℝ)+c*(coeff1 a k:ℝ)+t*(coeff2 a k:ℝ))/3 := by
  unfold branch coeff0 coeff1 coeff2
  split <;> simp_all <;> ring

def diff0 (a b : Vertex) (k : Fin 3) := coeff0 a k-coeff0 b k
def diff1 (a b : Vertex) (k : Fin 3) := coeff1 a k-coeff1 b k
def diff2 (a b : Vertex) (k : Fin 3) := coeff2 a k-coeff2 b k
def dotInt (x y : Fin 3→ℤ) : ℤ := ∑ k,x k*y k

theorem edge_poly : ∀ a b : Vertex, adj a b →
    ((dotInt (diff0 a b) (diff0 a b)=48 ∧ dotInt (diff1 a b) (diff1 a b)=24 ∧ dotInt (diff2 a b) (diff2 a b)=72) ∨
    (dotInt (diff0 a b) (diff0 a b)=0 ∧ dotInt (diff1 a b) (diff1 a b)=72 ∧ dotInt (diff2 a b) (diff2 a b)=216)) ∧
    dotInt (diff0 a b) (diff1 a b)=0 ∧ dotInt (diff0 a b) (diff2 a b)=0 ∧ dotInt (diff1 a b) (diff2 a b)=0 := by decide

theorem branch_diff (c t : ℝ) (a b : Vertex) (k : Fin 3) :
    branch c t a k-branch c t b k=((diff0 a b k:ℝ)+c*(diff1 a b k:ℝ)+t*(diff2 a b k:ℝ))/3 := by
  rw [branch_coeff,branch_coeff]
  unfold diff0 diff1 diff2
  push_cast
  ring

theorem branch_energy_poly (c t : ℝ) (a b : Vertex) :
    (∑ k : Fin 3,(branch c t a k-branch c t b k)^2) =
    ((dotInt (diff0 a b) (diff0 a b):ℝ)+c^2*(dotInt (diff1 a b) (diff1 a b):ℝ)+
    t^2*(dotInt (diff2 a b) (diff2 a b):ℝ)+2*c*(dotInt (diff0 a b) (diff1 a b):ℝ)+
    2*t*(dotInt (diff0 a b) (diff2 a b):ℝ)+2*c*t*(dotInt (diff1 a b) (diff2 a b):ℝ))/9 := by
  simp_rw [branch_diff]
  unfold dotInt
  push_cast
  simp_rw [sum3]
  ring

theorem branch_unit_edges (c t : ℝ) (h : c^2+3*t^2=1) (a b : Vertex) (ha : adj a b) :
    (∑ r : Fin 3,(branch c t a r-branch c t b r)^2)=8 := by
  rw [branch_energy_poly]
  obtain ⟨hdiag,h01,h02,h12⟩ := edge_poly a b ha
  rcases hdiag with ⟨h0,h1,h2⟩|⟨h0,h1,h2⟩ <;>
    rw [h0,h1,h2,h01,h02,h12] <;> push_cast <;> nlinarith

theorem branch_base (a : Vertex) (k : Fin 3) :
    branch 1 0 a k=(signVec a.1 k:ℝ)+(signVec a.2 k:ℝ) := by
  unfold branch
  split
  · simp_all
    ring
  · simp

theorem branch_witness (a : Vertex) (k : Fin 3) :
    15*branch (3/5) (4*Real.sqrt 3/15) a k=evalRad (coord a k) := by
  rcases a with ⟨i,j⟩
  unfold branch coord evalRad
  split <;> simp_all <;> ring

theorem branch_real_angle (θ : ℝ) (a b : Vertex) (ha : adj a b) :
    (∑ r : Fin 3,((branch (Real.cos θ) (Real.sin θ/Real.sqrt 3) a r)/Real.sqrt 8-
      (branch (Real.cos θ) (Real.sin θ/Real.sqrt 3) b r)/Real.sqrt 8)^2)=1 := by
  have h : (Real.cos θ)^2+3*(Real.sin θ/Real.sqrt 3)^2=1 := by
    rw [div_pow,Real.sq_sqrt (by norm_num : (0:ℝ)≤3)]
    linarith [Real.sin_sq_add_cos_sq θ]
  simp_rw [← sub_div,div_pow,Real.sq_sqrt (by norm_num : (0:ℝ)≤8),div_eq_mul_inv]
  have hv := branch_unit_edges _ _ h a b ha
  simp only [div_eq_mul_inv] at hv
  rw [← sum_mul,hv]
  norm_num


def branchMix (c t : ℝ) (i j : Fin 4) (k : Fin 3) :=
    branch c t (i,j) k-branch c t (i,0) k-branch c t (0,j) k+branch c t (0,0) k

theorem branch_mixed_antisym (c t : ℝ) :
    branchMix c t 1 2 0-branchMix c t 2 1 0= -8*t := by
  norm_num [branchMix,branch,signVec,cross,Fin.ext_iff]
  ring

theorem branch_nonadditive (c t : ℝ) (ht : t≠0) :
    ¬ ∃ (f g : Fin 4→Fin 3→ℝ), ∀ i j k, branch c t (i,j) k=f i k+g j k := by
  rintro ⟨f,g,h⟩
  have hm (i j : Fin 4) (k : Fin 3) : branchMix c t i j k=0 := by
    unfold branchMix
    rw [h,h,h,h]
    ring
  have hh := branch_mixed_antisym c t
  rw [hm,hm] at hh
  exact ht (by linarith)


def anglePoint (θ : ℝ) (a : Vertex) (k : Fin 3) : ℝ :=
    branch (Real.cos θ) (Real.sin θ/Real.sqrt 3) a k/Real.sqrt 8

theorem anglePoint_zero (a : Vertex) (k : Fin 3) :
    anglePoint 0 a k=((signVec a.1 k:ℝ)+(signVec a.2 k:ℝ))/Real.sqrt 8 := by
  simp [anglePoint,branch_base]

theorem anglePoint_continuous (a : Vertex) (k : Fin 3) :
    Continuous (fun θ : ℝ => anglePoint θ a k) := by
  unfold anglePoint branch
  split <;> fun_prop

theorem anglePoint_nonadditive (θ : ℝ) (h : Real.sin θ≠0) :
    ¬ ∃ (f g : Fin 4→Fin 3→ℝ), ∀ i j k, anglePoint θ (i,j) k=f i k+g j k := by
  rintro ⟨f,g,hfg⟩
  have hs : Real.sqrt 3≠0 := Real.sqrt_ne_zero'.mpr (by norm_num)
  apply branch_nonadditive (Real.cos θ) (Real.sin θ/Real.sqrt 3) (div_ne_zero h hs)
  refine ⟨fun i k=>Real.sqrt 8*f i k,fun j k=>Real.sqrt 8*g j k,?_⟩
  intro i j k
  have hh := hfg i j k
  unfold anglePoint at hh
  have he := (div_eq_iff (Real.sqrt_ne_zero'.mpr (by norm_num : (0:ℝ)<8))).mp hh
  rw [he]
  ring

theorem normalized_witness_branch (a : Vertex) (k : Fin 3) :
    branch (3/5) (4*Real.sqrt 3/15) a k/Real.sqrt 8=point a k := by
  have hs : Real.sqrt 1800=15*Real.sqrt 8 := by
    rw [show (1800:ℝ)=225*8 by norm_num,Real.sqrt_mul (by norm_num : (0:ℝ)≤225)]
    norm_num
  unfold point
  rw [hs,← branch_witness]
  field_simp [Real.sqrt_ne_zero'.mpr (by norm_num : (0:ℝ)<8)]

end
end HammingFour

#print axioms HammingFour.exact_pairs
#print axioms HammingFour.exact_noncollision
#print axioms HammingFour.actual_edge_count
#print axioms HammingFour.actual_nonedge_count
#print axioms HammingFour.distSq_formula
#print axioms HammingFour.radical_zero
#print axioms HammingFour.exact_unit_distance
#print axioms HammingFour.exact_distinct_points
#print axioms HammingFour.exact_mixed
#print axioms HammingFour.nonadditive
#print axioms HammingFour.sum3
#print axioms HammingFour.branch_coeff
#print axioms HammingFour.edge_poly
#print axioms HammingFour.branch_diff
#print axioms HammingFour.branch_energy_poly
#print axioms HammingFour.branch_unit_edges
#print axioms HammingFour.branch_base
#print axioms HammingFour.branch_witness
#print axioms HammingFour.branch_real_angle
#print axioms HammingFour.branch_mixed_antisym
#print axioms HammingFour.branch_nonadditive
#print axioms HammingFour.anglePoint_zero
#print axioms HammingFour.anglePoint_continuous
#print axioms HammingFour.anglePoint_nonadditive
#print axioms HammingFour.normalized_witness_branch
