import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
import Mathlib.Data.Finset.Union
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

set_option autoImplicit false
namespace MehrdadParity
open scoped BigOperators
variable {V I : Type*} [DecidableEq V] [DecidableEq I]

abbrev Arc (V : Type*) := V × V

def oriented (D : Finset (Arc V)) : Finset (Arc V) :=
  D.filter (fun e => e.swap ∉ D)

def componentArcs (D : Finset (Arc V)) (C : V → I) (i : I) : Finset (Arc V) :=
  (oriented D).filter (fun e => C e.1 = i ∧ C e.2 = i)

abbrev RawPatch (V : Type*) := Option (Bool × Arc V × Arc V)

-- New singly oriented arcs are a→e and c→b.  The Boolean records
-- whether the original cross pairs were reciprocal (true) or empty (false).
def forwardRemoved : RawPatch V → Finset (Arc V)
  | none => ∅
  | some (false, (a,e), (c,b)) => {(a,b),(c,e)}
  | some (true, (a,e), (c,b)) => {(b,c),(e,a)}

def forwardAdded : RawPatch V → Finset (Arc V)
  | none => ∅
  | some (false, (a,e), (c,b)) => {(a,e),(c,b)}
  | some (true, (a,e), (c,b)) => {(b,a),(e,c)}

def forwardPatch (D : Finset (Arc V)) (p : RawPatch V) : Finset (Arc V) :=
  (D \ forwardRemoved p) ∪ forwardAdded p

