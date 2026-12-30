import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
open Finset
namespace PAUHC
section
variable {T V K : Type*} [DecidableEq T] [Field K] [AddCommGroup V] [Module K V] [Module.Finite K V]

noncomputable def hits (F : Finset T) (row : T → V) (z : V →ₗ[K] K) : ℕ := by
  classical
  exact (F.filter fun t => z (row t) ≠ 0).card

omit [DecidableEq T] in
theorem span_basis_tokens (F : Finset T) (row : T → V) :
    ∃ B : Finset T, B ⊆ F ∧ B.card ≤ Module.finrank K V ∧
      (∀ t ∈ F, row t ∈ Submodule.span K (row '' (B : Set T))) := by
  classical
  obtain ⟨b,hb,_,hs,hi⟩ := exists_linearIndepOn_extension
    (v := row) (K := K) (s := ∅) (t := (F : Set T)) (by simp) (Set.empty_subset _)
  have hf : b.Finite := F.finite_toSet.subset hb
  let B := hf.toFinset
  have hB : (B : Set T) = b := hf.coe_toFinset
  refine ⟨B, ?_, ?_, ?_⟩
  · exact fun t ht => hb (by simpa [← hB] using ht)
  · have hil : LinearIndependent K (fun t : B => row t) := by
      change LinearIndepOn K row (B : Set T)
      rw [hB]
      exact hi
    simpa using hil.fintype_card_le_finrank
  · intro t ht
    rw [hB]
    exact hs ⟨t,ht,rfl⟩

omit [DecidableEq T] [Module.Finite K V] in
theorem basis_hit (F B : Finset T) (row : T → V) (z : V →ₗ[K] K)
    (hspan : ∀ t ∈ F, row t ∈ Submodule.span K (row '' (B : Set T)))
    (h : 0 < hits F row z) : 0 < hits B row z := by
  classical
  unfold hits at *
  obtain ⟨t,ht⟩ := Finset.card_pos.mp h
  by_contra! hz
  have hz0 : (B.filter fun t => z (row t) ≠ 0) = ∅ := Finset.card_eq_zero.mp (by omega)
  have hker : Submodule.span K (row '' (B : Set T)) ≤ LinearMap.ker z := by
    apply Submodule.span_le.mpr
    rintro _ ⟨b,hb,rfl⟩
    change row b ∈ z.ker
    rw [LinearMap.mem_ker]
    by_contra hn
    have : b ∈ B.filter (fun t => z (row t) ≠ 0) := mem_filter.mpr ⟨hb,hn⟩
    rw [hz0] at this
    exact notMem_empty b this
  exact (mem_filter.mp ht).2 (hker (hspan t (mem_filter.mp ht).1))

omit [Module.Finite K V] in
theorem hits_split (F B : Finset T) (row : T → V) (z : V →ₗ[K] K)
    (h : B ⊆ F) : hits F row z = hits B row z + hits (F \ B) row z := by
  classical
  unfold hits
  have hu : (B.filter fun t => z (row t) ≠ 0) ∪ ((F \ B).filter fun t => z (row t) ≠ 0) =
      F.filter (fun t => z (row t) ≠ 0) := by
    ext t
    simp only [mem_union,mem_filter,mem_sdiff]
    constructor <;> intro ht
    · rcases ht with ht|ht
      · exact ⟨h ht.1,ht.2⟩
      · exact ⟨ht.1.1,ht.2⟩
    · by_cases hb : t ∈ B
      · exact Or.inl ⟨hb,ht.2⟩
      · exact Or.inr ⟨⟨ht.1,hb⟩,ht.2⟩
  have hd : Disjoint (B.filter fun t => z (row t) ≠ 0) ((F \ B).filter fun t => z (row t) ≠ 0) := by
    apply Finset.disjoint_left.mpr
    intro t hb hf
    exact (mem_sdiff.mp (mem_filter.mp hf).1).2 (mem_filter.mp hb).1
  rw [← hu,Finset.card_union_of_disjoint hd]

omit [DecidableEq T] [Module.Finite K V] in
theorem hits_mono (F B : Finset T) (row : T → V) (z : V →ₗ[K] K) (h : B ⊆ F) :
    hits B row z ≤ hits F row z := by
  classical
  unfold hits
  exact card_le_card (filter_subset_filter (fun t => z (row t) ≠ 0) h)

