import Sorting.Relabel
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def diamondLabel (F S : Layer I) (i : I) (k : Fin 4) : I :=
  if k=0 then i else if k=1 then S.mate i else if k=2 then F.mate i else F.mate (S.mate i)

theorem diamond_label_facts (F S : Layer I) (hn : noRepeat F S) {i j : I} (ha : aligned F S i j) :
    F.low i=true ∧ F.low (S.mate i)=true ∧
    S.mate (F.mate i)=F.mate (S.mate i) ∧ Function.Injective (diamondLabel F S i) := by
  have hdis := S.block_disjoint (aligned_disjoint F S hn ha)
  obtain ⟨p,hp,hep⟩ := ha.2.2 i ((S.mem_block i i).2 (Or.inl rfl))
  obtain ⟨q,hq,heq⟩ := ha.2.2 (S.mate i) ((S.mem_block i _).2 (Or.inr rfl))
  have hpq : p≠q := by
    intro he
    exact ha.1 (F.edge_in_unique heq (he ▸ hep))
  have hspq : S.mate p=q := by
    have hh := S.block_same hp
    rw [←hh,S.mem_block] at hq
    exact (hq.resolve_left hpq.symm).symm
  have hni : i≠S.mate i := ha.1.symm
  have h₁ : i≠F.mate i := hep.1 ▸ hep.2.1
  have h₂ : S.mate i≠F.mate (S.mate i) := heq.1 ▸ heq.2.1
  have h₃ : i≠F.mate (S.mate i) := fun h => Set.disjoint_left.mp hdis ((S.mem_block i i).2 (Or.inl rfl)) (h.symm ▸ (heq.1.symm ▸ hq))
  have h₄ : S.mate i≠F.mate i := fun h => Set.disjoint_left.mp hdis ((S.mem_block i _).2 (Or.inr rfl)) (h.symm ▸ (hep.1.symm ▸ hp))
  have h₅ : F.mate i≠F.mate (S.mate i) := fun h => hni (F.inv.injective h)
  refine ⟨hep.2.2,heq.2.2,by rw [hep.1,heq.1];exact hspq,?_⟩
  intro k l h
  fin_cases k <;> fin_cases l <;> simp_all [diamondLabel,hni,h₁,h₂,h₃,h₄,h₅]

def fCanonical (k : Fin 4) : Fin 4 := if k=0 then 2 else if k=1 then 3 else if k=2 then 0 else 1
def sCanonical (k : Fin 4) : Fin 4 := if k=0 then 1 else if k=1 then 0 else if k=2 then 3 else 2

theorem diamond_label_F (F S : Layer I) (i : I) (k : Fin 4) :
    F.mate (diamondLabel F S i k)=diamondLabel F S i (fCanonical k) := by
  fin_cases k <;> simp [diamondLabel,fCanonical,F.inv i,F.inv (S.mate i)]

theorem diamond_label_S (F S : Layer I) (i : I) (h : S.mate (F.mate i)=F.mate (S.mate i)) (k : Fin 4) :
    S.mate (diamondLabel F S i k)=diamondLabel F S i (sCanonical k) := by
  have h' := congrArg S.mate h
  rw [S.inv] at h'
  fin_cases k <;> simp [diamondLabel,sCanonical,S.inv i,h,←h']

theorem diamond_label_low (F S : Layer I) (hn : noRepeat F S) {i j : I}
    (ha : aligned F S i j) (k : Fin 4) : F.low (diamondLabel F S i k)=decide (k=0∨k=1) := by
  have h := diamond_label_facts F S hn ha
  have hm : F.mate i≠i := by
    obtain ⟨b,_,he⟩ := ha.2.2 i ((S.mem_block i i).2 (Or.inl rfl))
    rw [he.1];exact he.2.1.symm
  have hm' : F.mate (S.mate i)≠S.mate i := by
    obtain ⟨b,_,he⟩ := ha.2.2 (S.mate i) ((S.mem_block i _).2 (Or.inr rfl))
    rw [he.1];exact he.2.1.symm
  fin_cases k <;> simp [diamondLabel,h.1,h.2.1,F.opposite i hm,F.opposite (S.mate i) hm']

theorem diamond_four_equiv (F S G T : Layer I) (hnF : noRepeat F S) (hnG : noRepeat G T)
    (hI : Fintype.card I=4) {i j a b : I}
    (ha : aligned F S i j) (hb : aligned G T a b) :
    NetworkEquiv F S G T := by
  classical
  have h₁ := diamond_label_facts F S hnF ha
  have h₂ := diamond_label_facts G T hnG hb
  have hi₁ : Function.Bijective (diamondLabel F S i) :=
    (Fintype.bijective_iff_injective_and_card _).2 ⟨h₁.2.2.2,by simpa using hI.symm⟩
  have hi₂ : Function.Bijective (diamondLabel G T a) :=
    (Fintype.bijective_iff_injective_and_card _).2 ⟨h₂.2.2.2,by simpa using hI.symm⟩
  let e₁ := Equiv.ofBijective _ hi₁
  let e₂ := Equiv.ofBijective _ hi₂
  let e : I≃I := e₁.symm.trans e₂
  have he (k : Fin 4) : e (diamondLabel F S i k)=diamondLabel G T a k := by
    change e₂ (e₁.symm (e₁ k))=e₂ k
    rw [e₁.symm_apply_apply]
  refine ⟨e,?_,?_,?_⟩
  · intro x
    obtain ⟨k,rfl⟩ := hi₁.2 x
    rw [diamond_label_F,he,he,diamond_label_F]
  · intro x
    obtain ⟨k,rfl⟩ := hi₁.2 x
    rw [diamond_label_S F S i h₁.2.2.1,he,he,diamond_label_S G T a h₂.2.2.1]
  · intro x _
    obtain ⟨k,rfl⟩ := hi₁.2 x
    rw [he,diamond_label_low F S hnF ha,diamond_label_low G T hnG hb]
end Sorting

#print axioms Sorting.diamondLabel
#print axioms Sorting.diamond_label_facts
#print axioms Sorting.fCanonical
#print axioms Sorting.sCanonical
#print axioms Sorting.diamond_label_F
#print axioms Sorting.diamond_label_S
#print axioms Sorting.diamond_label_low
#print axioms Sorting.diamond_four_equiv
