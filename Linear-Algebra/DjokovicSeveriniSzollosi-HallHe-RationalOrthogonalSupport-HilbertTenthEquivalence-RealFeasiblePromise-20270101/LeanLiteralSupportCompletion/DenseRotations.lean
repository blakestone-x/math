import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Tactic
open scoped BigOperators
open Finset Polynomial
namespace RationalSupport
set_option linter.unusedSectionVars false
noncomputable section
variable {K I A : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Fintype I] [DecidableEq I]
def dot (x y:I→K) : K := x ⬝ᵥ y
def e (i:I) : I→K := Pi.single i 1
def OrthoMap (f:(I→K)→(I→K)) : Prop := ∀ x y,dot (f x) (f y)=dot x y
theorem dot_nonneg (x:I→K) : 0≤dot x x := by
  unfold dot dotProduct
  exact sum_nonneg fun i _=>mul_self_nonneg _
theorem dot_self_zero (x:I→K) : dot x x=0↔x=0 := dotProduct_self_eq_zero
theorem dot_pos (x:I→K) (hx:x≠0) : 0<dot x x := lt_of_le_of_ne (dot_nonneg x) (Ne.symm ((dot_self_zero x).not.2 hx))
theorem dot_e_right (x:I→K) (i:I) : dot x (e i)=x i := by simp [dot,e]
theorem dot_e_left (x:I→K) (i:I) : dot (e i) x=x i := by simp [dot,e]
def rotate (j k:I) (t:K) (x:I→K) : I→K :=
  fun i=>if i=j then ((1-t^2)*x j-2*t*x k)/(1+t^2)
    else if i=k then (2*t*x j+(1-t^2)*x k)/(1+t^2)
    else x i
theorem rotate_j (j k:I) (t:K) (x:I→K) :
    rotate j k t x j=((1-t^2)*x j-2*t*x k)/(1+t^2) := by simp [rotate]
theorem rotate_k (j k:I) (h:j≠k) (t:K) (x:I→K) :
    rotate j k t x k=(2*t*x j+(1-t^2)*x k)/(1+t^2) := by simp [rotate,h.symm]
theorem rotate_other (j k i:I) (hj:i≠j) (hk:i≠k) (t:K) (x:I→K) :
    rotate j k t x i=x i := by simp [rotate,hj,hk]
theorem rotate_dot (j k:I) (h:j≠k) (t:K) : OrthoMap (rotate j k t : (I→K)→I→K) := by
  intro x y
  have hd : 1+t^2≠0 := by positivity
  have H : ∀ u v:I→K, dot u v =
      (∑ i∈(univ.erase j).erase k,u i*v i)+u k*v k+u j*v j := by
    intro u v
    unfold dot dotProduct
    rw [sum_erase_add _ _ (mem_erase.2 ⟨h.symm,mem_univ _⟩),sum_erase_add _ _ (mem_univ _)]
  rw [H,H,rotate_j,rotate_k j k h,rotate_j,rotate_k j k h]
  have he : (∑ i∈(univ.erase j).erase k, rotate j k t x i*rotate j k t y i) =
      ∑ i∈(univ.erase j).erase k,x i*y i := by
    apply sum_congr rfl
    intro i hi
    have hik := (mem_erase.1 hi).1
    have hij := (mem_erase.1 (mem_erase.1 hi).2).1
    rw [rotate_other j k i hij hik,rotate_other j k i hij hik]
  rw [he]
  field_simp
  ring
def numerator (j k:I) (x:I→K) (i:I) : K[X] :=
  if i=j then (1-X^2)*C (x j)-C 2*X*C (x k)
  else if i=k then C 2*X*C (x j)+(1-X^2)*C (x k)
  else C (x i)
theorem numerator_eval_zero (j k:I) (x:I→K) (i:I) :
    (numerator j k x i).eval 0=x i := by
  unfold numerator
  split_ifs with h h' <;> simp_all
theorem numerator_ne_zero_of_nonzero (j k:I) (x:I→K) (i:I) (h:x i≠0) :
    numerator j k x i≠0 := by
  intro H
  have := numerator_eval_zero j k x i
  rw [H,eval_zero] at this
  exact h this.symm
theorem numerator_new_nonzero (j k:I) (x:I→K) (h0:x j=0) (hk:x k≠0) :
    numerator j k x j≠0 := by
  intro H
  have H' := congrArg (fun p:K[X]=>p.eval 1) H
  norm_num [numerator,h0] at H'
  exact hk H'
theorem rotate_nonzero_of_eval (j k:I) (x:I→K) (i:I) (t:K)
    (h:(numerator j k x i).eval t≠0) : rotate j k t x i≠0 := by
  unfold numerator at h
  unfold rotate
  split_ifs at h ⊢ <;> simp_all [show 1+t^2≠0 by positivity]
theorem finite_polynomial_avoidance (P:Finset K[X]) (h:∀ p∈P,p≠0) :
    ∃ t:K,∀ p∈P,p.eval t≠0 := by
  classical
  let Z := P.biUnion (fun p=>p.roots.toFinset)
  obtain ⟨t,ht⟩ := Infinite.exists_notMem_finset Z
  refine ⟨t,?_⟩
  intro p hp H
  have hroot : t∈p.roots := (mem_roots (h p hp)).2 H
  exact ht (mem_biUnion.2 ⟨p,hp,Multiset.mem_toFinset.2 hroot⟩)