theorem clipped_basis_layers (F : Finset T) (row : T → V) (q : ℕ) :
    ∃ R : Finset T, R ⊆ F ∧ R.card ≤ q * Module.finrank K V ∧
      ∀ z : V →ₗ[K] K, min q (hits R row z) = min q (hits F row z) := by
  classical
  induction q generalizing F with
  | zero => exact ⟨∅, empty_subset _, by simp, by simp⟩
  | succ q ih =>
    obtain ⟨B,hB,hcard,hspan⟩ := span_basis_tokens (K := K) F row
    obtain ⟨R,hR,hcR,hclip⟩ := ih (F \ B)
    have hdis : Disjoint B R := by
      apply Finset.disjoint_left.mpr
      intro a ha hb
      exact (mem_sdiff.mp (hR hb)).2 ha
    have hsub : B ∪ R ⊆ F := union_subset hB (hR.trans sdiff_subset)
    refine ⟨B ∪ R,hsub,?_,?_⟩
    · rw [card_union_of_disjoint hdis,Nat.succ_mul]
      omega
    · intro z
      have hs := hits_split F B row z hB
      have ht := hits_split (B ∪ R) B row z (subset_union_left)
      have hu : (B ∪ R) \ B = R := by
        ext a
        simp only [mem_sdiff,mem_union]
        constructor
        · rintro ⟨h|h,hn⟩
          · exact (hn h).elim
          · exact h
        · intro h
          exact ⟨Or.inr h,fun h' => (Finset.disjoint_left.mp hdis h' h)⟩
      rw [hu] at ht
      have hm := hits_mono F (B ∪ R) row z hsub
      by_cases hz : 0 < hits F row z
      · have hb := basis_hit F B row z hspan hz
        have hc := hclip z
        omega
      · omega
end
end PAUHC
#print axioms PAUHC.span_basis_tokens
#print axioms PAUHC.basis_hit
#print axioms PAUHC.hits_split
#print axioms PAUHC.hits_mono
#print axioms PAUHC.clipped_basis_layers
open Finset
namespace PAUHC
section
variable {I T U E Q : Type*} [DecidableEq E]
def clip (q a : ℕ) : ℕ := min q a

theorem clip_add (q a b : ℕ) : clip q (a+b) = clip q (clip q a + clip q b) := by
  unfold clip
  omega

theorem clip_sum (F : Finset I) (q : ℕ) (a : I → ℕ) :
    clip q (∑ i ∈ F, a i) = clip q (∑ i ∈ F, clip q (a i)) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp [clip]
  | insert i F hi ih =>
    simp only [sum_insert hi]
    rw [clip_add q (a i),ih]
    unfold clip
    omega

theorem clip_sum_congr (F : Finset I) (q : ℕ) (a b : I → ℕ)
    (h : ∀ i ∈ F, clip q (a i) = clip q (b i)) :
    clip q (∑ i ∈ F, a i) = clip q (∑ i ∈ F, b i) := by
  rw [clip_sum F q a,clip_sum F q b]
  congr 1
  exact sum_congr rfl h

noncomputable def count (F : Finset T) (P : T → Prop) : ℕ := by
  classical
  exact (F.filter P).card

theorem count_eq_sum (F : Finset T) (P : T → Prop) :
    count F P = by classical exact ∑ x ∈ F, if P x then 1 else 0 := by
  classical
  simp [count]

theorem product_count (F : Finset T) (G : Finset U) (P : T → U → Prop) :
    count (F ×ˢ G) (fun x => P x.1 x.2) = ∑ y ∈ G, count F (fun x => P x y) := by
  classical
  simp only [count_eq_sum]
  rw [Finset.sum_product]
  exact Finset.sum_comm

