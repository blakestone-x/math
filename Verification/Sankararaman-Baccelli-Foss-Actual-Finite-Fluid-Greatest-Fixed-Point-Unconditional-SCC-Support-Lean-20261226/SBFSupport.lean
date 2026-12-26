import SBFSCC
open Finset
open scoped BigOperators
namespace SBF
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem positive_source_is_superBlock {W : Mat ι} {lam u : Vec ι} (hW : MatrixNonneg W)
    (hlam : PositiveRate lam) (hu : Fixed W lam u) (k : ι) (hk : 0<u k)
    (hsource : ∀ j,0<u j→Reach W j k→Reach W k j) : SuperBlock W lam k := by
  classical
  let C := SCC W k
  have hC : C.Nonempty := ⟨k,SCC_self W k⟩
  have hpositive : ∀ i∈C,0<u i := positive_SCC_of_fixed hW hlam hu k hk
  have hz := source_SCC_no_external_contribution hW hu.1 k hsource
  let ratio : ι→ℝ := fun i=>lam i*(∑ j∈C,W i j*u j)/u i
  have hratio : ∀ i∈C,1<ratio i := by
    intro i hi
    unfold ratio
    apply (lt_div_iff₀ (hpositive i hi)).mpr
    rw [one_mul,←Wmul_restricted_of_zero_external W u C i (hz i hi)]
    exact fixed_lt_linear_of_pos hW hlam hu i (hpositive i hi)
  obtain ⟨m,hm,hmin⟩ := Finset.exists_min_image C ratio hC
  let w : Vec ι := fun i=>if i∈C then u i else 0
  have hwn : 0≤w := by
    intro i
    change 0 ≤ (if i∈C then u i else 0)
    split_ifs with hi
    · exact hu.1 i
    · exact le_rfl
  refine ⟨w,ratio m,hwn,hratio m hm,?_,?_,?_⟩
  · intro i hi
    change 0 < (if i∈C then u i else 0)
    rw [if_pos hi]
    exact hpositive i hi
  · intro i hi
    exact if_neg hi
  · intro i hi
    have hwu : w i=u i := if_pos hi
    have hsum : (∑ j∈C,W i j*w j)=∑ j∈C,W i j*u j := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [show w j=u j from if_pos hj]
    change ratio m*w i≤lam i*(∑ j∈C,W i j*w j)
    rw [hwu,hsum]
    exact (le_div_iff₀ (hpositive i hi)).mp (hmin i hi)

theorem fixed_support_has_supercritical_ancestor {W : Mat ι} {lam u : Vec ι}
    (hW : MatrixNonneg W) (hlam : PositiveRate lam) (hu : Fixed W lam u) (i : ι) (hi : 0<u i) :
    ∃ k,SuperBlock W lam k ∧ Reach W k i := by
  obtain ⟨k,hk,hki,hsrc⟩ := exists_source_positive_ancestor W u i hi
  exact ⟨k,positive_source_is_superBlock hW hlam hu k hk hsrc,hki⟩

theorem full_reducible_support_phase {W : Mat ι} {lam : Vec ι}
    (hW : MatrixNonneg W) (hlam : PositiveRate lam) :
    ∀ i,0<greatest W lam i ↔ ∃ k,SuperBlock W lam k ∧ Reach W k i := by
  intro i
  constructor
  · exact fixed_support_has_supercritical_ancestor hW hlam (greatest_fixed hW hlam) i
  · rintro ⟨k,hk,hki⟩
    exact superBlock_reachable_positive hW hlam k i hk hki
#print axioms positive_source_is_superBlock
#print axioms fixed_support_has_supercritical_ancestor
#print axioms full_reducible_support_phase
end SBF
