import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Fin
import Mathlib.Data.Finset.Image
import Mathlib.Tactic
namespace Gray
open Finset
abbrev P := Fin 4
abbrev T := P × P × P × P

def ev (f : T) : P → P := fun x => if x=0 then f.1 else if x=1 then f.2.1 else if x=2 then f.2.2.1 else f.2.2.2

def encode (f : P→P) : T := (f 0,f 1,f 2,f 3)

theorem at_encode (f : P→P) (x : P) : ev (encode f) x=f x := by
  fin_cases x <;> rfl

theorem encode_at (f : T) : encode (ev f)=f := by
  rcases f with ⟨a,b,c,d⟩
  rfl

def mapEquiv : T ≃ (P→P) := ⟨ev,encode,encode_at,fun f=>funext (at_encode f)⟩

theorem ext_at {f g : T} (h : ∀ x, ev f x=ev g x) : f=g := mapEquiv.injective (funext h)

def mul (f g : T) : T := encode (ev g ∘ ev f)

theorem at_mul (f g : T) (x : P) : ev (mul f g) x=ev g (ev f x) := at_encode _ _

theorem mul_assoc (f g h : T) : mul (mul f g) h=mul f (mul g h) := by
  apply ext_at
  intro x
  simp only [at_mul]

def image (f : T) : Finset P := univ.image (ev f)

def rank (f : T) : ℕ := (image f).card

def H (i : P) (f : T) : Prop :=
  i≠0 ∧ rank f=3 ∧ ev f 0=ev f i ∧ i∉image f

instance instDecidableH (i : P) (f : T) : Decidable (H i f) := by unfold H; infer_instance

def merged (f : T) : Prop := ∃ i : P,i≠0 ∧ ev f 0=ev f i

instance instDecidableMerged (f : T) : Decidable (merged f) := by unfold merged; infer_instance

def S (f : T) : Prop := (∃ i : P,H i f) ∨ (rank f=2 ∧ merged f) ∨ rank f=1

instance instDecidableS (f : T) : Decidable (S f) := by unfold S; infer_instance

def members : Finset T := univ.filter S

def groupMembers (i : P) : Finset T := univ.filter (H i)

theorem mem_members (f : T) : f∈members ↔ S f := by simp [members]

theorem mem_groupMembers (i : P) (f : T) : f∈groupMembers i ↔ H i f := by simp [groupMembers]

theorem rank_pos (f : T) : 0<rank f := by
  apply card_pos.mpr
  exact ⟨ev f 0,mem_image_of_mem _ (mem_univ _)⟩

theorem image_mul (f g : T) : image (mul f g)=(image f).image (ev g) := by
  simp only [image,Finset.image_image,Function.comp_def]
  congr
  funext x
  exact at_mul f g x

theorem rank_mul_le_left (f g : T) : rank (mul f g)≤rank f := by
  unfold rank
  rw [image_mul]
  exact card_image_le

theorem rank_mul_le_right (f g : T) : rank (mul f g)≤rank g := by
  apply card_le_card
  rw [image_mul]
  exact image_subset_image (subset_univ _)

theorem H_image (i : P) (f : T) (hf : H i f) : image f=univ.erase i := by
  apply eq_of_subset_of_card_le
  · intro x hx
    exact mem_erase.mpr ⟨fun h=>hf.2.2.2 (h ▸ hx),mem_univ _⟩
  · rw [card_erase_of_mem (mem_univ _)]
    exact le_of_eq (by simpa [rank] using hf.2.1.symm)

