import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.List.Sort
import Mathlib.Tactic
open scoped BigOperators
namespace SimultaneousUCT
variable {V D : Type*} [Fintype V] [DecidableEq V] [DecidableEq D]
structure Repr (V D : Type*) where
  l : V→ℤ
  r : V→ℤ
  lab : V→Finset D
  positive : ∀ v,l v<r v
  nonempty : ∀ v,(lab v).Nonempty
def Active (R : Repr V D) (t : ℤ) (v : V) : Prop := R.l v≤t ∧ t<R.r v
instance (R : Repr V D) (t : ℤ) (v : V) : Decidable (Active R t v) := inferInstanceAs (Decidable (R.l v≤t ∧ t<R.r v))
def Adj (R : Repr V D) (u v : V) : Prop :=
  u≠v ∧ R.l u<R.r v ∧ R.l v<R.r u ∧ ¬Disjoint (R.lab u) (R.lab v)
def Clique (R : Repr V D) (C : Finset V) : Prop :=
  ∀ u∈C, ∀ v∈C, u≠v → Adj R u v
def MaxClique (R : Repr V D) (C : Finset V) : Prop :=
  C.Nonempty ∧ Clique R C ∧ ∀ B : Finset V,C⊆B→Clique R B→B=C
omit [Fintype V] [DecidableEq V] [DecidableEq D] in
theorem overlap_of_active (R : Repr V D) (t : ℤ) (u v : V)
    (hu : Active R t u) (hv : Active R t v) : R.l u<R.r v ∧ R.l v<R.r u :=
  ⟨lt_of_le_of_lt hu.1 hv.2,lt_of_le_of_lt hv.1 hu.2⟩
omit [Fintype V] [DecidableEq V] [DecidableEq D] in
theorem adj_symm (R : Repr V D) {u v : V} (h : Adj R u v) : Adj R v u :=
  ⟨h.1.symm,h.2.2.1,h.2.1,fun h' => h.2.2.2 h'.symm⟩
omit [Fintype V] [DecidableEq D] in
theorem clique_segment (R : Repr V D) (C : Finset V) (hC : C.Nonempty) (hcl : Clique R C) :
    ∃ t : ℤ, ∀ v∈C, Active R t v := by
  obtain ⟨u,hu,hmax⟩ := Finset.exists_max_image C R.l hC
  refine ⟨R.l u,fun v hv=>⟨hmax v hv,?_⟩⟩
  by_cases huv : u=v
  · subst v; exact R.positive u
  · exact (hcl u hu v hv huv).2.1
omit [Fintype V] [DecidableEq D] in
theorem maximal_saturation (R : Repr V D) (C : Finset V) (hC : MaxClique R C)
    (t : ℤ) (hact : ∀ v∈C,Active R t v)
    (u v : V) (hu : u∈C) (hv : Active R t v) (hlab : R.lab v=R.lab u) : v∈C := by
  by_contra hn
  have hnew (x : V) (hx : x∈C) : Adj R v x := by
    have hne : v≠x := fun he=>hn (he ▸ hx)
    have ho := overlap_of_active R t v x hv (hact x hx)
    refine ⟨hne,ho.1,ho.2,?_⟩
    rw [hlab]
    by_cases hux : u=x
    · subst x
      intro hd
      obtain ⟨z,hz⟩ := R.nonempty u
      exact (Finset.disjoint_left.mp hd) hz hz
    · exact (hC.2.1 u hu x hx hux).2.2.2
  have hc : Clique R (insert v C) := by
    intro x hx y hy hxy
    by_cases hxe : x=v
    · subst x
      have hyC := (Finset.mem_insert.mp hy).resolve_left hxy.symm
      exact hnew y hyC
    · have hxC := (Finset.mem_insert.mp hx).resolve_left hxe
      by_cases hye : y=v
      · subst y; exact adj_symm R (hnew x hxC)
      · exact hC.2.1 x hxC y ((Finset.mem_insert.mp hy).resolve_left hye) hxy
  have he := hC.2.2 (insert v C) (Finset.subset_insert _ _) hc
  exact hn (he ▸ Finset.mem_insert_self v C)
theorem assigned_maximal_clique (R : Repr V D) (C : Finset V) (hC : MaxClique R C) :
    ∃ t:ℤ, C=Finset.univ.filter (fun v=>Active R t v ∧ R.lab v∈C.image R.lab) := by
  obtain ⟨t,ht⟩ := clique_segment R C hC.1 hC.2.1
  classical
  refine ⟨t,?_⟩
  ext v
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_image]
  constructor
  · intro hv; exact ⟨ht v hv,⟨v,hv,rfl⟩⟩
  · rintro ⟨hv,u,hu,he⟩
    exact maximal_saturation R C hC t ht u v hu hv he.symm
