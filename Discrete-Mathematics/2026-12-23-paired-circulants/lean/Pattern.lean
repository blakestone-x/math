import Radix
import Mathlib.Tactic.Abel
import Mathlib.Data.ZMod.QuotientRing

/-! Signed order-99 pattern. We use each label in either parity
of order 198. The two systems share their ambient group.
Adapted from Lewis.assemble in the frontiers release. -/
namespace Twin
open Finset
abbrev Ix := Fin 7

def lab (e : ZMod 2) (i : Ix) : ℤ :=
  2*([6,11,12,22,24,44,48] : List ℤ).get i + 99*(e.val : ℤ)

def sp (e : ZMod 2) : ℤ := 6 + 99*(e.val : ℤ)
def par : ZMod 198 →+ ZMod 2 :=
  (ZMod.castHom (by decide : 2 ∣ 198) (ZMod 2)).toAddMonoidHom

theorem lab_par : ∀ e i, par (lab e i) = e := by decide +kernel
theorem sp_par : ∀ e, par (sp e) = e := by decide +kernel

variable (e : ZMod 2)
private def signed (i : Ix) (b : Bool) : ZMod 198 :=
  if b then lab e i else -(lab e i : ZMod 198)

private def represented (z : ZMod 198) : Prop :=
  z = 0 ∨ (∃ i : Ix, ∃ b : Bool, z = (sp e : ZMod 198) + signed e i b ∨ -z = (sp e : ZMod 198) + signed e i b) ∨
  ∃ i k : Ix, i ≠ k ∧ ∃ b c : Bool, z = signed e i b + signed e k c

private instance (z : ZMod 198) : Decidable (represented e z) := by
  unfold represented
  infer_instance

set_option maxRecDepth 8192 in
set_option maxHeartbeats 12000000 in
private theorem seedFin : ∀ e : ZMod 2, ∀ z : Fin 198, par (z.val : ZMod 198) = 0 → represented e (z.val : ZMod 198) := by decide +kernel

private theorem seed (z : ZMod 198) (hz : par z = 0) : represented e z := by
  have h : represented e (z.val : ZMod 198) := seedFin e ⟨z.val,z.val_lt⟩ (by change par (z.val : ZMod 198)=0; rwa [ZMod.natCast_zmod_val])
  rwa [ZMod.natCast_zmod_val] at h

