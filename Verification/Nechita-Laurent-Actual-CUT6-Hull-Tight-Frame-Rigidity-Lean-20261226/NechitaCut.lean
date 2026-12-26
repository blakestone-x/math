import NechitaRigidity
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
open scoped BigOperators

namespace NechitaCut
open NechitaRigidity
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
abbrev L := Fin 3 ⊕ Fin 3
abbrev Mat := L→L→ℝ
def pair (a b : Fin 3→ℝ) (i : L) : ℝ := i.elim a b
def vec (s : ℝ) (v : Fin 3→Vec) (i : L) : Vec := i.elim (tri s) v
def Gram (s : ℝ) (v : Fin 3→Vec) : Mat := fun i j => dot (vec s v i) (vec s v j)
def Cont (s : ℝ) (v : Fin 3→Vec) : Mat := fun i j => ((if i=j then 1 else 0)+2*Gram s v i j)/3
def Vertex (a b : Fin 3→ℝ) : Mat := fun i j=>pair a b i*pair a b j
def FacetEval (c d : Fin 3→ℝ) (A : Mat) : ℝ := ∑ i,∑ j,pair c d i*pair c d j*A i j
def Obj (s : ℝ) (v : Fin 3→Vec) (A : Mat) : ℝ := ∑ i,∑ j,Gram s v i j*A i j
def Ray (C V : Mat) (t : ℝ) : Mat := fun i j=>C i j+t*(C i j-V i j)
def DiagOne (A : Mat) : Prop := ∀ i,A i i=1
def Symmetric (A : Mat) : Prop := ∀ i j,A i j=A j i

def cutSign (e : Bool) : ℝ := if e then 1 else -1
abbrev CutSign := (Fin 3→Bool) × (Fin 3→Bool)
def cutVertex (e : CutSign) : Mat := Vertex (fun j=>cutSign (e.1 j)) (fun j=>cutSign (e.2 j))
def CutHull (A : Mat) : Prop := ∃ w : CutSign→ℝ,
  (∀ e,0≤w e) ∧ (∑ e,w e)=1 ∧ ∀ i j,A i j=∑ e,w e*cutVertex e i j

/-- Exact typed form of the credited finite facet description, restricted to
the needed implication into the convex hull of all 64 sign outer products. -/
def CompleteFacets {F : Type*} (c d : F→Fin 3→ℝ) : Prop :=
  ∀ A : Mat, Symmetric A→DiagOne A→(∀ p,1≤FacetEval (c p) (d p) A)→CutHull A

theorem cutSign_valid (e : Fin 3→Bool) : AllSigns (fun j=>cutSign (e j)) := by
  intro j
  cases h : e j <;> simp [cutSign,h]

theorem pair_square (a b : Fin 3→ℝ) (ha : AllSigns a) (hb : AllSigns b) :
    ∀ i : L,(pair a b i)^2=1 := by
  intro i
  cases i with
  | inl j => exact allSigns_square a ha j
  | inr j => exact allSigns_square b hb j

theorem vertex_diag (a b : Fin 3→ℝ) (ha : AllSigns a) (hb : AllSigns b) : DiagOne (Vertex a b) := by
  intro i
  simpa [Vertex,pow_two] using pair_square a b ha hb i

theorem vertex_sym (a b : Fin 3→ℝ) : Symmetric (Vertex a b) := by
  intro i j
  simp [Vertex,mul_comm]

theorem cont_sym (s : ℝ) (v : Fin 3→Vec) : Symmetric (Cont s v) := by
  intro i j
  simp [Cont,Gram,dot,eq_comm,mul_comm]

theorem cont_diag (s : ℝ) (v : Fin 3→Vec) (hs : s^2=3) (hu : ∀ j,normSq (v j)=1) :
    DiagOne (Cont s v) := by
  intro i
  have ht : ∀ j,normSq (tri s j)=1 := by
    intro j
    fin_cases j <;> simp [normSq,tri,Fin.sum_univ_three] <;> nlinarith only [hs]
  have hg : Gram s v i i=1 := by
    cases i with
    | inl j => simpa [Gram,vec,dot,normSq,pow_two] using ht j
    | inr j => simpa [Gram,vec,dot,normSq,pow_two] using hu j
  simp [Cont,hg]
  norm_num

theorem ray_sym (C V : Mat) (t : ℝ) (hc : Symmetric C) (hv : Symmetric V) : Symmetric (Ray C V t) := by
  intro i j
  simp [Ray,hc i j,hv i j]

theorem ray_diag (C V : Mat) (t : ℝ) (hc : DiagOne C) (hv : DiagOne V) : DiagOne (Ray C V t) := by
  intro i
  simp [Ray,hc i,hv i]

