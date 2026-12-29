import Mixture
namespace Conformal
open Finset
open scoped BigOperators
variable {I:Type*} [Fintype I] [DecidableEq I]

def activeSet (x:I→Bool):Finset I:=univ.filter (fun i=>x i=true)
def flags (s:Finset I):I→Bool:=fun i=>decide (i∈s)
noncomputable def bernoulli (p:ℝ) (b:Bool):ℝ:=if b then p else 1-p

theorem active_flags (s:Finset I):activeSet (flags s)=s:=by ext i; simp [activeSet,flags]
theorem flags_active (x:I→Bool):flags (activeSet x)=x:=by
  funext i
  simp [activeSet,flags]
theorem active_injective :Function.Injective (activeSet : (I→Bool)→Finset I):=by
  intro x y h
  have he:=congrArg flags h
  simpa [flags_active] using he

theorem active_weight (p:ℝ) (x:I→Bool):
    weight (bernoulli p) x=p^(activeSet x).card*(1-p)^(Fintype.card I-(activeSet x).card):=by
  classical
  unfold weight bernoulli
  rw [Finset.prod_ite]
  have he:(univ.filter (fun i:I=>¬x i=true))=univ \ activeSet x:=by ext i; simp [activeSet]
  rw [he]
  rw [Finset.prod_const,Finset.prod_const]
  rw [Finset.card_sdiff_of_subset (subset_univ _),card_univ]
  rfl

theorem binomial_active_count (p:ℝ) (K:ℕ):
    (∑ x∈(univ:Finset (I→Bool)).filter (fun x=>(activeSet x).card=K),weight (bernoulli p) x)=
      binWeight (Fintype.card I) p K:=by
  classical
  have he:(∑ x∈(univ:Finset (I→Bool)).filter (fun x=>(activeSet x).card=K),weight (bernoulli p) x)=
      ∑ s∈(univ:Finset I).powersetCard K,p^s.card*(1-p)^(Fintype.card I-s.card):=by
    apply Finset.sum_bij (fun x _=>activeSet x)
    · intro x hx
      exact mem_powersetCard.mpr ⟨subset_univ _,(mem_filter.mp hx).2⟩
    · intro x hx y hy he; exact active_injective he
    · intro s hs
      refine ⟨flags s,mem_filter.mpr ⟨mem_univ _,?_⟩,active_flags s⟩
      rw [active_flags]; exact (mem_powersetCard.mp hs).2
    · intro x hx; exact active_weight p x
  rw [he]
  have hh:(∑ s∈(univ:Finset I).powersetCard K,p^s.card*(1-p)^(Fintype.card I-s.card))=
      ∑ s∈(univ:Finset I).powersetCard K,p^K*(1-p)^(Fintype.card I-K):=by
    apply sum_congr rfl
    intro s hs; rw [(mem_powersetCard.mp hs).2]
  rw [hh,Finset.sum_const,card_powersetCard,card_univ,nsmul_eq_mul]
  unfold binWeight
  ring

noncomputable def zeroPath:LossPath where
  loss:=fun _=>0
  bounds:=by intro t ht; norm_num
  mono:=by intro a ha b hb hab; exact le_rfl
  right:=by intro t ht; exact continuousWithinAt_const
  endpoint:=rfl

noncomputable def mask (L:I→LossPath) (S:Finset I) (i:I):LossPath:=if i∈S then L i else zeroPath

omit [Fintype I] in theorem mask_total (L:I→LossPath) (S T:Finset I) (t:ℝ):
    total (mask L S) T t=total L (T∩S) t:=by
  classical
  unfold total
  rw [←Finset.filter_mem_eq_inter]
  rw [Finset.sum_filter]
  apply sum_congr rfl
  intro i hi
  by_cases h:i∈S <;> simp [mask,h,zeroPath]

omit [Fintype I] in theorem mask_threshold (L:I→LossPath) (S T:Finset I) (d:ℝ):
    threshold (mask L S) T d=threshold L (T∩S) d:=by
  unfold threshold
  congr 1
  ext t
  simp [feasible,mask_total]

theorem mask_holdout (L:I→LossPath) (S:Finset I) (d:ℝ):
    holdout (mask L S) univ d=holdout L S d:=by
  classical
  unfold holdout
  calc
    _=∑ i:I,if i∈S then (L i).loss (threshold L (S.erase i) d) else 0:=by
      apply sum_congr rfl
      intro i hi
      by_cases h:i∈S
      · rw [if_pos h,mask_threshold]
        have he:((univ.erase i):Finset I)∩S=S.erase i:=by ext j; simp
        rw [he]
        simp [mask,h]
      · simp [mask,h,zeroPath]
    _=∑ i∈univ.filter (fun i=>i∈S),(L i).loss (threshold L (S.erase i) d):=by rw [Finset.sum_filter]
    _=∑ i∈S,(L i).loss (threshold L (S.erase i) d):=by simp

omit [Fintype I] in theorem active_empty_holdout (L:I→LossPath) (d:ℝ):holdout L ∅ d=0:=by simp [holdout]
omit [Fintype I] in theorem active_single_holdout (L:I→LossPath) (d:ℝ) (hd:0≤d) (i:I) (h:(L i).loss 0=1):
    holdout L {i} d=1:=by
  simp [holdout,threshold_empty L d hd,h]

end Conformal

#print axioms Conformal.active_flags
#print axioms Conformal.flags_active
#print axioms Conformal.active_injective
#print axioms Conformal.active_weight
#print axioms Conformal.binomial_active_count
#print axioms Conformal.mask_total
#print axioms Conformal.mask_threshold
#print axioms Conformal.mask_holdout
#print axioms Conformal.active_empty_holdout
#print axioms Conformal.active_single_holdout
