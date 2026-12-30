import Mathlib.Tactic
import Mathlib.Data.Finset.Card
namespace BranchwidthOmission
open Finset
variable {V : Type*} [DecidableEq V]

def MidTriple (S P : Finset V) (k : ℕ) (W : Finset (Finset V)) (M : Fin 3 → Finset V) : Prop :=
  (∀ i, M i ⊆ S ∧ (M i).card ≤ k) ∧
  (∀ i j, i ≠ j → M i ∪ M j = S) ∧
  P ⊆ M 2 ∧ (∀ w ∈ W, ∃ i, w ⊆ M i)

def OmitTriple (S P : Finset V) (d : ℕ) (W : Finset (Finset V)) (U : Fin 3 → Finset V) : Prop :=
  (∀ i, U i ⊆ S ∧ (U i).card = d) ∧
  (∀ i j, i ≠ j → Disjoint (U i) (U j)) ∧
  Disjoint P (U 2) ∧ (∀ w ∈ W, ∃ i, Disjoint w (U i))

theorem mid_omit_iff (S P : Finset V) (k : ℕ) (W : Finset (Finset V))
    (hP : P ⊆ S) (hW : ∀ w ∈ W, w ⊆ S) (hks : k ≤ S.card) :
    (∃ M, MidTriple S P k W M) ↔ (∃ U, OmitTriple S P (S.card-k) W U) := by
  constructor
  · rintro ⟨M, hM, hu, hp, hw⟩
    have hsub : ∀ i, S.card-k ≤ (S \ M i).card := by
      intro i
      rw [card_sdiff_of_subset (hM i).1]
      exact Nat.sub_le_sub_left (hM i).2 _
    choose U hU hcard using fun i => exists_subset_card_eq (hsub i)
    have hs : ∀ i, U i ⊆ S := fun i => (hU i).trans sdiff_subset
    refine ⟨U, fun i => ⟨hs i,hcard i⟩, ?_, ?_, ?_⟩
    · intro i j hij
      rw [disjoint_left]
      intro v hi hj
      have hi' := mem_sdiff.mp (hU i hi)
      have hj' := mem_sdiff.mp (hU j hj)
      have hv : v ∈ M i ∪ M j := by rw [hu i j hij]; exact hi'.1
      rcases mem_union.mp hv with hv|hv
      · exact hi'.2 hv
      · exact hj'.2 hv
    · rw [disjoint_left]
      intro x hx hu
      exact (mem_sdiff.mp (hU 2 hu)).2 (hp hx)
    · intro w hw'
      obtain ⟨i,hi⟩ := hw w hw'
      refine ⟨i, ?_⟩
      rw [disjoint_left]
      intro v hv hu
      exact (mem_sdiff.mp (hU i hu)).2 (hi hv)
  · rintro ⟨U, hU, hd, hp, hw⟩
    refine ⟨fun i => S \ U i, ?_, ?_, ?_, ?_⟩
    · intro i
      refine ⟨sdiff_subset, ?_⟩
      rw [card_sdiff_of_subset (hU i).1, (hU i).2]
      omega
    · intro i j hij
      ext v
      simp only [mem_union,mem_sdiff]
      constructor
      · aesop
      · intro h
        by_cases hi : v ∈ U i
        · right
          exact ⟨h, fun hj => disjoint_left.mp (hd i j hij) hi hj⟩
        · exact Or.inl ⟨h,hi⟩
    · intro v hv
      exact mem_sdiff.mpr ⟨hP hv, fun hu => disjoint_left.mp hp hv hu⟩
    · intro w h
      obtain ⟨i,hi⟩ := hw w h
      refine ⟨i,fun v hv => mem_sdiff.mpr ⟨hW w h hv, fun hu => disjoint_left.mp hi hv hu⟩⟩

/-- After guessing U1 and U0, R is precisely the uncolored remainder. -/
def Cooccur (W : Finset (Finset V)) (U1 R : Finset V) (x y : V) : Prop :=
  x ∈ R ∧ y ∈ R ∧ ∃ w ∈ W, ¬ Disjoint w U1 ∧ x ∈ w ∧ y ∈ w