def zeroCells [Fintype A] (v:A→I→K) : Finset (A×I) :=
  univ.filter (fun p=>v p.1 p.2=0)
theorem dense_step [Fintype A] [DecidableEq A] (v:A→I→K) (hv:∀ a,v a≠0)
    (hn:(zeroCells v).Nonempty) :
    ∃ f:(I→K)→I→K, OrthoMap f ∧
      (zeroCells (fun a=>f (v a))).card<(zeroCells v).card := by
  classical
  obtain ⟨⟨a,j⟩,haj⟩ := hn
  have hz : v a j=0 := (mem_filter.1 haj).2
  obtain ⟨k,hk⟩ : ∃ k,v a k≠0 := by
    by_contra! H
    exact hv a (funext H)
  have hjk:j≠k := by intro H; exact hk (H ▸ hz)
  let P := (univ.filter (fun p:A×I=>v p.1 p.2≠0)).image (fun p=>numerator j k (v p.1) p.2)
     ∪ {numerator j k (v a) j}
  have hP : ∀ p∈P,p≠0 := by
    intro p hp
    rcases mem_union.1 hp with H|H
    · obtain ⟨⟨b,i⟩,hbi,rfl⟩ := mem_image.1 H
      exact numerator_ne_zero_of_nonzero j k (v b) i (mem_filter.1 hbi).2
    · rw [mem_singleton.1 H]
      exact numerator_new_nonzero j k (v a) hz hk
  obtain ⟨t,ht⟩ := finite_polynomial_avoidance P hP
  let f := rotate j k t
  refine ⟨f,rotate_dot j k hjk t,card_lt_card ?_⟩
  apply ssubset_of_subset_of_ne
  · intro p hp
    have hp0 : f (v p.1) p.2=0 := (mem_filter.1 hp).2
    apply mem_filter.2
    refine ⟨mem_univ _,?_⟩
    by_contra! H
    have hp' : numerator j k (v p.1) p.2∈P := mem_union_left _ (mem_image.2 ⟨p,mem_filter.2 ⟨mem_univ _,H⟩,rfl⟩)
    exact rotate_nonzero_of_eval j k (v p.1) p.2 t (ht _ hp') hp0
  · intro H
    have hNew : (a,j)∈zeroCells (fun b=>f (v b)) := H.symm ▸ haj
    have hpol : numerator j k (v a) j∈P := mem_union_right _ (mem_singleton_self _)
    exact rotate_nonzero_of_eval j k (v a) j t (ht _ hpol) (mem_filter.1 hNew).2
theorem dense_ortho_map [Fintype A] [DecidableEq A] (v:A→I→K) (hv:∀ a,v a≠0) :
    ∃ f:(I→K)→I→K, OrthoMap f ∧ ∀ a i,f (v a) i≠0 := by
  classical
  let P := fun n:ℕ=>∀ v:A→I→K, (∀ a,v a≠0) → (zeroCells v).card=n →
    ∃ f:(I→K)→I→K, OrthoMap f ∧ ∀ a i,f (v a) i≠0
  have H : ∀ n,P n := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro v hv hc
      by_cases hn:(zeroCells v).Nonempty
      · obtain ⟨f,hf,hlt⟩ := dense_step v hv hn
        have hnv : ∀ a,f (v a)≠0 := by
          intro a H
          have he := hf (v a) (v a)
          rw [H] at he
          have hz : dot (0:I→K) 0=0 := by simp [dot]
          exact hv a ((dot_self_zero _).1 (he.symm.trans hz))
        obtain ⟨g,hg,hDense⟩ := ih _ (by omega : (zeroCells (fun a=>f (v a))).card<n) _ hnv rfl
        exact ⟨g∘f,fun x y=>(hg (f x) (f y)).trans (hf x y),hDense⟩
      · refine ⟨id,fun x y=>rfl,?_⟩
        intro a i H
        exact hn ⟨(a,i),mem_filter.2 ⟨mem_univ _,H⟩⟩
  exact H _ v hv rfl
end
end RationalSupport

#print axioms RationalSupport.dot
#print axioms RationalSupport.e
#print axioms RationalSupport.OrthoMap
#print axioms RationalSupport.dot_nonneg
#print axioms RationalSupport.dot_self_zero
#print axioms RationalSupport.dot_pos
#print axioms RationalSupport.dot_e_right
#print axioms RationalSupport.dot_e_left
#print axioms RationalSupport.rotate
#print axioms RationalSupport.rotate_j
#print axioms RationalSupport.rotate_k
#print axioms RationalSupport.rotate_other
#print axioms RationalSupport.rotate_dot
#print axioms RationalSupport.numerator
#print axioms RationalSupport.numerator_eval_zero
#print axioms RationalSupport.numerator_ne_zero_of_nonzero
#print axioms RationalSupport.numerator_new_nonzero
#print axioms RationalSupport.rotate_nonzero_of_eval
#print axioms RationalSupport.finite_polynomial_avoidance
#print axioms RationalSupport.zeroCells
#print axioms RationalSupport.dense_step
#print axioms RationalSupport.dense_ortho_map