theorem product_replace (F F' : Finset T) (G G' : Finset U) (q : ℕ) (P : T → U → Prop)
    (hF : ∀ y ∈ G, clip q (count F (fun x => P x y)) = clip q (count F' (fun x => P x y)))
    (hG : ∀ x ∈ F', clip q (count G (P x)) = clip q (count G' (P x))) :
    clip q (count (F ×ˢ G) (fun x => P x.1 x.2)) =
      clip q (count (F' ×ˢ G') (fun x => P x.1 x.2)) := by
  classical
  calc
    _ = clip q (count (F' ×ˢ G) (fun x => P x.1 x.2)) := by
      rw [product_count, product_count]
      exact clip_sum_congr G q _ _ hF
    _ = _ := by
      simp only [count_eq_sum]
      rw [Finset.sum_product,Finset.sum_product]
      exact clip_sum_congr F' q _ _ (by simpa only [count_eq_sum] using hG)

theorem disjoint_token_union_inj (A B : Finset E) (h : Disjoint A B)
    (X X' Y Y' : Finset E) (hx : X ⊆ A) (hx' : X' ⊆ A) (hy : Y ⊆ B) (hy' : Y' ⊆ B)
    (he : X ∪ Y = X' ∪ Y') : X = X' ∧ Y = Y' := by
  have hi (X Y : Finset E) (hx : X ⊆ A) (hy : Y ⊆ B) : (X ∪ Y) ∩ A = X := by
    ext x
    simp only [mem_inter, mem_union]
    constructor
    · rintro ⟨hX|hY,hA⟩
      · exact hX
      · exact ((Finset.disjoint_left.mp h) hA (hy hY)).elim
    · intro hx0
      exact ⟨Or.inl hx0,hx hx0⟩
  have hj (X Y : Finset E) (hx : X ⊆ A) (hy : Y ⊆ B) : (X ∪ Y) ∩ B = Y := by
    ext x
    simp only [mem_inter, mem_union]
    constructor
    · rintro ⟨hX|hY,hB⟩
      · exact ((Finset.disjoint_left.mp h) (hx hX) hB).elim
      · exact hY
    · intro hy0
      exact ⟨Or.inr hy0,hy hy0⟩
  exact ⟨(hi X Y hx hy).symm.trans (he ▸ hi X' Y' hx' hy'),
    (hj X Y hx hy).symm.trans (he ▸ hj X' Y' hx' hy')⟩
noncomputable def joinTokens (F G : Finset (Finset E)) : Finset (Finset E) :=
  (F ×ˢ G).image (fun x => x.1 ∪ x.2)

theorem join_count (A B : Finset E) (h : Disjoint A B) (F G : Finset (Finset E))
    (hf : ∀ X ∈ F, X ⊆ A) (hg : ∀ Y ∈ G, Y ⊆ B)
    (P : Finset E → Prop) :
    count (joinTokens F G) P = count (F ×ˢ G) (fun x => P (x.1 ∪ x.2)) := by
  classical
  unfold count joinTokens
  have he : ((F ×ˢ G).image (fun x => x.1 ∪ x.2)).filter P =
      ((F ×ˢ G).filter (fun x => P (x.1 ∪ x.2))).image (fun x => x.1 ∪ x.2) := by
    ext a
    simp only [mem_filter,mem_image,mem_product]
    constructor
    · rintro ⟨⟨x,hx,rfl⟩,hp⟩
      exact ⟨x,⟨hx,hp⟩,rfl⟩
    · rintro ⟨x,⟨hx,hp⟩,rfl⟩
      exact ⟨⟨x,hx,rfl⟩,hp⟩
  rw [he,card_image_of_injOn]
  intro x hx y hy hxy
  have hx' := mem_product.mp (mem_filter.mp hx).1
  have hy' := mem_product.mp (mem_filter.mp hy).1
  exact Prod.ext (disjoint_token_union_inj A B h _ _ _ _ (hf _ hx'.1)
    (hf _ hy'.1) (hg _ hx'.2) (hg _ hy'.2) hxy).1
    (disjoint_token_union_inj A B h _ _ _ _ (hf _ hx'.1)
    (hf _ hy'.1) (hg _ hx'.2) (hg _ hy'.2) hxy).2

noncomputable def completionCount (F : Finset (Finset E)) (Q : Finset E)
    (P : Finset E → Prop) (q : ℕ) : ℕ :=
  clip q (count F (fun X => P (X ∪ Q)))

theorem join_completion_replace (A B : Finset E) (h : Disjoint A B)
    (F F' G G' : Finset (Finset E)) (hf : ∀ X ∈ F, X ⊆ A)
    (hf' : ∀ X ∈ F', X ⊆ A) (hg : ∀ Y ∈ G, Y ⊆ B)
    (hg' : ∀ Y ∈ G', Y ⊆ B) (P : Finset E → Prop) (q : ℕ)
    (hF : ∀ Q, Disjoint Q A → completionCount F Q P q = completionCount F' Q P q)
    (hG : ∀ Q, Disjoint Q B → completionCount G Q P q = completionCount G' Q P q)
    (Q : Finset E) (hQA : Disjoint Q A) (hQB : Disjoint Q B) :
    completionCount (joinTokens F G) Q P q = completionCount (joinTokens F' G') Q P q := by
  unfold completionCount
  rw [join_count A B h F G hf hg,join_count A B h F' G' hf' hg']
  refine product_replace F F' G G' q (fun x y => P (x ∪ y ∪ Q)) ?_ ?_
  · intro y hy
    have hd : Disjoint (y ∪ Q) A := disjoint_union_left.mpr
      ⟨(h.symm.mono_left (hg y hy)),hQA⟩
    simpa [completionCount,union_assoc] using hF (y ∪ Q) hd
  · intro x hx
    have hd : Disjoint (x ∪ Q) B := disjoint_union_left.mpr
      ⟨(h.mono_left (hf' x hx)),hQB⟩
    simpa [completionCount,union_assoc,union_comm,union_left_comm] using hG (x ∪ Q) hd
end
end PAUHC
#print axioms PAUHC.clip_add
#print axioms PAUHC.clip_sum
#print axioms PAUHC.clip_sum_congr
#print axioms PAUHC.count_eq_sum
#print axioms PAUHC.product_count
#print axioms PAUHC.product_replace
#print axioms PAUHC.disjoint_token_union_inj
#print axioms PAUHC.join_count
#print axioms PAUHC.join_completion_replace
open Finset
namespace PAUHC
section
variable {S : Type*} [Fintype S] [DecidableEq S]
def StableCut (A : S → S → Prop) (a : S) (f : S → Bool) : Prop :=
  f a = false ∧ ∀ x y, A x y → f x = f y

omit [Fintype S] [DecidableEq S] in
theorem stable_eqv {A : S → S → Prop} {a : S} {f : S → Bool}
    (h : StableCut A a f) {x y : S} (hxy : Relation.EqvGen A x y) : f x = f y := by
  induction hxy with
  | rel x y hxy => exact h.2 x y hxy
  | refl x => rfl
  | symm x y hxy ih => exact ih.symm
  | trans x y z hxy hyz ih₁ ih₂ => exact ih₁.trans ih₂

def classes (A : S → S → Prop) : Setoid S where
  r := Relation.EqvGen A
  iseqv := ⟨Relation.EqvGen.refl,(fun h => Relation.EqvGen.symm _ _ h),(fun h₁ h₂ => Relation.EqvGen.trans _ _ _ h₁ h₂)⟩

noncomputable def stableEquiv (A : S → S → Prop) (a : S) :
    {f : S → Bool // StableCut A a f} ≃
      ({z : Quotient (classes A) // z ≠ Quotient.mk (classes A) a} → Bool) := by
  classical
  let s := classes A
  let base : Quotient s := Quotient.mk s a
  let down (f : {f : S → Bool // StableCut A a f}) : Quotient s → Bool :=
    @Quotient.lift S Bool s f.val (fun _ _ h => stable_eqv f.property (show Relation.EqvGen A _ _ from h))
  let up (g : {z : Quotient s // z ≠ base} → Bool) (x : S) : Bool :=
    if h : Quotient.mk s x = base then false else g ⟨Quotient.mk s x,h⟩
  refine ⟨fun f z => down f z.val,fun g => ⟨up g,?_⟩,?_ ,?_⟩
  · constructor
    · simp [up,base]
    · intro x y hxy
      have h : Quotient.mk s x = Quotient.mk s y := @Quotient.sound S s x y (Relation.EqvGen.rel x y hxy)
      unfold up
      rw [h]
  · intro f
    apply Subtype.ext
    funext x
    change up (fun z => down f z.val) x = f.val x
    unfold up
    split
    · rename_i h
      have hx : Relation.EqvGen A x a := @Quotient.exact S s x a h
      exact f.property.1.symm.trans (stable_eqv f.property hx).symm
    · rfl
  · intro g
    funext z
    obtain ⟨z,hz⟩ := z
    induction z using Quotient.inductionOn with
    | _ x =>
      change up g x = g ⟨Quotient.mk s x,hz⟩
      exact dif_neg hz

omit [DecidableEq S] in
theorem stable_count (A : S → S → Prop) (a : S) :
    Nat.card {f : S → Bool // StableCut A a f} =
      2 ^ Nat.card {z : Quotient (classes A) // z ≠ Quotient.mk (classes A) a} := by
  rw [Nat.card_congr (stableEquiv A a),Nat.card_fun]
  simp

omit [DecidableEq S] in
theorem stable_connected (A : S → S → Prop) (a : S) :
    Nat.card {f : S → Bool // StableCut A a f} = 1 ↔
      ∀ x y, Relation.EqvGen A x y := by
  classical
  rw [stable_count]
  constructor
  · intro h x y
    have hzero : Nat.card {z : Quotient (classes A) // z ≠ Quotient.mk (classes A) a} = 0 := by
      by_contra hn
      obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero hn
      rw [hn,pow_succ] at h
      omega
    have he : IsEmpty {z : Quotient (classes A) // z ≠ Quotient.mk (classes A) a} :=
      Nat.card_eq_zero.mp hzero |>.resolve_right (fun h => h.false)
    have hbase (x : S) : Quotient.mk (classes A) x = Quotient.mk (classes A) a := by
      by_contra hn
      exact he.false ⟨_,hn⟩
    exact @Quotient.exact S (classes A) x y ((hbase x).trans (hbase y).symm)
  · intro h
    haveI : IsEmpty {z : Quotient (classes A) // z ≠ Quotient.mk (classes A) a} := ⟨by
      rintro ⟨z,hz⟩
      induction z using Quotient.inductionOn with
      | _ x => exact hz (@Quotient.sound S (classes A) x a (h x a))⟩
    simp

noncomputable def cutRow (A : S → S → Prop) (a : S) :
    {f : S → Bool // f a = false} → ZMod 2 := by
  classical
  exact fun f => if ∀ x y, A x y → f.val x = f.val y then 1 else 0

theorem cut_dot (A B : S → S → Prop) (a : S) :
    (∑ f : {f : S → Bool // f a = false}, cutRow A a f * cutRow B a f) =
      (Nat.card {f : S → Bool // StableCut (fun x y => A x y ∨ B x y) a f} : ZMod 2) := by
  classical
  let P (f : {f : S → Bool // f a = false}) : Prop := ∀ x y, A x y ∨ B x y → f.val x = f.val y
  have hr (f : {f : S → Bool // f a = false}) : cutRow A a f * cutRow B a f = if P f then 1 else 0 := by
    have he : P f ↔ (∀ x y, A x y → f.val x = f.val y) ∧ (∀ x y, B x y → f.val x = f.val y) := by
      constructor
      · intro h
        exact ⟨fun x y hxy => h x y (Or.inl hxy),fun x y hxy => h x y (Or.inr hxy)⟩
      · intro h x y hxy
        exact hxy.elim (h.1 x y) (h.2 x y)
    unfold cutRow
    by_cases hA : ∀ x y, A x y → f.val x = f.val y <;>
      by_cases hB : ∀ x y, B x y → f.val x = f.val y
    · rw [if_pos hA,if_pos hB,if_pos (he.mpr ⟨hA,hB⟩),one_mul]
    · rw [if_pos hA,if_neg hB,if_neg (fun h => hB (he.mp h).2),mul_zero]
    · rw [if_neg hA,if_pos hB,if_neg (fun h => hA (he.mp h).1),zero_mul]
    · rw [if_neg hA,if_neg hB,if_neg (fun h => hA (he.mp h).1),zero_mul]
  simp only [hr]
  have hs : (∑ f, if P f then (1 : ZMod 2) else 0) = ((Finset.univ.filter P).card : ZMod 2) := by
    exact Finset.sum_boole P Finset.univ
  rw [hs]
  congr 1
  rw [← Fintype.card_coe, ← Nat.card_eq_fintype_card]
  apply Nat.card_congr
  exact {
    toFun := fun f => ⟨f.val.val, f.val.property, (mem_filter.mp f.property).2⟩
    invFun := fun f => ⟨⟨f.val,f.property.1⟩,mem_filter.mpr ⟨mem_univ _,f.property.2⟩⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }

theorem cut_connected (A B : S → S → Prop) (a : S) :
    (∑ f : {f : S → Bool // f a = false}, cutRow A a f * cutRow B a f) = 1 ↔
      ∀ x y, Relation.EqvGen (fun x y => A x y ∨ B x y) x y := by
  classical
  rw [cut_dot,stable_count]
  let k := Nat.card {z : Quotient (classes (fun x y => A x y ∨ B x y)) //
    z ≠ Quotient.mk _ a}
  change ((2 ^ k : ℕ) : ZMod 2) = 1 ↔ _
  have h : ((2 ^ k : ℕ) : ZMod 2) = 1 ↔ 2 ^ k = 1 := by
    cases k with
    | zero => simp
    | succ n =>
      rw [pow_succ]
      constructor
      · intro hn
        exfalso
        push_cast at hn
        simp at hn
        exact (show (2 : ZMod 2) ≠ 1 by decide) hn.2
      · omega
  rw [h,← stable_count]
  exact stable_connected _ _
end
end PAUHC
#print axioms PAUHC.stable_eqv
#print axioms PAUHC.stableEquiv
#print axioms PAUHC.stable_count
#print axioms PAUHC.stable_connected
#print axioms PAUHC.cut_dot
#print axioms PAUHC.cut_connected

namespace PAUHC
section
variable {S T : Type*} [Fintype S] [DecidableEq S] [DecidableEq T]

noncomputable def cutQuery (a : S) (B : S → S → Prop) :
    ({f : S → Bool // f a = false} → ZMod 2) →ₗ[ZMod 2] ZMod 2 where
  toFun r := ∑ f, r f * cutRow B a f
  map_add' x y := by simp [add_mul,Finset.sum_add_distrib]
  map_smul' c x := by simp [mul_assoc,Finset.mul_sum]

theorem cut_query_iff (a : S) (A B : S → S → Prop) :
    cutQuery a B (cutRow A a) ≠ 0 ↔ ∀ x y, Relation.EqvGen (fun x y => A x y ∨ B x y) x y := by
  have hz : ∀ z : ZMod 2, z ≠ 0 ↔ z = 1 := by decide
  rw [hz]
  exact cut_connected A B a

noncomputable def connectedHits (F : Finset T) (G : T → S → S → Prop) (B : S → S → Prop) : ℕ := by
  classical
  exact (F.filter fun t => ∀ x y, Relation.EqvGen (fun x y => G t x y ∨ B x y) x y).card

omit [DecidableEq T] in
theorem cut_hits_eq (F : Finset T) (G : T → S → S → Prop) (a : S) (B : S → S → Prop) :
    hits F (fun t => cutRow (G t) a) (cutQuery a B) = connectedHits F G B := by
  classical
  unfold hits connectedHits
  congr 1
  ext t
  simp only [mem_filter,cut_query_iff]

noncomputable def anchorEquiv (a : S) :
    {f : S → Bool // f a = false} ≃ ({x : S // x ≠ a} → Bool) := by
  classical
  refine ⟨fun f x => f.val x.val,fun g => ⟨fun x => if h : x = a then false else g ⟨x,h⟩,by simp⟩,?_ ,?_⟩
  · intro f
    apply Subtype.ext
    funext x
    dsimp only
    split
    · rename_i h
      subst x
      exact f.property.symm
    · rfl
  · intro g
    funext x
    dsimp only
    exact dif_neg x.property

theorem anchor_card (a : S) :
    Fintype.card {f : S → Bool // f a = false} = 2 ^ (Fintype.card S - 1) := by
  classical
  rw [Fintype.card_congr (anchorEquiv a),Fintype.card_fun]
  simp [Fintype.card_subtype_compl]

theorem all_connectivity_clipped (a : S) (F : Finset T) (G : T → S → S → Prop) (q : ℕ) :
    ∃ R : Finset T, R ⊆ F ∧ R.card ≤ q * 2 ^ (Fintype.card S - 1) ∧
      ∀ B : S → S → Prop, min q (connectedHits R G B) = min q (connectedHits F G B) := by
  classical
  obtain ⟨R,hR,hcard,hclip⟩ := clipped_basis_layers (K := ZMod 2) F (fun t => cutRow (G t) a) q
  refine ⟨R,hR,?_ ,?_⟩
  · simpa [Module.finrank_pi,anchor_card] using hcard
  · intro B
    simpa only [cut_hits_eq] using hclip (cutQuery a B)

end
end PAUHC
#print axioms PAUHC.cut_query_iff
#print axioms PAUHC.cut_hits_eq
#print axioms PAUHC.anchorEquiv
#print axioms PAUHC.anchor_card
#print axioms PAUHC.all_connectivity_clipped

namespace PAUHC
section
variable {E : Type*} [DecidableEq E]

theorem edge_status_replace (A : Finset E) (e : E) (he : e ∉ A)
    (F F' : Finset (Finset E)) (hf : ∀ X ∈ F, X ⊆ A) (hf' : ∀ X ∈ F', X ⊆ A)
    (G : Finset (Finset E)) (hg : ∀ Y ∈ G, Y ⊆ {e}) (P : Finset E → Prop) (q : ℕ)
    (hF : ∀ Q, Disjoint Q A → completionCount F Q P q = completionCount F' Q P q)
    (Q : Finset E) (hQA : Disjoint Q A) (hQe : e ∉ Q) :
    completionCount (joinTokens F G) Q P q = completionCount (joinTokens F' G) Q P q := by
  have hAe : Disjoint A {e} := by simpa using he
  have hQ : Disjoint Q {e} := by simpa using hQe
  exact join_completion_replace A {e} hAe F F' G G hf hf' hg hg P q hF (fun _ _ => rfl) Q hQA hQ

theorem valid_filter_preserves (F : Finset (Finset E)) (Q : Finset E) (P valid : Finset E → Prop)
    [DecidablePred valid] (q : ℕ) (h : ∀ X ∈ F, P (X ∪ Q) → valid X) :
    completionCount (F.filter valid) Q P q = completionCount F Q P q := by
  classical
  unfold completionCount count
  congr 2
  ext X
  simp only [mem_filter]
  aesop

end

section
variable {S T Q : Type*} [Fintype S] [DecidableEq S] [DecidableEq T]

theorem compatibility_compression (a : S) (F : Finset T) (G : T → S → S → Prop)
    (C : T → Q → Prop) (q : ℕ)
    (h : ∀ z : Q, (∀ t ∈ F, ¬ C t z) ∨ ∃ B : S → S → Prop,
      ∀ t ∈ F, C t z ↔ ∀ x y, Relation.EqvGen (fun x y => G t x y ∨ B x y) x y) :
    ∃ R : Finset T, R ⊆ F ∧ R.card ≤ q * 2 ^ (Fintype.card S - 1) ∧
      ∀ z : Q, clip q (count R (fun t => C t z)) = clip q (count F (fun t => C t z)) := by
  classical
  obtain ⟨R,hR,hcard,hclip⟩ := all_connectivity_clipped a F G q
  refine ⟨R,hR,hcard,?_⟩
  intro z
  rcases h z with h0|⟨B,hB⟩
  · have he (X : Finset T) (hx : X ⊆ F) : X.filter (fun t => C t z) = ∅ := by
      ext t
      simp only [mem_filter,notMem_empty,iff_false]
      exact fun ht => h0 t (hx ht.1) ht.2
    unfold count
    rw [he R hR,he F (Subset.refl _)]
  · have he (X : Finset T) (hx : X ⊆ F) : count X (fun t => C t z) = connectedHits X G B := by
      unfold count connectedHits
      congr 1
      ext t
      simp only [mem_filter]
      constructor
      · exact fun ht => ⟨ht.1,(hB t (hx ht.1)).mp ht.2⟩
      · exact fun ht => ⟨ht.1,(hB t (hx ht.1)).mpr ht.2⟩
    rw [he R hR,he F (Subset.refl _)]
    exact hclip B

end
end PAUHC
#print axioms PAUHC.edge_status_replace
#print axioms PAUHC.valid_filter_preserves
#print axioms PAUHC.compatibility_compression
