import NamedOrthogonal
open scoped BigOperators
open Finset Matrix
namespace RationalSupport
noncomputable section
set_option linter.unusedSectionVars false
variable {K I:Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Fintype I] [DecidableEq I]
theorem columns_rows_equiv (B:I→I→K) :
    NamedOrthonormal univ B ↔ NamedOrthonormal univ (fun i j=>B j i) := by
  let M : Matrix I I K := B
  have H : NamedOrthonormal univ B ↔ M*Mᵀ=1 := by
    unfold NamedOrthonormal
    constructor
    · intro h
      ext i j
      have he := h i (mem_univ _) j (mem_univ _)
      simp only [Matrix.mul_apply,Matrix.transpose_apply,Matrix.one_apply,M]
      exact he
    · intro h i hi j hj
      have he := congrFun (congrFun h i) j
      simp only [Matrix.mul_apply,Matrix.transpose_apply,Matrix.one_apply] at he
      exact he
  rw [H,mul_eq_one_comm]
  constructor
  · intro h i hi j hj
    have he := congrFun (congrFun h i) j
    simp only [Matrix.mul_apply,Matrix.transpose_apply,Matrix.one_apply] at he
    exact he
  · intro h
    ext i j
    have he := h i (mem_univ _) j (mem_univ _)
    simp only [Matrix.mul_apply,Matrix.transpose_apply,Matrix.one_apply]
    exact he
def PrivateProperty (S:Finset I) (v:I→I→K) : Prop :=
  ∀ i∈S,∀ r:I,∃ k:I,k≠r ∧ v i k≠0 ∧ ∀ j∈S,j≠i→v j k=0
theorem dense_complement_row_nonzero (S:Finset I) (B:I→I→K)
    (hB:NamedOrthonormal univ B) (hp:PrivateProperty S B) (r:I) :
    (fun j:{j:I // j∉S}=>B j.val r)≠0 := by
  classical
  intro H
  have hz : ∀ j:I,j∉S→B j r=0 := fun j hj=>congrFun H ⟨j,hj⟩
  have Hrows := (columns_rows_equiv B).1 hB
  have hnorm : ∑ i:I,B i r*B i r=1 := by simpa [dot,dotProduct] using Hrows r (mem_univ _) r (mem_univ _)
  obtain ⟨i,hi,hir⟩ : ∃ i∈S,B i r≠0 := by
    by_contra! H'
    have hh : ∑ i:I,B i r*B i r=0 := by
      apply sum_eq_zero
      intro i _
      by_cases hi:i∈S
      · simp [H' i hi]
      · simp [hz i hi]
    rw [hh] at hnorm
    exact zero_ne_one hnorm
  obtain ⟨k,hkr,hik,hpriv⟩ := hp i hi r
  have hrow : ∑ j:I,B j r*B j k=0 := by simpa [dot,dotProduct,hkr.symm] using Hrows r (mem_univ _) k (mem_univ _)
  have Hsingle : ∑ j:I,B j r*B j k=B i r*B i k := by
    apply sum_eq_single i
    · intro j hj hji
      by_cases hjS:j∈S
      · simp [hpriv j hjS hji]
      · simp [hz j hjS]
    · simp
  rw [Hsingle] at hrow
  exact (mul_ne_zero hir hik) hrow
theorem extend_dense (S:Finset I) (v:I→I→K) (hv:NamedOrthonormal S v)
    (hp:PrivateProperty S v) :
    ∃ Q:I→I→K, NamedOrthonormal univ Q ∧ (∀ i∈S,Q i=v i) ∧
      ∀ j∉S,∀ r,Q j r≠0 := by
  classical
  obtain ⟨B,hB,hmatch⟩ := extend_orthonormal S v hv
  have hpB : PrivateProperty S B := by
    intro i hi r
    obtain ⟨k,hkr,hik,hpriv⟩ := hp i hi r
    refine ⟨k,hkr,by rwa [hmatch i hi],?_⟩
    intro j hj hji
    rw [hmatch j hj]
    exact hpriv j hj hji
  let R := fun r:I=>fun j:{j:I//j∉S}=>B j.val r
  have hR : ∀ r,R r≠0 := dense_complement_row_nonzero S B hB hpB
  obtain ⟨f,hf,hdense⟩ := dense_ortho_map R hR
  let Q := fun j r:I=>if hj:j∈S then B j r else f (R r) ⟨j,hj⟩
  refine ⟨Q,?_,?_,?_⟩
  · apply (columns_rows_equiv Q).2
    intro r hr s hs
    have H : ∑ j:I,Q j r*Q j s =
        (∑ j∈S,B j r*B j s) + dot (f (R r)) (f (R s)) := by
      rw [←sum_filter_add_sum_filter_not (s:=univ) (p:=fun j=>j∈S)]
      congr 1
      · rw [show (univ.filter (fun j=>j∈S))=S by ext j; simp]
        exact sum_congr rfl (fun j hj=>by simp [Q,hj])
      · unfold dot dotProduct
        rw [sum_subtype (p:=fun j=>j∉S) (univ.filter (fun j=>j∉S)) (by simp) (fun j=>Q j r*Q j s)]
        apply sum_congr rfl
        intro j hj
        simp [Q,j.property]
    have H' : ∑ j:I,B j r*B j s =
        (∑ j∈S,B j r*B j s)+dot (R r) (R s) := by
      rw [←sum_filter_add_sum_filter_not (s:=univ) (p:=fun j=>j∈S)]
      rw [show (univ.filter (fun j=>j∈S))=S by ext j; simp]
      unfold dot dotProduct R
      rw [sum_subtype (p:=fun j=>j∉S) (univ.filter (fun j=>j∉S)) (by simp) (fun j=>B j r*B j s)]
    rw [hf,←H'] at H
    exact H.trans ((columns_rows_equiv B).1 hB r (mem_univ _) s (mem_univ _))
  · intro i hi
    funext r
    simp [Q,hi,hmatch i hi]
  · intro j hj r
    simpa [Q,hj] using hdense r ⟨j,hj⟩
end
end RationalSupport

#print axioms RationalSupport.columns_rows_equiv
#print axioms RationalSupport.PrivateProperty
#print axioms RationalSupport.dense_complement_row_nonzero
#print axioms RationalSupport.extend_dense