def NoRainbow (W : Finset (Finset V)) (U1 U2 U3 : Finset V) : Prop :=
  ∀ w ∈ W, Disjoint w U1 ∨ Disjoint w U2 ∨ Disjoint w U3

theorem noRainbow_iff_monochromatic (W : Finset (Finset V)) (U1 R U2 U3 : Finset V)
    (hp : U2 ∪ U3 = R) (hd : Disjoint U2 U3) :
    NoRainbow W U1 U2 U3 ↔
      (∀ x y, Cooccur W U1 R x y → (x ∈ U2 ↔ y ∈ U2)) := by
  constructor
  · intro h x y ⟨hx,hy,w,hw,h1,hxw,hyw⟩
    have hx' : x ∈ U2 ∨ x ∈ U3 := mem_union.mp (hp ▸ hx)
    have hy' : y ∈ U2 ∨ y ∈ U3 := mem_union.mp (hp ▸ hy)
    rcases h w hw with h|h|h
    · contradiction
    · have hnx := fun h2 => disjoint_left.mp h hxw h2
      have hny := fun h2 => disjoint_left.mp h hyw h2
      exact iff_of_false hnx hny
    · have hx2 : x ∈ U2 := hx'.resolve_right (fun h3 => disjoint_left.mp h hxw h3)
      have hy2 : y ∈ U2 := hy'.resolve_right (fun h3 => disjoint_left.mp h hyw h3)
      exact iff_of_true hx2 hy2
  · intro h w hw
    by_cases h1 : Disjoint w U1
    · exact Or.inl h1
    · right
      by_cases h2 : Disjoint w U2
      · exact Or.inl h2
      · right
        rw [disjoint_left] at h2 ⊢
        push Not at h2
        obtain ⟨x,hxw,hx2⟩ := h2
        intro y hyw hy3
        have hx : x ∈ R := hp ▸ mem_union_left U3 hx2
        have hy : y ∈ R := hp ▸ mem_union_right U2 hy3
        exact disjoint_left.mp hd ((h x y ⟨hx,hy,w,hw,h1,hxw,hyw⟩).mp hx2) hy3

omit [DecidableEq V] in
theorem cooccur_path_mono (W : Finset (Finset V)) (U1 R U2 : Finset V)
    (h : ∀ x y, Cooccur W U1 R x y → (x ∈ U2 ↔ y ∈ U2))
    {x y : V} (hr : Relation.ReflTransGen (Cooccur W U1 R) x y) :
    x ∈ U2 ↔ y ∈ U2 := by
  induction hr with
  | refl => rfl
  | tail _ hxy ih => exact ih.trans (h _ _ hxy)

theorem noRainbow_iff_components (W : Finset (Finset V)) (U1 R U2 U3 : Finset V)
    (hp : U2 ∪ U3 = R) (hd : Disjoint U2 U3) :
    NoRainbow W U1 U2 U3 ↔
      (∀ x y, Relation.ReflTransGen (Cooccur W U1 R) x y → (x ∈ U2 ↔ y ∈ U2)) := by
  rw [noRainbow_iff_monochromatic W U1 R U2 U3 hp hd]
  constructor
  · intro h x y hxy
    exact cooccur_path_mono W U1 R U2 h hxy
  · intro h x y hxy
    exact h x y (Relation.ReflTransGen.single hxy)

