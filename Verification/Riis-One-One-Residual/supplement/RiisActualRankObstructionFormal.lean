import Mathlib
import RiisListedResidualActualFormal
import RiisResidualDominanceFormal
import RiisLowCountFullActualFormal
open Finset Classical
noncomputable section
namespace RiisActualRankObstruction
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisResidualStripping RiisResidualDominance
open RiisP16RankAssembly RiisListedResidualActual RiisLowCountMeans
set_option maxHeartbeats 3000000

theorem swapped_win (a b : Bits) (n : Nat) (H : 1/2 < W p n n a b) : W p n n b a < 1/2 := by
  have E:=score_swap (lawOf hp hq a n) (lawOf hp hq b n) n n
  rw [score_half_unequal hp hq,score_half_unequal hp hq] at E
  linarith

/-- This statement isolates the actual remaining pairwise coverage obligation.
    Any strict win not ordered by corrected rank must evade the global mean
    and affine gates, have two distinct nonempty genuine residuals, and avoid
    the complete previously verified 36-row catalog in either orientation. -/
theorem rank_obstruction (a b : Bits) (n : Nat)
    (he : ones a n=ones b n) (ho : 4≤ones a n) (hz : 1≤n-ones a n)
    (hw : 1/2 < W p n n a b)
    (Hbad : ¬rank (lawOf hp hq a n)<rank (lawOf hp hq b n)) :
    ∃ P C U V A B,
      entries a n=P++C::U::A ∧ entries b n=P++C::V::B ∧ U≠V ∧
      (∀ r∈catalog,¬ (r.A=U::A ∧ r.B=V::B) ∧ ¬(r.A=V::B ∧ r.B=U::A)) ∧
      ¬accepted a b n := by
  have hn:0<n:=by have:=ones_le a n;omega
  have Hnot:¬accepted a b n:=fun H=>Hbad (accepted_edge_rank a b n (by omega) he H hw)
  have Hdiff:entries a n≠entries b n:=by
    intro E
    have HM:mean (lawOf hp hq a n)=mean (lawOf hp hq b n):=by rw [←listMean_entries,←listMean_entries,E]
    have T:=RiisP16ActualMean.equal_actual_means_tie a b n n hn hn HM
    linarith
  obtain ⟨P,C,X,Y,HA,HB,HD,_,_⟩:=strip_actual a b n hn he Hdiff
  cases X with
  | nil=>
    cases Y with
    | nil=>exact False.elim (Hdiff (HA.trans HB.symm))
    | cons V B=>
      have HD:=top_dominance_accepted a b n (P++[C]) [] (V::B) V
        (by simpa [List.append_assoc] using HA) (by simpa [List.append_assoc] using HB)
        (by simp) (by simp) (by simp [listMean,weight];unfold beta;positivity)
      exact False.elim (Hnot HD)
  | cons U A=>
    cases Y with
    | nil=>
      have HD:=top_dominance b a n (P++[C]) [] (U::A) U
        (by simpa [List.append_assoc] using HB) (by simpa [List.append_assoc] using HA)
        (by simp) (by simp) (by simp [listMean,weight];unfold beta;positivity)
      have T:=(prefix_accepts_rank b a n (by omega) he.symm HD.1 HD.2).1
      linarith [swapped_win a b n hw]
    | cons V B=>
      have Hne:U≠V:=by simpa using HD
      refine ⟨P,C,U,V,A,B,HA,HB,Hne,?_,Hnot⟩
      intro r hr
      constructor
      · rintro ⟨E,F⟩
        have K:=listed_residual_actual r hr a b n P C (by simpa [E] using HA) (by simpa [F] using HB) he ho hz
        exact Hbad (K.1.mp hw)
      · rintro ⟨E,F⟩
        have K:=listed_residual_actual r hr b a n P C (by simpa [E] using HB) (by simpa [F] using HA) he.symm (by omega) (by omega)
        exact Hbad (K.2.mp (swapped_win a b n hw))

end RiisActualRankObstruction
#print axioms RiisActualRankObstruction.rank_obstruction