def inversePatch (D' : Finset (Arc V)) (p : RawPatch V) : Finset (Arc V) :=
  (D' \ forwardAdded p) ∪ forwardRemoved p

theorem set_patch_inverse (D R A : Finset (Arc V))
    (hr : R ⊆ D) (ha : Disjoint D A) :
    (((D \ R) ∪ A) \ A) ∪ R = D := by
  ext e
  have h := fun (h : e∈R) => hr h
  have hh := fun (h : e∈D) (h' : e∈A) => Finset.disjoint_left.mp ha h h'
  simp only [Finset.mem_union, Finset.mem_sdiff]
  tauto

theorem inverse_patch_forward (D : Finset (Arc V)) (p : RawPatch V)
    (hr : forwardRemoved p ⊆ D) (ha : Disjoint D (forwardAdded p)) :
    inversePatch (forwardPatch D p) p = D :=
  set_patch_inverse D _ _ hr ha

abbrev LocalCode (D' : Finset (Arc V)) (C : V → I) (i : I) :=
  Option (Bool × ↥(componentArcs D' C i) × ↥(componentArcs D' C i))

def raw (D' : Finset (Arc V)) (C : V → I) (i : I) :
    LocalCode D' C i → RawPatch V
  | none => none
  | some (b,x,y) => some (b,x.val,y.val)

theorem local_remove_supported (D' : Finset (Arc V)) (C : V → I) (i : I)
    (p : LocalCode D' C i) (e : Arc V)
    (he : e ∈ forwardRemoved (raw D' C i p)) : C e.1 = i ∧ C e.2 = i := by
  rcases p with _ | ⟨flag,⟨⟨a,x⟩,hx⟩,⟨⟨c,b⟩,hy⟩⟩
  · simp [raw,forwardRemoved] at he
  · have h1 : C a=i ∧ C x=i := (Finset.mem_filter.mp hx).2
    have h2 : C c=i ∧ C b=i := (Finset.mem_filter.mp hy).2
    cases flag <;> simp [raw,forwardRemoved] at he <;> rcases he with h|h <;> subst e <;>
      simp [h1.1,h1.2,h2.1,h2.2]

theorem local_add_supported (D' : Finset (Arc V)) (C : V → I) (i : I)
    (p : LocalCode D' C i) (e : Arc V)
    (he : e ∈ forwardAdded (raw D' C i p)) : C e.1 = i ∧ C e.2 = i := by
  rcases p with _ | ⟨flag,⟨⟨a,x⟩,hx⟩,⟨⟨c,b⟩,hy⟩⟩
  · simp [raw,forwardAdded] at he
  · have h1 : C a=i ∧ C x=i := (Finset.mem_filter.mp hx).2
    have h2 : C c=i ∧ C b=i := (Finset.mem_filter.mp hy).2
    cases flag <;> simp [raw,forwardAdded] at he <;> rcases he with h|h <;> subst e <;>
      simp [h1.1,h1.2,h2.1,h2.2]

theorem distinct_component_patches_disjoint (D' : Finset (Arc V)) (C : V → I)
    (i j : I) (hij : i≠j) (p : LocalCode D' C i) (q : LocalCode D' C j) :
    Disjoint (forwardRemoved (raw D' C i p) ∪ forwardAdded (raw D' C i p))
      (forwardRemoved (raw D' C j q) ∪ forwardAdded (raw D' C j q)) := by
  apply Finset.disjoint_left.mpr
  intro e he he'
  have h1 : C e.1=i := by
    rcases Finset.mem_union.mp he with h|h
    · exact (local_remove_supported D' C i p e h).1
    · exact (local_add_supported D' C i p e h).1
  have h2 : C e.1=j := by
    rcases Finset.mem_union.mp he' with h|h
    · exact (local_remove_supported D' C j q e h).1
    · exact (local_add_supported D' C j q e h).1
  exact hij (h1.symm.trans h2)

variable [Fintype I]

abbrev Codes (D' : Finset (Arc V)) (C : V → I) :=
  ∀ i, LocalCode D' C i

def allRemoved (D' : Finset (Arc V)) (C : V → I) (p : Codes D' C) : Finset (Arc V) :=
  Finset.univ.biUnion (fun i => forwardRemoved (raw D' C i (p i)))

def allAdded (D' : Finset (Arc V)) (C : V → I) (p : Codes D' C) : Finset (Arc V) :=
  Finset.univ.biUnion (fun i => forwardAdded (raw D' C i (p i)))

def restore (D' : Finset (Arc V)) (C : V → I) (p : Codes D' C) : Finset (Arc V) :=
  (D' \ allAdded D' C p) ∪ allRemoved D' C p

def ValidSwitches (D D' : Finset (Arc V)) (C : V → I) (p : Codes D' C) : Prop :=
  (∀ i, forwardRemoved (raw D' C i (p i)) ⊆ D) ∧
  (∀ i, Disjoint D (forwardAdded (raw D' C i (p i)))) ∧
  D' = (D \ allRemoved D' C p) ∪ allAdded D' C p

theorem valid_switches_restore (D D' : Finset (Arc V)) (C : V → I)
    (p : Codes D' C) (h : ValidSwitches D D' C p) : restore D' C p = D := by
  obtain ⟨hr,ha,he⟩ := h
  have hR : allRemoved D' C p ⊆ D := by
    intro e hm
    obtain ⟨i,_,hi⟩ := Finset.mem_biUnion.mp hm
    exact hr i hi
  have hA : Disjoint D (allAdded D' C p) := by
    apply Finset.disjoint_left.mpr
    intro e he hm
    obtain ⟨i,_,hi⟩ := Finset.mem_biUnion.mp hm
    exact Finset.disjoint_left.mp (ha i) he hi
  unfold restore
  conv_lhs => lhs; lhs; rw [he]
  exact set_patch_inverse D _ _ hR hA

theorem code_cardinality (D' : Finset (Arc V)) (C : V → I) :
    Fintype.card (Codes D' C) = ∏ i : I, (1+2*(componentArcs D' C i).card^2) := by
  classical
  rw [Fintype.card_pi]
  apply Finset.prod_congr rfl
  intro i hi
  simp [LocalCode, pow_two, Nat.add_comm]

theorem inverse_fibre_bound (D' : Finset (Arc V)) (C : V → I)
    (pre : Finset (Finset (Arc V)))
    (hpre : ∀ D ∈ pre, ∃ p : Codes D' C, ValidSwitches D D' C p) :
    pre.card ≤ ∏ i : I, (1+2*(componentArcs D' C i).card^2) := by
  classical
  let possible : Finset (Finset (Arc V)) := Finset.univ.image (restore D' C)
  have hsub : pre ⊆ possible := by
    intro D hD
    obtain ⟨p,hp⟩ := hpre D hD
    exact Finset.mem_image.mpr ⟨p,Finset.mem_univ _,valid_switches_restore D D' C p hp⟩
  calc
    pre.card ≤ possible.card := Finset.card_le_card hsub
    _ ≤ Fintype.card (Codes D' C) := by
      simpa [possible] using Finset.card_image_le (s := (Finset.univ : Finset (Codes D' C))) (f := restore D' C)
    _ = _ := code_cardinality D' C

theorem disjoint_patch_order (D R A R' A' : Finset (Arc V))
    (h1 : Disjoint A R') (h2 : Disjoint A' R) :
    ((((D \ R) ∪ A) \ R') ∪ A') =
      ((((D \ R') ∪ A') \ R) ∪ A) := by
  ext e
  have ha := fun (h : e∈A) (h' : e∈R') => Finset.disjoint_left.mp h1 h h'
  have hb := fun (h : e∈A') (h' : e∈R) => Finset.disjoint_left.mp h2 h h'
  simp only [Finset.mem_union,Finset.mem_sdiff]
  tauto

theorem component_forward_commute (D D' : Finset (Arc V)) (C : V → I)
    (i j : I) (hij : i≠j) (p : LocalCode D' C i) (q : LocalCode D' C j) :
    forwardPatch (forwardPatch D (raw D' C i p)) (raw D' C j q) =
      forwardPatch (forwardPatch D (raw D' C j q)) (raw D' C i p) := by
  have hh := distinct_component_patches_disjoint D' C i j hij p q
  have h1 : Disjoint (forwardAdded (raw D' C i p)) (forwardRemoved (raw D' C j q)) := by
    exact Finset.disjoint_left.mpr (fun _ ha hr => Finset.disjoint_left.mp hh
      (Finset.mem_union_right _ ha) (Finset.mem_union_left _ hr))
  have h2 : Disjoint (forwardAdded (raw D' C j q)) (forwardRemoved (raw D' C i p)) := by
    exact Finset.disjoint_left.mpr (fun _ ha hr => Finset.disjoint_left.mp hh
      (Finset.mem_union_left _ hr) (Finset.mem_union_right _ ha))
  exact disjoint_patch_order D _ _ _ _ h1 h2

theorem component_arc_mass_bound (D' : Finset (Arc V)) (C : V → I) :
    (∑ i : I, (componentArcs D' C i).card) ≤ (oriented D').card := by
  classical
  have hd : ((Finset.univ : Finset I) : Set I).PairwiseDisjoint (componentArcs D' C) := by
    intro i _ j _ hij
    apply Finset.disjoint_left.mpr
    intro e he he'
    exact hij ((Finset.mem_filter.mp he).2.1.symm.trans (Finset.mem_filter.mp he').2.1)
  rw [← Finset.card_biUnion hd]
  apply Finset.card_le_card
  intro e he
  obtain ⟨i,_,hi⟩ := Finset.mem_biUnion.mp he
  exact (Finset.mem_filter.mp hi).1

theorem global_component_local_count
    (src dst : Finset (Finset (Arc V))) (f : Finset (Arc V) → Finset (Arc V))
    (C : Finset (Arc V) → V → I)
    (hf : ∀ D ∈ src, f D ∈ dst)
    (hv : ∀ D ∈ src, ∃ p : Codes (f D) (C (f D)), ValidSwitches D (f D) (C (f D)) p) :
    src.card ≤ ∑ D' ∈ dst, ∏ i : I, (1+2*(componentArcs D' (C D') i).card^2) := by
  classical
  rw [Finset.card_eq_sum_card_fiberwise hf]
  apply Finset.sum_le_sum
  intro D' _
  apply inverse_fibre_bound D' (C D')
  intro D hD
  obtain ⟨hs,he⟩ := Finset.mem_filter.mp hD
  rw [← he]
  exact hv D hs

#print axioms global_component_local_count
#print axioms disjoint_patch_order
#print axioms component_forward_commute
#print axioms component_arc_mass_bound
#print axioms inverse_patch_forward
#print axioms distinct_component_patches_disjoint
#print axioms valid_switches_restore
#print axioms code_cardinality
#print axioms inverse_fibre_bound
end MehrdadParity
