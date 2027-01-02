import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Card
import Mathlib.Tactic
open scoped BigOperators
namespace Erdos318
variable {A : Type*} [DecidableEq A]
noncomputable def complete (Q : Finset A) (G : Finset (Finset A)) (I : Finset A) : Finset A :=
  (Q\I).filter (fun q=>insert q I∈G)
theorem sum_completion_count (Q : Finset A) (G : Finset (Finset A)) (k : ℕ)
    (hG : G⊆Q.powersetCard (k+1)) :
    (∑ I∈Q.powersetCard k,(complete Q G I).card)=G.card*(k+1) := by
  classical
  let L := ((Q.powersetCard k) ×ˢ Q).filter (fun p=>p.2∉p.1 ∧ insert p.2 p.1∈G)
  let R := (G ×ˢ Q).filter (fun p=>p.2∈p.1)
  have hL : L.card=∑ I∈Q.powersetCard k,(complete Q G I).card := by
    rw [Finset.card_eq_sum_card_fiberwise (f:=Prod.fst) (t:=Q.powersetCard k)]
    · apply Finset.sum_congr rfl
      intro I hI
      symm
      apply Finset.card_bij (fun q hq=>(I,q))
      · intro q hq
        simp [L,hI,complete] at hq ⊢
        tauto
      · intro a ha b hb he
        exact congrArg Prod.snd he
      · intro p hp
        simp [L] at hp
        refine ⟨p.2,?_,?_⟩
        · simp [complete,←hp.2,hp.1.1.2,hp.1.2.1,hp.1.2.2]
        · exact Prod.ext hp.2.symm rfl
    · intro p hp
      exact (Finset.mem_product.mp (Finset.mem_filter.mp hp).1).1
  have hR : R.card=G.card*(k+1) := by
    rw [Finset.card_eq_sum_card_fiberwise (f:=Prod.fst) (t:=G)]
    · calc
        _ = ∑ I∈G,I.card := by
          apply Finset.sum_congr rfl
          intro I hI
          have hi := (Finset.mem_powersetCard.mp (hG hI)).1
          symm
          apply Finset.card_bij (fun q hq=>(I,q))
          · intro q hq
            simp [R,hI,hi hq,hq]
          · intro a ha b hb he
            exact congrArg Prod.snd he
          · intro p hp
            simp [R] at hp
            refine ⟨p.2,?_,?_⟩
            · simpa [hp.2] using hp.1.2
            · exact Prod.ext hp.2.symm rfl
        _ = ∑ I∈G,(k+1) := Finset.sum_congr rfl (fun I hI=>(Finset.mem_powersetCard.mp (hG hI)).2)
        _ = _ := by simp
    · intro p hp
      exact (Finset.mem_product.mp (Finset.mem_filter.mp hp).1).1
  have hLR : L.card=R.card := by
    apply Finset.card_bij (fun p hp=>(insert p.2 p.1,p.2))
    · intro p hp
      simp [L,R] at hp ⊢
      exact ⟨hp.2.2,hp.1.2⟩
    · intro p hp q hq he
      have hps : p.2∉p.1 := (Finset.mem_filter.mp hp).2.1
      have hqs : q.2∉q.1 := (Finset.mem_filter.mp hq).2.1
      have h2 := congrArg Prod.snd he
      have h1 := congrArg Prod.fst he
      change insert p.2 p.1=insert q.2 q.1 at h1
      change p.2=q.2 at h2
      have he1 := congrArg (fun s=>s.erase p.2) h1
      change (insert p.2 p.1).erase p.2=(insert q.2 q.1).erase p.2 at he1
      rw [←h2,Finset.erase_insert hps,Finset.erase_insert (h2.symm ▸ hqs)] at he1
      exact Prod.ext he1 h2
    · intro p hp
      have hmem := Finset.mem_filter.mp hp
      have hGmem := (Finset.mem_product.mp hmem.1).1
      have hcard := (Finset.mem_powersetCard.mp (hG hGmem)).2
      have hsub := (Finset.mem_powersetCard.mp (hG hGmem)).1
      refine ⟨(p.1.erase p.2,p.2),?_,?_⟩
      · apply Finset.mem_filter.mpr
        refine ⟨Finset.mem_product.mpr ⟨Finset.mem_powersetCard.mpr ⟨(Finset.erase_subset _ _).trans hsub,?_⟩,
          (Finset.mem_product.mp hmem.1).2⟩,Finset.notMem_erase _ _,?_⟩
        · rw [Finset.card_erase_of_mem hmem.2,hcard]
          omega
        · rw [Finset.insert_erase hmem.2]
          exact hGmem
      · exact Prod.ext (Finset.insert_erase hmem.2) rfl
  omega
theorem many_good_completions (Q : Finset A) (G : Finset (Finset A)) (k : ℕ)
    (hG : G⊆Q.powersetCard (k+1))
    (hgood : 99*(Q.card.choose (k+1))<100*G.card) :
    ∃ I∈Q.powersetCard k,99*(Q.card-k)<100*(complete Q G I).card := by
  classical
  by_contra! h
  have hsum := sum_completion_count Q G k hG
  have hle : 100*(∑ I∈Q.powersetCard k,(complete Q G I).card)≤
      ∑ I∈Q.powersetCard k,99*(Q.card-k) := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun I hI=>h I hI)
  rw [hsum,Finset.sum_const,smul_eq_mul,Finset.card_powersetCard] at hle
  have hchoose := Nat.choose_succ_right_eq Q.card k
  have hh : 99*(Q.card.choose (k+1))*(k+1)<100*G.card*(k+1) :=
    Nat.mul_lt_mul_of_pos_right hgood (by omega)
  nlinarith
end Erdos318

#print axioms Erdos318.complete
#print axioms Erdos318.sum_completion_count
#print axioms Erdos318.many_good_completions
