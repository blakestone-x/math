import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

noncomputable section
open Finset
open scoped BigOperators
namespace AldousLi

variable {V : Type*} [DecidableEq V] [Fintype V]
def cut (w : V→V→ℝ) (A B : Finset V) : ℝ :=
  ∑ a∈A, ∑ b∈B, w a b

def complement (A : Finset V) : Finset V := Finset.univ \ A

def Expands (w : V→V→ℝ) (U : Finset V) (h : ℝ) : Prop :=
  ∀ A ⊆ U, 0<A.card → 2*A.card≤U.card → h*(A.card:ℝ) ≤ cut w A (U\A)

omit [DecidableEq V] [Fintype V] in
theorem cut_nonneg (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (A B : Finset V) :
    0≤cut w A B :=
  Finset.sum_nonneg (fun a _=>Finset.sum_nonneg (fun b _=>hw a b))

omit [DecidableEq V] [Fintype V] in
theorem cut_mono (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) {A B C D : Finset V}
    (hA : A⊆C) (hB : B⊆D) : cut w A B≤cut w C D := by
  unfold cut
  calc
    _ ≤ ∑ a∈A,∑ b∈D,w a b := Finset.sum_le_sum (fun a _=>Finset.sum_le_sum_of_subset_of_nonneg hB (fun b _ _=>hw a b))
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg hA (fun a _ _=>Finset.sum_nonneg (fun b _=>hw a b))

omit [DecidableEq V] [Fintype V] in
theorem cut_swap (w : V→V→ℝ) (hs : ∀ a b,w a b=w b a) (A B : Finset V) :
    cut w A B=cut w B A := by
  unfold cut
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl (fun b _=>Finset.sum_congr rfl (fun a _=>hs a b))

omit [Fintype V] in
theorem cut_union_left (w : V→V→ℝ) {A T B : Finset V} (h : Disjoint A T) :
    cut w (A∪T) B=cut w A B+cut w T B := by
  unfold cut
  exact Finset.sum_union h

omit [Fintype V] in
theorem cut_union_right (w : V→V→ℝ) {A T B : Finset V} (h : Disjoint T B) :
    cut w A (T∪B)=cut w A T+cut w A B := by
  unfold cut
  simp_rw [Finset.sum_union h,Finset.sum_add_distrib]

theorem card_complement (A : Finset V) : (complement A).card + A.card=Fintype.card V := by
  unfold complement
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ]
  have h := Finset.card_le_univ A
  omega

theorem complement_antitone {A B : Finset V} (h : A⊆B) : complement B⊆complement A := by
  intro x hx
  simp only [complement,Finset.mem_sdiff,Finset.mem_univ,true_and] at hx ⊢
  exact fun ha=>hx (h ha)

theorem complement_union (A T : Finset V) : complement (A∪T)=complement A\T := by
  ext x
  simp [complement,not_or]

theorem disjoint_removed (A T : Finset V) (ht : T⊆complement A) : Disjoint A T := by
  rw [Finset.disjoint_left]
  intro a ha ht'
  exact (Finset.mem_sdiff.mp (ht ht')).2 ha

theorem cut_update (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (A T : Finset V)
    (ht : T⊆complement A) :
    cut w (A∪T) (complement (A∪T)) ≤
      cut w A (complement A)+cut w T (complement A\T) := by
  rw [cut_union_left w (disjoint_removed A T ht),complement_union]
  exact add_le_add (cut_mono w hw (Finset.Subset.refl A) Finset.sdiff_subset) le_rfl

omit [Fintype V] in
theorem not_expands_witness (w : V→V→ℝ) (U : Finset V) (h : ℝ)
    (hn : ¬Expands w U h) :
    ∃ T⊆U, 0<T.card ∧ 2*T.card≤U.card ∧ cut w T (U\T)<h*(T.card:ℝ) := by
  classical
  unfold Expands at hn
  push Not at hn
  exact hn

theorem peel_from (w : V→V→ℝ) (hw : ∀ a b,0≤w a b)
    (h c : ℝ) (_hh : 0≤h) (R : ℕ) (A : Finset V)
    (hA : A.card<R) (hc : cut w A (complement A)≤c+h*(A.card:ℝ)) :
    ∃ B : Finset V, A⊆B ∧ cut w B (complement B)≤c+h*(B.card:ℝ) ∧
      ((B.card<R ∧ Expands w (complement B) h) ∨
      (R≤B.card ∧ 2*B.card≤Fintype.card V+R)) := by
  classical
  generalize he : (complement A).card = k
  induction k using Nat.strong_induction_on generalizing A with
  | h k ih =>
    by_cases hg : Expands w (complement A) h
    · exact ⟨A,Finset.Subset.refl A,hc,Or.inl ⟨hA,hg⟩⟩
    · obtain ⟨T,ht,htpos,hthalf,htcost⟩ := not_expands_witness w (complement A) h hg
      let B := A∪T
      have hsub : A⊆B := Finset.subset_union_left
      have hdj := disjoint_removed A T ht
      have hcard : B.card=A.card+T.card := Finset.card_union_of_disjoint hdj
      have hBcost : cut w B (complement B)≤c+h*(B.card:ℝ) := by
        have hu := cut_update w hw A T ht
        change cut w B (complement B)≤_ at hu
        rw [hcard,Nat.cast_add,mul_add]
        linarith
      by_cases hBr : B.card<R
      · have hless : (complement B).card<k := by
          have h1 := card_complement A
          have h2 := card_complement B
          omega
        obtain ⟨C,hBC,hCcost,hC⟩ := ih (complement B).card hless B hBr hBcost rfl
        exact ⟨C,hsub.trans hBC,hCcost,hC⟩
      · have hsize : 2*B.card≤Fintype.card V+R := by
          have h1 := card_complement A
          omega
        exact ⟨B,hsub,hBcost,Or.inr ⟨Nat.le_of_not_gt hBr,hsize⟩⟩

theorem reverse_fixed_cut (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (h : ℝ) (hh : 0≤h)
    (R : ℕ) (hR : 0<R)
    (hn : ¬∃ W : Finset V, Fintype.card V-R+1≤W.card ∧ Expands w W h)
    (hle : R≤Fintype.card V) :
    ∃ A : Finset V, R≤A.card ∧ 2*A.card≤Fintype.card V+R ∧ cut w A (complement A)≤h*(A.card:ℝ) := by
  have hc : cut w ∅ (complement ∅)≤0+h*((∅ : Finset V).card:ℝ) := by simp [cut]
  obtain ⟨B,_,hcost,hend⟩ := peel_from w hw h 0 hh R ∅ (by simpa using hR) hc
  rcases hend with ⟨hB,hg⟩|⟨hB,hsize⟩
  · exfalso
    apply hn
    refine ⟨complement B,?_,hg⟩
    have hh := card_complement B
    omega
  · exact ⟨B,hB,hsize,by simpa using hcost⟩

end AldousLi

#print axioms AldousLi.cut
#print axioms AldousLi.complement
#print axioms AldousLi.Expands
#print axioms AldousLi.cut_nonneg
#print axioms AldousLi.cut_mono
#print axioms AldousLi.cut_swap
#print axioms AldousLi.cut_union_left
#print axioms AldousLi.cut_union_right
#print axioms AldousLi.card_complement
#print axioms AldousLi.complement_antitone
#print axioms AldousLi.complement_union
#print axioms AldousLi.disjoint_removed
#print axioms AldousLi.cut_update
#print axioms AldousLi.not_expands_witness
#print axioms AldousLi.peel_from
#print axioms AldousLi.reverse_fixed_cut
