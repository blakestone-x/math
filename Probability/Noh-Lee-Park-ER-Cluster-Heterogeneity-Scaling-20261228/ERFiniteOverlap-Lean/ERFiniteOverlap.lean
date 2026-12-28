import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Tauto
import Mathlib.Logic.Relation

set_option linter.unusedSectionVars false
open Finset
open scoped BigOperators
namespace ERFiniteOverlap

variable {E : Type*} [DecidableEq E]

/-- Exact finite Bernoulli law on chosen edges of a host edge set. -/
noncomputable def weight (p : ℝ) (U S : Finset E) : ℝ :=
  p^S.card * (1-p)^(U.card-S.card)

theorem weight_nonneg (p : ℝ) (hp : 0 ≤ p) (hp1 : p ≤ 1)
    (U S : Finset E) : 0 ≤ weight p U S := by
  unfold weight
  exact mul_nonneg (pow_nonneg hp _) (pow_nonneg (sub_nonneg.mpr hp1) _)

theorem bernoulli_normalized (p : ℝ) (U : Finset E) :
    ∑ S ∈ U.powerset, weight p U S = 1 := by
  unfold weight
  rw [sum_powerset_apply_card (fun k => p^k*(1-p)^(U.card-k))]
  simp only [nsmul_eq_mul]
  have h := add_pow p (1-p) U.card
  rw [show p+(1-p)=1 by ring,one_pow] at h
  exact (sum_congr rfl (fun k _ => by ring)).trans h.symm

/-- The cylinder of edge sets including A and avoiding B. -/
def cylinder (U A B : Finset E) : Finset (Finset E) :=
  U.powerset.filter (fun S => A ⊆ S ∧ Disjoint S B)

noncomputable def probCylinder (p : ℝ) (U A B : Finset E) : ℝ :=
  ∑ S ∈ cylinder U A B, weight p U S

theorem mem_cylinder (U A B S : Finset E) :
    S ∈ cylinder U A B ↔ S ⊆ U ∧ A ⊆ S ∧ Disjoint S B := by
  simp [cylinder,mem_powerset]

theorem cylinder_decomposition (U A B : Finset E)
    (hA : A ⊆ U) (_hB : B ⊆ U) (hab : Disjoint A B) :
    cylinder U A B = (U \ (A∪B)).powerset.image (fun T => A∪T) := by
  ext S
  rw [mem_cylinder,mem_image]
  constructor
  · rintro ⟨hSU,hAS,hSB⟩
    refine ⟨S\A,mem_powerset.2 ?_,?_⟩
    · intro e he
      refine mem_sdiff.2 ⟨hSU (mem_sdiff.1 he).1,?_⟩
      rintro hu
      rcases mem_union.1 hu with hh|hh
      · exact (mem_sdiff.1 he).2 hh
      · exact disjoint_left.mp hSB (mem_sdiff.1 he).1 hh
    · ext e
      simp only [mem_union,mem_sdiff]
      constructor
      · rintro (he|he)
        · exact hAS he
        · exact he.1
      · intro he
        by_cases hh : e ∈ A
        · exact Or.inl hh
        · exact Or.inr ⟨he,hh⟩
  · rintro ⟨T,hT,rfl⟩
    have ht := mem_powerset.1 hT
    refine ⟨union_subset hA ((subset_trans ht sdiff_subset)),subset_union_left,?_⟩
    rw [disjoint_left]
    intro e he hb
    rcases mem_union.1 he with ha|ha
    · exact disjoint_left.mp hab ha hb
    · exact (mem_sdiff.1 (ht ha)).2 (mem_union_right _ hb)

theorem cylinder_free_injective (U A B : Finset E) :
    Set.InjOn (fun T : Finset E => A∪T) ((U \ (A∪B)).powerset : Set (Finset E)) := by
  intro T hT W hW h
  have ht := mem_powerset.1 hT
  have hw := mem_powerset.1 hW
  change A∪T = A∪W at h
  ext e
  constructor
  · intro he
    have hh : e ∈ A∪W := h ▸ mem_union_right _ he
    exact (mem_union.1 hh).resolve_left (fun ha => (mem_sdiff.1 (ht he)).2 (mem_union_left _ ha))
  · intro he
    have hh : e ∈ A∪T := h.symm ▸ mem_union_right _ he
    exact (mem_union.1 hh).resolve_left (fun ha => (mem_sdiff.1 (hw he)).2 (mem_union_left _ ha))

theorem weight_cylinder_factor (p : ℝ) (U A B T : Finset E)
    (hA : A ⊆ U) (hB : B ⊆ U) (hab : Disjoint A B) (hT : T ⊆ U \ (A∪B)) :
    weight p U (A∪T) = p^A.card * (1-p)^B.card * weight p (U\(A∪B)) T := by
  have hat : Disjoint A T := by
    rw [disjoint_left]
    intro e he ht
    exact (mem_sdiff.1 (hT ht)).2 (mem_union_left _ he)
  have hAB := card_union_of_disjoint hab
  have hAT := card_union_of_disjoint hat
  have hU := card_sdiff_add_card_eq_card (union_subset hA hB)
  have hTc := card_le_card hT
  have he : U.card-(A∪T).card = B.card+((U\(A∪B)).card-T.card) := by omega
  rw [weight,weight,he,hAT,pow_add,pow_add]
  ring

/-- The literal cylinder probability in the finite independent Bernoulli law. -/
theorem cylinder_probability (p : ℝ) (U A B : Finset E)
    (hA : A ⊆ U) (hB : B ⊆ U) (hab : Disjoint A B) :
    probCylinder p U A B = p^A.card*(1-p)^B.card := by
  unfold probCylinder
  rw [cylinder_decomposition U A B hA hB hab,sum_image (cylinder_free_injective U A B)]
  have he : ∀ T ∈ (U\(A∪B)).powerset,
      weight p U (A∪T) = p^A.card*(1-p)^B.card*weight p (U\(A∪B)) T := by
    intro T ht
    exact weight_cylinder_factor p U A B T hA hB hab (mem_powerset.1 ht)
  rw [sum_congr rfl he,← mul_sum,bernoulli_normalized,mul_one]

theorem cylinder_inter (U A B C D : Finset E) :
    cylinder U A B ∩ cylinder U C D = cylinder U (A∪C) (B∪D) := by
  ext S
  simp only [mem_inter,mem_cylinder,union_subset_iff,disjoint_union_right]
  tauto

/-- Exact independent-edge correction when two cylinders share forbidden
edges but have disjoint required edges and no incompatible requirements. -/
theorem joint_cylinder_correction (p : ℝ) (U A B C D : Finset E)
    (hA : A ⊆ U) (hB : B ⊆ U) (hC : C ⊆ U) (hD : D ⊆ U)
    (hAC : Disjoint A C) (hABCD : Disjoint (A∪C) (B∪D)) :
    (∑ S ∈ cylinder U A B ∩ cylinder U C D, weight p U S) *
        (1-p)^(B∩D).card =
      probCylinder p U A B * probCylinder p U C D := by
  have hab : Disjoint A B := hABCD.mono subset_union_left subset_union_left
  have hcd : Disjoint C D := hABCD.mono subset_union_right subset_union_right
  rw [cylinder_inter]
  change probCylinder p U (A∪C) (B∪D) * (1-p)^(B∩D).card =
    probCylinder p U A B * probCylinder p U C D
  rw [cylinder_probability p U (A∪C) (B∪D) (union_subset hA hC) (union_subset hB hD) hABCD,
    cylinder_probability p U A B hA hB hab,cylinder_probability p U C D hC hD hcd,
    card_union_of_disjoint hAC,pow_add,mul_assoc]
  rw [← pow_add (1-p) (B∪D).card (B∩D).card,card_union_add_card_inter,pow_add]
  ring

/-- Ordered disjoint vertex subsets with specified sizes, not merely a
closed arithmetic formula. -/
def orderedChoices (U : Finset E) : List ℕ → Finset (List (Finset E))
  | [] => {[]}
  | k::ks => (U.powersetCard k).biUnion
      (fun A => (orderedChoices (U\A) ks).image (fun l => A::l))

def choiceCount (n : ℕ) : List ℕ → ℕ
  | [] => 1
  | k::ks => Nat.choose n k * choiceCount (n-k) ks

