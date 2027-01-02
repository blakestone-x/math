import PairAverage
open scoped BigOperators
namespace CaputoPair
open CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A]
noncomputable def crossSum (f : A→A→ℝ) (I J : Finset A) : ℝ := ∑ x∈I,∑ y∈J,f x y
omit [Fintype A] [DecidableEq A] in
theorem cross_comm {f : A→A→ℝ} (hs : ∀ x y,f x y=f y x) (I J : Finset A) :
    crossSum f I J=crossSum f J I := by
  unfold crossSum
  rw [Finset.sum_comm]
  simp_rw [hs]
omit [Fintype A] in
theorem cross_union_left (f : A→A→ℝ) (I J T : Finset A) (h : Disjoint I J) :
    crossSum f (I∪J) T=crossSum f I T+crossSum f J T := by
  unfold crossSum
  rw [Finset.sum_union h]
omit [Fintype A] in
theorem cross_union_right (f : A→A→ℝ) (T I J : Finset A) (h : Disjoint I J) :
    crossSum f T (I∪J)=crossSum f T I+crossSum f T J := by
  unfold crossSum
  simp_rw [Finset.sum_union h,Finset.sum_add_distrib]
omit [Fintype A] in
theorem pairSum_union {f : A→A→ℝ} (hs : ∀ x y,f x y=f y x)
    (I J : Finset A) (h : Disjoint I J) :
    pairSum f (I∪J)=pairSum f I+pairSum f J+2*crossSum f I J := by
  change crossSum f (I∪J) (I∪J)=crossSum f I I+crossSum f J J+2*crossSum f I J
  rw [cross_union_left _ _ _ _ h,cross_union_right _ _ _ _ h,cross_union_right _ _ _ _ h,cross_comm hs J I]
  ring
omit [Fintype A] in
theorem cross_row_sub {f : A→A→ℝ} (hs : ∀ x y,f x y=f y x) {I T : Finset A} (hI : I⊆T) :
    2*crossSum f I T=pairSum f T+pairSum f I-pairSum f (T\I) := by
  have hdis : Disjoint I (T\I) := Finset.disjoint_left.mpr (fun x hx hy=>(Finset.mem_sdiff.mp hy).2 hx)
  have hu : I∪(T\I)=T := Finset.union_sdiff_of_subset hI
  have h1 := pairSum_union hs I (T\I) hdis
  rw [hu] at h1
  have h2 := cross_union_right f I I (T\I) hdis
  rw [hu] at h2
  change crossSum f I T=pairSum f I+crossSum f I (T\I) at h2
  linarith
theorem pairSum_fixed (E I : Finset A) (f : A→A→ℝ) (hI : I⊆Eᶜ) :
    pairSum (pairAverage E f) I=pairSum f I := by
  unfold pairSum
  apply Finset.sum_congr rfl
  intro x hx
  apply Finset.sum_congr rfl
  intro y hy
  exact pairAverage_fixed E f (Finset.mem_compl.mp (hI hx)) (Finset.mem_compl.mp (hI hy))
theorem cross_projected (E I J : Finset A) {f : A→A→ℝ} (hf : Harmonic f)
    (hI : I⊆Eᶜ) (hJ : J⊆E) :
    crossSum (pairAverage E f) I J=-(J.card:ℝ)/(E.card:ℝ)*crossSum f I Eᶜ := by
  unfold crossSum
  calc
    _ = ∑ x∈I,∑ _y∈J,-(∑ z∈Eᶜ,f x z)/(E.card:ℝ) := by
      apply Finset.sum_congr rfl
      intro x hx
      apply Finset.sum_congr rfl
      intro y hy
      exact pairAverage_cross E hf (Finset.mem_compl.mp (hI hx)) (hJ hy)
    _ = _ := by
      calc
        _ = ∑ x∈I,-(J.card:ℝ)/(E.card:ℝ)*(∑ z∈Eᶜ,f x z) := by
          apply Finset.sum_congr rfl
          intro x hx
          simp only [Finset.sum_const,nsmul_eq_mul]
          ring
        _ = _ := by rw [Finset.mul_sum]
