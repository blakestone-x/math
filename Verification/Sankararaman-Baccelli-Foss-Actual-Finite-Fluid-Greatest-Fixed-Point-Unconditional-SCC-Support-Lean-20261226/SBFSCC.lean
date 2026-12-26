import SBFFluid
open Finset
open scoped BigOperators
namespace SBF
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem Reach.trans {W : Mat ι} {i j k : ι} (hij : Reach W i j) (hjk : Reach W j k) : Reach W i k := by
  induction hjk with
  | refl => exact hij
  | step h hpos ih => exact Reach.step ih hpos
theorem Reach.arrow {W : Mat ι} {i j : ι} (h : 0<W j i) : Reach W i j :=
  Reach.step (Reach.refl i) h
noncomputable def SCC (W : Mat ι) (k : ι) : Finset ι :=
  open Classical in univ.filter (fun j=>Reach W k j ∧ Reach W j k)
theorem mem_SCC (W : Mat ι) (k j : ι) : j∈SCC W k ↔ Reach W k j ∧ Reach W j k := by
  classical
  simp [SCC]
theorem SCC_self (W : Mat ι) (k : ι) : k∈SCC W k := (mem_SCC W k k).mpr ⟨Reach.refl k,Reach.refl k⟩
noncomputable def positiveAncestors (W : Mat ι) (u : Vec ι) (i : ι) : Finset ι :=
  open Classical in univ.filter (fun j=>0<u j ∧ Reach W j i)
theorem mem_positiveAncestors (W : Mat ι) (u : Vec ι) (i j : ι) :
    j∈positiveAncestors W u i ↔ 0<u j ∧ Reach W j i := by
  classical
  simp [positiveAncestors]
theorem positiveAncestor_self {W : Mat ι} {u : Vec ι} {i : ι} (hi : 0<u i) :
    i∈positiveAncestors W u i := (mem_positiveAncestors W u i i).mpr ⟨hi,Reach.refl i⟩
theorem positiveAncestors_subset {W : Mat ι} {u : Vec ι} {i j : ι} (h : Reach W i j) :
    positiveAncestors W u i⊆positiveAncestors W u j := by
  intro k hk
  have hh := (mem_positiveAncestors W u i k).mp hk
  exact (mem_positiveAncestors W u j k).mpr ⟨hh.1,hh.2.trans h⟩

theorem exists_source_positive_ancestor (W : Mat ι) (u : Vec ι) (i : ι) (hi : 0<u i) :
    ∃ k,0<u k ∧ Reach W k i ∧ ∀ j,0<u j→Reach W j k→Reach W k j := by
  classical
  let A := positiveAncestors W u i
  have hA : A.Nonempty := ⟨i,positiveAncestor_self hi⟩
  obtain ⟨k,hk,hmin⟩ := Finset.exists_min_image A (fun j=>(positiveAncestors W u j).card) hA
  have hk' := (mem_positiveAncestors W u i k).mp hk
  refine ⟨k,hk'.1,hk'.2,?_⟩
  intro j hj hjk
  have hjA : j∈A := (mem_positiveAncestors W u i j).mpr ⟨hj,hjk.trans hk'.2⟩
  have hsub := positiveAncestors_subset (u:=u) hjk
  have heq : positiveAncestors W u j=positiveAncestors W u k :=
    eq_of_subset_of_card_le hsub (hmin j hjA)
  have hkself : k∈positiveAncestors W u k := positiveAncestor_self hk'.1
  rw [←heq] at hkself
  exact ((mem_positiveAncestors W u j k).mp hkself).2
