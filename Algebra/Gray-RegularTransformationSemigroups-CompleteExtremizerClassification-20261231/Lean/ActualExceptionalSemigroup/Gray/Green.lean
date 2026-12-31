import Gray.Groups
namespace Gray
open Finset
def identity : T := encode id

theorem identity_ev (x : P) : ev identity x=x := at_encode id x

theorem mul_identity (f : T) : mul f identity=f := by apply ext_at;intro x;rw [at_mul,identity_ev]

theorem identity_mul (f : T) : mul identity f=f := by apply ext_at;intro x;rw [at_mul,identity_ev]

def Sone (f : T) : Prop := S f ∨ f=identity

def Jle (f g : T) : Prop := ∃ a b : T,Sone a ∧ Sone b ∧ mul (mul a g) b=f

def Jmax (f : T) : Prop := S f ∧ ∀ g : T,S g→Jle f g→Jle g f

theorem Jle_rank {f g : T} (h : Jle f g) : rank f≤rank g := by
  obtain ⟨a,b,_,_,he⟩ := h
  rw [←he]
  exact (rank_mul_le_left _ _).trans (rank_mul_le_right _ _)

theorem Jle_confined {f g : T} {i : P} (hf : H i f) (hg : S g) (h : Jle f g) : H i g := by
  obtain ⟨a,b,ha,hb,he⟩ := h
  rw [←he] at hf
  rcases ha with ha|rfl <;> rcases hb with hb|rfl
  · exact (H_mul_confined ha hg (H_mul_confined (S_mul ha hg) hb hf).1).2
  · rw [mul_identity] at hf
    exact (H_mul_confined ha hg hf).2
  · rw [identity_mul] at hf
    exact (H_mul_confined hg hb hf).1
  · rwa [identity_mul,mul_identity] at hf

theorem Jle_same_H {i : P} {f g : T} (hf : H i f) (hg : H i g) : Jle f g := by
  let F : {x : T // H i x} := ⟨f,hf⟩
  let G : {x : T // H i x} := ⟨g,hg⟩
  let E := groupEquiv i hf.1
  let B := E.symm ((E G).symm.trans (E F))
  refine ⟨identity,B.val,Or.inr rfl,Or.inl (Or.inl ⟨i,B.property⟩),?_⟩
  rw [identity_mul]
  have he : E ⟨mul g B.val,H_same_mul i hg B.property⟩=E F := by
    change groupEquiv i hf.1 ⟨mul G.val B.val,H_same_mul i G.property B.property⟩=_
    rw [group_product]
    change (E G).trans (E B)=E F
    dsimp [B]
    rw [Equiv.apply_symm_apply]
    rw [←Equiv.trans_assoc,Equiv.self_trans_symm,Equiv.refl_trans]
  exact congrArg Subtype.val (E.injective he)

theorem Jle_rankthree_iff {i j : P} {f g : T} (hf : H i f) (hg : H j g) :
    Jle f g↔i=j := by
  constructor
  · intro h
    exact H_unique (Jle_confined hf (Or.inl ⟨j,hg⟩) h) hg
  · rintro rfl
    exact Jle_same_H hf hg

theorem generated_below_top {f : T} (hf : Generated six f) : ∃ g : T, g∈six ∧ Jle f g := by
  induction hf with
  | gen hm =>
    exact ⟨_,hm,identity,identity,Or.inr rfl,Or.inr rfl,by rw [identity_mul,mul_identity]⟩
  | @product f g hf hg ih₁ _ =>
    obtain ⟨t,ht,a,b,ha,hb,he⟩ := ih₁
    have hgs := generated_closed six_subset hg
    refine ⟨t,ht,a,mul b g,ha,Or.inl ?_,?_⟩
    · rcases hb with hb|rfl
      · exact S_mul hb hgs
      · rwa [identity_mul]
    · rw [←mul_assoc,he]

theorem Jmax_iff_rankthree (f : T) : Jmax f ↔ S f ∧ rank f=3 := by
  constructor
  · intro h
    have hs := h.1
    obtain ⟨g,hg,hfg⟩ := generated_below_top ((six_generate f).mpr hs)
    have hgs := (mem_members g).mp (six_subset hg)
    have hgf := h.2 g hgs hfg
    have hr := six_rank_three g hg
    exact ⟨hs,by have := Jle_rank hgf;have := S_rank_le hs;omega⟩
  · rintro ⟨hs,hr⟩
    obtain ⟨i,hi⟩ := rank_three_H hs hr
    refine ⟨hs,?_⟩
    intro g hg hfg
    exact Jle_same_H (Jle_confined hi hg hfg) hi

theorem Jmax_partition (f : T) : Jmax f ↔ ∃! i : P,H i f := by
  rw [Jmax_iff_rankthree]
  constructor
  · rintro ⟨hs,hr⟩
    obtain ⟨i,hi⟩ := rank_three_H hs hr
    exact ⟨i,hi,fun j hj=>H_unique hj hi⟩
  · rintro ⟨i,hi,_⟩
    exact ⟨Or.inl ⟨i,hi⟩,hi.2.1⟩
end Gray

#print axioms Gray.identity
#print axioms Gray.identity_ev
#print axioms Gray.mul_identity
#print axioms Gray.identity_mul
#print axioms Gray.Sone
#print axioms Gray.Jle
#print axioms Gray.Jmax
#print axioms Gray.Jle_rank
#print axioms Gray.Jle_confined
#print axioms Gray.Jle_same_H
#print axioms Gray.Jle_rankthree_iff
#print axioms Gray.generated_below_top
#print axioms Gray.Jmax_iff_rankthree
#print axioms Gray.Jmax_partition