theorem pairSum_inside_projected (E J : Finset A) {f : A→A→ℝ} (hf : Harmonic f) (hJ : J⊆E)
    (_hm : 2≤E.card) :
    pairSum (pairAverage E f) J=((J.card:ℝ)*((J.card:ℝ)-1))/((E.card:ℝ)*((E.card:ℝ)-1))*pairSum f Eᶜ := by
  let F := pairAverage E f
  have hF := pairAverage_harmonic E hf
  by_cases hj : J.Nonempty
  · have hsum (x : A) (hx : x∈J) :
        (∑ y∈J,F x y)=((J.card:ℝ)-1)*(pairSum f Eᶜ/((E.card:ℝ)*((E.card:ℝ)-1))) := by
      have hsum : (∑ y∈J,F x y)=F x x+∑ y∈J.erase x,F x y := by
        rw [←Finset.sum_insert (Finset.notMem_erase _ _),Finset.insert_erase hx]
      rw [hsum,show F x x=0 from hF.2.1 x,zero_add]
      calc
        _ = ∑ _y∈J.erase x,pairSum f Eᶜ/((E.card:ℝ)*((E.card:ℝ)-1)) := by
          apply Finset.sum_congr rfl
          intro y hy
          exact pairAverage_inside E hf (hJ hx) (hJ (Finset.mem_erase.mp hy).2) (Finset.mem_erase.mp hy).1.symm
        _ = _ := by
          simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_erase_of_mem hx]
          rw [Nat.cast_sub (Finset.card_pos.mpr ⟨x,hx⟩)]
          norm_num
    unfold pairSum at ⊢
    change (∑ x∈J,∑ y∈J,F x y)=_
    calc
      _ = ∑ _x∈J,((J.card:ℝ)-1)*(pairSum f Eᶜ/((E.card:ℝ)*((E.card:ℝ)-1))) :=
        Finset.sum_congr rfl hsum
      _ = _ := by simp [nsmul_eq_mul,pairSum]; ring
  · have h0 : J=∅ := Finset.not_nonempty_iff_eq_empty.mp hj
    simp [h0,pairSum]
theorem pair_projected_sum_exact (E S : Finset A) {f : A→A→ℝ} (hf : Harmonic f) (hm : 2≤E.card) :
    pairSum (pairAverage E f) S=
      (1-((S∩E).card:ℝ)/(E.card:ℝ))*pairSum f (S∩Eᶜ)+
      (((S∩E).card:ℝ)/(E.card:ℝ))*pairSum f (Eᶜ\(S∩Eᶜ))-
      (((S∩E).card:ℝ)*((E.card:ℝ)-(S∩E).card))/((E.card:ℝ)*((E.card:ℝ)-1))*pairSum f Eᶜ := by
  let I := S∩Eᶜ
  let J := S∩E
  have hI : I⊆Eᶜ := Finset.inter_subset_right
  have hJ : J⊆E := Finset.inter_subset_right
  have hdis : Disjoint I J := Finset.disjoint_left.mpr (fun a ha hb=>(Finset.mem_compl.mp (hI ha)) (hJ hb))
  have hu : I∪J=S := by ext a; simp [I,J]; tauto
  change pairSum (pairAverage E f) S=_
  conv_lhs => rw [←hu]
  rw [pairSum_union (pairAverage_harmonic E hf).1 I J hdis,
      pairSum_fixed E I f hI,pairSum_inside_projected E J hf hJ hm,cross_projected E I J hf hI hJ]
  have hrow := cross_row_sub hf.1 hI
  have hm' : (1:ℝ)<E.card := by exact_mod_cast (show 1<E.card by omega)
  change _=(1-(J.card:ℝ)/(E.card:ℝ))*pairSum f I+
    ((J.card:ℝ)/(E.card:ℝ))*pairSum f (Eᶜ\I)-
    ((J.card:ℝ)*((E.card:ℝ)-J.card))/((E.card:ℝ)*((E.card:ℝ)-1))*pairSum f Eᶜ
  have heq : crossSum f I Eᶜ=(pairSum f Eᶜ+pairSum f I-pairSum f (Eᶜ\I))/2 := by linarith
  rw [heq]
  field_simp [show (E.card:ℝ)-1≠0 by linarith]
  ring
end CaputoPair

#print axioms CaputoPair.crossSum
#print axioms CaputoPair.cross_comm
#print axioms CaputoPair.cross_union_left
#print axioms CaputoPair.cross_union_right
#print axioms CaputoPair.pairSum_union
#print axioms CaputoPair.cross_row_sub
#print axioms CaputoPair.pairSum_fixed
#print axioms CaputoPair.cross_projected
#print axioms CaputoPair.pairSum_inside_projected
#print axioms CaputoPair.pair_projected_sum_exact
