import Supported
import Mathlib.Combinatorics.SimpleGraph.Basic
open Matrix
open scoped BigOperators
namespace RationalProjection
open Matrix
def cliqueJoin (H : SimpleGraph ι) (k : ℕ) : SimpleGraph (ι⊕Fin k) where
  Adj x y := match x,y with
    | Sum.inl i, Sum.inl j => H.Adj i j
    | Sum.inr i, Sum.inr j => i≠j
    | _,_ => True
  symm := by rintro (i|i) (j|j) h <;> first | exact H.symm h | exact Ne.symm h | trivial
  loopless := ⟨by rintro (i|i) <;> simp⟩
def exactGraph (H : SimpleGraph ι) (M : Matrix ι ι ℚ) : Prop :=
  ∀ i j, i≠j → (M i j≠0 ↔ H.Adj i j)
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem rational_projection_join_iff (H : SimpleGraph ι) (hn : ∀ i, ∃ j, H.Adj i j)
    (r : ℕ) (hr : 0<r) (hsize : r≤Fintype.card ι) :
    (∃ M : Matrix ι ι ℚ, M.PosSemidef ∧ M.rank≤r ∧ exactGraph H M) ↔
    (∃ P : Matrix (ι⊕Fin (4*r)) (ι⊕Fin (4*r)) ℚ,
      Pᵀ=P ∧ P*P=P ∧ P.rank=r ∧ exactGraph (cliqueJoin H (4*r)) P) := by
  constructor
  · rintro ⟨M,hM,hMr,hG⟩
    obtain ⟨N,hN,hNr,hOff⟩ := rank_augmentation_to M hM r hMr hsize
    have hG' : exactGraph H N := by intro i j hij; rw [hOff i j hij]; exact hG i j hij
    have hN0 : ∀ i, N.col i≠0 := by
      intro i hi
      obtain ⟨j,hij⟩ := hn i
      exact ((hG' j i hij.ne.symm).mpr hij.symm) (congrFun hi j)
    obtain ⟨c,P,hc,hPs,hPi,hPr,hOld,hCross,hNew⟩ := supported_projection_from_psd N hN hN0 (by omega)
    -- The rank equality specializes the new vertex index exactly.
    let f : Fin (4*r) ≃ Fin (4*N.rank) := Fintype.equivOfCardEq (by simp [hNr])
    let e : ι⊕Fin (4*r) ≃ ι⊕Fin (4*N.rank) := Equiv.sumCongr (Equiv.refl _) f
    refine ⟨P.submatrix e e,?_,?_,?_,?_⟩
    · rw [transpose_submatrix,hPs]
    · rw [submatrix_mul_equiv,hPi]
    · simpa [Matrix.rank_submatrix] using hPr.trans hNr
    · intro i j hij
      rcases i with i|i <;> rcases j with j|j
      · change P (Sum.inl i) (Sum.inl j)≠0 ↔ H.Adj i j
        rw [hOld, mul_ne_zero_iff]
        simp [(inv_ne_zero (by exact_mod_cast hc.ne' : (c:ℚ)≠0)),hG' i j (fun he=>hij (congrArg Sum.inl he))]
      · exact iff_true_intro (hCross _ _)
      · have h := congrFun (congrFun hPs (e (Sum.inl j))) (e (Sum.inr i))
        change P (Sum.inr (f i)) (Sum.inl j)=P (Sum.inl j) (Sum.inr (f i)) at h
        change P (Sum.inr (f i)) (Sum.inl j)≠0 ↔ True
        rw [h]; exact iff_true_intro (hCross _ _)
      · have hk : i≠j := fun he=>hij (congrArg Sum.inr he)
        exact iff_of_true (hNew (f i) (f j) (fun he=>hk (f.injective he))) hk
  · rintro ⟨P,hs,hi,hrank,hG⟩
    refine ⟨P.submatrix Sum.inl Sum.inl,(symmetric_projection_psd P hs hi).submatrix _,(Matrix.rank_submatrix_le P _ _).trans_eq hrank,?_⟩
    intro i j hij
    exact hG (Sum.inl i) (Sum.inl j) (fun he=>hij (Sum.inl.inj he))
end RationalProjection
#print axioms RationalProjection.cliqueJoin
#print axioms RationalProjection.exactGraph
#print axioms RationalProjection.rational_projection_join_iff
