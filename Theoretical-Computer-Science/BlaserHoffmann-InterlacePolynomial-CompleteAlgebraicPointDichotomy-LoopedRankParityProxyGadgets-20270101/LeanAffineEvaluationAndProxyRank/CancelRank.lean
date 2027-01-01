import BasicRank
namespace InterlaceGF2
open scoped BigOperators Matrix
open Matrix Finset

variable {ι:Type*} [Fintype ι] [DecidableEq ι]

theorem interval_cancel (T Z:Finset ι):
    (∑S:Finset ι,if T⊆S ∧ S⊆Z then (-1:ℤ)^S.card else 0)=
      if T=Z then (-1:ℤ)^T.card else 0 := by
  classical
  rw [Finset.sum_ite]
  simp only [Finset.sum_const_zero,add_zero]
  have HE:(Finset.univ.filter (fun S:Finset ι=>T⊆S ∧ S⊆Z))=Finset.Icc T Z:=by
    ext S
    simp [Finset.mem_Icc]
  rw [HE]
  by_cases h:T⊆Z
  · rw [Finset.Icc_eq_image_powerset h,Finset.sum_image]
    · have hc (u:Finset ι) (hu:u∈(Z\T).powerset):
        (T∪u).card=T.card+u.card:=by
        apply Finset.card_union_of_disjoint
        exact Finset.disjoint_of_subset_right (Finset.mem_powerset.mp hu) ((Finset.disjoint_left.mpr (fun x hx hx' => (Finset.mem_sdiff.mp hx').2 hx)))
      calc
        _ = ∑u∈(Z\T).powerset,((-1:ℤ)^T.card)*(-1)^u.card:=by
          apply Finset.sum_congr rfl
          intro u hu
          rw [hc u hu,pow_add]
        _ = _ := by
          rw [←Finset.mul_sum,Finset.sum_powerset_neg_one_pow_card]
          have hh:Z\T=∅↔T=Z:=⟨fun hz=>Finset.Subset.antisymm h (Finset.sdiff_eq_empty_iff_subset.mp hz),fun he=>by simp [he]⟩
          simp [hh]
    · intro u hu v hv he
      have hd (s:Finset ι) (hs:s⊆Z\T):Disjoint T s:=Finset.disjoint_of_subset_right hs (Finset.disjoint_left.mpr (fun x hx hx' => (Finset.mem_sdiff.mp hx').2 hx))
      have hU:=hd u (Finset.mem_powerset.mp hu)
      have hV:=hd v (Finset.mem_powerset.mp hv)
      have h1:(T∪u)\T=u:=by rw [Finset.union_comm,Finset.union_sdiff_cancel_right hU.symm]
      have h2:(T∪v)\T=v:=by rw [Finset.union_comm,Finset.union_sdiff_cancel_right hV.symm]
      exact h1.symm.trans ((congrArg (fun s=>s\T) he).trans h2)
  · have HE:Finset.Icc T Z=∅:=Finset.Icc_eq_empty (h)
    simp [HE,show T≠Z from fun he=>h (he ▸ Set.Subset.rfl)]

theorem support_eq_zeros_iff (A:Matrix ι ι F) (d x:ι→F):
    support x=zeroSet A d x↔(A+1)*ᵥx=fun i=>1+d i := by
  have h1:(A+1)*ᵥx=A*ᵥx+x:=by simp [Matrix.add_mulVec]
  rw [h1]
  constructor
  · intro h
    funext i
    have H: x i=1↔(A*ᵥx) i=d i:=by
      rw [←mem_support, h]
      simp [zeroSet]
    change (A*ᵥx) i+x i=1+d i
    rcases bit_cases (x i) with h0|h0 <;> rcases bit_cases ((A*ᵥx) i) with ha|ha <;> rcases bit_cases (d i) with hd|hd <;>
      simp_all; decide
  · intro h
    ext i
    rw [mem_support]
    simp only [zeroSet,Finset.mem_filter,Finset.mem_univ,true_and]
    have H:=congrFun h i
    change (A*ᵥx) i+x i=1+d i at H
    rcases bit_cases (x i) with h0|h0 <;> rcases bit_cases ((A*ᵥx) i) with ha|ha <;> rcases bit_cases (d i) with hd|hd <;> simp_all

theorem affine_cancellation (A:Matrix ι ι F) (d:ι→F) (w:(ι→F)→ℤ):
    (∑S:Finset ι,(-1:ℤ)^S.card*∑x:PrincipalSol A d S,w (extend S x.val))=
      ∑x:ι→F,if (A+1)*ᵥx=(fun i=>1+d i) then char (∑i,x i)*w x else 0 := by
  classical
  simp_rw [principal_sum,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x _
  have H(S:Finset ι):(-1:ℤ)^S.card*(if support x⊆S ∧ S⊆zeroSet A d x then w x else 0)=
    (if support x⊆S ∧ S⊆zeroSet A d x then (-1:ℤ)^S.card else 0)*w x:=by split_ifs <;> simp
  simp_rw [H,←Finset.sum_mul,interval_cancel,support_eq_zeros_iff,sign_support]
  split_ifs <;> simp

theorem kernel_card (A:Matrix ι ι F):
    Fintype.card {x:ι→F // A*ᵥx=0}=2^(Fintype.card ι-A.rank) := by
  classical
  let e:{x:ι→F // A*ᵥx=0} ≃ LinearMap.ker A.mulVecLin:=Equiv.subtypeEquivRight (fun x=>by rw [LinearMap.mem_ker,Matrix.mulVecLin_apply])
  rw [Fintype.card_congr e,Module.card_eq_pow_finrank (K:=F),ZMod.card]
  have H:=LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  change A.rank+Module.finrank F (LinearMap.ker A.mulVecLin)=Module.finrank F (ι→F) at H
  rw [Module.finrank_pi] at H
  congr 1
  omega

noncomputable def interlaceQ (A:Matrix ι ι F) (X Y:ℤ):ℤ:=
  ∑S:Finset ι,(X-1)^(principal A S).rank*(Y-1)^(S.card-(principal A S).rank)

theorem interlaceQ_zero_negone (A:Matrix ι ι F):
    interlaceQ A 0 (-1)=∑x:ι→F,if (A+1)*ᵥx=(fun _=>1) then char (∑i,x i) else 0 := by
  classical
  have HE:=affine_cancellation A (fun _=>0) (fun _=>1)
  simp only [add_zero,mul_one] at HE
  rw [←HE]
  unfold interlaceQ
  apply Finset.sum_congr rfl
  intro S _
  change (-1:ℤ)^(principal A S).rank*(-2)^(S.card-(principal A S).rank)=_
  have Hcard:Fintype.card (PrincipalSol A (fun _=>0) S)=2^(S.card-(principal A S).rank):=by
    unfold PrincipalSol
    change Fintype.card {x:S→F // principal A S *ᵥx=0}=_
    rw [kernel_card,Fintype.card_coe]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one,Hcard]
  have hr:(principal A S).rank≤S.card:=by simpa using (principal A S).rank_le_card_width
  rw [show (-2:ℤ)=(-1)*2 by norm_num,mul_pow,←mul_assoc,←pow_add,Nat.add_sub_of_le hr]
  simp

end InterlaceGF2
#print axioms InterlaceGF2.interval_cancel
#print axioms InterlaceGF2.support_eq_zeros_iff
#print axioms InterlaceGF2.affine_cancellation
#print axioms InterlaceGF2.kernel_card
#print axioms InterlaceGF2.interlaceQ_zero_negone