theorem positive_SCC_of_fixed {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (k : ι) (hk : 0<u k) :
    ∀ i∈SCC W k,0<u i := by
  intro i hi
  exact fixed_support_reachable hW hlam hu ((mem_SCC W k i).mp hi).1 hk

theorem source_SCC_no_external_contribution {W : Mat ι} {u : Vec ι}
    (hW : MatrixNonneg W) (hu : 0≤u) (k : ι)
    (hsource : ∀ j,0<u j→Reach W j k→Reach W k j) :
    ∀ i∈SCC W k,∀ j∉SCC W k,W i j*u j=0 := by
  intro i hi j hj
  have hi' := (mem_SCC W k i).mp hi
  have hnon := mul_nonneg (hW i j) (hu j)
  by_contra! hne
  have hpos : 0<W i j*u j := lt_of_le_of_ne hnon (Ne.symm hne)
  have hWpos : 0<W i j := pos_of_mul_pos_left hpos (hu j)
  have hupos : 0<u j := pos_of_mul_pos_right hpos (hW i j)
  have hjk : Reach W j k := (Reach.arrow hWpos).trans hi'.2
  exact hj ((mem_SCC W k j).mpr ⟨hsource j hupos hjk,hjk⟩)

theorem Wmul_restricted_of_zero_external (W : Mat ι) (u : Vec ι) (C : Finset ι) (i : ι)
    (h : ∀ j∉C,W i j*u j=0) :
    Wmul W u i=∑ j∈C,W i j*u j := by
  unfold Wmul
  symm
  apply Finset.sum_subset (subset_univ C)
  intro j _ hj
  exact h j hj

def SuperBlock (W : Mat ι) (lam : Vec ι) (k : ι) : Prop :=
  ∃ w : Vec ι, ∃ r : ℝ, 0≤w ∧ 1<r ∧
    (∀ i∈SCC W k,0<w i) ∧ (∀ i∉SCC W k,w i=0) ∧
    ∀ i∈SCC W k,r*w i≤lam i*∑ j∈SCC W k,W i j*w j
def SubBlock (W : Mat ι) (lam : Vec ι) (k : ι) : Prop :=
  ∃ w : Vec ι, ∃ r : ℝ, r≤1 ∧ (∀ i∈SCC W k,0<w i) ∧
    ∀ j∈SCC W k,(∑ i∈SCC W k,w i*lam i*W i j)≤r*w j
theorem superBlock_reachable_positive {W : Mat ι} {lam : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (k i : ι) (hS : SuperBlock W lam k) (h : Reach W k i) :
    0<greatest W lam i := by
  obtain ⟨w,r,hw,hr,hpos,hzero,hright⟩ := hS
  have hrglobal : ∀ j,r*w j≤lam j*Wmul W w j := by
    intro j
    by_cases hj : j∈SCC W k
    · rw [Wmul_restricted_of_zero_external W w (SCC W k) j (fun l hl=>by rw [hzero l hl,mul_zero])]
      exact hright j hj
    · rw [hzero j hj,mul_zero]
      exact mul_nonneg (hlam j).le (Wmul_nonneg hW hw j)
  exact supercritical_witness_reachable hW hlam hw hr hrglobal (hpos k (SCC_self W k)) h

theorem subBlock_impossible_for_positive_source {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (k : ι) (hk : 0<u k)
    (hsource : ∀ j,0<u j→Reach W j k→Reach W k j) (hsub : SubBlock W lam k) : False := by
  obtain ⟨w,r,hr,hw,hleft⟩ := hsub
  let C := SCC W k
  have hkC : k∈C := SCC_self W k
  have hstrict : (∑ i∈C,w i*u i)<∑ i∈C,w i*(lam i*Wmul W u i) := by
    apply Finset.sum_lt_sum (fun i hi=>mul_le_mul_of_nonneg_left (fixed_le_linear hW hlam hu i) (hw i hi).le)
    exact ⟨k,hkC,mul_lt_mul_of_pos_left (fixed_lt_linear_of_pos hW hlam hu k hk) (hw k hkC)⟩
  have hz := source_SCC_no_external_contribution hW hu.1 k hsource
  have hswap : (∑ i∈C,w i*(lam i*Wmul W u i))=∑ j∈C,(∑ i∈C,w i*lam i*W i j)*u j := by
    calc
      _ = ∑ i∈C,∑ j∈C,w i*lam i*W i j*u j := by
        apply Finset.sum_congr rfl
        intro i hi
        rw [Wmul_restricted_of_zero_external W u C i (hz i hi),←mul_assoc,Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by rw [Finset.sum_comm]; simp [Finset.sum_mul]
  have hbound : (∑ i∈C,w i*(lam i*Wmul W u i)) ≤ r*(∑ i∈C,w i*u i) := by
    rw [hswap,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro j hj
    simpa [mul_assoc] using mul_le_mul_of_nonneg_right (hleft j hj) (hu.1 j)
  have hnon : 0≤∑ i∈C,w i*u i := Finset.sum_nonneg (fun i hi=>mul_nonneg (hw i hi).le (hu.1 i))
  have hlast := mul_le_mul_of_nonneg_right hr hnon
  linarith

theorem fixed_support_has_supercritical_ancestor_under_witnesses {W : Mat ι} {lam u : Vec ι}
    (hW : MatrixNonneg W) (hlam : PositiveRate lam) (hu : Fixed W lam u)
    (hphase : ∀ k,SuperBlock W lam k ∨ SubBlock W lam k) (i : ι) (hi : 0<u i) :
    ∃ k,SuperBlock W lam k ∧ Reach W k i := by
  obtain ⟨k,hk,hki,hsrc⟩ := exists_source_positive_ancestor W u i hi
  rcases hphase k with hS|hSub
  · exact ⟨k,hS,hki⟩
  · exact (subBlock_impossible_for_positive_source hW hlam hu k hk hsrc hSub).elim
theorem full_reducible_support_phase_under_witnesses {W : Mat ι} {lam : Vec ι}
    (hW : MatrixNonneg W) (hlam : PositiveRate lam) (hphase : ∀ k,SuperBlock W lam k ∨ SubBlock W lam k) :
    ∀ i,0<greatest W lam i ↔ ∃ k,SuperBlock W lam k ∧ Reach W k i := by
  intro i
  constructor
  · exact fixed_support_has_supercritical_ancestor_under_witnesses hW hlam (greatest_fixed hW hlam) hphase i
  · rintro ⟨k,hk,hki⟩
    exact superBlock_reachable_positive hW hlam k i hk hki
#print axioms exists_source_positive_ancestor
#print axioms source_SCC_no_external_contribution
#print axioms superBlock_reachable_positive
#print axioms subBlock_impossible_for_positive_source
#print axioms fixed_support_has_supercritical_ancestor_under_witnesses
#print axioms full_reducible_support_phase_under_witnesses
end SBF
