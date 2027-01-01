import Cancel
import Quotient
import Mathlib.Data.Fintype.EquivFin
namespace SoukupBlocks
open scoped BigOperators
open SoukupCancel Equiv

def pairMap {n:ℕ} (p:Fin n×Bool):Fin (2*n):=if p.2 then right p.1 else left p.1

theorem pairMap_bijective (n:ℕ):Function.Bijective (pairMap (n:=n)) := by
  constructor
  · rintro ⟨i,b⟩ ⟨j,c⟩ h
    have H:=congrArg Fin.val h
    cases b <;> cases c <;> simp [pairMap,left,right] at H ⊢
    all_goals omega
  · intro i
    let k:Fin n:=⟨i.val/2,by omega⟩
    by_cases h:i.val%2=0
    · refine ⟨(k,false),Fin.ext ?_⟩
      change 2*(i.val/2)=i.val
      omega
    · refine ⟨(k,true),Fin.ext ?_⟩
      change 2*(i.val/2)+1=i.val
      omega

noncomputable def pairEquiv (n:ℕ):Fin n×Bool ≃ Fin (2*n) :=
  Equiv.ofBijective pairMap (pairMap_bijective n)

theorem pairEquiv_false {n:ℕ} (k:Fin n):pairEquiv n (k,false)=left k:=rfl
theorem pairEquiv_true {n:ℕ} (k:Fin n):pairEquiv n (k,true)=right k:=rfl

noncomputable def blockPermutation {n:ℕ} (σ:Equiv.Perm (Fin n)):Perm n :=
  (pairEquiv n).permCongr (Equiv.prodCongrLeft (fun _:Bool=>σ))

theorem block_permutation_sign {n:ℕ} (σ:Equiv.Perm (Fin n)):
    signInt (blockPermutation σ)=1 := by
  unfold signInt blockPermutation
  rw [Equiv.Perm.sign_permCongr,Equiv.Perm.sign_prodCongrLeft,Finset.prod_const,Finset.card_univ,Fintype.card_bool]
  rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h|h <;> simp [h]

theorem block_perm_pair {n:ℕ} (σ:Equiv.Perm (Fin n)) (k:Fin n) (b:Bool) :
    blockPermutation σ (pairEquiv n (k,b))=pairEquiv n (σ k,b) := by
  simp [blockPermutation,Equiv.permCongr_apply,Equiv.prodCongrLeft_apply]

end SoukupBlocks

#print axioms SoukupBlocks.pairMap_bijective
#print axioms SoukupBlocks.pairEquiv_false
#print axioms SoukupBlocks.pairEquiv_true
#print axioms SoukupBlocks.block_permutation_sign
#print axioms SoukupBlocks.block_perm_pair
