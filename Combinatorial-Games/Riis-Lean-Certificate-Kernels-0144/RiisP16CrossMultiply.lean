import Mathlib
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
