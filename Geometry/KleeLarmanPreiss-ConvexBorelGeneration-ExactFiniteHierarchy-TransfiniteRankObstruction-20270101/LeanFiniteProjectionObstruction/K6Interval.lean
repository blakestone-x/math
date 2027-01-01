import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Convex.StrictConvexSpace
import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Data.Real.Basic
import Mathlib.Order.ConditionallyCompleteLattice.Indexed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Archimedean
import Mathlib.Data.Rat.Encodable
import Mathlib.Tactic.NormNum
namespace K6
open Set Classical
noncomputable section

def lo (S : Set ℝ) : ℝ := if S.Nonempty then sInf S else 2
def hi (S : Set ℝ) : ℝ := if S.Nonempty then sSup S else -1
def leftFlag (S : Set ℝ) : Prop := lo S∈S
def rightFlag (S : Set ℝ) : Prop := hi S∈S
def valid (S : Set ℝ) : Prop := S ⊆ Icc 0 1 ∧ S.OrdConnected

theorem below {S : Set ℝ} (h : valid S) : BddBelow S :=
  ⟨0,fun _ hx => (h.1 hx).1⟩
theorem above {S : Set ℝ} (h : valid S) : BddAbove S :=
  ⟨1,fun _ hx => (h.1 hx).2⟩

theorem lo_le {S : Set ℝ} (h : valid S) {x : ℝ} (hx : x∈S) : lo S≤x := by
  rw [lo,if_pos ⟨x,hx⟩]
  exact csInf_le (below h) hx

theorem le_hi {S : Set ℝ} (h : valid S) {x : ℝ} (hx : x∈S) : x≤hi S := by
  rw [hi,if_pos ⟨x,hx⟩]
  exact le_csSup (above h) hx

theorem lo_bounds {S : Set ℝ} (h : valid S) : 0≤lo S ∧ lo S≤2 := by
  by_cases hs:S.Nonempty
  · obtain ⟨x,hx⟩ := hs
    exact ⟨by rw [lo,if_pos ⟨x,hx⟩]; exact le_csInf ⟨x,hx⟩ (fun _ hy => (h.1 hy).1),
      (lo_le h hx).trans (by linarith [(h.1 hx).2])⟩
  · simp [lo,hs]

theorem hi_bounds {S : Set ℝ} (h : valid S) : -1≤hi S ∧ hi S≤1 := by
  by_cases hs:S.Nonempty
  · obtain ⟨x,hx⟩ := hs
    exact ⟨(show -1≤x by linarith [(h.1 hx).1]).trans (le_hi h hx),
      by rw [hi,if_pos ⟨x,hx⟩]; exact csSup_le ⟨x,hx⟩ (fun _ hy => (h.1 hy).2)⟩
  · simp [hi,hs]

theorem between {S : Set ℝ} (h : valid S) (hne : S.Nonempty) {x : ℝ} (hl : lo S<x) (hr : x<hi S) : x∈S := by
  rw [lo,if_pos hne] at hl
  rw [hi,if_pos hne] at hr
  obtain ⟨a,ha,hax⟩ := exists_lt_of_csInf_lt hne hl
  obtain ⟨b,hb,hxb⟩ := exists_lt_of_lt_csSup hne hr
  exact h.2.out ha hb ⟨hax.le,hxb.le⟩

theorem code_exact {S : Set ℝ} (h : valid S) (x : ℝ) :
    x∈S ↔ S.Nonempty ∧ (lo S<x ∨ (lo S=x ∧ leftFlag S)) ∧
      (x<hi S ∨ (x=hi S ∧ rightFlag S)) := by
  constructor
  · intro hx
    refine ⟨⟨x,hx⟩,?_,?_⟩
    · rcases lt_or_eq_of_le (lo_le h hx) with hl|hl
      · exact Or.inl hl
      · exact Or.inr ⟨hl,by simpa [leftFlag,hl] using hx⟩
    · rcases lt_or_eq_of_le (le_hi h hx) with hr|hr
      · exact Or.inl hr
      · exact Or.inr ⟨hr,by simpa [rightFlag,← hr] using hx⟩
  · rintro ⟨hne,hl|⟨he,hf⟩,hr|⟨he',hf'⟩⟩
    · exact between h hne hl hr
    · exact he' ▸ hf'
    · exact he ▸ hf
    · exact he ▸ hf