theorem facet_ray (c d : Fin 3→ℝ) (C V : Mat) (t : ℝ) :
    FacetEval c d (Ray C V t)=FacetEval c d C+t*(FacetEval c d C-FacetEval c d V) := by
  simp only [FacetEval,Ray,Finset.mul_sum,←Finset.sum_sub_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro i hi
  apply Finset.sum_congr rfl; intro j hj
  ring

theorem obj_ray (s : ℝ) (v : Fin 3→Vec) (C V : Mat) (t : ℝ) :
    Obj s v (Ray C V t)=Obj s v C+t*(Obj s v C-Obj s v V) := by
  simp only [Obj,Ray,Finset.mul_sum,←Finset.sum_sub_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro i hi
  apply Finset.sum_congr rfl; intro j hj
  ring

theorem pair_sum (a b : Fin 3→ℝ) : ∑ i : L,pair a b i=(∑ j,a j)+(∑ j,b j) := by
  simp [Fintype.sum_sum_type,pair]

theorem facet_vertex (a b c d : Fin 3→ℝ) :
    FacetEval c d (Vertex a b)=vertexFacet a b c d := by
  have he : ∀ i : L, pair c d i*pair a b i=pair (fun j=>c j*a j) (fun j=>d j*b j) i := by
    intro i; cases i <;> rfl
  simp only [FacetEval,Vertex,vertexFacet,pow_two,Finset.sum_mul,Finset.mul_sum,←pair_sum (fun j=>c j*a j) (fun j=>d j*b j),←he]
  apply Finset.sum_congr rfl; intro i hi
  apply Finset.sum_congr rfl; intro j hj
  ring

theorem vec_sum (s : ℝ) (v : Fin 3→Vec) (a b : Fin 3→ℝ) (k : Fin 3) :
    ∑ i : L,pair a b i*vec s v i k=signedSum s v a b k := by
  simp [Fintype.sum_sum_type,pair,vec,signedSum]

theorem obj_vertex (s : ℝ) (v : Fin 3→Vec) (a b : Fin 3→ℝ) :
    Obj s v (Vertex a b)=normSq (signedSum s v a b) := by
  simp only [Obj,Gram,dot,Vertex,normSq,←vec_sum s v a b,pow_two,Finset.sum_mul,Finset.mul_sum]
  conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro k hk
  apply Finset.sum_congr rfl; intro i hi
  apply Finset.sum_congr rfl; intro j hj
  ring

theorem facet_gram (s : ℝ) (v : Fin 3→Vec) (c d : Fin 3→ℝ) :
    FacetEval c d (Gram s v)=normSq (signedSum s v c d) := by
  have he : FacetEval c d (Gram s v)=Obj s v (Vertex c d) := by
    simp only [FacetEval,Obj,Vertex]
    apply Finset.sum_congr rfl; intro i hi
    apply Finset.sum_congr rfl; intro j hj
    ring
  rw [he,obj_vertex]

theorem facet_cont (s : ℝ) (v : Fin 3→Vec) (c d : Fin 3→ℝ) :
    FacetEval c d (Cont s v)=contractedFacet s v c d := by
  have hG := facet_gram s v c d
  have hD : (∑ i : L,∑ j : L,pair c d i*pair c d j*(if i=j then 1 else 0))=coeffNorm c d := by
    simp only [mul_ite,mul_one,mul_zero,Finset.sum_ite_eq',Finset.mem_univ,if_true]
    simp [Fintype.sum_sum_type,pair,coeffNorm,pow_two]
  simp only [FacetEval,Cont,contractedFacet]
  calc
    _ = ((∑ i : L,∑ j : L,pair c d i*pair c d j*(if i=j then 1 else 0))+
          2*FacetEval c d (Gram s v))/3 := by
      simp only [FacetEval,div_eq_mul_inv,Finset.sum_mul,Finset.mul_sum,←Finset.sum_add_distrib]
      apply Finset.sum_congr rfl; intro i hi
      apply Finset.sum_congr rfl; intro j hj
      ring
    _ = _ := by rw [hD,hG]

theorem cut_obj_bound (s : ℝ) (v : Fin 3→Vec) (A : Mat) (hA : CutHull A) (hm : MaximumBound s v) :
    Obj s v A≤10 := by
  obtain ⟨w,hw,hws,hAe⟩ := hA
  have he : Obj s v A=∑ e,w e*Obj s v (cutVertex e) := by
    simp only [Obj,hAe,Finset.mul_sum]
    conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro e he
    apply Finset.sum_congr rfl; intro i hi
    apply Finset.sum_congr rfl; intro j hj
    ring
  rw [he]
  calc
    _ ≤ ∑ e,w e*10 := by
      apply Finset.sum_le_sum
      intro e he
      apply mul_le_mul_of_nonneg_left _ (hw e)
      rw [cutVertex,obj_vertex]
      exact hm _ _ (cutSign_valid e.1) (cutSign_valid e.2)
    _ = 10 := by rw [←Finset.sum_mul,hws,one_mul]

theorem credited_ray_from_cut_hull {F : Type*} (s : ℝ) (v : Fin 3→Vec) (c d : F→Fin 3→ℝ)
    (hcomplete : CompleteFacets c d) (hs : s^2=3) (hu : ∀ j,normSq (v j)=1)
    (hobj : Obj s v (Cont s v)=10) (hm : MaximumBound s v) :
    CreditedCutRay s v c d := by
  intro a b ha hb t ht h
  let A := Ray (Cont s v) (Vertex a b) t
  have hA : CutHull A := hcomplete A
    (ray_sym _ _ _ (cont_sym s v) (vertex_sym a b))
    (ray_diag _ _ _ (cont_diag s v hs hu) (vertex_diag a b ha hb))
    (by intro p; dsimp [A]; rw [facet_ray,facet_cont,facet_vertex]; exact h p)
  have he := cut_obj_bound s v A hA hm
  dsimp [A] at he
  rw [obj_ray,hobj,obj_vertex] at he
  exact he


def FullTight (s : ℝ) (v : Fin 3→Vec) : Prop :=
  ∀ k l : Fin 3, (∑ i : L, vec s v i k*vec s v i l)=(if k=l then 2 else 0)

theorem gram_diag (s : ℝ) (v : Fin 3→Vec) (hs : s^2=3) (hu : ∀ j,normSq (v j)=1) :
    ∀ i : L, Gram s v i i=1 := by
  intro i
  have h := cont_diag s v hs hu i
  unfold Cont at h
  simp at h
  linarith only [h]

theorem gram_square_sum (s : ℝ) (v : Fin 3→Vec) (ht : FullTight s v) :
    (∑ i : L,∑ j : L,(Gram s v i j)^2)=12 := by
  have he : (∑ i : L,∑ j : L,(Gram s v i j)^2)=
      ∑ k : Fin 3,∑ l : Fin 3, (∑ i : L,vec s v i k*vec s v i l)^2 := by
    simp only [Gram,dot,pow_two,Finset.sum_mul,Finset.mul_sum]
    conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro k hk
    conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro l hl
    apply Finset.sum_congr rfl; intro i hi
    apply Finset.sum_congr rfl; intro j hj
    ring
  rw [he]
  unfold FullTight at ht
  simp [ht] <;> norm_num

theorem cont_obj_tight (s : ℝ) (v : Fin 3→Vec) (hs : s^2=3)
    (hu : ∀ j,normSq (v j)=1) (ht : FullTight s v) : Obj s v (Cont s v)=10 := by
  have hD : (∑ i : L,∑ j : L, Gram s v i j*(if i=j then 1 else 0))=6 := by
    simp [mul_ite,gram_diag s v hs hu]
  have hS := gram_square_sum s v ht
  calc
    _ = ((∑ i : L,∑ j : L,Gram s v i j*(if i=j then 1 else 0))+
        2*(∑ i : L,∑ j : L,(Gram s v i j)^2))/3 := by
      simp only [Obj,Cont,div_eq_mul_inv,Finset.sum_mul,Finset.mul_sum,←Finset.sum_add_distrib]
      apply Finset.sum_congr rfl; intro i hi
      apply Finset.sum_congr rfl; intro j hj
      ring
    _ = _ := by rw [hD,hS]; norm_num

theorem complement_from_tight (s : ℝ) (v : Fin 3→Vec) (hs : s^2=3) (h : FullTight s v) :
    ComplementTight v := by
  have h0 := h 0 0
  have h1 := h 1 1
  have h2 := h 2 2
  have hxy := h 0 1
  simp [Fintype.sum_sum_type,vec,tri,Fin.sum_univ_three] at h0 h1 h2 hxy
  simp only [ComplementTight,Fin.sum_univ_three]
  exact ⟨by nlinarith only [h0],by nlinarith only [h1,hs],by nlinarith only [h2],by nlinarith only [hxy]⟩

theorem actual_tight_cut_hull_rigidity {F : Type*} [Fintype F] (s : ℝ) (v : Fin 3→Vec)
    (c d : F→Fin 3→ℝ) (hfacet : FacetTypes c d) (hcomplete : CompleteFacets c d)
    (hs : s^2=3) (hspos : 0<s) (hu : ∀ j,normSq (v j)=1) (ht : FullTight s v) (hm : MaximumBound s v) :
    ∃ q : Fin 3→Fin 6, Function.Injective q ∧
      ((∀ j,(q j).val<3) ∨ (∀ j,3≤(q j).val)) ∧
      ∀ j, orientSign v j*v j 0=(cx (q j):ℝ)/2 ∧
        orientSign v j*v j 1=(cy (q j):ℝ)/(2*s) ∧
        orientSign v j*v j 2=Real.sqrt (2/3) :=
  actual_unoriented_credited_cut_rigidity s v c d hfacet
    (credited_ray_from_cut_hull s v c d hcomplete hs hu (cont_obj_tight s v hs hu ht) hm)
    hs hspos hu (complement_from_tight s v hs ht) hm


end
end NechitaCut