theorem mem_orderedChoices_nil (U : Finset E) (l : List (Finset E)) :
    l ∈ orderedChoices U [] ↔ l = [] := by simp [orderedChoices]

theorem mem_orderedChoices_cons (U : Finset E) (k : ℕ) (ks : List ℕ) (A : Finset E)
    (l : List (Finset E)) :
    A::l ∈ orderedChoices U (k::ks) ↔ A ⊆ U ∧ A.card = k ∧ l ∈ orderedChoices (U\A) ks := by
  simp [orderedChoices,mem_biUnion,mem_image,mem_powersetCard,and_assoc]

theorem orderedChoices_length (U : Finset E) (ks : List ℕ) (l : List (Finset E))
    (hl : l ∈ orderedChoices U ks) : l.length = ks.length := by
  induction ks generalizing U l with
  | nil => simpa [orderedChoices] using hl
  | cons k ks ih =>
    cases l with
    | nil => simp [orderedChoices,mem_biUnion,mem_image] at hl
    | cons A l =>
      have hh := (mem_orderedChoices_cons U k ks A l).1 hl
      simp [ih (U\A) l hh.2.2]

theorem orderedChoices_subset (U : Finset E) (ks : List ℕ) (l : List (Finset E))
    (hl : l ∈ orderedChoices U ks) : ∀ A ∈ l, A ⊆ U := by
  induction ks generalizing U l with
  | nil =>
    have he := (mem_orderedChoices_nil U l).1 hl
    subst l; simp
  | cons k ks ih =>
    cases l with
    | nil => simp
    | cons A l =>
      have hh := (mem_orderedChoices_cons U k ks A l).1 hl
      intro B hb
      rcases List.mem_cons.1 hb with h|h
      · exact h.symm ▸ hh.1
      · exact (ih (U\A) l hh.2.2 B h).trans sdiff_subset

theorem orderedChoices_pairwise (U : Finset E) (ks : List ℕ) (l : List (Finset E))
    (hl : l ∈ orderedChoices U ks) : l.Pairwise Disjoint := by
  induction ks generalizing U l with
  | nil =>
    have he := (mem_orderedChoices_nil U l).1 hl
    subst l; simp
  | cons k ks ih =>
    cases l with
    | nil => simp
    | cons A l =>
      have hh := (mem_orderedChoices_cons U k ks A l).1 hl
      apply List.pairwise_cons.2
      refine ⟨?_,ih (U\A) l hh.2.2⟩
      intro B hb
      have hB := orderedChoices_subset (U\A) ks l hh.2.2 B hb
      rw [disjoint_left]
      intro x hx hxb
      exact (mem_sdiff.1 (hB hxb)).2 hx

theorem orderedChoices_sizes (U : Finset E) (ks : List ℕ) (l : List (Finset E))
    (hl : l ∈ orderedChoices U ks) : l.map Finset.card = ks := by
  induction ks generalizing U l with
  | nil =>
    have he := (mem_orderedChoices_nil U l).1 hl
    subst l; rfl
  | cons k ks ih =>
    cases l with
    | nil => simp [orderedChoices,mem_biUnion,mem_image] at hl
    | cons A l =>
      have hh := (mem_orderedChoices_cons U k ks A l).1 hl
      simp [hh.2.1,ih (U\A) l hh.2.2]

theorem orderedChoices_card (U : Finset E) (ks : List ℕ) :
    (orderedChoices U ks).card = choiceCount U.card ks := by
  classical
  induction ks generalizing U with
  | nil => simp [orderedChoices,choiceCount]
  | cons k ks ih =>
    rw [orderedChoices,card_biUnion]
    · calc
        _ = ∑ A ∈ U.powersetCard k, choiceCount (U.card-k) ks := by
          apply sum_congr rfl
          intro A hA
          rw [card_image_of_injective _ (fun _ _ h => (List.cons.inj h).2),ih]
          obtain ⟨hAU,hAk⟩ := mem_powersetCard.1 hA
          rw [card_sdiff_of_subset hAU,hAk]
        _ = choiceCount U.card (k::ks) := by
          simp [choiceCount,card_powersetCard]
    · intro A hA B hB hne
      rw [Function.onFun,disjoint_left]
      intro l hlA hlB
      obtain ⟨a,ha,heA⟩ := mem_image.1 hlA
      obtain ⟨b,hb,heB⟩ := mem_image.1 hlB
      exact hne (List.cons.inj (heA.trans heB.symm)).1

theorem choiceCount_descFactorial (n : ℕ) (ks : List ℕ) (h : ks.sum ≤ n) :
    choiceCount n ks * (ks.map Nat.factorial).prod = n.descFactorial ks.sum := by
  induction ks generalizing n with
  | nil => simp [choiceCount]
  | cons k ks ih =>
    have ht : ks.sum ≤ n-k := by simp at h; omega
    simp only [choiceCount,List.map_cons,List.prod_cons,List.sum_cons]
    calc
      _ = (k.factorial*n.choose k) *
          (choiceCount (n-k) ks * (ks.map Nat.factorial).prod) := by ring
      _ = n.descFactorial k * (n-k).descFactorial ks.sum := by
        rw [← Nat.descFactorial_eq_factorial_mul_choose,ih (n-k) ht]
      _ = n.descFactorial (k+ks.sum) := by
        simpa [Nat.add_sub_cancel_left,mul_comm] using
          (Nat.descFactorial_mul_descFactorial (n:=n) (k:=k) (m:=k+ks.sum) (by omega))

theorem orderedChoices_descFactorial (U : Finset E) (ks : List ℕ) (h : ks.sum ≤ U.card) :
    (orderedChoices U ks).card * (ks.map Nat.factorial).prod =
      U.card.descFactorial ks.sum := by
  rw [orderedChoices_card,choiceCount_descFactorial U.card ks h]

theorem orderedChoices_iff (U : Finset E) (ks : List ℕ) (l : List (Finset E)) :
    l ∈ orderedChoices U ks ↔
      l.map Finset.card = ks ∧ l.Pairwise Disjoint ∧ ∀ A ∈ l, A ⊆ U := by
  constructor
  · intro h
    exact ⟨orderedChoices_sizes U ks l h,orderedChoices_pairwise U ks l h,
      orderedChoices_subset U ks l h⟩
  · induction ks generalizing U l with
    | nil =>
      rintro ⟨hlen,_,_⟩
      cases l <;> simp_all [orderedChoices]
    | cons k ks ih =>
      cases l with
      | nil => simp
      | cons A l =>
        rintro ⟨hlen,hpair,hsub⟩
        have hlen' : A.card = k ∧ l.map Finset.card = ks := List.cons.inj hlen
        have hp := List.pairwise_cons.1 hpair
        apply (mem_orderedChoices_cons U k ks A l).2
        refine ⟨hsub A (by simp),hlen'.1,ih (U\A) l ⟨hlen'.2,hp.2,?_⟩⟩
        intro B hB e he
        refine mem_sdiff.2 ⟨hsub B (List.mem_cons_of_mem _ hB) he,?_⟩
        exact fun hA => disjoint_left.mp (hp.1 B hB) hA he

section Undirected
variable {V : Type*} [Fintype V] [LinearOrder V]

/-- The true complete undirected edge universe, one sorted pair per
unoriented edge and no self loops. -/
def edges : Finset (V×V) := univ.filter (fun e => e.1 < e.2)

def cross (S T : Finset V) : Finset (V×V) :=
  (edges (V:=V)).filter (fun e => (e.1 ∈ S ∧ e.2 ∈ T) ∨ (e.1 ∈ T ∧ e.2 ∈ S))

def inside (S : Finset V) : Finset (V×V) :=
  (edges (V:=V)).filter (fun e => e.1 ∈ S ∧ e.2 ∈ S)

def touch (S : Finset V) : Finset (V×V) :=
  (edges (V:=V)).filter (fun e => e.1 ∈ S ∨ e.2 ∈ S)

def canon (e : V×V) : V×V := if e.1 < e.2 then e else (e.2,e.1)

@[simp] theorem mem_edges (e : V×V) : e ∈ edges ↔ e.1 < e.2 := by
  simp [edges]

@[simp] theorem mem_cross (S T : Finset V) (e : V×V) :
    e ∈ cross S T ↔ e.1 < e.2 ∧ ((e.1 ∈ S ∧ e.2 ∈ T) ∨ (e.1 ∈ T ∧ e.2 ∈ S)) := by simp [cross]