/-- A literal component list, encoded by the equivalence of reachability and sharing a block. -/
theorem component_subsetSum_iff {ι : Type*} [DecidableEq ι]
    (W : Finset (Finset V)) (U1 R P : Finset V) (d : ℕ)
    (I : Finset ι) (C : ι → Finset V)
    (hcover : I.biUnion C = R)
    (hdis : (↑I : Set ι).PairwiseDisjoint C)
    (hpath : ∀ x y, x ∈ R → y ∈ R →
      (Relation.ReflTransGen (Cooccur W U1 R) x y ↔ ∃ i ∈ I, x ∈ C i ∧ y ∈ C i))
    (hsize : R.card = 2*d) :
    (∃ U2 U3 : Finset V, U2 ∪ U3 = R ∧ Disjoint U2 U3 ∧ U2.card = d ∧
      U3.card = d ∧ Disjoint P U3 ∧ NoRainbow W U1 U2 U3) ↔
    (∃ J ⊆ I, (∑ i ∈ J, (C i).card) = d ∧
      ∀ i ∈ I, ¬ Disjoint P (C i) → i ∈ J) := by
  classical
  have hsC : ∀ i ∈ I, C i ⊆ R := fun i hi x hx => hcover ▸ mem_biUnion.mpr ⟨i,hi,hx⟩
  constructor
  · rintro ⟨U2,U3,hu,hd,h2,h3,hP,hn⟩
    have mono := (noRainbow_iff_components W U1 R U2 U3 hu hd).mp hn
    have hsub : U2 ⊆ R := fun x hx => hu ▸ mem_union_left U3 hx
    let J := I.filter (fun i => ¬ Disjoint (C i) U2)
    have hJ : J ⊆ I := filter_subset _ _
    have heq : J.biUnion C = U2 := by
      ext x
      constructor
      · intro hx
        obtain ⟨i,hi,hxi⟩ := mem_biUnion.mp hx
        have hmi := mem_filter.mp hi
        have hnd := hmi.2
        rw [disjoint_left] at hnd
        push Not at hnd
        obtain ⟨y,hyc,hy2⟩ := hnd
        have hreach := (hpath x y (hsC i hmi.1 hxi) (hsC i hmi.1 hyc)).mpr ⟨i,hmi.1,hxi,hyc⟩
        exact (mono x y hreach).mpr hy2
      · intro hx
        obtain ⟨i,hi,hxi⟩ := mem_biUnion.mp (hcover.symm ▸ hsub hx)
        refine mem_biUnion.mpr ⟨i,mem_filter.mpr ⟨hi,?_⟩,hxi⟩
        exact fun h => disjoint_left.mp h hxi hx
    refine ⟨J,hJ,?_,?_⟩
    · rw [← card_biUnion (show (↑J : Set ι).PairwiseDisjoint C from fun i hi j hj hij => hdis (hJ hi) (hJ hj) hij),heq,h2]
    · intro i hi hnd
      rw [disjoint_left] at hnd
      push Not at hnd
      obtain ⟨x,hxp,hxc⟩ := hnd
      have hx : x ∈ U2 ∨ x ∈ U3 := mem_union.mp (hu.symm ▸ hsC i hi hxc)
      have hx2 := hx.resolve_right (disjoint_left.mp hP hxp)
      exact mem_filter.mpr ⟨hi,fun h => disjoint_left.mp h hxc hx2⟩
  · rintro ⟨J,hJ,hcard,hforce⟩
    let U2 := J.biUnion C
    let U3 := R \ U2
    have hs2 : U2 ⊆ R := biUnion_subset.mpr (fun i hi => hsC i (hJ hi))
    have hu : U2 ∪ U3 = R := union_sdiff_of_subset hs2
    have hd : Disjoint U2 U3 := disjoint_sdiff
    have h2 : U2.card = d := (card_biUnion (show (↑J : Set ι).PairwiseDisjoint C from fun i hi j hj hij => hdis (hJ hi) (hJ hj) hij)).trans hcard
    have h3 : U3.card = d := by
      dsimp [U3]
      rw [card_sdiff_of_subset hs2,hsize,h2]
      omega
    refine ⟨U2,U3,hu,hd,h2,h3,?_,?_⟩
    · rw [disjoint_left]
      intro x hxp hx3
      obtain ⟨hxR,hxnot⟩ := mem_sdiff.mp hx3
      obtain ⟨i,hi,hxi⟩ := mem_biUnion.mp (hcover.symm ▸ hxR)
      have hiJ := hforce i hi (fun h => disjoint_left.mp h hxp hxi)
      exact hxnot (mem_biUnion.mpr ⟨i,hiJ,hxi⟩)
    · apply (noRainbow_iff_monochromatic W U1 R U2 U3 hu hd).mpr
      intro x y hxy
      have hreach := Relation.ReflTransGen.single hxy
      obtain ⟨i,hi,hxi,hyi⟩ := (hpath x y hxy.1 hxy.2.1).mp hreach
      constructor <;> intro h
      · obtain ⟨j,hj,hxj⟩ := mem_biUnion.mp h
        have hji : j = i := by
          by_contra hne
          exact disjoint_left.mp (hdis (hJ hj) hi hne) hxj hxi
        exact mem_biUnion.mpr ⟨i,hji ▸ hj,hyi⟩
      · obtain ⟨j,hj,hyj⟩ := mem_biUnion.mp h
        have hji : j = i := by
          by_contra hne
          exact disjoint_left.mp (hdis (hJ hj) hi hne) hyj hyi
        exact mem_biUnion.mpr ⟨i,hji ▸ hj,hxi⟩

