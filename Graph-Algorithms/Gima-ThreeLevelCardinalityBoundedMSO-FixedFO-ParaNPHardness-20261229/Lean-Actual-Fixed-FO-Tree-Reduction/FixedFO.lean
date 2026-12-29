import Reduction
namespace Gima
variable {W:Type*} [Fintype W] [DecidableEq W]

def Exactly (n:ℕ) (P:W→Prop):Prop :=
  ∃ f:Fin n→W, Function.Injective f ∧ ∀ w,P w↔∃ i,f i=w

def AtLeast (n:ℕ) (P:W→Prop):Prop :=
  ∃ f:Fin n→W, Function.Injective f ∧ ∀ i,P (f i)

omit [DecidableEq W] in theorem exactly_card (n:ℕ) (P:W→Prop) [DecidablePred P] :
    Exactly n P ↔ (Finset.univ.filter P).card=n := by
  classical
  constructor
  · rintro ⟨f,hf,he⟩
    let e : Fin n ↪ W := ⟨f,hf⟩
    have hs : Finset.univ.filter P=Finset.univ.map e := by
      ext w
      simp [he,e]
    rw [hs,Finset.card_map,Finset.card_univ,Fintype.card_fin]
  · intro h
    let S:=Finset.univ.filter P
    let e:=Finset.equivFinOfCardEq (s:=S) h
    refine ⟨fun i=>(e.symm i).val,fun a b hh=>e.symm.injective (Subtype.ext hh),?_⟩
    intro w
    constructor
    · intro hw
      let z:S:=⟨w,by simp [S,hw]⟩
      exact ⟨e z,by simp [z]⟩
    · rintro ⟨i,rfl⟩
      exact (Finset.mem_filter.mp (e.symm i).property).2

omit [DecidableEq W] in theorem atleast_card (n:ℕ) (P:W→Prop) [DecidablePred P] :
    AtLeast n P ↔ n≤(Finset.univ.filter P).card := by
  classical
  let S:=Finset.univ.filter P
  constructor
  · rintro ⟨f,hf,hm⟩
    let g : Fin n→S := fun i=>⟨f i,by simp [S,hm i]⟩
    have h:=Fintype.card_le_of_injective g (by intro a b hh; exact hf (congrArg Subtype.val hh))
    rw [Fintype.card_fin,Fintype.card_coe] at h
    exact h
  · intro h
    let e:=Finset.equivFin S
    let g : Fin n→Fin S.card := fun i=>⟨i.val,i.isLt.trans_le h⟩
    have hg:Function.Injective g := by intro a b hh; exact Fin.ext (congrArg (fun x:Fin S.card=>x.val) hh)
    refine ⟨fun i=>(e.symm (g i)).val,?_,?_⟩
    · intro a b hh
      exact hg (e.symm.injective (Subtype.ext hh))
    · intro i
      exact (Finset.mem_filter.mp (e.symm (g i)).property).2

variable {q c:ℕ} (idx:Occ c→Fin q) (sign:Occ c→Bool)
abbrev U := Vert idx sign

def FOLeaf (v:U idx sign):Prop := Exactly 1 (adj idx sign v)
def FOTwig (v:U idx sign):Prop := Exactly 2 (adj idx sign v) ∧ ∃ w,adj idx sign v w ∧ FOLeaf idx sign w
def FOTag (j:ℕ) (v:U idx sign):Prop :=
  AtLeast 3 (adj idx sign v) ∧ Exactly j (fun w=>adj idx sign v w ∧ FOTwig idx sign w)

theorem fo_leaf (v:U idx sign) : FOLeaf idx sign v ↔ deg idx sign v=1 := by
  exact exactly_card 1 (adj idx sign v)
theorem fo_twig (v:U idx sign) : FOTwig idx sign v ↔ Twig idx sign v := by
  unfold FOTwig Twig
  rw [exactly_card]
  simp [deg,neighbors,fo_leaf]
theorem fo_tag (j:ℕ) (v:U idx sign) : FOTag idx sign j v ↔ TypeTag idx sign j v := by
  unfold FOTag TypeTag
  rw [atleast_card]
  simp_rw [fo_twig]
  rw [exactly_card]
  simp [deg,neighbors,twigNeighbors,Finset.filter_filter,and_comm]

end Gima

#print axioms Gima.Exactly
#print axioms Gima.AtLeast
#print axioms Gima.exactly_card
#print axioms Gima.atleast_card
#print axioms Gima.U
#print axioms Gima.FOLeaf
#print axioms Gima.FOTwig
#print axioms Gima.FOTag
#print axioms Gima.fo_leaf
#print axioms Gima.fo_twig
#print axioms Gima.fo_tag
