import Soundness
namespace Roommates
open Finset
variable {I W : Type*} {R c s : ℕ}
variable (S : Source I W) (A : W→Finset (Fin c))

def unused (i : I) : Finset (Fin c) := univ \ (A (S.src i) ∪ A (S.src (S.flip i)))

theorem unused_flip (i : I) : unused S A (S.flip i)=unused S A i := by
  simp [unused,S.flip_invol,union_comm]

theorem unused_card (hA : KneserColoring S.src S.flip c s A) (i : I) :
    (unused S A i).card=c-2*s := by
  rw [unused,card_sdiff,inter_univ,card_univ,Fintype.card_fin,card_union_of_disjoint (hA.2 i),hA.1,hA.1]
  omega

noncomputable def pick (F : Finset (Fin c)) (n : ℕ) (h : F.card=n) (r : Fin n) : Fin c :=
  F.orderEmbOfFin h r

theorem pick_mem (F : Finset (Fin c)) (n : ℕ) (h : F.card=n) (r : Fin n) :
    pick F n h r∈F := F.orderEmbOfFin_mem h r

theorem pick_injective (F : Finset (Fin c)) (n : ℕ) (h : F.card=n) :
    Function.Injective (pick F n h) := (F.orderEmbOfFin h).injective

theorem pick_congr (F H : Finset (Fin c)) (n : ℕ) (hF : F.card=n) (hH : H.card=n)
    (he : F=H) (r q : Fin n) (hr : r=q) :
    pick F n hF r=pick H n hH q := by subst H; subst q; rfl

-- Middle indices are forward or reversed according to incidence orientation.
-- This single definition covers odd (one leftover color) and even (two).
def midIndex (head : I→ℕ) (i : I) (r : Fin c) : ℕ :=
  if head i=1 then r.val-s else r.rev.val-s

theorem midIndex_lt (head : I→ℕ) (i : I) (r : Fin c)
    (ht : ¬r.val<s) (hb : ¬r.rev.val<s) :
    midIndex (s:=s) head i r<c-2*s := by
  have h:=Fin.val_rev r
  have hr:=r.isLt
  unfold midIndex
  split_ifs <;> omega

theorem midIndex_inj (head : I→ℕ) (i : I) (r q : Fin c)
    (hrt : ¬r.val<s) (hrb : ¬r.rev.val<s) (hqt : ¬q.val<s) (hqb : ¬q.rev.val<s)
    (he : midIndex (s:=s) head i r=midIndex (s:=s) head i q) : r=q := by
  have h1:=Fin.val_rev r
  have h2:=Fin.val_rev q
  have hr:=r.isLt
  have hq:=q.isLt
  unfold midIndex at he
  split_ifs at he <;> apply Fin.ext <;> omega

noncomputable def rawColor (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ) (i : I) (r : Fin c) : Fin c :=
  if ht : r.val<s then pick (A (S.src (S.flip i))) s (hA.1 _) ⟨r.val,ht⟩ else
  if hb : r.rev.val<s then pick (A (S.src i)) s (hA.1 _) ⟨r.rev.val,hb⟩ else
    pick (unused S A i) (c-2*s) (unused_card S A hA i) ⟨midIndex (s:=s) head i r,midIndex_lt head i r ht hb⟩

theorem raw_top (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ) (i : I) (r : Fin c)
    (ht : r.val<s) :
    rawColor S A hA head i r = pick (A (S.src (S.flip i))) s (hA.1 _) ⟨r.val,ht⟩ := by simp only [rawColor,dif_pos ht]

theorem raw_bottom (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ) (i : I) (r : Fin c)
    (ht : ¬r.val<s) (hb : r.rev.val<s) :
    rawColor S A hA head i r = pick (A (S.src i)) s (hA.1 _) ⟨r.rev.val,hb⟩ := by simp only [rawColor,dif_neg ht,dif_pos hb]

theorem raw_mid (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ) (i : I) (r : Fin c)
    (ht : ¬r.val<s) (hb : ¬r.rev.val<s) :
    rawColor S A hA head i r = pick (unused S A i) (c-2*s) (unused_card S A hA i)
      ⟨midIndex (s:=s) head i r,midIndex_lt head i r ht hb⟩ := by simp only [rawColor,dif_neg ht,dif_neg hb]

