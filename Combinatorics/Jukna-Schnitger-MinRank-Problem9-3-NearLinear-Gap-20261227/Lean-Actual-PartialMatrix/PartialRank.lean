import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic

open scoped BigOperators
open Finset

namespace PartialRank

noncomputable section
set_option linter.unusedSectionVars false
open Classical

abbrev F := ZMod 2
variable {R C : Type*} [Fintype R] [DecidableEq R] [Fintype C] [DecidableEq C]

abbrev Partial (R C : Type*) := R → C → Option F

def canonical (A : Partial R C) (i : R) (j : C) : F := (A i j).getD 0

def IsCompletion (A : Partial R C) (M : R → C → F) : Prop :=
  ∀ i j v, A i j = some v → M i j = v

def dot (M : R → C → F) (x : R → F) (j : C) : F :=
  ∑ i, x i * M i j

def HitStar (A : Partial R C) (x : R → F) (j : C) : Prop :=
  ∃ i, x i ≠ 0 ∧ A i j = none

/-- Simultaneous dependence of a fixed binary coefficient vector after some
completion. Every star is independently fillable. -/
def Feasible (A : Partial R C) (x : R → F) : Prop :=
  ∃ M : R → C → F, IsCompletion A M ∧ ∀ j, dot M x j = 0

theorem completion_dot_fixed (A : Partial R C) (x : R → F) (j : C)
    (M : R → C → F) (hM : IsCompletion A M) (hs : ¬HitStar A x j) :
    dot M x j = dot (canonical A) x j := by
  unfold dot
  apply sum_congr rfl
  intro i hi
  by_cases hz : x i=0
  · simp [hz]
  · cases h : A i j with
    | none => exact False.elim (hs ⟨i,hz,h⟩)
    | some v => simp [canonical,h,hM i j v h]

theorem feasible_necessary (A : Partial R C) (x : R → F) (h : Feasible A x) :
    ∀ j, HitStar A x j ∨ dot (canonical A) x j=0 := by
  rcases h with ⟨M,hM,hd⟩
  intro j
  by_cases hs : HitStar A x j
  · exact Or.inl hs
  · exact Or.inr ((completion_dot_fixed A x j M hM hs) ▸ hd j)

def fill (A : Partial R C) (x : R → F) (i : R) (j : C) : F :=
  if h : HitStar A x j then
    canonical A i j + if i = Classical.choose h then
      -(dot (canonical A) x j)/(x (Classical.choose h)) else 0
  else canonical A i j

theorem fill_completion (A : Partial R C) (x : R → F) :
    IsCompletion A (fill A x) := by
  intro i j v hv
  unfold fill
  split
  · rename_i h
    have hch := Classical.choose_spec h
    have hne : i ≠ Classical.choose h := by
      intro he
      subst i
      rw [hv] at hch
      simp at hch
    simp [canonical,hv,hne]
  · simp [canonical,hv]

theorem fill_dot (A : Partial R C) (x : R → F) (j : C)
    (h : HitStar A x j ∨ dot (canonical A) x j=0) :
    dot (fill A x) x j = 0 := by
  by_cases hs : HitStar A x j
  · let r := Classical.choose hs
    have hr : x r ≠ 0 := (Classical.choose_spec hs).1
    unfold dot
    simp only [fill,dif_pos hs,mul_add,sum_add_distrib]
    have hsum : (∑ i,x i * (if i=r then -(dot (canonical A) x j)/x r else 0)) =
        -(dot (canonical A) x j) := by
      simp [mul_ite,hr,mul_div_cancel₀]
    change (∑ i,x i * canonical A i j)+(∑ i,x i * (if i=r then -(dot (canonical A) x j)/x r else 0))=0
    rw [hsum]
    exact add_neg_cancel _
  · have hd := h.resolve_left hs
    simpa [dot,fill,hs] using hd

/-- Exact forced-parity criterion, no abstract linear-algebra replacement. -/
theorem feasible_iff (A : Partial R C) (x : R → F) :
    Feasible A x ↔ ∀ j, HitStar A x j ∨ dot (canonical A) x j=0 :=
  ⟨feasible_necessary A x,fun h => ⟨fill A x,fill_completion A x,fun j => fill_dot A x j (h j)⟩⟩

def RobustIndependent (A : Partial R C) : Prop :=
  ∀ x, Feasible A x → x=0

