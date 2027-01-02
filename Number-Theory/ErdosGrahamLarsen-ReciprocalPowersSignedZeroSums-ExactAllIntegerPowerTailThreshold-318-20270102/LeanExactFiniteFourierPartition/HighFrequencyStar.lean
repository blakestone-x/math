import GoodCompletions
import CommonMultiple
open scoped BigOperators
namespace Erdos318
noncomputable def nearGoodProducts (Q : Finset ℕ) (k : ℕ) (h E : ℤ) : Finset (Finset ℕ) := by
  classical
  exact (Q.powersetCard (k+1)).filter (fun S=>∃ M : ℤ,((∏ q∈S,q:ℕ):ℤ)∣M ∧ |h-M|≤E)
theorem near_good_star {Q : Finset ℕ} {k y : ℕ} {h : ℤ} (hy : 2<y) (hk : 0<k)
    (hQ : ∀ q∈Q,y≤q) (_hkQ : k<Q.card)
    (hgood : 99*(Q.card.choose (k+1))<100*(nearGoodProducts Q k h ((y^(k-1):ℕ):ℤ)).card) :
    ∃ I∈Q.powersetCard k,∃ M : ℤ,
      |h-M|≤((y^(k-1):ℕ):ℤ) ∧
      99*(Q.card-k)<100*(complete Q (nearGoodProducts Q k h ((y^(k-1):ℕ):ℤ)) I).card ∧
      ∀ q∈complete Q (nearGoodProducts Q k h ((y^(k-1):ℕ):ℤ)) I,
        ((q:ℤ)*((∏ u∈I,u:ℕ):ℤ))∣M := by
  classical
  let E : ℤ := ((y^(k-1):ℕ):ℤ)
  let G := nearGoodProducts Q k h E
  have hsub : G⊆Q.powersetCard (k+1) := Finset.filter_subset _ _
  obtain ⟨I,hI,hcnt⟩ := many_good_completions Q G k hsub hgood
  let C := complete Q G I
  let U : ℤ := ((∏ u∈I,u:ℕ):ℤ)
  have hcard := (Finset.mem_powersetCard.mp hI).2
  have hI' := (Finset.mem_powersetCard.mp hI).1
  have hCne : C.Nonempty := by
    apply Finset.card_pos.mp
    change 99*(Q.card-k)<100*C.card at hcnt
    omega
  have hUbound : y^k≤∏ u∈I,u := by
    rw [←hcard,←Finset.prod_const]
    exact Finset.prod_le_prod' (fun u hu=>hQ u (hI' hu))
  have hU : 2*E<U := by
    have hpow : y^k=y^(k-1)*y := by
      have hk' : k-1+1=k := by omega
      rw [←pow_succ,hk']
    have hp : 0<y^(k-1) := pow_pos (by omega) _
    have hineq : 2*y^(k-1)<y^k := by rw [hpow]; nlinarith
    dsimp [E,U]
    exact_mod_cast hineq.trans_le hUbound
  have hE : 0≤E := by unfold E; positivity
  let Cz : Finset ℤ := C.image (fun q : ℕ=>(q:ℤ))
  have hCz : Cz.Nonempty := hCne.image _
  have hgood' : ∀ q∈Cz,∃ M : ℤ,(U*q)∣M ∧ |h-M|≤E := by
    intro q hq
    obtain ⟨n,hn,rfl⟩ := Finset.mem_image.mp hq
    have hn1 := Finset.mem_filter.mp hn
    have hnI := (Finset.mem_sdiff.mp hn1.1).2
    obtain ⟨M,hM,hnear⟩ := (Finset.mem_filter.mp hn1.2).2
    rw [Finset.prod_insert hnI,Nat.cast_mul] at hM
    exact ⟨M,by simpa [U,mul_comm] using hM,hnear⟩
  obtain ⟨M,hm,hnear,hdiv⟩ := common_near_multiple hU hE hCz hgood'
  refine ⟨I,hI,M,hnear,hcnt,?_⟩
  intro q hq
  have hd := hdiv (q:ℤ) (Finset.mem_image_of_mem _ hq)
  simpa [U,mul_comm] using hd
end Erdos318

#print axioms Erdos318.nearGoodProducts
#print axioms Erdos318.near_good_star
