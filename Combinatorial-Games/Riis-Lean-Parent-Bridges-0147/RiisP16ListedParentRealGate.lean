import Mathlib
import RiisP16CatalogFormal
namespace RiisP16CrossMultiply
theorem gate_real_sound (D H A B JA JB S n : Real)
    (hD : 0 < D) (hH : 0 < H) (hA : 0 < A) (hB : 0 < B)
    (h : 25*n^2*D^2*S*A*B < |(B-A)*A*B+D*(JB*A-JA*B)| *H^2) :
    25*n^2*(D/H)^2*(S/D) < |B/D+JB/B-A/D-JA/A| := by
  have he : B/D+JB/B-A/D-JA/A = ((B-A)*A*B+D*(JB*A-JA*B))/(D*A*B) := by
    field_simp
    ring
  rw [he,abs_div,abs_of_pos (by positivity : 0 < D*A*B)]
  apply (lt_div_iff₀ (by positivity : 0 < D*A*B)).2
  have H' := (div_lt_iff₀ (pow_pos hH 2)).2 h
  convert H' using 1 <;> field_simp <;> ring

theorem gate_int_sound (D H A B JA JB S n : Int)
    (hD : 0 < D) (hH : 0 < H) (hA : 0 < A) (hB : 0 < B)
    (h : 25*n^2*D^2*S*A*B < |(B-A)*A*B+D*(JB*A-JA*B)| *H^2) :
    25*(n:Real)^2*((D:Real)/H)^2*((S:Real)/D) <
      |(B:Real)/D+(JB:Real)/B-(A:Real)/D-(JA:Real)/A| := by
  apply gate_real_sound (D:Real) (H:Real) (A:Real) (B:Real) (JA:Real) (JB:Real) (S:Real) (n:Real)
  · exact_mod_cast hD
  · exact_mod_cast hH
  · exact_mod_cast hA
  · exact_mod_cast hB
  · exact_mod_cast h

end RiisP16CrossMultiply
#print axioms RiisP16CrossMultiply.gate_int_sound

namespace RiisP16FiniteGates

theorem mean_nonnegative (A : List Comp) : 0 ≤ mean A := by
  induction A with
  | nil => decide
  | cons c A ih =>
    change 0 ≤ h c+mean A
    exact add_nonneg (by unfold h; positivity) ih

theorem listed_parent_real_gate (r : Row) (C : Comp) (hr : r∈catalog)
    (hC : C∈r.parents) (he : eligible r C=true) :
    let H := h C
    let n : Int := len C
    let A := r.ma+H
    let B := r.mb+H
    let JA := r.ja+n*H
    let JB := r.jb+n*H
    25*(n:Real)^2*((D:Real)/H)^2*((r.S:Real)/D) <
      |(B:Real)/D+(JB:Real)/B-(A:Real)/D-(JA:Real)/A| := by
  dsimp only
  have H := checked_rank_gate r C hr hC he
  unfold rankGate at H
  dsimp only at H
  have raw := of_decide_eq_true H
  have hAbs (x : Int) : Int.ofNat x.natAbs=|x| := Int.natCast_natAbs x
  rw [hAbs] at raw
  have hs := all_stats r hr
  have hma : 0 ≤ r.ma := by rw [hs.1]; exact mean_nonnegative r.A
  have hmb : 0 ≤ r.mb := by rw [hs.2.1]; exact mean_nonnegative r.B
  have hH : 0 < h C := by unfold h; positivity
  have hD : 0 < D := by unfold D; positivity
  exact RiisP16CrossMultiply.gate_int_sound D (h C) (r.ma+h C) (r.mb+h C)
    (r.ja+(len C:Int)*h C) (r.jb+(len C:Int)*h C) r.S (len C:Int)
    hD hH (add_pos_of_nonneg_of_pos hma hH) (add_pos_of_nonneg_of_pos hmb hH) raw

end RiisP16FiniteGates
#print axioms RiisP16FiniteGates.listed_parent_real_gate