def Hits (R : Repr V D) (S : Finset V) : Prop :=
  ∀ C:Finset V,MaxClique R C→∃ v∈S,v∈C
def MinHits (R : Repr V D) (S : Finset V) : Prop :=
  Hits R S ∧ ∀ B ⊂ S,¬Hits R B
def Private (S C : Finset V) (v : V) : Prop := v∈S ∧ v∈C ∧ ∀ u∈S,u∈C→u=v
omit [Fintype V] [DecidableEq D] in
theorem minHits_private (R : Repr V D) (S : Finset V) (hS : MinHits R S) (v : V) (hv : v∈S) :
    ∃ C,MaxClique R C ∧ Private S C v := by
  classical
  have h := hS.2 (S.erase v) (Finset.erase_ssubset hv)
  unfold Hits at h
  push Not at h
  obtain ⟨C,hC,hno⟩ := h
  obtain ⟨x,hx,hxC⟩ := hS.1 C hC
  have hxv : x=v := by
    by_contra hn
    exact hno x (Finset.mem_erase.mpr ⟨hn,hx⟩) hxC
  subst x
  exact ⟨C,hC,hv,hxC,fun u hu huC=>by
    by_contra hn
    exact hno u (Finset.mem_erase.mpr ⟨hn,hu⟩) huC⟩
omit [Fintype V] [DecidableEq D] in
theorem minHits_iff_private (R : Repr V D) (S : Finset V) :
    MinHits R S ↔ Hits R S ∧ ∀v∈S,∃ C,MaxClique R C ∧ Private S C v := by
  constructor
  · exact fun h=>⟨h.1,fun v hv=>minHits_private R S h v hv⟩
  · rintro ⟨hHits,hP⟩
    refine ⟨hHits,?_⟩
    intro B hB hHitsB
    obtain ⟨v,hv,hvB⟩ := Finset.exists_of_ssubset hB
    obtain ⟨C,hC,hpr⟩ := hP v hv
    obtain ⟨x,hx,hxC⟩ := hHitsB C hC
    exact hvB ((hpr.2.2 x (hB.1 hx) hxC) ▸ hx)
-- every maximal clique is assigned one of its common active segments.
def Assignment (R : Repr V D) (time : Finset V→ℤ) : Prop :=
  ∀ C,MaxClique R C→∀ v∈C,Active R (time C) v
omit [Fintype V] [DecidableEq D] in
theorem same_type_order (R : Repr V D) (time : Finset V→ℤ) (ha : Assignment R time)
    (S : Finset V) (hS : MinHits R S) (u v : V) (hu : u∈S) (hv : v∈S)
    (hl : R.l u<R.l v) (_hover : R.l v<R.r u) (hlab : R.lab u=R.lab v) :
    R.r u<R.r v ∧ ∃ C,MaxClique R C ∧ Private S C u ∧ time C<R.l v := by
  have huv : u≠v := by intro he; subst v; exact (lt_irrefl _) hl
  have hr : R.r u<R.r v := by
    by_contra! hn
    obtain ⟨C,hC,hP⟩ := minHits_private R S hS v hv
    have hvc := ha C hC v hP.2.1
    have huc : Active R (time C) u := ⟨hl.le.trans hvc.1,hvc.2.trans_le hn⟩
    have huC := maximal_saturation R C hC (time C) (ha C hC) v u hP.2.1 huc hlab
    exact huv (hP.2.2 u hu huC)
  refine ⟨hr,?_⟩
  obtain ⟨C,hC,hP⟩ := minHits_private R S hS u hu
  refine ⟨C,hC,hP,?_⟩
  by_contra! hn
  have hut := ha C hC u hP.2.1
  have hvt : Active R (time C) v := ⟨hn,hut.2.trans hr⟩
  have hvC := maximal_saturation R C hC (time C) (ha C hC) u v hP.2.1 hvt hlab.symm
  exact huv.symm (hP.2.2 v hv hvC)
end SimultaneousUCT
#print axioms SimultaneousUCT.Repr
#print axioms SimultaneousUCT.Active
#print axioms SimultaneousUCT.Adj
#print axioms SimultaneousUCT.Clique
#print axioms SimultaneousUCT.MaxClique
#print axioms SimultaneousUCT.overlap_of_active
#print axioms SimultaneousUCT.adj_symm
#print axioms SimultaneousUCT.clique_segment
#print axioms SimultaneousUCT.maximal_saturation
#print axioms SimultaneousUCT.assigned_maximal_clique
#print axioms SimultaneousUCT.Hits
#print axioms SimultaneousUCT.MinHits
#print axioms SimultaneousUCT.Private
#print axioms SimultaneousUCT.minHits_private
#print axioms SimultaneousUCT.minHits_iff_private
#print axioms SimultaneousUCT.Assignment
#print axioms SimultaneousUCT.same_type_order