/-- Necessary cloned Hall bound, for every subset of colors (not just seven). -/
theorem groupHallNecessary (S : Finset V) (B U : Fin 3 → Finset V) (d : ℕ)
    (hU : ∀ i, U i ⊆ S ∧ (U i).card = d ∧ Disjoint (B i) (U i))
    (hdis : ∀ i j, i ≠ j → Disjoint (U i) (U j))
    (I : Finset (Fin 3)) :
    I.card*d ≤ (I.biUnion (fun i => S \ B i)).card := by
  have hd : (↑I : Set (Fin 3)).PairwiseDisjoint U := fun i _ j _ hij => hdis i j hij
  have hcard : (I.biUnion U).card = I.card*d := by
    rw [card_biUnion hd]
    simp [fun i => (hU i).2.1]
  rw [← hcard]
  apply card_le_card
  intro x hx
  obtain ⟨i,hi,hxi⟩ := mem_biUnion.mp hx
  refine mem_biUnion.mpr ⟨i,hi,mem_sdiff.mpr ⟨(hU i).1 hxi,?_⟩⟩
  intro hxb
  exact disjoint_left.mp (hU i).2.2 hxb hxi

/-- Pair and triple Hall complement identities (all finite sets, including empties). -/
theorem pairHallCard (S B C : Finset V) (hB : B ⊆ S) :
    ((S \ B) ∪ (S \ C)).card = S.card - (B ∩ C).card := by
  have h : (S \ B) ∪ (S \ C) = S \ (B ∩ C) := by
    ext x
    simp only [mem_union,mem_sdiff,mem_inter]
    tauto
  rw [h,card_sdiff_of_subset (inter_subset_left.trans hB)]

theorem tripleHallCard (S B C D : Finset V) (hB : B ⊆ S) :
    ((S \ B) ∪ (S \ C) ∪ (S \ D)).card = S.card - ((B ∩ C) ∩ D).card := by
  have h : (S \ B) ∪ (S \ C) ∪ (S \ D) = S \ ((B ∩ C) ∩ D) := by
    ext x
    simp only [mem_union,mem_sdiff,mem_inter]
    tauto
  rw [h,card_sdiff_of_subset (inter_subset_left.trans (inter_subset_left.trans hB))]

theorem exactBaseCheck : 3^24*7^5*250^34 < (723:ℕ)^34 ∧
    2^24*7^10 ≤ 3^24*7^5 ∧ 7^17 ≤ 3^24*7^5 := by decide

theorem hypergraphBaseCheck : (27:ℚ)/4 < (189/100)^3 := by norm_num

