import RiisFiniteExceptFormal
open RiisFiniteProfile RiisFiniteVerifier RiisFiniteExceptions RiisUnequal RiisProfile RiisP16Normalization
namespace RiisTwoFiniteEarly
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

def rows2 : List Shape := [⟨0,some 0,none⟩,⟨0,none,none⟩]
def swaps2 : List (Shape×Shape) := []
theorem check2 : verifyFiniteExcept 2 2 2 rows2 [] swaps2=true := by decide
theorem noTriangle2 (a b c : Bits) (HA : ones a 2=2) (HB : ones b 2=2) (HC : ones c 2=2) : ¬ (1/2 < W p 2 2 a b ∧ 1/2 < W p 2 2 b c ∧ 1/2 < W p 2 2 c a) := finite_no_triangle_except 2 2 2 rows2 [] swaps2 (by omega) (Or.inl rfl) check2 a b c HA HB HC
def rows3 : List Shape := [⟨0,some 0,none⟩,⟨0,none,none⟩]
def swaps3 : List (Shape×Shape) := []
theorem check3 : verifyFiniteExcept 3 3 2 rows3 [] swaps3=true := by decide
theorem noTriangle3 (a b c : Bits) (HA : ones a 3=2) (HB : ones b 3=2) (HC : ones c 3=2) : ¬ (1/2 < W p 3 3 a b ∧ 1/2 < W p 3 3 b c ∧ 1/2 < W p 3 3 c a) := finite_no_triangle_except 3 3 2 rows3 [] swaps3 (by omega) (Or.inl rfl) check3 a b c HA HB HC
def rows4 : List Shape := [⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps4 : List (Shape×Shape) := []
theorem check4 : verifyFiniteExcept 4 4 2 rows4 [] swaps4=true := by decide
theorem noTriangle4 (a b c : Bits) (HA : ones a 4=2) (HB : ones b 4=2) (HC : ones c 4=2) : ¬ (1/2 < W p 4 4 a b ∧ 1/2 < W p 4 4 b c ∧ 1/2 < W p 4 4 c a) := finite_no_triangle_except 4 4 2 rows4 [] swaps4 (by omega) (Or.inl rfl) check4 a b c HA HB HC
def rows5 : List Shape := [⟨1,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps5 : List (Shape×Shape) := []
theorem check5 : verifyFiniteExcept 5 5 2 rows5 [] swaps5=true := by decide
theorem noTriangle5 (a b c : Bits) (HA : ones a 5=2) (HB : ones b 5=2) (HC : ones c 5=2) : ¬ (1/2 < W p 5 5 a b ∧ 1/2 < W p 5 5 b c ∧ 1/2 < W p 5 5 c a) := finite_no_triangle_except 5 5 2 rows5 [] swaps5 (by omega) (Or.inl rfl) check5 a b c HA HB HC
def rows6 : List Shape := [⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps6 : List (Shape×Shape) := []
theorem check6 : verifyFiniteExcept 6 6 2 rows6 [] swaps6=true := by decide
theorem noTriangle6 (a b c : Bits) (HA : ones a 6=2) (HB : ones b 6=2) (HC : ones c 6=2) : ¬ (1/2 < W p 6 6 a b ∧ 1/2 < W p 6 6 b c ∧ 1/2 < W p 6 6 c a) := finite_no_triangle_except 6 6 2 rows6 [] swaps6 (by omega) (Or.inl rfl) check6 a b c HA HB HC
def rows7 : List Shape := [⟨1,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps7 : List (Shape×Shape) := []
theorem check7 : verifyFiniteExcept 7 7 2 rows7 [] swaps7=true := by decide
theorem noTriangle7 (a b c : Bits) (HA : ones a 7=2) (HB : ones b 7=2) (HC : ones c 7=2) : ¬ (1/2 < W p 7 7 a b ∧ 1/2 < W p 7 7 b c ∧ 1/2 < W p 7 7 c a) := finite_no_triangle_except 7 7 2 rows7 [] swaps7 (by omega) (Or.inl rfl) check7 a b c HA HB HC
def rows8 : List Shape := [⟨2,some 4,none⟩,⟨1,some 3,none⟩,⟨0,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨3,none,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps8 : List (Shape×Shape) := [(⟨1,some 2,none⟩,⟨0,some 3,none⟩)]
theorem check8 : verifyFiniteExcept 8 8 2 rows8 [] swaps8=true := by decide
theorem noTriangle8 (a b c : Bits) (HA : ones a 8=2) (HB : ones b 8=2) (HC : ones c 8=2) : ¬ (1/2 < W p 8 8 a b ∧ 1/2 < W p 8 8 b c ∧ 1/2 < W p 8 8 c a) := finite_no_triangle_except 8 8 2 rows8 [] swaps8 (by omega) (Or.inl rfl) check8 a b c HA HB HC
def rows9 : List Shape := [⟨2,some 4,none⟩,⟨1,some 4,none⟩,⟨1,some 3,none⟩,⟨0,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨3,none,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps9 : List (Shape×Shape) := [(⟨1,some 2,none⟩,⟨0,some 3,none⟩)]
theorem check9 : verifyFiniteExcept 9 9 2 rows9 [] swaps9=true := by decide
theorem noTriangle9 (a b c : Bits) (HA : ones a 9=2) (HB : ones b 9=2) (HC : ones c 9=2) : ¬ (1/2 < W p 9 9 a b ∧ 1/2 < W p 9 9 b c ∧ 1/2 < W p 9 9 c a) := finite_no_triangle_except 9 9 2 rows9 [] swaps9 (by omega) (Or.inl rfl) check9 a b c HA HB HC
def rows10 : List Shape := [⟨2,some 5,none⟩,⟨2,some 4,none⟩,⟨1,some 4,none⟩,⟨0,some 4,none⟩,⟨1,some 3,none⟩,⟨0,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨4,none,none⟩,⟨3,none,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps10 : List (Shape×Shape) := [(⟨1,some 2,none⟩,⟨0,some 3,none⟩),(⟨1,some 3,none⟩,⟨0,some 4,none⟩)]
theorem check10 : verifyFiniteExcept 10 10 2 rows10 [] swaps10=true := by decide
theorem noTriangle10 (a b c : Bits) (HA : ones a 10=2) (HB : ones b 10=2) (HC : ones c 10=2) : ¬ (1/2 < W p 10 10 a b ∧ 1/2 < W p 10 10 b c ∧ 1/2 < W p 10 10 c a) := finite_no_triangle_except 10 10 2 rows10 [] swaps10 (by omega) (Or.inl rfl) check10 a b c HA HB HC
def rows11 : List Shape := [⟨3,some 6,none⟩,⟨2,some 5,none⟩,⟨1,some 5,none⟩,⟨2,some 4,none⟩,⟨1,some 4,none⟩,⟨0,some 4,none⟩,⟨1,some 3,none⟩,⟨0,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨4,none,none⟩,⟨3,none,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps11 : List (Shape×Shape) := [(⟨1,some 2,none⟩,⟨0,some 3,none⟩),(⟨1,some 3,none⟩,⟨0,some 4,none⟩),(⟨2,some 4,none⟩,⟨1,some 5,none⟩)]
theorem check11 : verifyFiniteExcept 11 11 2 rows11 [] swaps11=true := by decide
theorem noTriangle11 (a b c : Bits) (HA : ones a 11=2) (HB : ones b 11=2) (HC : ones c 11=2) : ¬ (1/2 < W p 11 11 a b ∧ 1/2 < W p 11 11 b c ∧ 1/2 < W p 11 11 c a) := finite_no_triangle_except 11 11 2 rows11 [] swaps11 (by omega) (Or.inl rfl) check11 a b c HA HB HC
def rows12 : List Shape := [⟨3,some 6,none⟩,⟨2,some 6,none⟩,⟨2,some 5,none⟩,⟨1,some 5,none⟩,⟨2,some 4,none⟩,⟨0,some 5,none⟩,⟨1,some 4,none⟩,⟨0,some 4,none⟩,⟨1,some 3,none⟩,⟨0,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨5,none,none⟩,⟨4,none,none⟩,⟨3,none,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps12 : List (Shape×Shape) := [(⟨1,some 2,none⟩,⟨0,some 3,none⟩),(⟨1,some 3,none⟩,⟨0,some 4,none⟩),(⟨1,some 4,none⟩,⟨0,some 5,none⟩),(⟨2,some 4,none⟩,⟨1,some 5,none⟩)]
theorem check12 : verifyFiniteExcept 12 12 2 rows12 [] swaps12=true := by decide
theorem noTriangle12 (a b c : Bits) (HA : ones a 12=2) (HB : ones b 12=2) (HC : ones c 12=2) : ¬ (1/2 < W p 12 12 a b ∧ 1/2 < W p 12 12 b c ∧ 1/2 < W p 12 12 c a) := finite_no_triangle_except 12 12 2 rows12 [] swaps12 (by omega) (Or.inl rfl) check12 a b c HA HB HC
def rows13 : List Shape := [⟨3,some 7,none⟩,⟨3,some 6,none⟩,⟨2,some 6,none⟩,⟨1,some 6,none⟩,⟨2,some 5,none⟩,⟨1,some 5,none⟩,⟨2,some 4,none⟩,⟨0,some 5,none⟩,⟨1,some 4,none⟩,⟨0,some 4,none⟩,⟨1,some 3,none⟩,⟨0,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨5,none,none⟩,⟨4,none,none⟩,⟨3,none,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def swaps13 : List (Shape×Shape) := [(⟨1,some 2,none⟩,⟨0,some 3,none⟩),(⟨1,some 3,none⟩,⟨0,some 4,none⟩),(⟨1,some 4,none⟩,⟨0,some 5,none⟩),(⟨2,some 4,none⟩,⟨1,some 5,none⟩),(⟨2,some 5,none⟩,⟨1,some 6,none⟩)]
theorem check13 : verifyFiniteExcept 13 13 2 rows13 [] swaps13=true := by decide
theorem noTriangle13 (a b c : Bits) (HA : ones a 13=2) (HB : ones b 13=2) (HC : ones c 13=2) : ¬ (1/2 < W p 13 13 a b ∧ 1/2 < W p 13 13 b c ∧ 1/2 < W p 13 13 c a) := finite_no_triangle_except 13 13 2 rows13 [] swaps13 (by omega) (Or.inl rfl) check13 a b c HA HB HC
theorem early_two_actual (a b c : Bits) (n : Nat) (h : n≤13) (HA : ones a n=2) (HB : ones b n=2) (HC : ones c n=2) : ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  have h2:2≤n:=by have := ones_le a n;omega
  interval_cases n
  · exact noTriangle2 a b c HA HB HC
  · exact noTriangle3 a b c HA HB HC
  · exact noTriangle4 a b c HA HB HC
  · exact noTriangle5 a b c HA HB HC
  · exact noTriangle6 a b c HA HB HC
  · exact noTriangle7 a b c HA HB HC
  · exact noTriangle8 a b c HA HB HC
  · exact noTriangle9 a b c HA HB HC
  · exact noTriangle10 a b c HA HB HC
  · exact noTriangle11 a b c HA HB HC
  · exact noTriangle12 a b c HA HB HC
  · exact noTriangle13 a b c HA HB HC
end RiisTwoFiniteEarly
#print axioms RiisTwoFiniteEarly.early_two_actual
