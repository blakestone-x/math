import Extraction

namespace SP71
open Matrix
variable {I R:Type*} [Fintype I] [DecidableEq I] [CommRing R]
def borderedVector (D:Matrix I I R) (v:Matrix I Unit R) : Matrix (I⊕Unit) Unit R :=
    Matrix.fromBlocks (-(D.adjugate*v)) (0:Matrix I Empty R) (fun _ _=>D.det) (0:Matrix Unit Empty R) |>.submatrix id (fun _=>Sum.inl ())
theorem borderedVector_top (D:Matrix I I R) (v:Matrix I Unit R) (i:I) :
    borderedVector D v (Sum.inl i) ()=-(D.adjugate*v) i () := rfl
theorem borderedVector_bottom (D:Matrix I I R) (v:Matrix I Unit R) :
    borderedVector D v (Sum.inr ()) ()=D.det := rfl
theorem bordered_selected_rows (D:Matrix I I R) (v:Matrix I Unit R) :
    D*(-(D.adjugate*v)) + D.det • v=0 := by
  rw [Matrix.mul_neg,←Matrix.mul_assoc,Matrix.mul_adjugate,Matrix.smul_mul,Matrix.one_mul,neg_add_cancel]
theorem bordered_other_rows {J:Type*} [Fintype J]
    (D:Matrix I I R) (v:Matrix I Unit R) (u:Matrix J I R) (a:Matrix J Unit R) :
    u*(-(D.adjugate*v))+D.det • a=D.det • a-u*D.adjugate*v := by
  rw [Matrix.mul_neg,←Matrix.mul_assoc,sub_eq_add_neg,add_comm]
end SP71

#print axioms SP71.borderedVector
#print axioms SP71.borderedVector_top
#print axioms SP71.borderedVector_bottom
#print axioms SP71.bordered_selected_rows
#print axioms SP71.bordered_other_rows