@[simp] theorem mem_inside (S : Finset V) (e : V×V) :
    e ∈ inside S ↔ e.1 < e.2 ∧ e.1 ∈ S ∧ e.2 ∈ S := by simp [inside]

@[simp] theorem mem_touch (S : Finset V) (e : V×V) :
    e ∈ touch S ↔ e.1 < e.2 ∧ (e.1 ∈ S ∨ e.2 ∈ S) := by simp [touch]

theorem cross_eq_image (S T : Finset V) (h : Disjoint S T) :
    cross S T = (S×ˢT).image canon := by
  ext e
  constructor
  · intro he
    obtain ⟨hlt,he|he⟩ := (mem_cross S T e).1 he
    · exact mem_image.2 ⟨e,mem_product.2 he,if_pos hlt⟩
    · refine mem_image.2 ⟨(e.2,e.1),mem_product.2 ⟨he.2,he.1⟩,?_⟩
      rcases e with ⟨x,y⟩
      simp [canon,not_lt_of_ge hlt.le]
  · rintro he
    obtain ⟨⟨x,y⟩,hxy,rfl⟩ := mem_image.1 he
    obtain ⟨hx,hy⟩ := mem_product.1 hxy
    have hne : x ≠ y := fun hh => disjoint_left.mp h hx (hh.symm ▸ hy)
    rcases lt_or_gt_of_ne hne with hlt|hlt
    · simp [canon,hlt,hx,hy]
    · simp [canon,not_lt_of_ge hlt.le,hlt,hx,hy]

theorem canon_injOn_cross (S T : Finset V) (h : Disjoint S T) :
    Set.InjOn canon (↑(S×ˢT) : Set (V×V)) := by
  rintro ⟨x,y⟩ ha ⟨u,v⟩ hb he
  obtain ⟨hx,hy⟩ := mem_product.1 ha
  obtain ⟨hu,hv⟩ := mem_product.1 hb
  have hne1 : x ≠ y := fun hh => disjoint_left.mp h hx (hh.symm ▸ hy)
  have hne2 : u ≠ v := fun hh => disjoint_left.mp h hu (hh.symm ▸ hv)
  rcases lt_or_gt_of_ne hne1 with h1|h1 <;>
    rcases lt_or_gt_of_ne hne2 with h2|h2
  · simpa [canon,h1,h2] using he
  · have hh : x=v := by simpa [canon,h1,not_lt_of_ge h2.le] using congrArg Prod.fst he
    exact False.elim (disjoint_left.mp h hx (hh.symm ▸ hv))
  · have hh : y=u := by simpa [canon,h2,not_lt_of_ge h1.le] using congrArg Prod.fst he
    exact False.elim (disjoint_left.mp h hu (hh ▸ hy))
  · have hh : y=v ∧ x=u := by simpa [canon,not_lt_of_ge h1.le,not_lt_of_ge h2.le] using he
    exact Prod.ext hh.2 hh.1

theorem cross_card (S T : Finset V) (h : Disjoint S T) :
    (cross S T).card = S.card*T.card := by
  rw [cross_eq_image S T h,card_image_of_injOn (canon_injOn_cross S T h),card_product]

theorem inside_touch (S : Finset V) : inside S ⊆ touch S := by
  intro e he
  obtain ⟨h,h1,h2⟩ := (mem_inside S e).1 he
  exact (mem_touch S e).2 ⟨h,Or.inl h1⟩

theorem inside_disjoint_touch (S T : Finset V) (h : Disjoint S T) :
    Disjoint (inside S) (touch T) := by
  rw [disjoint_left]
  intro e hs ht
  obtain ⟨_,hx,hy⟩ := (mem_inside S e).1 hs
  obtain ⟨_,h1|h1⟩ := (mem_touch T e).1 ht
  · exact disjoint_left.mp h hx h1
  · exact disjoint_left.mp h hy h1

theorem touch_inter (S T : Finset V) (h : Disjoint S T) :
    touch S ∩ touch T = cross S T := by
  ext e
  simp only [mem_inter,mem_touch,mem_cross]
  have h1 : ¬(e.1 ∈ S ∧ e.1 ∈ T) := fun hh => disjoint_left.mp h hh.1 hh.2
  have h2 : ¬(e.2 ∈ S ∧ e.2 ∈ T) := fun hh => disjoint_left.mp h hh.1 hh.2
  tauto

/-- A prescribed internal graph A on vertex set S is an isolated component
candidate exactly by requiring A and forbidding every other touching edge. -/
def componentCylinder (S : Finset V) (A : Finset (V×V)) : Finset (Finset (V×V)) :=
  cylinder edges A (touch S \ A)

noncomputable def componentProb (p : ℝ) (S : Finset V) (A : Finset (V×V)) : ℝ :=
  probCylinder p edges A (touch S \ A)

theorem component_forbidden_overlap (S T : Finset V) (A C : Finset (V×V))
    (hST : Disjoint S T) (hA : A ⊆ inside S) (hC : C ⊆ inside T) :
    (touch S \ A) ∩ (touch T \ C) = cross S T := by
  ext e
  rw [← touch_inter S T hST]
  simp only [mem_inter,mem_sdiff]
  have h1 : ¬(e ∈ A ∧ e ∈ touch T) :=
    fun hh => disjoint_left.mp (inside_disjoint_touch S T hST) (hA hh.1) hh.2
  have h2 : ¬(e ∈ C ∧ e ∈ touch S) :=
    fun hh => disjoint_left.mp (inside_disjoint_touch T S hST.symm) (hC hh.1) hh.2
  tauto

/-- Exactly k*l shared absent cross edges in two prescribed disjoint
components. This is the probability factor in the factorial moment. -/
theorem component_pair_correction (p : ℝ) (S T : Finset V) (A C : Finset (V×V))
    (hST : Disjoint S T) (hA : A ⊆ inside S) (hC : C ⊆ inside T) :
    (∑ X ∈ componentCylinder S A ∩ componentCylinder T C, weight p edges X) *
        (1-p)^(S.card*T.card) = componentProb p S A * componentProb p T C := by
  rw [← cross_card S T hST,← component_forbidden_overlap S T A C hST hA hC]
  unfold componentCylinder componentProb
  have hAs := hA.trans (inside_touch S)
  have hCs := hC.trans (inside_touch T)
  have hAt := (inside_disjoint_touch S T hST).mono_left hA
  have hCt := (inside_disjoint_touch T S hST.symm).mono_left hC
  apply joint_cylinder_correction
  · exact hAs.trans (filter_subset _ _)
  · exact sdiff_subset.trans (filter_subset _ _)
  · exact hCs.trans (filter_subset _ _)
  · exact sdiff_subset.trans (filter_subset _ _)
  · exact hAt.mono_right hCs
  · rw [disjoint_union_left,disjoint_union_right,disjoint_union_right]
    exact ⟨⟨disjoint_sdiff,hAt.mono_right sdiff_subset⟩,
      ⟨hCt.mono_right sdiff_subset,disjoint_sdiff⟩⟩

theorem inside_mono {S T : Finset V} (h : S ⊆ T) : inside S ⊆ inside T := by
  intro e he
  obtain ⟨hlt,hx,hy⟩ := (mem_inside S e).1 he
  exact (mem_inside T e).2 ⟨hlt,h hx,h hy⟩

theorem touch_union (S T : Finset V) : touch (S∪T) = touch S ∪ touch T := by
  ext e
  simp only [mem_touch,mem_union]
  tauto

theorem component_merge (S T : Finset V) (A C : Finset (V×V))
    (hST : Disjoint S T) (hA : A ⊆ inside S) (hC : C ⊆ inside T) :
    componentCylinder S A ∩ componentCylinder T C =
      componentCylinder (S∪T) (A∪C) := by
  unfold componentCylinder
  rw [cylinder_inter]
  congr 1
  rw [touch_union]
  ext e
  simp only [mem_union,mem_sdiff]
  have h1 : ¬(e ∈ A ∧ e ∈ touch T) :=
    fun hh => disjoint_left.mp (inside_disjoint_touch S T hST) (hA hh.1) hh.2
  have h2 : ¬(e ∈ C ∧ e ∈ touch S) :=
    fun hh => disjoint_left.mp (inside_disjoint_touch T S hST.symm) (hC hh.1) hh.2
  tauto