theorem valid_union {S : ℕ → Set ℝ} (h : ∀ j, valid (S j)) (hm : Monotone S) : valid (⋃ j,S j) := by
  refine ⟨?_,⟨?_⟩⟩
  · intro x hx
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    exact (h i).1 hi
  · intro x hx y hy z hz
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    obtain ⟨j,hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max i j,(h _).2.out (hm (le_max_left i j) hi) (hm (le_max_right i j) hj) hz⟩

theorem valid_inter {S : ℕ → Set ℝ} (h : ∀ j, valid (S j)) : valid (⋂ j,S j) := by
  refine ⟨fun x hx => (h 0).1 (mem_iInter.mp hx 0),⟨?_⟩⟩
  intro x hx y hy z hz
  exact mem_iInter.mpr (fun i => (h i).2.out (mem_iInter.mp hx i) (mem_iInter.mp hy i) hz)

theorem bdd_lo {S : ℕ → Set ℝ} (h : ∀ j, valid (S j)) : BddBelow (range (fun j => lo (S j))) ∧ BddAbove (range (fun j => lo (S j))) := by
  exact ⟨⟨0,by rintro x ⟨i,rfl⟩; exact (lo_bounds (h i)).1⟩,⟨2,by rintro x ⟨i,rfl⟩; exact (lo_bounds (h i)).2⟩⟩

theorem bdd_hi {S : ℕ → Set ℝ} (h : ∀ j, valid (S j)) : BddBelow (range (fun j => hi (S j))) ∧ BddAbove (range (fun j => hi (S j))) := by
  exact ⟨⟨-1,by rintro x ⟨i,rfl⟩; exact (hi_bounds (h i)).1⟩,⟨1,by rintro x ⟨i,rfl⟩; exact (hi_bounds (h i)).2⟩⟩

theorem union_domain (S : ℕ → Set ℝ) : (⋃ j,S j).Nonempty ↔ ∃ j,(S j).Nonempty := by
  constructor
  · rintro ⟨x,hx⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    exact ⟨i,x,hi⟩
  · rintro ⟨i,x,hx⟩
    exact ⟨x,mem_iUnion.mpr ⟨i,hx⟩⟩

theorem union_lo {S : ℕ → Set ℝ} (h : ∀ j, valid (S j)) (hm : Monotone S) :
    lo (⋃ j,S j) = ⨅ j, lo (S j) := by
  by_cases hne:(⋃ j,S j).Nonempty
  · have hU := valid_union h hm
    apply le_antisymm
    · apply le_ciInf
      intro i
      by_cases hi:(S i).Nonempty
      · rw [show lo (S i)=sInf (S i) by simp [lo,hi]]
        exact le_csInf hi (fun x hx => lo_le hU (mem_iUnion.mpr ⟨i,hx⟩))
      · rw [show lo (S i)=2 by simp [lo,hi]]
        exact (lo_bounds hU).2
    · rw [lo,if_pos hne]
      apply le_csInf hne
      intro x hx
      obtain ⟨i,hi⟩ := mem_iUnion.mp hx
      exact (ciInf_le (bdd_lo h).1 i).trans (lo_le (h i) hi)
  · have hnone : ∀ i, ¬(S i).Nonempty := fun i hi => hne ((union_domain S).mpr ⟨i,hi⟩)
    simp [lo,hne,hnone]