theorem rawColor_injective (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ) (i : I) :
    Function.Injective (rawColor S A hA head i) := by
  intro r q he
  by_cases hr : r.val<s
  · rw [raw_top S A hA head i r hr] at he
    have hmem := pick_mem (A (S.src (S.flip i))) s (hA.1 _) ⟨r.val,hr⟩
    by_cases hq : q.val<s
    · rw [raw_top S A hA head i q hq] at he
      exact Fin.ext (congrArg (fun x:Fin s=>x.val) (pick_injective _ s _ he))
    · by_cases hqb : q.rev.val<s
      · rw [raw_bottom S A hA head i q hq hqb] at he
        have hmem' := pick_mem (A (S.src i)) s (hA.1 _) ⟨q.rev.val,hqb⟩
        exact ((Finset.disjoint_left.mp (hA.2 i)) hmem' (he ▸ hmem)).elim
      · rw [raw_mid S A hA head i q hq hqb] at he
        have hmem' := pick_mem (unused S A i) (c-2*s) (unused_card S A hA i) ⟨midIndex (s:=s) head i q,midIndex_lt head i q hq hqb⟩
        rw [←he,unused,mem_sdiff,mem_union] at hmem'
        exact (hmem'.2 (Or.inr hmem)).elim
  · by_cases hrb : r.rev.val<s
    · rw [raw_bottom S A hA head i r hr hrb] at he
      have hmem := pick_mem (A (S.src i)) s (hA.1 _) ⟨r.rev.val,hrb⟩
      by_cases hq : q.val<s
      · rw [raw_top S A hA head i q hq] at he
        have hmem' := pick_mem (A (S.src (S.flip i))) s (hA.1 _) ⟨q.val,hq⟩
        exact ((Finset.disjoint_left.mp (hA.2 i)) (he ▸ hmem) hmem').elim
      · by_cases hqb : q.rev.val<s
        · rw [raw_bottom S A hA head i q hq hqb] at he
          exact Fin.rev_injective (Fin.ext (congrArg (fun x:Fin s=>x.val) (pick_injective _ s _ he)))
        · rw [raw_mid S A hA head i q hq hqb] at he
          have hmem' := pick_mem (unused S A i) (c-2*s) (unused_card S A hA i) ⟨midIndex (s:=s) head i q,midIndex_lt head i q hq hqb⟩
          rw [←he,unused,mem_sdiff,mem_union] at hmem'
          exact (hmem'.2 (Or.inl hmem)).elim
    · rw [raw_mid S A hA head i r hr hrb] at he
      have hmem := pick_mem (unused S A i) (c-2*s) (unused_card S A hA i) ⟨midIndex (s:=s) head i r,midIndex_lt head i r hr hrb⟩
      by_cases hq : q.val<s
      · rw [raw_top S A hA head i q hq] at he
        have hmem' := pick_mem (A (S.src (S.flip i))) s (hA.1 _) ⟨q.val,hq⟩
        rw [he,unused,mem_sdiff,mem_union] at hmem
        exact (hmem.2 (Or.inr hmem')).elim
      · by_cases hqb : q.rev.val<s
        · rw [raw_bottom S A hA head i q hq hqb] at he
          have hmem' := pick_mem (A (S.src i)) s (hA.1 _) ⟨q.rev.val,hqb⟩
          rw [he,unused,mem_sdiff,mem_union] at hmem
          exact (hmem.2 (Or.inl hmem')).elim
        · rw [raw_mid S A hA head i q hq hqb] at he
          exact midIndex_inj head i r q hr hrb hq hqb (congrArg (fun x:Fin (c-2*s)=>x.val) (pick_injective _ (c-2*s) _ he))

noncomputable def rankEquiv (hA : KneserColoring S.src S.flip c s A) (head : I→ℕ) (i : I) :
    Fin c≃Fin c :=
  Equiv.ofBijective (rawColor S A hA head i) ((Fintype.bijective_iff_injective_and_card _).mpr ⟨rawColor_injective S A hA head i,rfl⟩)

end Roommates
#print axioms Roommates.unused
#print axioms Roommates.unused_flip
#print axioms Roommates.unused_card
#print axioms Roommates.pick
#print axioms Roommates.pick_mem
#print axioms Roommates.pick_injective
#print axioms Roommates.pick_congr
#print axioms Roommates.midIndex
#print axioms Roommates.midIndex_lt
#print axioms Roommates.midIndex_inj
#print axioms Roommates.rawColor
#print axioms Roommates.raw_top
#print axioms Roommates.raw_bottom
#print axioms Roommates.raw_mid
#print axioms Roommates.rawColor_injective
#print axioms Roommates.rankEquiv