theorem robust_iff_forced_odd (A : Partial R C) :
    RobustIndependent A ↔ ∀ x : R → F, x≠0 →
      ∃ j, ¬HitStar A x j ∧ dot (canonical A) x j ≠ 0 := by
  unfold RobustIndependent
  constructor
  · intro h x hx
    by_contra! hh
    have hf : Feasible A x := (feasible_iff A x).mpr (fun j => by
      by_cases hs : HitStar A x j
      · exact Or.inl hs
      · exact Or.inr (hh j hs))
    exact hx (h x hf)
  · intro h x hf
    by_contra hx
    obtain ⟨j,hs,hd⟩ := h x hx
    exact hd (((feasible_iff A x).mp hf j).resolve_left hs)

/-- Canonical dot equations for heavy columns. -/
def heavyMap (A : Partial R C) (H : Finset C) : (R → F) →ₗ[F] (H → F) where
  toFun x j := dot (canonical A) x j.1
  map_add' x y := by
    ext j
    simp [dot,Pi.add_apply,add_mul,sum_add_distrib]
  map_smul' u x := by
    ext j
    simp [dot,Pi.smul_apply,smul_eq_mul,mul_assoc,Finset.mul_sum]

def heavyKernel (A : Partial R C) (H : Finset C) : Finset (R → F) :=
  univ.filter fun x => ∀ j ∈ H, dot (canonical A) x j = 0

theorem heavyKernel_eq_ker (A : Partial R C) (H : Finset C) (x : R → F) :
    x ∈ heavyKernel A H ↔ x ∈ LinearMap.ker (heavyMap A H) := by
  simp only [heavyKernel,mem_filter,mem_univ,true_and,LinearMap.mem_ker]
  constructor
  · intro h
    ext j
    exact h j.1 j.2
  · intro h j hj
    exact congrFun h ⟨j,hj⟩

