import Mathlib.Tactic
namespace TriangleStarFormal
noncomputable def w (x : ℝ) := (x-1)*(x-2)/2
noncomputable def obj (A B C x y : ℝ) : ℝ := C+A*(w x+w y)+B*w x*w y
noncomputable def poly (A B C s z : ℝ) : ℝ :=
 C+A*(s^2-2*z-3*s+4)/2+B*(z-s+1)*(z-2*s+4)/4
theorem sum_identity (x y : ℝ) : w x+w y=((x+y)^2-2*x*y-3*(x+y)+4)/2 := by
 unfold w; ring
theorem product_identity (x y : ℝ) :
 w x*w y=(x*y-(x+y)+1)*(x*y-2*(x+y)+4)/4 := by unfold w; ring
theorem objective_identity (A B C x y : ℝ) :
 obj A B C x y=poly A B C (x+y) (x*y) := by
 unfold obj poly
 rw [sum_identity]
 unfold w
 ring
theorem exact_chord_gap (A B C s lo hi t : ℝ) :
 (1-t)*poly A B C s lo+t*poly A B C s hi-
   poly A B C s ((1-t)*lo+t*hi)=B*t*(1-t)*(hi-lo)^2/4 := by
 unfold poly; ring
theorem poly_below_endpoints (A B C s lo mid hi : ℝ)
 (hB : 0 < B) (hl : lo < mid) (hh : mid < hi) :
 poly A B C s mid < max (poly A B C s lo) (poly A B C s hi) := by
 let t := (mid-lo)/(hi-lo)
 have hden : 0 < hi-lo := by linarith
 have ht0 : 0 < t := div_pos (by linarith) hden
 have ht1 : t < 1 := (div_lt_one hden).mpr (by linarith)
 have htm : (1-t)*lo+t*hi=mid := by
   unfold t
   field_simp
   ring
 have h := exact_chord_gap A B C s lo hi t
 rw [htm] at h
 have hpos : 0 < B*t*(1-t)*(hi-lo)^2/4 :=
  div_pos (mul_pos (mul_pos (mul_pos hB ht0) (sub_pos.mpr ht1)) (sq_pos_of_ne_zero (ne_of_gt hden))) (by norm_num)
 have hm0 := mul_le_mul_of_nonneg_left (le_max_left (poly A B C s lo) (poly A B C s hi)) (show 0 ≤ 1-t by linarith)
 have hm1 := mul_le_mul_of_nonneg_left (le_max_right (poly A B C s lo) (poly A B C s hi)) ht0.le
 nlinarith
theorem integer_middle (x y : Nat) (hx : 4 ≤ x) (hy : 4 ≤ y) (hxy : y+2 ≤ x) :
 2*((x:ℝ)+y-2)<(x:ℝ)*y ∧
 (x:ℝ)*y < (((x+y)/2:Nat):ℝ)*((x:ℝ)+y-(((x+y)/2:Nat):ℝ)) := by
 have hxp : (2:ℝ) < x := by exact_mod_cast (show 2 < x by omega)
 have hyp : (2:ℝ) < y := by exact_mod_cast (show 2 < y by omega)
 have hlo := mul_pos (sub_pos.mpr hxp) (sub_pos.mpr hyp)
 let b := (x+y)/2
 have hby : y < b := by dsimp [b]; omega
 have hxb : b < x := by dsimp [b]; omega
 have hby' : (y:ℝ) < b := by exact_mod_cast hby
 have hxb' : (b:ℝ) < x := by exact_mod_cast hxb
 have hup := mul_pos (sub_pos.mpr hby') (sub_pos.mpr hxb')
 constructor
 · nlinarith
 · change (x:ℝ)*y < (b:ℝ)*((x:ℝ)+y-b)
   nlinarith
theorem exact_integer_pair_improves (x y : Nat) (hx : 4 ≤ x) (hy : 4 ≤ y) (hxy : y+2 ≤ x)
 (A B C : ℝ) (hB : 0 < B) :
 obj A B C x y <
 max (obj A B C 2 ((x:ℝ)+y-2))
     (obj A B C ((x+y)/2:Nat) ((x:ℝ)+y-((x+y)/2:Nat))) := by
 have h := integer_middle x y hx hy hxy
 have he := poly_below_endpoints A B C ((x:ℝ)+y)
      (2*((x:ℝ)+y-2)) ((x:ℝ)*y) ((((x+y)/2:Nat):ℝ)*((x:ℝ)+y-((x+y)/2:Nat))) hB h.1 h.2
 rw [objective_identity,objective_identity,objective_identity]
 have hs0 : (2:ℝ)+((x:ℝ)+y-2)=(x:ℝ)+y := by ring
 have hs1 : (((x+y)/2:Nat):ℝ)+((x:ℝ)+y-((x+y)/2:Nat))=(x:ℝ)+y := by ring
 rw [hs0,hs1]
 exact he
theorem merge_triangle_identity (A B C x : ℝ) :
 (C+A*w (x+3))-(C+A*(w x+3)+B*w x*3)=3*(x-1)*(A-B*(x-2)/2) := by
 unfold w; ring
theorem merge_triangle_positive (A B C x : ℝ) (hx : 1 < x) (h : B*(x-2) < 2*A) :
 C+A*(w x+3)+B*w x*3 < C+A*w (x+3) := by
 have he := merge_triangle_identity A B C x
 have hp : 0 < 3*(x-1)*(A-B*(x-2)/2) :=
   mul_pos (mul_pos (by norm_num) (sub_pos.mpr hx)) (by linarith)
 linarith
theorem merge_two_stars (x y : ℝ) (hx : 4 ≤ x) (hy : 4 ≤ y) : w x+w y < w (x+y) := by
 unfold w
 nlinarith [mul_nonneg (sub_nonneg.mpr hx) (sub_nonneg.mpr hy)]
theorem no_ratio_tie (m l : Nat) (hm : 1 ≤ m) (hl : 1 ≤ l) :
 m^(2*l)≠(m+1-l)*(m+1)^(2*l-1) := by
 intro he
 have hc : Nat.Coprime (m+1) m := Nat.coprime_self_add_left.mpr (by simp)
 have hd : m+1 ∣ (m+1-l)*(m+1)^(2*l-1) := by
   rw [show 2*l-1=2*l-2+1 by omega,pow_succ]
   exact ⟨(m+1-l)*(m+1)^(2*l-2),by ring⟩
 rw [← he] at hd
 have hOne := (hc.pow_right (2*l)).eq_one_of_dvd hd
 omega
theorem threshold_five : 5^10 < (6:Nat)^9 := by decide
theorem threshold_six : 7^11 < (6:Nat)^12 := by decide
end TriangleStarFormal
#print axioms TriangleStarFormal.sum_identity
#print axioms TriangleStarFormal.product_identity
#print axioms TriangleStarFormal.objective_identity
#print axioms TriangleStarFormal.exact_chord_gap
#print axioms TriangleStarFormal.poly_below_endpoints
#print axioms TriangleStarFormal.integer_middle
#print axioms TriangleStarFormal.exact_integer_pair_improves
#print axioms TriangleStarFormal.merge_triangle_identity
#print axioms TriangleStarFormal.merge_triangle_positive
#print axioms TriangleStarFormal.merge_two_stars
#print axioms TriangleStarFormal.no_ratio_tie
#print axioms TriangleStarFormal.threshold_five
#print axioms TriangleStarFormal.threshold_six