theorem union_hi {S : ℕ → Set ℝ} (h : ∀ j, valid (S j)) (hm : Monotone S) :
    hi (⋃ j,S j) = ⨆ j, hi (S j) := by
  by_cases hne:(⋃ j,S j).Nonempty
  · have hU := valid_union h hm
    apply le_antisymm
    · rw [hi,if_pos hne]
      apply csSup_le hne
      intro x hx
      obtain ⟨i,hi⟩ := mem_iUnion.mp hx
      exact (le_hi (h i) hi).trans (le_ciSup (bdd_hi h).2 i)
    · apply ciSup_le
      intro i
      by_cases hn:(S i).Nonempty
      · rw [hi,if_pos hn]
        exact csSup_le hn (fun x hx => le_hi hU (mem_iUnion.mpr ⟨i,hx⟩))
      · rw [hi,if_neg hn]
        exact (hi_bounds hU).1
  · have hnone : ∀ i, ¬(S i).Nonempty := fun i hi => hne ((union_domain S).mpr ⟨i,hi⟩)
    simp [hi,hne,hnone]

theorem union_flags {S : ℕ → Set ℝ} (h : ∀ j, valid (S j)) (hm : Monotone S) :
    (leftFlag (⋃ j,S j) ↔ ∃ j, (⨅ i,lo (S i))∈S j) ∧
    (rightFlag (⋃ j,S j) ↔ ∃ j, (⨆ i,hi (S i))∈S j) := by
  simp [leftFlag,rightFlag,union_lo h hm,union_hi h hm]

def rawLo (S : ℕ → Set ℝ) := ⨆ j,lo (S j)
def rawHi (S : ℕ → Set ℝ) := ⨅ j,hi (S j)

theorem inter_inside {S : ℕ → Set ℝ} (h : ∀ j,valid (S j)) {x : ℝ} (hl : rawLo S<x) (hr : x<rawHi S) :
    x∈⋂ j,S j := by
  apply mem_iInter.mpr
  intro i
  have ha := (le_ciSup (bdd_lo h).2 i).trans_lt hl
  have hb := hr.trans_le (ciInf_le (bdd_hi h).1 i)
  have hn : (S i).Nonempty := by
    by_contra hn
    simp [lo,hn] at ha
    simp [hi,hn] at hb
    linarith
  exact between (h i) hn ha hb

theorem inter_point_bounds {S : ℕ → Set ℝ} (h : ∀ j,valid (S j)) {x : ℝ} (hx : x∈⋂ j,S j) :
    rawLo S≤x ∧ x≤rawHi S :=
  ⟨ciSup_le (fun i => lo_le (h i) (mem_iInter.mp hx i)),le_ciInf (fun i => le_hi (h i) (mem_iInter.mp hx i))⟩

theorem inter_domain {S : ℕ → Set ℝ} (h : ∀ j,valid (S j)) :
    (⋂ j,S j).Nonempty ↔ rawLo S<rawHi S ∨
      (rawLo S=rawHi S ∧ ∀ j,rawLo S∈S j) := by
  constructor
  · rintro ⟨x,hx⟩
    obtain ⟨hl,hr⟩ := inter_point_bounds h hx
    rcases lt_or_eq_of_le (hl.trans hr) with hh|hh
    · exact Or.inl hh
    · exact Or.inr ⟨hh,fun j => (le_antisymm hl (hr.trans_eq hh.symm)).symm ▸ mem_iInter.mp hx j⟩
  · rintro (hh|⟨_,hm⟩)
    · exact ⟨(rawLo S+rawHi S)/2,inter_inside h (by linarith) (by linarith)⟩
    · exact ⟨rawLo S,mem_iInter.mpr hm⟩

theorem inter_lo_nonempty {S : ℕ → Set ℝ} (h : ∀ j,valid (S j)) (hne : (⋂ j,S j).Nonempty) :
    lo (⋂ j,S j) = rawLo S := by
  have hI := valid_inter h
  obtain ⟨x,hx⟩ := hne
  have hle : rawLo S≤lo (⋂ j,S j) := by
    rw [lo,if_pos ⟨x,hx⟩]
    exact le_csInf ⟨x,hx⟩ (fun z hz => (inter_point_bounds h hz).1)
  by_contra hh
  have hlt : rawLo S < lo (⋂ j,S j) := lt_of_le_of_ne hle (Ne.symm hh)
  let y := (rawLo S+lo (⋂ j,S j))/2
  have hy : y∈⋂ j,S j := inter_inside h (by dsimp [y]; linarith)
    (by have := (lo_le hI hx).trans ((inter_point_bounds h hx).2); dsimp [y]; linarith)
  have := lo_le hI hy
  dsimp [y] at this
  linarith