/-- Group capacities imply Hall's condition on every clone subset. -/
theorem cloneHall (S : Finset V) (B : Fin 3 → Finset V) (d : ℕ)
    (h : ∀ I : Finset (Fin 3), I.card*d ≤ (I.biUnion (fun i => S \ B i)).card)
    (T : Finset (Fin 3 × Fin d)) :
    T.card ≤ (T.biUnion (fun a => S \ B a.1)).card := by
  let I := T.image Prod.fst
  have hT : T ⊆ I ×ˢ (univ : Finset (Fin d)) := by
    intro a ha
    exact mem_product.mpr ⟨mem_image.mpr ⟨a,ha,rfl⟩,mem_univ _⟩
  have hc := card_le_card hT
  rw [card_product,card_univ,Fintype.card_fin] at hc
  have heq : I.biUnion (fun i => S \ B i) = T.biUnion (fun a => S \ B a.1) := by
    ext x
    constructor
    · intro hx
      obtain ⟨i,hi,hxi⟩ := mem_biUnion.mp hx
      obtain ⟨a,ha,hai⟩ := mem_image.mp hi
      exact mem_biUnion.mpr ⟨a,ha,hai.symm ▸ hxi⟩
    · intro hx
      obtain ⟨a,ha,hxa⟩ := mem_biUnion.mp hx
      exact mem_biUnion.mpr ⟨a.1,mem_image.mpr ⟨a,ha,rfl⟩,hxa⟩
  exact hc.trans (heq ▸ h I)

/-- A clone matching gives actual omission sets. -/
theorem cloneMatchingToOmissions (S : Finset V) (B : Fin 3 → Finset V) (d : ℕ)
    (f : Fin 3 × Fin d → V) (hf : Function.Injective f)
    (hel : ∀ a, f a ∈ S \ B a.1) :
    ∃ U : Fin 3 → Finset V,
      (∀ i, U i ⊆ S ∧ (U i).card = d ∧ Disjoint (B i) (U i)) ∧
      (∀ i j, i ≠ j → Disjoint (U i) (U j)) := by
  let U := fun i : Fin 3 => (univ : Finset (Fin d)).image (fun j => f (i,j))
  refine ⟨U,?_,?_⟩
  · intro i
    refine ⟨?_,?_,?_⟩
    · intro x hx
      obtain ⟨j,_,hj⟩ := mem_image.mp hx
      exact hj ▸ (mem_sdiff.mp (hel (i,j))).1
    · rw [card_image_of_injective _ (fun a b hab => congrArg Prod.snd (hf hab)),card_univ,Fintype.card_fin]
    · rw [disjoint_left]
      intro x hxB hxU
      obtain ⟨j,_,hj⟩ := mem_image.mp hxU
      exact (mem_sdiff.mp (hel (i,j))).2 (hj.symm ▸ hxB)
  · intro i j hij
    rw [disjoint_left]
    intro x hi hj
    obtain ⟨a,_,ha⟩ := mem_image.mp hi
    obtain ⟨b,_,hb⟩ := mem_image.mp hj
    exact hij (congrArg Prod.fst (hf (ha.trans hb.symm)))

/-- Hall sufficiency reduced to the ordinary finite marriage theorem, explicit premise. -/
theorem groupHall_iff (S : Finset V) (B : Fin 3 → Finset V) (d : ℕ)
    (hall : ∀ (E : Fin 3 × Fin d → Finset V),
      (∀ T : Finset (Fin 3 × Fin d), T.card ≤ (T.biUnion E).card) →
      ∃ f : Fin 3 × Fin d → V, Function.Injective f ∧ ∀ a, f a ∈ E a) :
    (∀ I : Finset (Fin 3), I.card*d ≤ (I.biUnion (fun i => S \ B i)).card) ↔
    (∃ U : Fin 3 → Finset V,
      (∀ i, U i ⊆ S ∧ (U i).card = d ∧ Disjoint (B i) (U i)) ∧
      (∀ i j, i ≠ j → Disjoint (U i) (U j))) := by
  constructor
  · intro h
    obtain ⟨f,hf,he⟩ := hall (fun a => S \ B a.1) (cloneHall S B d h)
    exact cloneMatchingToOmissions S B d f hf he
  · rintro ⟨U,hU,hdis⟩ I
    exact groupHallNecessary S B U d hU hdis I

/-- The complement-size compression uses these exact integer cardinal identities. -/
theorem pairCardCompression (B C : Finset V) :
    ((B ∩ C).card : ℤ) = (B.card : ℤ) + C.card - (B ∪ C).card := by
  have h := card_union_add_card_inter B C
  omega