theorem component_merge_correction (p : ℝ) (S T : Finset V) (A C : Finset (V×V))
    (hST : Disjoint S T) (hA : A ⊆ inside S) (hC : C ⊆ inside T) :
    componentProb p (S∪T) (A∪C) * (1-p)^(S.card*T.card) =
      componentProb p S A * componentProb p T C := by
  have hp := component_pair_correction p S T A C hST hA hC
  rw [component_merge S T A C hST hA hC] at hp
  exact hp

abbrev Spec (V : Type*) := Finset V × Finset (V×V)

def vertices : List (Spec V) → Finset V
  | [] => ∅
  | s::ss => s.1 ∪ vertices ss

def required : List (Spec V) → Finset (V×V)
  | [] => ∅
  | s::ss => s.2 ∪ required ss

def totalCross : List (Spec V) → ℕ
  | [] => 0
  | s::ss => s.1.card*(ss.map (fun t => t.1.card)).sum + totalCross ss

def Valid (ss : List (Spec V)) : Prop :=
  ss.Pairwise (fun s t => Disjoint s.1 t.1) ∧
  ∀ s ∈ ss, s.2 ⊆ inside s.1

theorem valid_tail (s : Spec V) (ss : List (Spec V)) (h : Valid (s::ss)) :
    Valid ss :=
  ⟨(List.pairwise_cons.1 h.1).2, fun t ht => h.2 t (List.mem_cons_of_mem s ht)⟩

theorem disjoint_vertices (S : Finset V) (ss : List (Spec V))
    (h : ∀ t ∈ ss, Disjoint S t.1) :
    Disjoint S (vertices ss) := by
  induction ss with
  | nil => simp [vertices]
  | cons t ts ih =>
    rw [vertices,disjoint_union_right]
    exact ⟨h t (by simp),ih (fun u hu => h u (List.mem_cons_of_mem _ hu))⟩

theorem vertices_card (ss : List (Spec V)) (h : Valid ss) :
    (vertices ss).card = (ss.map (fun t => t.1.card)).sum := by
  induction ss with
  | nil => simp [vertices]
  | cons s ss ih =>
    rw [vertices,card_union_of_disjoint (disjoint_vertices s.1 ss (List.pairwise_cons.1 h.1).1),
      ih (valid_tail s ss h)]
    rfl

theorem required_inside (ss : List (Spec V)) (h : Valid ss) :
    required ss ⊆ inside (vertices ss) := by
  induction ss with
  | nil => simp [required]
  | cons s ss ih =>
    rw [required,vertices,union_subset_iff]
    exact ⟨(h.2 s (by simp)).trans (inside_mono subset_union_left),
      (ih (valid_tail s ss h)).trans (inside_mono subset_union_right)⟩

/-- Joint law of an ordered list of prescribed disjoint components: each
shared absent cross edge is counted exactly once in the correction. -/
theorem component_list_correction (p : ℝ) (ss : List (Spec V)) (h : Valid ss) :
    componentProb p (vertices ss) (required ss) * (1-p)^(totalCross ss) =
      (ss.map (fun s => componentProb p s.1 s.2)).prod := by
  induction ss with
  | nil =>
    simp only [vertices,required,totalCross,pow_zero,mul_one,List.map_nil,List.prod_nil,componentProb]
    have hh : touch (∅ : Finset V) = ∅ := by ext e; simp
    rw [hh,sdiff_empty,cylinder_probability p edges ∅ ∅ (empty_subset _) (empty_subset _) (by simp)]
    simp
  | cons s ss ih =>
    have ht := valid_tail s ss h
    have hmerge := component_merge_correction p s.1 (vertices ss) s.2 (required ss)
      (disjoint_vertices s.1 ss (List.pairwise_cons.1 h.1).1)
      (h.2 s (by simp)) (required_inside ss ht)
    simp only [vertices,required,totalCross,pow_add,List.map_cons,List.prod_cons]
    rw [← vertices_card ss ht,← mul_assoc,hmerge,mul_assoc,ih ht]