theorem inter_hi_nonempty {S : ℕ → Set ℝ} (h : ∀ j,valid (S j)) (hne : (⋂ j,S j).Nonempty) :
    hi (⋂ j,S j) = rawHi S := by
  have hI := valid_inter h
  obtain ⟨x,hx⟩ := hne
  have hle : hi (⋂ j,S j)≤rawHi S := by
    rw [hi,if_pos ⟨x,hx⟩]
    exact csSup_le ⟨x,hx⟩ (fun z hz => (inter_point_bounds h hz).2)
  by_contra hh
  have hlt : hi (⋂ j,S j)<rawHi S := lt_of_le_of_ne hle hh
  let y := (hi (⋂ j,S j)+rawHi S)/2
  have hy : y∈⋂ j,S j := inter_inside h
    (by have := ((inter_point_bounds h hx).1).trans (le_hi hI hx); dsimp [y]; linarith)
    (by dsimp [y]; linarith)
  have := le_hi hI hy
  dsimp [y] at this
  linarith

theorem inter_endpoints {S : ℕ → Set ℝ} (h : ∀ j,valid (S j)) :
    lo (⋂ j,S j) = (if (⋂ j,S j).Nonempty then rawLo S else 2) ∧
    hi (⋂ j,S j) = (if (⋂ j,S j).Nonempty then rawHi S else -1) := by
  by_cases hn:(⋂ j,S j).Nonempty
  · simp [hn,inter_lo_nonempty h hn,inter_hi_nonempty h hn]
  · simp [hn,lo,hi]

theorem inter_flags {S : ℕ → Set ℝ} (h : ∀ j,valid (S j)) :
    (leftFlag (⋂ j,S j) ↔ (⋂ j,S j).Nonempty ∧ ∀ j,rawLo S∈S j) ∧
    (rightFlag (⋂ j,S j) ↔ (⋂ j,S j).Nonempty ∧ ∀ j,rawHi S∈S j) := by
  by_cases hn:(⋂ j,S j).Nonempty
  · simp [hn,leftFlag,rightFlag,inter_lo_nonempty h hn,inter_hi_nonempty h hn]
  · constructor <;> constructor
    · exact fun ha => False.elim (hn ⟨_,ha⟩)
    · exact fun ha => False.elim (hn ha.1)
    · exact fun ha => False.elim (hn ⟨_,ha⟩)
    · exact fun ha => False.elim (hn ha.1)
end
end K6

#print axioms K6.lo
#print axioms K6.hi
#print axioms K6.leftFlag
#print axioms K6.rightFlag
#print axioms K6.valid
#print axioms K6.below
#print axioms K6.above
#print axioms K6.lo_le
#print axioms K6.le_hi
#print axioms K6.lo_bounds
#print axioms K6.hi_bounds
#print axioms K6.between
#print axioms K6.code_exact
#print axioms K6.valid_union
#print axioms K6.valid_inter
#print axioms K6.bdd_lo
#print axioms K6.bdd_hi
#print axioms K6.union_domain
#print axioms K6.union_lo
#print axioms K6.union_hi
#print axioms K6.union_flags
#print axioms K6.rawLo
#print axioms K6.rawHi
#print axioms K6.inter_inside
#print axioms K6.inter_point_bounds
#print axioms K6.inter_domain
#print axioms K6.inter_lo_nonempty
#print axioms K6.inter_hi_nonempty
#print axioms K6.inter_endpoints
#print axioms K6.inter_flags