theorem H_unique {i j : P} {f : T} (hi : H i f) (hj : H j f) : i=j := by
  have h := H_image i f hi
  rw [H_image j f hj] at h
  by_contra hne
  have hi' : i∈univ.erase j := mem_erase.mpr ⟨hne,mem_univ _⟩
  rw [h] at hi'
  exact (mem_erase.mp hi').1 rfl

theorem rank_three_H {f : T} (hf : S f) (hr : rank f=3) : ∃ i,H i f := by
  rcases hf with h|h|h
  · exact h
  · omega
  · omega

theorem S_rank_le {f : T} (hf : S f) : rank f≤3 := by
  rcases hf with ⟨i,hi⟩|h|h
  · exact hi.2.1.le
  · omega
  · omega

theorem S_merged {f : T} (hf : S f) : merged f := by
  rcases hf with ⟨i,hi⟩|h|h
  · exact ⟨i,hi.1,hi.2.2.1⟩
  · exact h.2
  · refine ⟨1,by decide,?_⟩
    have h0 : ev f 0∈image f := mem_image_of_mem _ (mem_univ _)
    have h1 : ev f 1∈image f := mem_image_of_mem _ (mem_univ _)
    exact card_le_one.mp h.le _ h0 _ h1

theorem mul_merged {f g : T} (hf : merged f) : merged (mul f g) := by
  obtain ⟨i,hi,he⟩ := hf
  exact ⟨i,hi,by simp only [at_mul,he]⟩

theorem cross_rank_drop {f g : T} {i j : P} (hf : H i f) (hg : H j g) (hne : i≠j) :
    rank (mul f g)<3 := by
  have hj : j∈image f := by rw [H_image i f hf];exact mem_erase.mpr ⟨hne.symm,mem_univ _⟩
  have h0 : 0∈image f := by rw [H_image i f hf];exact mem_erase.mpr ⟨hf.1.symm,mem_univ _⟩
  have hni : ¬ Set.InjOn (ev g) (image f : Set P) := by
    intro h
    exact hg.1 (h hj h0 hg.2.2.1.symm)
  have hle : rank (mul f g)≤3 := (rank_mul_le_left f g).trans hf.2.1.le
  by_contra! hn
  have he : rank (mul f g)=rank f := by have := hf.2.1;omega
  apply hni
  rw [rank,image_mul,rank] at he
  exact card_image_iff.mp he

theorem same_H_mul_of_rank {f g : T} {i : P} (hf : H i f) (hg : H i g) (hr : rank (mul f g)=3) :
    H i (mul f g) := by
  refine ⟨hf.1,hr,by simp only [at_mul,hf.2.2.1],?_⟩
  rw [image_mul]
  exact fun h=>hg.2.2.2 (image_subset_image (subset_univ _) h)

theorem S_mul {f g : T} (hf : S f) (hg : S g) : S (mul f g) := by
  have hpos := rank_pos (mul f g)
  have hle := (rank_mul_le_left f g).trans (S_rank_le hf)
  by_cases h3 : rank (mul f g)=3
  · have hr₁ := rank_mul_le_left f g
    have hr₂ := rank_mul_le_right f g
    obtain ⟨i,hi⟩ := rank_three_H hf (by have := S_rank_le hf;omega)
    obtain ⟨j,hj⟩ := rank_three_H hg (by have := S_rank_le hg; omega)
    have he : i=j := by by_contra hn;have := cross_rank_drop hi hj hn;omega
    subst j
    exact Or.inl ⟨i,same_H_mul_of_rank hi hj h3⟩
  · by_cases h2 : rank (mul f g)=2
    · exact Or.inr (Or.inl ⟨h2,mul_merged (S_merged hf)⟩)
    · exact Or.inr (Or.inr (by omega))

theorem H_mul_confined {f g : T} {i : P} (hf : S f) (hg : S g) (h : H i (mul f g)) :
    H i f ∧ H i g := by
  have hr₁ := rank_mul_le_left f g
  have hr₂ := rank_mul_le_right f g
  have hr := h.2.1
  obtain ⟨j,hj⟩ := rank_three_H hf (by have := S_rank_le hf;omega)
  obtain ⟨k,hk⟩ := rank_three_H hg (by have := S_rank_le hg;omega)
  have he : j=k := by by_contra hn;have := cross_rank_drop hj hk hn;omega
  subst k
  have he' := H_unique h (same_H_mul_of_rank hj hk hr)
  subst j
  exact ⟨hj,hk⟩
end Gray

#print axioms Gray.P
#print axioms Gray.T
#print axioms Gray.ev
#print axioms Gray.encode
#print axioms Gray.at_encode
#print axioms Gray.encode_at
#print axioms Gray.mapEquiv
#print axioms Gray.ext_at
#print axioms Gray.mul
#print axioms Gray.at_mul
#print axioms Gray.mul_assoc
#print axioms Gray.image
#print axioms Gray.rank
#print axioms Gray.H
#print axioms Gray.instDecidableH
#print axioms Gray.merged
#print axioms Gray.instDecidableMerged
#print axioms Gray.S
#print axioms Gray.instDecidableS
#print axioms Gray.members
#print axioms Gray.groupMembers
#print axioms Gray.mem_members
#print axioms Gray.mem_groupMembers
#print axioms Gray.rank_pos
#print axioms Gray.image_mul
#print axioms Gray.rank_mul_le_left
#print axioms Gray.rank_mul_le_right
#print axioms Gray.H_image
#print axioms Gray.H_unique
#print axioms Gray.rank_three_H
#print axioms Gray.S_rank_le
#print axioms Gray.S_merged
#print axioms Gray.mul_merged
#print axioms Gray.cross_rank_drop
#print axioms Gray.same_H_mul_of_rank
#print axioms Gray.S_mul
#print axioms Gray.H_mul_confined