theorem assemble {G : Type} [AddCommGroup G] (f : G →+ ZMod 198)
    (B : Finset G) (Y : Ix → Finset G) (M : ℕ)
    (hB : B.card ≤ M) (hY : ∀ i, (Y i).card ≤ M)
    (pb : ∀ x ∈ B, par (f x) = e) (py : ∀ i, ∀ x ∈ Y i, par (f x) = e)
    (ss : ∀ z : G, f z = 0 → ∃ a ∈ B, ∃ b ∈ B, a-b=z)
    (mixed : ∀ (i : Ix) (z : G), f z = (sp e : ZMod 198) + (lab e i : ZMod 198) →
      ∃ a ∈ B, ∃ b ∈ Y i, a+b=z)
    (ord : ∀ (i k : Ix), i ≠ k → ∀ z : G, f z = (lab e i : ZMod 198) + (lab e k : ZMod 198) →
      ∃ a ∈ Y i, ∃ b ∈ Y k, a+b=z)
    (translate : ∀ i : Ix, ∃ u : G, f u = 2 * (lab e i : ZMod 198) ∧ ∀ a ∈ Y i, u-a ∈ Y i) :
    ∃ S : Finset G, S.card ≤ 16*M ∧ (∀ a ∈ S, -a ∈ S) ∧
      (∀ x ∈ S, par (f x) = e) ∧ ∀ z : G, par (f z) = 0 → ∃ a ∈ S, ∃ b ∈ S, a+b=z := by
  classical
  let T := B ∪ (univ.biUnion Y)
  let S := T ∪ T.image Neg.neg
  have ht : T.card ≤ 8*M := by
    have hc := card_biUnion_le_card_mul univ Y M (fun i _ => hY i)
    rw [card_univ, Fintype.card_fin] at hc
    exact (card_union_le _ _).trans (by omega)
  have hs : S.card ≤ 16*M := by
    have hc : (T.image Neg.neg).card ≤ T.card := card_image_le
    exact (card_union_le _ _).trans (by omega)
  have color (x) (hx : x ∈ T) : par (f x)=e := by
    rcases mem_union.mp hx with h|h
    · exact pb _ h
    obtain ⟨i,_,hi⟩ := mem_biUnion.mp h
    exact py i x hi
  have parity : ∀ x ∈ S, par (f x)=e := by
    intro x hx
    rcases mem_union.mp hx with h|h
    · exact color _ h
    obtain ⟨y,hy,rfl⟩ := mem_image.mp h
    rw [map_neg,map_neg,color _ hy,show -e=e from (by decide : ∀ e : ZMod 2, -e=e) e]
  have bmem (a : G) (ha : a ∈ B) : a ∈ S :=
    mem_union.mpr (.inl (mem_union.mpr (.inl ha)))
  have ymem (i : Ix) (a : G) (ha : a ∈ Y i) : a ∈ S :=
    mem_union.mpr (.inl (mem_union.mpr (.inr (mem_biUnion.mpr ⟨i,mem_univ _,ha⟩))))
  have neg (a : G) (ha : a ∈ S) : -a ∈ S := by
    rcases mem_union.mp ha with h|h
    · exact mem_union.mpr (.inr (mem_image_of_mem _ h))
    obtain ⟨x,hx,rfl⟩ := mem_image.mp h
    exact mem_union.mpr (.inl (by rwa [neg_neg]))
  have shift (i : Ix) (b : Bool) : ∃ u : G, f u = (lab e i : ZMod 198) - signed e i b ∧
      ∀ a ∈ Y i, a-u ∈ S := by
    cases b
    · obtain ⟨u,hf,hc⟩ := translate i
      refine ⟨u,by simp [hf,signed,two_mul],?_⟩
      intro a ha
      simpa using neg _ (ymem i _ (hc a ha))
    · exact ⟨0,by simp [signed], fun a ha => by simpa using ymem i _ ha⟩
  have mix (i : Ix) (b : Bool) (z : G) (hz : f z = (sp e : ZMod 198) + signed e i b) :
      ∃ a ∈ S, ∃ c ∈ S, a+c=z := by
    obtain ⟨u,hu,hmem⟩ := shift i b
    obtain ⟨a,ha,c,hc,he⟩ := mixed i (z+u) (by rw [map_add,hz,hu]; abel)
    exact ⟨a,bmem _ ha,_,hmem _ hc,by rw [← add_sub_assoc, he, add_sub_cancel_right]⟩
  refine ⟨S,hs,neg,parity,?_⟩
  intro z hz
  rcases seed e (f z) hz with h|⟨i,b,h|h⟩|⟨i,k,hik,b,c,h⟩
  · obtain ⟨a,ha,b,hb,he⟩ := ss z h
    exact ⟨a,bmem _ ha,-b,neg _ (bmem _ hb),by rwa [← sub_eq_add_neg]⟩
  · exact mix i b z h
  · obtain ⟨a,ha,c,hc,he⟩ := mix i b (-z) (by rwa [map_neg])
    exact ⟨-a,neg _ ha,-c,neg _ hc,by rw [← neg_add, he, neg_neg]⟩
  · obtain ⟨u,hu,hmem⟩ := shift i b
    obtain ⟨v,hv,hmem'⟩ := shift k c
    obtain ⟨a,ha,d,hd,he⟩ := ord i k hik (z+u+v) (by
      rw [map_add,map_add,h,hu,hv]; abel)
    refine ⟨_,hmem _ ha,_,hmem' _ hd,?_⟩
    calc
      _ = a+d-u-v := by abel
      _ = z := by rw [he]; abel

#print axioms assemble
end Twin
