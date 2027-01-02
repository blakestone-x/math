import FourFamily
noncomputable section
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]
variable {ι : Type*} [Fintype ι]

theorem exists_outside_two (i j : ι) (hm:3≤Fintype.card ι) :
    ∃ k : ι,k≠i ∧ k≠j := by
  classical
  by_contra! h
  have hset : (Finset.univ : Finset ι)⊆{i,j}:=by
    intro k _
    by_cases hk:k=i
    · simp [hk]
    · simp [h k hk]
  have hn := (Finset.card_le_card hset).trans Finset.card_le_two
  rw [Finset.card_univ] at hn
  omega

theorem exists_outside_three (i j k : ι) (hm:4≤Fintype.card ι) :
    ∃ l : ι,l≠i ∧ l≠j ∧ l≠k := by
  classical
  by_contra! h
  have hset : (Finset.univ : Finset ι)⊆{i,j,k}:=by
    intro l _
    by_cases hl:l=i
    · simp [hl]
    · by_cases hl':l=j
      · simp [hl']
      · simp [h l hl hl']
  have hn := (Finset.card_le_card hset).trans Finset.card_le_three
  rw [Finset.card_univ] at hn
  omega

theorem noThree_distinctLines (a : ι→V) (h3:NoThree a) (hm:3≤Fintype.card ι) :
    DistinctLines a := by
  intro i j hij hj
  obtain ⟨k,hki,hkj⟩:=exists_outside_two i j hm
  exact h3 i k j hki.symm hij hkj (Submodule.mem_sup_left hj)

theorem noFour_noThree (a : ι→V) (h4:NoFour a) (hm:4≤Fintype.card ι) : NoThree a := by
  classical
  intro i j k hij hik hjk hk
  obtain ⟨l,hli,hlj,hlk⟩:=exists_outside_three i j k hm
  obtain ⟨r,s,hrs⟩:=(plane_mem_iff (a i) (a j) (a k)).mp hk
  have hlin:=h4 i j k l hij hik hli.symm hjk hlj.symm hlk.symm
  have he : ∑ x:Fin 4,(![r,s,-1,0]:Fin 4→ℝ) x • (![a i,a j,a k,a l]:Fin 4→V) x=0 := by
    rw [Fin.sum_univ_four]
    change r • a i+s • a j+(-1:ℝ) • a k+(0:ℝ) • a l=0
    rw [hrs]
    simp
  have hz:=Fintype.linearIndependent_iff.mp hlin _ he 2
  change (-1:ℝ)=0 at hz
  norm_num at hz

theorem noFour_rigidity_exact {κ : Type*} [Fintype κ] (a : ι→V) (b : κ→V)
    (w : ι→ℝ) (s : κ→ℝ) (hs:∀ k,0≤s k) (h4:NoFour a) (hm:4≤Fintype.card ι)
    (he:∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum b s f) :
    ∀ f : Module.Dual ℝ V,supportSum a w f=supportSum b s f :=
  nofour_all_equators_rigid a b w s hs (noFour_noThree a h4 hm)
    (noThree_distinctLines a (noFour_noThree a h4 hm) (by omega)) h4 hm he

theorem odd_rigidity_exact {κ : Type*} [Fintype κ] (a : ι→V) (b : κ→V)
    (w : ι→ℝ) (s : κ→ℝ) (hs:∀ k,0≤s k) (h3:NoThree a) (hm:3≤Fintype.card ι)
    (ho:Odd (Fintype.card ι))
    (he:∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum b s f) :
    ∀ f : Module.Dual ℝ V,supportSum a w f=supportSum b s f :=
  odd_all_equators_rigid a b w s hs h3 (noThree_distinctLines a h3 hm) (by omega) ho he

theorem four_full_classification_exact {κ : Type*} [Fintype κ] (a : Fin 4→V)
    (ha:a 0+a 1+a 2+a 3=0) (h3:NoThree a)
    (t : Fin 4→ℝ) (b : κ→V) (s : κ→ℝ) (hs:∀ k,0≤s k) :
    (∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a t f=supportSum b s f) ↔
    ∃ c : ℝ,0≤c ∧ (∀ j,c≤t j) ∧ ∀ f : Module.Dual ℝ V,
      supportSum b s f=supportSum (fourMixed a) (Sum.elim (fun j=>t j-c) (fun _=>c)) f :=
  four_full_classification a ha h3 (noThree_distinctLines a h3 (by decide)) t b s hs

end ZCap

#print axioms ZCap.exists_outside_two
#print axioms ZCap.exists_outside_three
#print axioms ZCap.noThree_distinctLines
#print axioms ZCap.noFour_noThree
#print axioms ZCap.noFour_rigidity_exact
#print axioms ZCap.odd_rigidity_exact
#print axioms ZCap.four_full_classification_exact