theorem heavyKernel_card (A : Partial R C) (H : Finset C) :
    2^(Fintype.card R-H.card) ≤ (heavyKernel A H).card := by
  classical
  let f := heavyMap A H
  have hdim := f.finrank_range_add_finrank_ker
  have hrange := Submodule.finrank_le f.range
  simp only [Module.finrank_pi,Fintype.card_coe] at hdim hrange
  have hle : Fintype.card R-H.card ≤ Module.finrank F f.ker := by omega
  have hc : Fintype.card f.ker = 2^(Module.finrank F f.ker) := by
    rw [Module.card_eq_pow_finrank (K:=F),ZMod.card]
  have hc' : Fintype.card f.ker = (heavyKernel A H).card := by
    rw [Fintype.card_subtype]
    congr 1
    ext x
    simp only [mem_filter,mem_univ,true_and]
    exact (heavyKernel_eq_ker A H x).symm.trans (by
      simp [heavyKernel])
  rw [←hc',hc]
  exact Nat.pow_le_pow_right (by decide) hle

/-- Vectors supported entirely on a prescribed set; exact finite count. -/
def supported (T : Finset R) : Finset (R → F) :=
  univ.filter fun x => ∀ i, i∉T → x i=0

def supportEquiv (T : Finset R) :
    {x : R → F // ∀ i, i∉T → x i=0} ≃ (T → F) where
  toFun x i := x.1 i.1
  invFun x := ⟨fun i => if h : i∈T then x ⟨i,h⟩ else 0,fun i hi => by simp [hi]⟩
  left_inv x := by
    apply Subtype.ext
    funext i
    by_cases hi : i∈T
    · simp [hi]
    · simp [hi,x.2 i hi]
  right_inv x := by funext i; simp [i.2]

theorem supported_card (T : Finset R) : (supported T).card = 2^T.card := by
  classical
  have h := Fintype.card_congr (supportEquiv T)
  simpa [Fintype.card_subtype,supported,Fintype.card_fun,Fintype.card_coe,ZMod.card] using h

def specified (A : Partial R C) (j : C) : Finset R :=
  univ.filter fun i => A i j ≠ none

theorem not_supported_iff_hitStar (A : Partial R C) (x : R → F) (j : C) :
    x ∉ supported (specified A j) ↔ HitStar A x j := by
  classical
  simp [supported,specified,HitStar,not_forall,and_comm]

/-- Light columns can exclude at most a union of coordinate subspaces.
Include zero explicitly even if no light column exists. -/
def forbidden (A : Partial R C) (H : Finset C) : Finset (R → F) :=
  insert 0 ((univ \ H).biUnion (fun j => supported (specified A j)))

theorem forbidden_card (A : Partial R C) (H : Finset C) (d : ℕ)
    (h : ∀ j, j∉H → (specified A j).card≤d) :
    (forbidden A H).card ≤ Fintype.card C * 2^d + 1 := by
  classical
  unfold forbidden
  calc
    _ ≤ ((univ \ H).biUnion (fun j => supported (specified A j))).card+1 := card_insert_le _ _
    _ ≤ (∑ j ∈ univ \ H,(supported (specified A j)).card)+1 := Nat.add_le_add_right card_biUnion_le _
    _ ≤ (∑ j ∈ univ \ H,2^d)+1 := by
      apply Nat.add_le_add_right
      apply sum_le_sum
      intro j hj
      rw [supported_card]
      exact Nat.pow_le_pow_right (by decide) (h j (mem_sdiff.mp hj).2)
    _ ≤ _ := by
      simp only [sum_const,nsmul_eq_mul]
      have hc : (univ \ H).card≤Fintype.card C := by
        exact (card_le_card sdiff_subset).trans_eq card_univ
      exact Nat.add_le_add_right (Nat.mul_le_mul_right _ hc) _

/-- The deterministic heavy-light mechanism used in the random min-rank gap.
No probability assumption: any partial matrix satisfying this count has a
nonzero row combination annihilated by an actual completion. -/
theorem heavy_light_dependence (A : Partial R C) (H : Finset C) (d : ℕ)
    (hlight : ∀ j, j∉H → (specified A j).card≤d)
    (hgap : Fintype.card C * 2^d+1 < 2^(Fintype.card R-H.card)) :
    ∃ x : R → F, x≠0 ∧ Feasible A x := by
  classical
  have hcard := lt_of_le_of_lt (forbidden_card A H d hlight)
    (lt_of_lt_of_le hgap (heavyKernel_card A H))
  obtain ⟨x,hx,hforb⟩ := exists_mem_notMem_of_card_lt_card hcard
  have hnonzero : x≠0 := by intro h; subst x; exact hforb (mem_insert_self _ _)
  refine ⟨x,hnonzero,(feasible_iff A x).mpr ?_⟩
  intro j
  by_cases hj : j∈H
  · right
    simp [heavyKernel] at hx
    exact hx j hj
  · left
    apply (not_supported_iff_hitStar A x j).mp
    intro hs
    apply hforb
    apply mem_insert_of_mem
    exact mem_biUnion.mpr ⟨j,mem_sdiff.mpr ⟨mem_univ _,hj⟩,hs⟩

theorem heavy_light_not_robust (A : Partial R C) (H : Finset C) (d : ℕ)
    (hlight : ∀ j, j∉H → (specified A j).card≤d)
    (hgap : Fintype.card C * 2^d+1 < 2^(Fintype.card R-H.card)) :
    ¬ RobustIndependent A := by
  intro h
  obtain ⟨x,hx,hf⟩ := heavy_light_dependence A H d hlight hgap
  exact hx (h x hf)

#print axioms completion_dot_fixed
#print axioms feasible_necessary
#print axioms fill_completion
#print axioms fill_dot
#print axioms feasible_iff
#print axioms robust_iff_forced_odd
#print axioms heavyKernel_eq_ker
#print axioms heavyKernel_card
#print axioms supported_card
#print axioms not_supported_iff_hitStar
#print axioms forbidden_card
#print axioms heavy_light_dependence
#print axioms heavy_light_not_robust

/-- Every k-row submatrix satisfies the same deterministic obstruction if
its heavy set is small and light supports are uniformly bounded. -/
def restrictRows (A : Partial R C) (S : Finset R) : Partial S C :=
  fun i j => A i.1 j

def RobustRows (A : Partial R C) (S : Finset R) : Prop :=
  RobustIndependent (restrictRows A S)

theorem no_robust_k_rows (A : Partial R C) (k h d : ℕ)
    (hc : ∀ S : Finset R, S.card=k → ∃ H : Finset C,
      H.card≤h ∧ ∀ j, j∉H → (specified (restrictRows A S) j).card≤d)
    (hgap : Fintype.card C*2^d+1 < 2^(k-h)) :
    ∀ S : Finset R, S.card=k → ¬ RobustRows A S := by
  intro S hs
  obtain ⟨H,hH,hl⟩ := hc S hs
  apply heavy_light_not_robust (restrictRows A S) H d hl
  apply lt_of_lt_of_le hgap
  rw [Fintype.card_coe,hs]
  exact Nat.pow_le_pow_right (by decide) (by omega)

#print axioms no_robust_k_rows

end
end PartialRank
