import Transfer
namespace Tutte
open Finset
open scoped BigOperators
variable {k:ℕ}

theorem local_rank_full (hk:0 < k) (x y:ℂ) :
    localRankTerm x y false (Finset.univ:Finset (Fin k))=1 ∧
    localRankTerm x y true (Finset.univ:Finset (Fin k))=y-1 := by
  have hpath:=path_component_count (Finset.univ:Finset (Fin k))
  have hcycle:=cycle_component_count (Finset.univ:Finset (Fin k)) hk
  simp at hpath hcycle
  simp only [localRankTerm,localComp,Bool.false_eq_true,if_false,if_true,card_univ,Fintype.card_fin]
  simp [hpath,hcycle]

noncomputable def localRankSum (k:ℕ) (x y:ℂ) (joined:Bool):ℂ :=
  ∑ F∈(Finset.univ:Finset (Fin k)).powerset,localRankTerm x y joined F

theorem localRankSum_false (hk:0 < k) (x y:ℂ) :
    localRankSum k x y false=(x-1)*geom x k+1 := by
  have he:localRankSum k x y false=
      ∑ F∈(Finset.univ:Finset (Fin k)).powerset,(if F=Finset.univ then 1 else (x-1)*(x-1)^(k-F.card-1)) := by
    apply Finset.sum_congr rfl
    intro F hF
    split_ifs with h
    · subst F; exact (local_rank_full hk x y).1
    · rw [(local_rank_nonfull hk x y F h).1,show k-F.card=(k-F.card-1)+1 by
          have hh:=card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨subset_univ F,h⟩); simp at hh; omega,pow_succ']
      simp
  rw [he]
  have he' : (∑ F∈(Finset.univ:Finset (Fin k)).powerset,(if F=Finset.univ then 1 else (x-1)*(x-1)^(k-F.card-1))) =
      ∑ F∈(Finset.univ:Finset (Fin k)).powerset,((if F=Finset.univ then 1 else 0)+(x-1)*(if F=Finset.univ then 0 else (x-1)^(k-F.card-1))) := by
    apply Finset.sum_congr rfl
    intro F _
    split_ifs <;> simp
  rw [he',Finset.sum_add_distrib,←Finset.mul_sum]
  have hg:=missingPoly_geom x (Finset.univ:Finset (Fin k))
  unfold missingPoly at hg
  simp only [card_univ,Fintype.card_fin] at hg
  rw [hg]
  simp
  ring

theorem localRankSum_true (hk:0 < k) (x y:ℂ) :
    localRankSum k x y true=geom x k+y-1 := by
  have he : localRankSum k x y true=
      ∑ F∈(Finset.univ:Finset (Fin k)).powerset,((if F=Finset.univ then y-1 else 0)+(if F=Finset.univ then 0 else (x-1)^(k-F.card-1))) := by
    apply Finset.sum_congr rfl
    intro F hF
    split_ifs with h
    · subst F; simpa using (local_rank_full hk x y).2
    · simpa using (local_rank_nonfull hk x y F h).2
  rw [he,Finset.sum_add_distrib]
  have hg:=missingPoly_geom x (Finset.univ:Finset (Fin k))
  unfold missingPoly at hg
  simp only [card_univ,Fintype.card_fin] at hg
  rw [hg]
  simp
  ring

theorem geom_mul (x:ℂ) (k:ℕ) : (x-1)*geom x k+1=x^k := by
  induction k with
  | zero=>simp [geom]
  | succ k ih=>rw [geom,pow_succ,←ih]; ring

theorem pathTutte (hk:0 < k) (x y:ℂ) : localRankSum k x y false=x^k :=
  (localRankSum_false hk x y).trans (geom_mul x k)

-- For a fixed outside state, write u,v for its two rank-polynomial contributions.
-- If terminals already connected, v=(y-1)u; if disconnected, u=(x-1)v.
-- The exact finite local rank sum then gives the polynomial stretch readout.
theorem stretch_state (hk:0 < k) (x y u v:ℂ) (joined:Bool)
    (h:if joined then v=(y-1)*u else u=(x-1)*v) :
    (if joined then u*localRankSum k x y true else v*localRankSum k x y false)=geom x k*u+v := by
  cases joined <;> simp at h ⊢
  · rw [localRankSum_false hk,h]; ring
  · rw [localRankSum_true hk,h]; ring

end Tutte

#print axioms Tutte.local_rank_full
#print axioms Tutte.localRankSum
#print axioms Tutte.localRankSum_false
#print axioms Tutte.localRankSum_true
#print axioms Tutte.geom_mul
#print axioms Tutte.pathTutte
#print axioms Tutte.stretch_state