theorem inside_card (S : Finset V) : (inside S).card = Nat.choose S.card 2 := by
  let R := (inside S).image Prod.swap
  have hR : R.card = (inside S).card := card_image_of_injective _ Prod.swap_injective
  have he : S.offDiag = inside S ∪ R := by
    ext e
    constructor
    · intro he
      obtain ⟨hx,hy,hne⟩ := mem_offDiag.1 he
      rcases lt_or_gt_of_ne hne with hlt|hlt
      · exact mem_union_left _ ((mem_inside S e).2 ⟨hlt,hx,hy⟩)
      · exact mem_union_right _ (mem_image.2 ⟨e.swap,(mem_inside S e.swap).2 ⟨hlt,hy,hx⟩,by simp⟩)
    · intro he
      rcases mem_union.1 he with he|he
      · obtain ⟨hlt,hx,hy⟩ := (mem_inside S e).1 he
        exact mem_offDiag.2 ⟨hx,hy,hlt.ne⟩
      · obtain ⟨e',he',hh⟩ := mem_image.1 he
        obtain ⟨hlt,hx,hy⟩ := (mem_inside S e').1 he'
        rw [← hh]
        exact mem_offDiag.2 ⟨hy,hx,hlt.ne'⟩
  have hdis : Disjoint (inside S) R := by
    rw [disjoint_left]
    intro e he hr
    obtain ⟨e',he',hh⟩ := mem_image.1 hr
    have h1 := (mem_inside S e).1 he
    rw [← hh] at h1
    exact lt_asymm h1.1 ((mem_inside S e').1 he').1
  have hc := congrArg Finset.card he
  rw [offDiag_card,card_union_of_disjoint hdis,hR] at hc
  rw [Nat.choose_two_right,Nat.mul_sub_one]
  omega

theorem touch_split (S : Finset V) :
    touch S = inside S ∪ cross S (univ\S) := by
  ext e
  simp only [mem_touch,mem_union,mem_inside,mem_cross,mem_sdiff,mem_univ,true_and]
  tauto

theorem touch_card (S : Finset V) :
    (touch S).card = Nat.choose S.card 2 + S.card*(Fintype.card V-S.card) := by
  have h : Disjoint S (univ\S) := disjoint_sdiff
  have hd : Disjoint (inside S) (cross S (univ\S)) := by
    apply (inside_disjoint_touch S (univ\S) h).mono_right
    intro e he
    obtain ⟨hlt,he|he⟩ := (mem_cross S (univ\S) e).1 he
    · exact (mem_touch (univ\S) e).2 ⟨hlt,Or.inr he.2⟩
    · exact (mem_touch (univ\S) e).2 ⟨hlt,Or.inl he.1⟩
  rw [touch_split,card_union_of_disjoint hd,inside_card,cross_card S (univ\S) h,
    card_sdiff_of_subset (subset_univ S),card_univ]

/-- Exact individual prescribed internal graph probability, with every
external and nonselected internal edge absent. For a tree card A=k−1,
this is the factor in the source mean component expectation. -/
theorem component_probability_card (p : ℝ) (S : Finset V) (A : Finset (V×V))
    (hA : A ⊆ inside S) :
    componentProb p S A =
      p^A.card * (1-p)^(S.card*(Fintype.card V-S.card)+Nat.choose S.card 2-A.card) := by
  have hAs := hA.trans (inside_touch S)
  unfold componentProb
  rw [cylinder_probability p edges A (touch S\A)
    (hAs.trans (filter_subset _ _)) (sdiff_subset.trans (filter_subset _ _)) disjoint_sdiff,
    card_sdiff_of_subset hAs,touch_card,add_comm]

theorem prescribed_tree_probability (p : ℝ) (S : Finset V) (A : Finset (V×V))
    (hA : A ⊆ inside S) (ht : A.card = S.card-1) :
    componentProb p S A =
      p^(S.card-1)*(1-p)^(S.card*(Fintype.card V-S.card)+Nat.choose S.card 2-(S.card-1)) := by
  rw [component_probability_card p S A hA,ht]

/-- Undirected adjacency of an actual selected edge set, with sorted labels
allowing either direction in a path. -/
def Link (A : Finset (V×V)) (x y : V) : Prop :=
  (x,y) ∈ A ∨ (y,x) ∈ A

def ConnectedOn (A : Finset (V×V)) (S : Finset V) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, Relation.ReflTransGen (Link A) x y

theorem selected_link_stays (S : Finset V) (A X : Finset (V×V))
    (hA : A ⊆ inside S) (hX : X ∈ componentCylinder S A)
    {x y : V} (hx : x ∈ S) (hxy : Link X x y) :
    y ∈ S := by
  have hh := (mem_cylinder edges A (touch S\A) X).1 hX
  rcases hxy with hxy|hxy
  · have ht : (x,y) ∈ touch S := (mem_touch S (x,y)).2
      ⟨(mem_edges (x,y)).1 (hh.1 hxy),Or.inl hx⟩
    have hreq : (x,y) ∈ A := by
      by_contra h0
      exact disjoint_left.mp hh.2.2 hxy (mem_sdiff.2 ⟨ht,h0⟩)
    exact ((mem_inside S (x,y)).1 (hA hreq)).2.2
  · have ht : (y,x) ∈ touch S := (mem_touch S (y,x)).2
      ⟨(mem_edges (y,x)).1 (hh.1 hxy),Or.inr hx⟩
    have hreq : (y,x) ∈ A := by
      by_contra h0
      exact disjoint_left.mp hh.2.2 hxy (mem_sdiff.2 ⟨ht,h0⟩)
    exact ((mem_inside S (y,x)).1 (hA hreq)).2.1

theorem selected_path_stays (S : Finset V) (A X : Finset (V×V))
    (hA : A ⊆ inside S) (hX : X ∈ componentCylinder S A)
    {x y : V} (hx : x ∈ S) (hxy : Relation.ReflTransGen (Link X) x y) :
    y ∈ S := by
  induction hxy with
  | refl => exact hx
  | tail h hs ih => exact selected_link_stays S A X hA hX ih hs

theorem link_mono {A X : Finset (V×V)} (h : A ⊆ X) {x y : V} :
    Link A x y → Link X x y := by
  rintro (hh|hh)
  · exact Or.inl (h hh)
  · exact Or.inr (h hh)

theorem path_mono {A X : Finset (V×V)} (h : A ⊆ X) {x y : V} :
    Relation.ReflTransGen (Link A) x y → Relation.ReflTransGen (Link X) x y := by
  intro hp
  induction hp with
  | refl => exact Relation.ReflTransGen.refl
  | tail h' hs ih => exact ih.tail (link_mono h hs)

/-- Actual isolation + connectedness implies that two simultaneously
occurring connected-component cylinders either are vertex-disjoint or
coincide exactly as prescribed internal graphs. -/
theorem connected_cylinders_disjoint_or_equal
    (S T : Finset V) (A C X : Finset (V×V))
    (hA : A ⊆ inside S) (hC : C ⊆ inside T)
    (hcS : ConnectedOn A S) (hcT : ConnectedOn C T)
    (hXS : X ∈ componentCylinder S A) (hXT : X ∈ componentCylinder T C) :
    Disjoint S T ∨ (S=T ∧ A=C) := by
  classical
  by_cases h : Disjoint S T
  · exact Or.inl h
  · right
    have hex : ∃ x, x ∈ S ∧ x ∈ T := by
      by_contra hn
      exact h (disjoint_left.2 (by intro x hx hy; exact hn ⟨x,hx,hy⟩))
    obtain ⟨x,hxS,hxT⟩ := hex
    have hXA := (mem_cylinder edges A (touch S\A) X).1 hXS
    have hXC := (mem_cylinder edges C (touch T\C) X).1 hXT
    have hST : S = T := by
      apply Subset.antisymm
      · intro y hy
        exact selected_path_stays T C X hC hXT hxT
          (path_mono hXA.2.1 (hcS x hxS y hy))
      · intro y hy
        exact selected_path_stays S A X hA hXS hxS
          (path_mono hXC.2.1 (hcT x hxT y hy))
    refine ⟨hST,?_⟩
    subst T
    apply Subset.antisymm
    · intro e he
      by_contra hn
      exact disjoint_left.mp hXC.2.2 (hXA.2.1 he)
        (mem_sdiff.2 ⟨inside_touch S (hA he),hn⟩)
    · intro e he
      by_contra hn
      exact disjoint_left.mp hXA.2.2 (hXC.2.1 he)
        (mem_sdiff.2 ⟨inside_touch S (hC he),hn⟩)

/-- All actual connected k−1-edge graph specifications on S. Cayley's
enumeration of this catalog is a separate classical theorem. -/
noncomputable def treeCatalog (S : Finset V) : Finset (Finset (V×V)) := by
  classical exact (inside S).powersetCard (S.card-1) |>.filter (fun A => ConnectedOn A S)

theorem mem_treeCatalog (S : Finset V) (A : Finset (V×V)) :
    A ∈ treeCatalog S ↔ A ⊆ inside S ∧ A.card = S.card-1 ∧ ConnectedOn A S := by
  classical simp [treeCatalog,mem_powersetCard,and_assoc]

noncomputable def treeSpecs (k : ℕ) : Finset (Spec V) :=
  (univ.powersetCard k).biUnion (fun S => (treeCatalog S).image (fun A => (S,A)))

theorem mem_treeSpecs (k : ℕ) (z : Spec V) :
    z ∈ treeSpecs k ↔ z.1.card = k ∧ z.2 ∈ treeCatalog z.1 := by
  rcases z with ⟨S,A⟩
  simp [treeSpecs,mem_biUnion,mem_image]

noncomputable def realizedSpecs (k : ℕ) (X : Finset (V×V)) : Finset (Spec V) := by
  classical exact (treeSpecs k).filter (fun z => X ∈ componentCylinder z.1 z.2)

noncomputable def componentCount (k : ℕ) (X : Finset (V×V)) : ℕ :=
  (realizedSpecs k X).card

noncomputable def expectation (p : ℝ) (f : Finset (V×V) → ℝ) : ℝ :=
  ∑ X ∈ (edges (V:=V)).powerset, weight p edges X * f X

theorem expectation_indicator_component (p : ℝ) (S : Finset V) (A : Finset (V×V)) :
    expectation p (fun X => if X ∈ componentCylinder S A then 1 else 0) =
      componentProb p S A := by
  classical
  unfold expectation componentProb probCylinder
  simp only [mul_ite,mul_one,mul_zero,← sum_filter]
  have he : (edges (V:=V)).powerset.filter (fun X => X ∈ componentCylinder S A) =
      componentCylinder S A := by
    ext X
    simp only [mem_filter,mem_powerset]
    exact ⟨And.right,fun h => ⟨((mem_cylinder edges A (touch S\A) X).1 h).1,h⟩⟩
  rw [he]
  rfl

theorem componentCount_indicator_sum (k : ℕ) (X : Finset (V×V)) :
    (componentCount k X : ℝ) =
      ∑ z ∈ treeSpecs k, if X ∈ componentCylinder z.1 z.2 then 1 else 0 := by
  classical
  simp [componentCount,realizedSpecs,sum_boole]

/-- Exact expectation of the actual connected-component count, computed
as a sum over labeled prescribed connected k−1-edge graphs. -/
theorem mean_component_count_sum (p : ℝ) (k : ℕ) :
    expectation (V:=V) p (fun X => componentCount k X) =
      ∑ z ∈ treeSpecs (V:=V) k, componentProb p z.1 z.2 := by
  classical
  unfold expectation
  simp_rw [componentCount_indicator_sum,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro z hz
  exact expectation_indicator_component p z.1 z.2

/-- Exact single-tree-component mean with the classical tree enumeration
T(k) supplied as an explicit premise. -/
theorem mean_component_count (p : ℝ) (k T : ℕ)
    (hCatalog : ∀ S : Finset V, S.card = k → (treeCatalog S).card = T) :
    expectation (V:=V) p (fun X => componentCount k X) =
      (Nat.choose (Fintype.card V) k : ℝ)*(T:ℝ)*
      p^(k-1)*(1-p)^(k*(Fintype.card V-k)+Nat.choose k 2-(k-1)) := by
  classical
  rw [mean_component_count_sum]
  let M := p^(k-1)*(1-p)^(k*(Fintype.card V-k)+Nat.choose k 2-(k-1))
  have hprob : ∀ z ∈ treeSpecs (V:=V) k, componentProb p z.1 z.2 = M := by
    intro z hz
    have hh := (mem_treeSpecs k z).1 hz
    have ht := (mem_treeCatalog z.1 z.2).1 hh.2
    rw [prescribed_tree_probability p z.1 z.2 ht.1 ht.2.1,hh.1]
  rw [sum_congr rfl hprob,sum_const]
  have hc : (treeSpecs (V:=V) k).card = (Fintype.card V).choose k*T := by
    rw [treeSpecs,card_biUnion]
    · calc
        _ = ∑ S ∈ (univ : Finset V).powersetCard k, T := by
          apply sum_congr rfl
          intro S hs
          rw [card_image_of_injective _ (fun x y h => congrArg Prod.snd h),
            hCatalog S (mem_powersetCard_univ.1 hs)]
        _ = _ := by simp [card_powersetCard]
    · intro S hS U hU hne
      rw [Function.onFun,disjoint_left]
      intro z hzS hzU
      obtain ⟨A,hA,heA⟩ := mem_image.1 hzS
      obtain ⟨C,hC,heC⟩ := mem_image.1 hzU
      exact hne (congrArg Prod.fst (heA.trans heC.symm))
  rw [hc,nsmul_eq_mul,Nat.cast_mul]
  dsimp [M]
  ring

theorem realized_specs_pairwise_disjoint (k l : ℕ) (X : Finset (V×V))
    (s : Spec V) (t : Spec V) (hs : s ∈ realizedSpecs k X)
    (ht : t ∈ realizedSpecs l X) (hne : s ≠ t) :
    Disjoint s.1 t.1 := by
  classical
  have hs' : s ∈ treeSpecs k ∧ X ∈ componentCylinder s.1 s.2 := by simpa [realizedSpecs] using hs
  have ht' : t ∈ treeSpecs l ∧ X ∈ componentCylinder t.1 t.2 := by simpa [realizedSpecs] using ht
  have h1 := (mem_treeCatalog s.1 s.2).1 ((mem_treeSpecs k s).1 hs'.1).2
  have h2 := (mem_treeCatalog t.1 t.2).1 ((mem_treeSpecs l t).1 ht'.1).2
  have h := connected_cylinders_disjoint_or_equal s.1 t.1 s.2 t.2 X
    h1.1 h2.1 h1.2.2 h2.2.2 hs'.2 ht'.2
  exact h.resolve_right (fun hh => hne (Prod.ext hh.1 hh.2))

noncomputable def pairSpecs (k l : ℕ) : Finset (Spec V × Spec V) :=
  ((treeSpecs (V:=V) k) ×ˢ (treeSpecs l)).filter (fun z => Disjoint z.1.1 z.2.1)

noncomputable def realizedPairs (k l : ℕ) (X : Finset (V×V)) : Finset (Spec V×Spec V) :=
  ((realizedSpecs k X) ×ˢ (realizedSpecs l X)).filter (fun z => Disjoint z.1.1 z.2.1)

theorem mem_realizedPairs (k l : ℕ) (X : Finset (V×V)) (z : Spec V×Spec V) :
    z ∈ realizedPairs k l X ↔ z ∈ pairSpecs k l ∧
      X ∈ componentCylinder z.1.1 z.1.2 ∩ componentCylinder z.2.1 z.2.2 := by
  simp only [realizedPairs,pairSpecs,realizedSpecs,mem_filter,mem_product,mem_inter]
  tauto

theorem realizedPairs_card_distinct (k l : ℕ) (hkl : k ≠ l) (X : Finset (V×V)) :
    (realizedPairs k l X).card = componentCount k X * componentCount l X := by
  have he : realizedPairs k l X = realizedSpecs k X ×ˢ realizedSpecs l X := by
    ext z
    simp only [realizedPairs,mem_filter,mem_product]
    constructor
    · exact And.left
    · rintro ⟨hs,ht⟩
      have hsz : z.1.1.card = k := ((mem_treeSpecs k z.1).1 ((mem_filter.1 hs).1)).1
      have htz : z.2.1.card = l := ((mem_treeSpecs l z.2).1 ((mem_filter.1 ht).1)).1
      have hne : z.1 ≠ z.2 := by
        intro he
        exact hkl (hsz.symm.trans ((congrArg (fun a : Spec V => a.1.card) he).trans htz))
      exact ⟨⟨hs,ht⟩,realized_specs_pairwise_disjoint k l X z.1 z.2 hs ht hne⟩
  rw [he,card_product]
  rfl

theorem realizedPairs_card_same (k : ℕ) (hk : 0 < k) (X : Finset (V×V)) :
    (realizedPairs k k X).card = componentCount k X * (componentCount k X-1) := by
  have he : realizedPairs k k X = (realizedSpecs k X).offDiag := by
    ext z
    simp only [realizedPairs,mem_filter,mem_product,mem_offDiag]
    constructor
    · rintro ⟨⟨hs,ht⟩,hdis⟩
      refine ⟨hs,ht,?_⟩
      intro he
      have hs' : z.1 ∈ treeSpecs k := by exact (mem_filter.1 hs).1
      have hcard : z.1.1.card = k := (mem_treeSpecs k z.1).1 hs' |>.1
      rw [← he] at hdis
      have he' : z.1.1 = ∅ := disjoint_self.1 hdis
      simp [he'] at hcard
      omega
    · rintro ⟨hs,ht,hne⟩
      exact ⟨⟨hs,ht⟩,realized_specs_pairwise_disjoint k k X z.1 z.2 hs ht hne⟩
  rw [he,offDiag_card,Nat.mul_sub_one]
  rfl

theorem realizedPairCount_indicator_sum (k l : ℕ) (X : Finset (V×V)) :
    ((realizedPairs k l X).card : ℝ) =
      ∑ z ∈ pairSpecs k l,
        if X ∈ componentCylinder z.1.1 z.1.2 ∩ componentCylinder z.2.1 z.2.2 then 1 else 0 := by
  classical
  have he : realizedPairs k l X = (pairSpecs k l).filter
      (fun z => X ∈ componentCylinder z.1.1 z.1.2 ∩ componentCylinder z.2.1 z.2.2) := by
    ext z
    rw [mem_filter,mem_realizedPairs]
  rw [he,sum_boole]

theorem expectation_pair_component (p : ℝ) (S T : Finset V) (A C : Finset (V×V)) :
    expectation p (fun X => if X ∈ componentCylinder S A ∩ componentCylinder T C then 1 else 0) =
      ∑ X ∈ componentCylinder S A ∩ componentCylinder T C, weight p edges X := by
  classical
  unfold expectation
  simp only [mul_ite,mul_one,mul_zero,← sum_filter]
  have he : (edges (V:=V)).powerset.filter
      (fun X => X ∈ componentCylinder S A ∩ componentCylinder T C) =
      componentCylinder S A ∩ componentCylinder T C := by
    ext X
    simp only [mem_filter,mem_powerset]
    constructor
    · exact And.right
    · intro h
      exact ⟨((mem_cylinder edges A (touch S\A) X).1 (mem_inter.1 h).1).1,h⟩
  rw [he]

/-- Exact ordered pair factorial moment before normalizing by number of
labeled disjoint choices. Repeated k counts C_k(C_k−1). -/
theorem ordered_pair_moment_correction (p : ℝ) (k l : ℕ) :
    expectation (V:=V) p (fun X => (realizedPairs k l X).card) * (1-p)^(k*l) =
      ∑ z ∈ pairSpecs (V:=V) k l, componentProb p z.1.1 z.1.2 * componentProb p z.2.1 z.2.2 := by
  classical
  unfold expectation
  simp_rw [realizedPairCount_indicator_sum,mul_sum]
  rw [sum_comm,sum_mul]
  apply sum_congr rfl
  intro z hz
  have hh := (mem_filter.1 hz)
  have hst := mem_product.1 hh.1
  have hs := (mem_treeSpecs k z.1).1 hst.1
  have ht := (mem_treeSpecs l z.2).1 hst.2
  have hA := (mem_treeCatalog z.1.1 z.1.2).1 hs.2
  have hC := (mem_treeCatalog z.2.1 z.2.2).1 ht.2
  have hj := expectation_pair_component p z.1.1 z.2.1 z.1.2 z.2.2
  unfold expectation at hj
  rw [hj,← hs.1,← ht.1]
  exact component_pair_correction p z.1.1 z.2.1 z.1.2 z.2.2 hh.2 hA.1 hC.1

noncomputable def vertexPairs (k l : ℕ) : Finset (Finset V×Finset V) :=
  ((univ : Finset V).powersetCard k).biUnion (fun S =>
    ((univ\S).powersetCard l).image (fun T => (S,T)))

theorem mem_vertexPairs (k l : ℕ) (z : Finset V×Finset V) :
    z ∈ vertexPairs k l ↔ z.1.card = k ∧ z.2.card = l ∧ Disjoint z.1 z.2 := by
  rcases z with ⟨S,T⟩
  rw [vertexPairs,mem_biUnion]
  constructor
  · rintro ⟨S',hS',hPT⟩
    obtain ⟨T',hT',he⟩ := mem_image.1 hPT
    have hS : S'=S := congrArg Prod.fst he
    have hT : T'=T := congrArg Prod.snd he
    subst S'; subst T'
    obtain ⟨hsub,hcard⟩ := mem_powersetCard.1 hT'
    exact ⟨mem_powersetCard_univ.1 hS',hcard,
      disjoint_left.2 (fun x hx ht => (mem_sdiff.1 (hsub ht)).2 hx)⟩
  · rintro ⟨hS,hT,hdis⟩
    refine ⟨S,mem_powersetCard_univ.2 hS,mem_image.2 ⟨T,mem_powersetCard.2 ⟨?_,hT⟩,rfl⟩⟩
    intro x hx
    exact mem_sdiff.2 ⟨mem_univ _,fun hy => disjoint_left.mp hdis hy hx⟩

theorem vertexPairs_card (k l : ℕ) :
    (vertexPairs (V:=V) k l).card = (Fintype.card V).choose k * (Fintype.card V-k).choose l := by
  classical
  rw [vertexPairs,card_biUnion]
  · calc
      _ = ∑ S ∈ (univ : Finset V).powersetCard k, (Fintype.card V-k).choose l := by
        apply sum_congr rfl
        intro S hs
        rw [card_image_of_injective _ (fun x y h => congrArg Prod.snd h),
          card_powersetCard,card_sdiff_of_subset (subset_univ S),card_univ,mem_powersetCard_univ.1 hs]
      _ = _ := by simp [card_powersetCard]
  · intro A hA B hB hne
    rw [Function.onFun,disjoint_left]
    intro z hzA hzB
    obtain ⟨a,ha,hza⟩ := mem_image.1 hzA
    obtain ⟨b,hb,hzb⟩ := mem_image.1 hzB
    exact hne (congrArg Prod.fst (hza.trans hzb.symm))

noncomputable def specsFor (v : Finset V×Finset V) : Finset (Spec V×Spec V) := by
  classical
  exact (treeCatalog v.1 ×ˢ treeCatalog v.2).image (fun AC : Finset (V×V)×Finset (V×V) => ((v.1,AC.1),(v.2,AC.2)))

theorem mem_specsFor (v : Finset V×Finset V) (z : Spec V×Spec V) :
    z ∈ specsFor v ↔ z.1.1 = v.1 ∧ z.2.1 = v.2 ∧
      z.1.2 ∈ treeCatalog v.1 ∧ z.2.2 ∈ treeCatalog v.2 := by
  classical
  rcases v with ⟨S,T⟩
  rcases z with ⟨⟨S',A⟩,⟨T',C⟩⟩
  simp [specsFor,mem_image,mem_product,Prod.mk.injEq,and_assoc]
  tauto

noncomputable def pairedSpecUnion (k l : ℕ) : Finset (Spec V×Spec V) := by
  classical exact (vertexPairs (V:=V) k l).biUnion specsFor

theorem pairSpecs_decompose (k l : ℕ) :
    pairSpecs (V:=V) k l = pairedSpecUnion (V:=V) k l := by
  classical
  unfold pairedSpecUnion
  ext z
  simp only [pairSpecs,mem_filter,mem_product,mem_treeSpecs,mem_biUnion,mem_vertexPairs,mem_specsFor]
  constructor
  · rintro ⟨⟨⟨hk,hs⟩,⟨hl,ht⟩⟩,hd⟩
    exact ⟨(z.1.1,z.2.1),⟨hk,hl,hd⟩,rfl,rfl,hs,ht⟩
  · rintro ⟨⟨S,T⟩,⟨hk,hl,hd⟩,hS,hT,hs,ht⟩
    dsimp at hS hT hk hl hs ht hd
    rw [← hS] at hk hd hs
    rw [← hT] at hl hd ht
    exact ⟨⟨⟨hk,hs⟩,⟨hl,ht⟩⟩,hd⟩

theorem pairSpecs_card (k l T U : ℕ)
    (hK : ∀ S : Finset V, S.card = k → (treeCatalog S).card = T)
    (hL : ∀ S : Finset V, S.card = l → (treeCatalog S).card = U) :
    (pairSpecs (V:=V) k l).card =
      (Fintype.card V).choose k * (Fintype.card V-k).choose l * (T*U) := by
  classical
  rw [pairSpecs_decompose,pairedSpecUnion,card_biUnion]
  · calc
      _ = ∑ v ∈ vertexPairs (V:=V) k l, T*U := by
        apply sum_congr rfl
        intro v hv
        obtain ⟨hk,hl,_⟩ := (mem_vertexPairs k l v).1 hv
        rw [specsFor,card_image_of_injective _ (fun x y h =>
          Prod.ext (congrArg (fun z : Spec V×Spec V => z.1.2) h)
            (congrArg (fun z : Spec V×Spec V => z.2.2) h)),
          card_product,hK _ hk,hL _ hl]
      _ = _ := by simp [vertexPairs_card]
  · intro v hv w hw hne
    rw [Function.onFun,disjoint_left]
    intro z hzv hzw
    obtain ⟨h1,h2,_,_⟩ := (mem_specsFor v z).1 hzv
    obtain ⟨h3,h4,_,_⟩ := (mem_specsFor w z).1 hzw
    exact hne (Prod.ext (h1.symm.trans h3) (h2.symm.trans h4))

noncomputable def treeFactor (p : ℝ) (n k : ℕ) : ℝ :=
  p^(k-1)*(1-p)^(k*(n-k)+Nat.choose k 2-(k-1))

/-- Actual second factorial moment (cross-multiplied), with tree catalog
enumeration as the only Cayley premise. For k≠l the count is Ck Cl,
and for k=l>0 it is Ck(Ck−1). -/
theorem ordered_pair_moment_exact (p : ℝ) (k l T U : ℕ)
    (hK : ∀ S : Finset V, S.card = k → (treeCatalog S).card = T)
    (hL : ∀ S : Finset V, S.card = l → (treeCatalog S).card = U) :
    expectation (V:=V) p (fun X => (realizedPairs k l X).card) * (1-p)^(k*l) =
      ((Fintype.card V).choose k:ℝ)*((Fintype.card V-k).choose l:ℝ)*
        (T:ℝ)*(U:ℝ)*treeFactor p (Fintype.card V) k*treeFactor p (Fintype.card V) l := by
  rw [ordered_pair_moment_correction]
  have he : ∀ z ∈ pairSpecs (V:=V) k l,
      componentProb p z.1.1 z.1.2 * componentProb p z.2.1 z.2.2 =
        treeFactor p (Fintype.card V) k*treeFactor p (Fintype.card V) l := by
    intro z hz
    have h := mem_product.1 (mem_filter.1 hz).1
    have hs := (mem_treeSpecs k z.1).1 h.1
    have ht := (mem_treeSpecs l z.2).1 h.2
    have hA := (mem_treeCatalog z.1.1 z.1.2).1 hs.2
    have hC := (mem_treeCatalog z.2.1 z.2.2).1 ht.2
    rw [prescribed_tree_probability p z.1.1 z.1.2 hA.1 hA.2.1,
      prescribed_tree_probability p z.2.1 z.2.2 hC.1 hC.2.1,hs.1,ht.1]
    rfl
  rw [sum_congr rfl he,sum_const,pairSpecs_card k l T U hK hL,nsmul_eq_mul]
  simp only [Nat.cast_mul]
  ring

/-- The exact descending-factorial ratio in the source, written without
division so all finite boundary sizes are included. -/
theorem choice_pair_ratio (n k l : ℕ) :
    (n-k).choose l * n.descFactorial k * n.descFactorial l =
      n.choose l * n.descFactorial (k+l) := by
  rw [← Nat.descFactorial_mul_descFactorial (n:=n) (k:=k) (m:=k+l) (by omega),
    Nat.add_sub_cancel_left]
  rw [Nat.descFactorial_eq_factorial_mul_choose n l,
    Nat.descFactorial_eq_factorial_mul_choose (n-k) l]
  ring

/-- Exact pair factorial moment ratio of actual ER component counts,
cross-multiplied to avoid division-by-zero conventions. -/
theorem pair_moment_ratio (p : ℝ) (k l T U : ℕ)
    (hK : ∀ S : Finset V, S.card = k → (treeCatalog S).card = T)
    (hL : ∀ S : Finset V, S.card = l → (treeCatalog S).card = U) :
    expectation (V:=V) p (fun X => (realizedPairs k l X).card) * (1-p)^(k*l) *
      (Fintype.card V).descFactorial k * (Fintype.card V).descFactorial l =
    expectation (V:=V) p (fun X => componentCount k X) *
      expectation (V:=V) p (fun X => componentCount l X) *
        (Fintype.card V).descFactorial (k+l) := by
  rw [ordered_pair_moment_exact p k l T U hK hL,
    mean_component_count p k T hK,mean_component_count p l U hL]
  let n := Fintype.card V
  change _ = _
  have hh : ((n-k).choose l:ℝ)*(n.descFactorial k:ℝ)*(n.descFactorial l:ℝ) =
      (n.choose l:ℝ)*(n.descFactorial (k+l):ℝ) := by
    exact_mod_cast choice_pair_ratio n k l
  calc
    _ = (((n-k).choose l:ℝ)*(n.descFactorial k:ℝ)*(n.descFactorial l:ℝ)) *
      ((n.choose k:ℝ)*(T:ℝ)*(U:ℝ)*treeFactor p n k*treeFactor p n l) := by
        dsimp [n]
        ring
    _ = _ := by
      rw [hh]
      dsimp [n,treeFactor]
      ring

end Undirected
end ERFiniteOverlap

#print axioms ERFiniteOverlap.weight
#print axioms ERFiniteOverlap.weight_nonneg
#print axioms ERFiniteOverlap.bernoulli_normalized
#print axioms ERFiniteOverlap.cylinder
#print axioms ERFiniteOverlap.probCylinder
#print axioms ERFiniteOverlap.mem_cylinder
#print axioms ERFiniteOverlap.cylinder_decomposition
#print axioms ERFiniteOverlap.cylinder_free_injective
#print axioms ERFiniteOverlap.weight_cylinder_factor
#print axioms ERFiniteOverlap.cylinder_probability
#print axioms ERFiniteOverlap.cylinder_inter
#print axioms ERFiniteOverlap.joint_cylinder_correction
#print axioms ERFiniteOverlap.orderedChoices
#print axioms ERFiniteOverlap.choiceCount
#print axioms ERFiniteOverlap.mem_orderedChoices_nil
#print axioms ERFiniteOverlap.mem_orderedChoices_cons
#print axioms ERFiniteOverlap.orderedChoices_length
#print axioms ERFiniteOverlap.orderedChoices_subset
#print axioms ERFiniteOverlap.orderedChoices_pairwise
#print axioms ERFiniteOverlap.orderedChoices_sizes
#print axioms ERFiniteOverlap.orderedChoices_card
#print axioms ERFiniteOverlap.choiceCount_descFactorial
#print axioms ERFiniteOverlap.orderedChoices_descFactorial
#print axioms ERFiniteOverlap.orderedChoices_iff
#print axioms ERFiniteOverlap.edges
#print axioms ERFiniteOverlap.cross
#print axioms ERFiniteOverlap.inside
#print axioms ERFiniteOverlap.touch
#print axioms ERFiniteOverlap.canon
#print axioms ERFiniteOverlap.mem_edges
#print axioms ERFiniteOverlap.mem_cross
#print axioms ERFiniteOverlap.mem_inside
#print axioms ERFiniteOverlap.mem_touch
#print axioms ERFiniteOverlap.cross_eq_image
#print axioms ERFiniteOverlap.canon_injOn_cross
#print axioms ERFiniteOverlap.cross_card
#print axioms ERFiniteOverlap.inside_touch
#print axioms ERFiniteOverlap.inside_disjoint_touch
#print axioms ERFiniteOverlap.touch_inter
#print axioms ERFiniteOverlap.componentCylinder
#print axioms ERFiniteOverlap.componentProb
#print axioms ERFiniteOverlap.component_forbidden_overlap
#print axioms ERFiniteOverlap.component_pair_correction
#print axioms ERFiniteOverlap.inside_mono
#print axioms ERFiniteOverlap.touch_union
#print axioms ERFiniteOverlap.component_merge
#print axioms ERFiniteOverlap.component_merge_correction
#print axioms ERFiniteOverlap.Spec
#print axioms ERFiniteOverlap.vertices
#print axioms ERFiniteOverlap.required
#print axioms ERFiniteOverlap.totalCross
#print axioms ERFiniteOverlap.Valid
#print axioms ERFiniteOverlap.valid_tail
#print axioms ERFiniteOverlap.disjoint_vertices
#print axioms ERFiniteOverlap.vertices_card
#print axioms ERFiniteOverlap.required_inside
#print axioms ERFiniteOverlap.component_list_correction
#print axioms ERFiniteOverlap.inside_card
#print axioms ERFiniteOverlap.touch_split
#print axioms ERFiniteOverlap.touch_card
#print axioms ERFiniteOverlap.component_probability_card
#print axioms ERFiniteOverlap.prescribed_tree_probability
#print axioms ERFiniteOverlap.Link
#print axioms ERFiniteOverlap.ConnectedOn
#print axioms ERFiniteOverlap.selected_link_stays
#print axioms ERFiniteOverlap.selected_path_stays
#print axioms ERFiniteOverlap.link_mono
#print axioms ERFiniteOverlap.path_mono
#print axioms ERFiniteOverlap.connected_cylinders_disjoint_or_equal
#print axioms ERFiniteOverlap.treeCatalog
#print axioms ERFiniteOverlap.mem_treeCatalog
#print axioms ERFiniteOverlap.treeSpecs
#print axioms ERFiniteOverlap.mem_treeSpecs
#print axioms ERFiniteOverlap.realizedSpecs
#print axioms ERFiniteOverlap.componentCount
#print axioms ERFiniteOverlap.expectation
#print axioms ERFiniteOverlap.expectation_indicator_component
#print axioms ERFiniteOverlap.componentCount_indicator_sum
#print axioms ERFiniteOverlap.mean_component_count_sum
#print axioms ERFiniteOverlap.mean_component_count
#print axioms ERFiniteOverlap.realized_specs_pairwise_disjoint
#print axioms ERFiniteOverlap.pairSpecs
#print axioms ERFiniteOverlap.realizedPairs
#print axioms ERFiniteOverlap.mem_realizedPairs
#print axioms ERFiniteOverlap.realizedPairs_card_distinct
#print axioms ERFiniteOverlap.realizedPairs_card_same
#print axioms ERFiniteOverlap.realizedPairCount_indicator_sum
#print axioms ERFiniteOverlap.expectation_pair_component
#print axioms ERFiniteOverlap.ordered_pair_moment_correction
#print axioms ERFiniteOverlap.vertexPairs
#print axioms ERFiniteOverlap.mem_vertexPairs
#print axioms ERFiniteOverlap.vertexPairs_card
#print axioms ERFiniteOverlap.specsFor
#print axioms ERFiniteOverlap.mem_specsFor
#print axioms ERFiniteOverlap.pairedSpecUnion
#print axioms ERFiniteOverlap.pairSpecs_decompose
#print axioms ERFiniteOverlap.pairSpecs_card
#print axioms ERFiniteOverlap.treeFactor
#print axioms ERFiniteOverlap.ordered_pair_moment_exact
#print axioms ERFiniteOverlap.choice_pair_ratio
#print axioms ERFiniteOverlap.pair_moment_ratio