theorem tripleCardCompression (A B C : Finset V) :
    (((A ∩ B) ∩ C).card : ℤ) = ((A ∪ B ∪ C).card : ℤ) +
      A.card + B.card + C.card - (A ∪ B).card - (A ∪ C).card - (B ∪ C).card := by
  have h1 := card_union_add_card_inter A B
  have h2 := card_union_add_card_inter (A ∪ B) C
  have h3 := card_union_add_card_inter (A ∩ C) (B ∩ C)
  have h4 := card_union_add_card_inter A C
  have h5 := card_union_add_card_inter B C
  have he1 : (A ∪ B) ∩ C = (A ∩ C) ∪ (B ∩ C) := by
    ext x
    simp only [mem_union,mem_inter]
    tauto
  have he2 : (A ∩ C) ∩ (B ∩ C) = (A ∩ B) ∩ C := by
    ext x
    simp only [mem_inter]
    tauto
  rw [he1] at h2
  rw [he2] at h3
  omega

/-- Outside-separator membership in one matched pair contributes 2 unless both are inside. -/
def pairWeight (a : Bool × Bool) : ℕ := if a.1 || a.2 then 2 else 1

def singletonWeight (a : Bool) : ℕ := if a then 2 else 1

theorem pairWeightSum : (∑ a : Bool × Bool, pairWeight a) = 7 := by decide

theorem singletonWeightSum : (∑ a : Bool, singletonWeight a) = 3 := by decide

theorem matchingFactor (m r : ℕ) :
    (∑ x : (Fin m → Bool × Bool) × (Fin r → Bool),
      (∏ i, pairWeight (x.1 i)) * (∏ j, singletonWeight (x.2 j))) = 7^m * 3^r := by
  rw [Fintype.sum_prod_type]
  simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
  rw [← Fintype.prod_sum (fun (_ : Fin m) (a : Bool × Bool) => pairWeight a),
    ← Fintype.prod_sum (fun (_ : Fin r) (a : Bool) => singletonWeight a)]
  simp [pairWeightSum,singletonWeight]

/-- Small-cover split: inside cover membership costs four, outside costs three. -/
theorem smallCoverFactor (c r : ℕ) :
    (∑ x : (Fin c → Bool) × (Fin r → Bool),
      (∏ i, if x.1 i then (4:ℕ) else 3)) = 7^c * 2^r := by
  rw [Fintype.sum_prod_type]
  have hcard : Fintype.card (Fin r → Bool) = 2^r := by simp
  rw [show (∑ x : Fin c → Bool, ∑ _ : Fin r → Bool, ∏ i : Fin c, if x i then (4:ℕ) else 3) =
      ∑ x : Fin c → Bool, (2^r) * (∏ i : Fin c, if x i then (4:ℕ) else 3) from by
    apply Finset.sum_congr rfl
    intro x _
    rw [Finset.sum_const, nsmul_eq_mul, card_univ, hcard]
    norm_cast]
  rw [← Finset.mul_sum, ← Fintype.prod_sum (fun (_ : Fin c) (a : Bool) => if a then (4:ℕ) else 3)]
  simp [mul_comm]

end BranchwidthOmission

#print axioms BranchwidthOmission.mid_omit_iff
#print axioms BranchwidthOmission.noRainbow_iff_monochromatic
#print axioms BranchwidthOmission.cooccur_path_mono
#print axioms BranchwidthOmission.noRainbow_iff_components
#print axioms BranchwidthOmission.component_subsetSum_iff
#print axioms BranchwidthOmission.groupHallNecessary
#print axioms BranchwidthOmission.pairHallCard
#print axioms BranchwidthOmission.tripleHallCard
#print axioms BranchwidthOmission.exactBaseCheck
#print axioms BranchwidthOmission.hypergraphBaseCheck
#print axioms BranchwidthOmission.cloneHall
#print axioms BranchwidthOmission.cloneMatchingToOmissions
#print axioms BranchwidthOmission.groupHall_iff
#print axioms BranchwidthOmission.pairCardCompression
#print axioms BranchwidthOmission.tripleCardCompression
#print axioms BranchwidthOmission.pairWeightSum
#print axioms BranchwidthOmission.singletonWeightSum
#print axioms BranchwidthOmission.matchingFactor
#print axioms BranchwidthOmission.smallCoverFactor
