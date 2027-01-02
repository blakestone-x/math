import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.ComputeDegree
import Mathlib.Tactic.Push
open Polynomial
namespace ThresholdRun
noncomputable section
section Ring
variable {K : Type*} [CommRing K]
def lo (z l : K) (v : K×K) : K×K := (z*v.1,z*v.2+l*v.1)
def hi (z l : K) (v : K×K) : K×K := ((z+1)*v.1-l*v.2,(z+1)*v.2)
def pair (z a b : K) (v : K×K) : K×K := hi z b (lo z a v)
def four (z a b c d : K) := pair z c d (pair z a b (1,1))
def generalized (s : K) (v : K×K) := (1+s)*v.1-s*v.2
def AA (a b c d s : K) := (1+s)*(b+d)+s*(a+c)
def BB (a b c d s : K) := -s*(a+c)-(1+s)*(a+c)*(b+d)+(1+2*s)*(b*c)
theorem four_formula (z a b c d s : K) :
    generalized s (four z a b c d) =
      z^4+(2-AA a b c d s)*z^3+(1-AA a b c d s+BB a b c d s)*z^2+
      (BB a b c d s+b*c*((1+s)*d+s*a))*z+b*c*a*((1+s)*d+s) := by
  unfold generalized four pair lo hi AA BB
  ring
theorem four_at_neg_one (a b c d s : K) :
    generalized s (four (-1) a b c d) = (1+s)*b*c*d*(a-1) := by
  unfold generalized four pair lo hi
  ring
theorem four_at_zero (a b c d s : K) :
    generalized s (four 0 a b c d) = a*b*c*((1+s)*d+s) := by
  unfold generalized four pair lo hi
  ring
def innerG (z R : K) := pair z (R+1) (R*(R+1)) (pair z (R+1) R (pair z (R+1) (2*R) (1,1)))
def innerH (z R : K) := pair z 1 R (pair z (R+1) (R*(R+1)) (pair z (2*R) R (pair z 1 R (1,1))))
theorem interior_symbolic (z R : K) :
    (innerH z R).1+R*(innerH z R).2=z*(z+1)*((innerG z R).1+R*(innerG z R).2) := by
  unfold innerG innerH pair lo hi
  ring
theorem interior_coefficients (z R : K) :
    (innerG z R).1+R*(innerG z R).2 =
    -2*R^4*(R+1)^3+(2*R^2+12*R^3+18*R^4+8*R^5)*z+
    (-4*R-9*R^2+4*R^3+17*R^4+8*R^5)*z^2+
    (1-8*R-21*R^2-16*R^3-R^4)*z^3+
    (3-3*R-8*R^2-8*R^3)*z^4+
    (3+2*R+2*R^2)*z^5+(1+R)*z^6 := by
  unfold innerG pair lo hi
  ring
end Ring

def poly (a b c d s : ℝ) : ℝ[X] :=
  generalized (C s) (four X (C a) (C b) (C c) (C d))

theorem poly_expansion (a b c d s : ℝ) : poly a b c d s =
    X^4+C (2-AA a b c d s)*X^3+C (1-AA a b c d s+BB a b c d s)*X^2+
    C (BB a b c d s+b*c*((1+s)*d+s*a))*X+C (b*c*a*((1+s)*d+s)) := by
  unfold poly
  rw [four_formula]
  simp [AA,BB,C_ofNat]

theorem coeff_three (a b c d s : ℝ) : (poly a b c d s).coeff 3 = 2-AA a b c d s := by
  rw [poly_expansion]
  norm_num only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_C, coeff_X, mul_zero, mul_one, add_zero, zero_add, if_true, if_false]
theorem coeff_two (a b c d s : ℝ) : (poly a b c d s).coeff 2 = 1-AA a b c d s+BB a b c d s := by
  rw [poly_expansion]
  norm_num only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_C, coeff_X, mul_zero, mul_one, add_zero, zero_add, if_true, if_false]
theorem coeff_one (a b c d s : ℝ) : (poly a b c d s).coeff 1 = BB a b c d s+b*c*((1+s)*d+s*a) := by
  rw [poly_expansion]
  norm_num only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_C, coeff_X, mul_zero, mul_one, add_zero, zero_add, if_true, if_false]
theorem coeff_zero (a b c d s : ℝ) : (poly a b c d s).coeff 0 = b*c*a*((1+s)*d+s) := by
  rw [poly_expansion]
  norm_num only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_C, coeff_X, mul_zero, mul_one, add_zero, zero_add, if_true, if_false]
theorem coeff_four (a b c d s : ℝ) : (poly a b c d s).coeff 4 = 1 := by
  rw [poly_expansion]
  norm_num only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_C, coeff_X, mul_zero, mul_one, add_zero, zero_add, if_true, if_false]
theorem poly_nonzero (a b c d s : ℝ) : poly a b c d s ≠ 0 := by
  intro h
  have hh := congrArg (fun p : ℝ[X] => p.coeff 4) h
  simp [coeff_four] at hh

theorem poly_neg_one (a b c d s : ℝ) : (poly a b c d s).eval (-1)=(1+s)*b*c*d*(a-1) := by
  rw [poly_expansion]
  simp [AA,BB]
  ring

theorem poly_zero (a b c d s : ℝ) : (poly a b c d s).eval 0=a*b*c*((1+s)*d+s) := by
  rw [poly_expansion]
  simp only [eval_add,eval_mul,eval_C,eval_X,eval_pow]
  ring
end
end ThresholdRun
namespace ThresholdRun
noncomputable section

def fullPoly (a b c d : ℕ) (s : ℝ) : ℝ[X] :=
  X^(a+c-2)*(X+1)^(b+d-2)*poly a b c d s

theorem poly_degree (a b c d s : ℝ) : (poly a b c d s).natDegree=4 := by
  apply le_antisymm
  · rw [poly_expansion]
    compute_degree
  · exact le_natDegree_of_ne_zero (by rw [coeff_four]; norm_num)

theorem full_degree (a b c d : ℕ) (s : ℝ) (ha : 2≤a) (hb : 1≤b) (hc : 1≤c) (hd : 1≤d) :
    (fullPoly a b c d s).natDegree=a+b+c+d := by
  unfold fullPoly
  have hX : (X:ℝ[X])≠0 := X_ne_zero
  have hY : (X+1:ℝ[X])≠0 := by simpa using (X_sub_C_ne_zero (-1:ℝ))
  rw [natDegree_mul (mul_ne_zero (pow_ne_zero _ hX) (pow_ne_zero _ hY)) (poly_nonzero (a:ℝ) (b:ℝ) (c:ℝ) (d:ℝ) s),
    natDegree_mul (pow_ne_zero _ hX) (pow_ne_zero _ hY),natDegree_pow,natDegree_pow,natDegree_X,poly_degree]
  have hy : (X+1:ℝ[X]).natDegree=1 := by
    apply le_antisymm
    · compute_degree
    · exact le_natDegree_of_ne_zero (by simp [Polynomial.coeff_one])
  rw [hy]
  omega

theorem full_neg_one_mult (a b c d : ℕ) (s : ℝ) (ha : 2≤a) (hb : 1≤b) (hc : 1≤c) (hd : 1≤d)
    (hs : s≠ -1) : (fullPoly a b c d s).rootMultiplicity (-1)=b+d-2 := by
  have hn : ¬(poly a b c d s).IsRoot (-1) := by
    unfold IsRoot
    rw [poly_neg_one]
    have hb' : (0:ℝ)<b := by exact_mod_cast (show 0<b by omega)
    have hc' : (0:ℝ)<c := by exact_mod_cast (show 0<c by omega)
    have hd' : (0:ℝ)<d := by exact_mod_cast (show 0<d by omega)
    have ha' : (1:ℝ)<a := by exact_mod_cast (show 1<a by omega)
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by intro h; apply hs; linarith) (ne_of_gt hb')) (ne_of_gt hc')) (ne_of_gt hd')) (by linarith)
  have hX : (X:ℝ[X])≠0 := X_ne_zero
  have hY : (X+1:ℝ[X])≠0 := by simpa using (X_sub_C_ne_zero (-1:ℝ))
  unfold fullPoly
  rw [rootMultiplicity_mul (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hX) (pow_ne_zero _ hY)) (poly_nonzero (a:ℝ) (b:ℝ) (c:ℝ) (d:ℝ) s)),
      rootMultiplicity_eq_zero hn,add_zero,
      rootMultiplicity_mul (mul_ne_zero (pow_ne_zero _ hX) (pow_ne_zero _ hY))]
  have hZ : (X^(a+c-2):ℝ[X]).rootMultiplicity (-1)=0 := by
    apply rootMultiplicity_eq_zero
    simp [IsRoot]
  have hO : (X+1:ℝ[X])^(b+d-2)=(X-C (-1:ℝ))^(b+d-2) := by simp
  rw [hZ,hO,zero_add,rootMultiplicity_X_sub_C_pow]
end
end ThresholdRun
namespace ThresholdRun
theorem fixed_totals_poly_iff (a b c d A B C' D s : ℝ)
    (hz : a+c=A+C') (ho : b+d=B+D)
    (hs1 : s≠ -1) (hs2 : s≠ -(1/2)) (hb : b>0) (hc : c>0)
    (_hB : B>0) (_hC : C'>0) :
    poly a b c d s=poly A B C' D s ↔
    b*c=B*C' ∧ (1+s)*(d-D)+s*(a-A)=0 ∧ (a-1)*d=(A-1)*D := by
  have hAA : AA a b c d s=AA A B C' D s := by unfold AA; rw [hz,ho]
  have hP : ∀ h : b*c=B*C', BB a b c d s=BB A B C' D s := by
    intro h; unfold BB; rw [hz,ho,h]
  constructor
  · intro h
    have h2 := congrArg (fun p : ℝ[X]=>p.coeff 2) h
    have h1 := congrArg (fun p : ℝ[X]=>p.coeff 1) h
    have hm := congrArg (fun p : ℝ[X]=>p.eval (-1)) h
    simp only [coeff_two,hAA] at h2
    have hBB : BB a b c d s=BB A B C' D s := by linarith
    have hp : b*c=B*C' := by
      unfold BB at hBB
      rw [hz,ho] at hBB
      have hh : (1+2*s)*(b*c-B*C')=0 := by linear_combination hBB
      rcases mul_eq_zero.mp hh with he|he
      · exfalso; apply hs2; linarith
      · linarith
    simp only [coeff_one,hBB,←hp] at h1
    have hlin : (1+s)*(d-D)+s*(a-A)=0 := by
      have hmul : b*c*((1+s)*(d-D)+s*(a-A))=0 := by linear_combination h1
      exact (mul_eq_zero.mp hmul).resolve_left (ne_of_gt (mul_pos hb hc))
    change (poly a b c d s).eval (-1)=(poly A B C' D s).eval (-1) at hm
    rw [poly_neg_one,poly_neg_one] at hm
    have hprod : (a-1)*d=(A-1)*D := by
      have hmul : (1+s)*(b*c)*((a-1)*d-(A-1)*D)=0 := by linear_combination hm-(1+s)*D*(A-1)*hp
      have hn : (1+s)*(b*c)≠0 := mul_ne_zero (by intro he; apply hs1; linarith) (ne_of_gt (mul_pos hb hc))
      exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hn)
    exact ⟨hp,hlin,hprod⟩
  · rintro ⟨hp,hlin,hprod⟩
    have hBB := hP hp
    have hl : b*c*((1+s)*d+s*a)=B*C'*((1+s)*D+s*A) := by
      rw [←hp]
      linear_combination (b*c)*hlin
    have hh : b*c*a*((1+s)*d+s)=B*C'*A*((1+s)*D+s) := by
      rw [←hp]
      linear_combination (b*c)*hlin+(b*c*(1+s))*hprod
    rw [poly_expansion,poly_expansion,hAA,hBB,hl,hh]
end ThresholdRun
namespace ThresholdRun

theorem classify_fixed_totals (a b c d A B C' D s : ℝ)
    (hz : a+c=A+C') (ho : b+d=B+D) (hs1 : s≠ -1) (hs2 : s≠ -(1/2))
    (hb : b>0) (hc : c>0) (hB : B>0) (hC : C'>0) (hne : b≠B) :
    poly a b c d s=poly A B C' D s ↔
    ∃ r : ℝ, 0<r ∧ c=r*B ∧ C'=r*b ∧ a=r*D+1 ∧ A=r*d+1 ∧ s*(r-1)=1 := by
  rw [fixed_totals_poly_iff a b c d A B C' D s hz ho hs1 hs2 hb hc hB hC]
  constructor
  · rintro ⟨hp,hl,hp2⟩
    let r := c/B
    have hr : 0<r := div_pos hc hB
    have hcr : c=r*B := by dsimp [r]; field_simp
    have hCr : C'=r*b := by
      apply (mul_right_cancel₀ (ne_of_gt hB))
      dsimp [r]
      field_simp
      linear_combination -hp
    have hdiff : a-A=r*(b-B) := by rw [hcr,hCr] at hz; linear_combination hz
    have hdd : d-D=-(b-B) := by linarith
    rw [hdiff,hdd] at hl
    have hs : s*(r-1)=1 := by
      have hh : (s*(r-1)-1)*(b-B)=0 := by linear_combination hl
      exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right (sub_ne_zero.mpr hne))
    have ha : a=r*D+1 := by
      have hh : (a-1-r*D)*(b-B)=0 := by
        linear_combination -hp2+(D)*(hdiff)+(a-1)*(ho)
      have he := (mul_eq_zero.mp hh).resolve_right (sub_ne_zero.mpr hne)
      linarith
    have hA : A=r*d+1 := by
      rw [ha] at hdiff
      linear_combination -hdiff-r*ho
    exact ⟨r,hr,hcr,hCr,ha,hA,hs⟩
  · rintro ⟨r,hr,hcr,hCr,ha,hA,hs⟩
    refine ⟨?_,?_,?_⟩
    · rw [hcr,hCr]; ring
    · rw [ha,hA]
      linear_combination (d-D)*(-hs)
    · rw [ha,hA]; ring

theorem full_classify (a b c d A B C' D : ℕ) (s : ℝ)
    (ha : 2≤a) (hA : 2≤A) (hb : 1≤b) (hc : 1≤c) (hd : 1≤d)
    (hB : 1≤B) (hC : 1≤C') (hD : 1≤D)
    (hs1 : s≠ -1) (hs2 : s≠ -(1/2)) (hne : b≠B) :
    fullPoly a b c d s=fullPoly A B C' D s ↔
    b+d=B+D ∧ ∃ r : ℝ, 0<r ∧ (c:ℝ)=r*B ∧ (C':ℝ)=r*b ∧
      (a:ℝ)=r*D+1 ∧ (A:ℝ)=r*d+1 ∧ s*(r-1)=1 := by
  have hb' : (0:ℝ)<b := by exact_mod_cast (show 0<b by omega)
  have hc' : (0:ℝ)<c := by exact_mod_cast (show 0<c by omega)
  have hB' : (0:ℝ)<B := by exact_mod_cast (show 0<B by omega)
  have hC' : (0:ℝ)<C' := by exact_mod_cast (show 0<C' by omega)
  have hne' : (b:ℝ)≠B := by exact_mod_cast hne
  constructor
  · intro h
    have hn := congrArg Polynomial.natDegree h
    rw [full_degree a b c d s ha hb hc hd,full_degree A B C' D s hA hB hC hD] at hn
    have hm := congrArg (Polynomial.rootMultiplicity (-1)) h
    rw [full_neg_one_mult a b c d s ha hb hc hd hs1,full_neg_one_mult A B C' D s hA hB hC hD hs1] at hm
    have ho : b+d=B+D := by omega
    have hz : a+c=A+C' := by omega
    unfold fullPoly at h
    rw [hz,ho] at h
    have hpol : poly a b c d s=poly A B C' D s := by
      apply (mul_left_cancel₀ (a:=(X:ℝ[X])^(A+C'-2)*(X+1)^(B+D-2)) _ h)
      apply mul_ne_zero (pow_ne_zero _ X_ne_zero)
      exact pow_ne_zero _ (by simpa using (X_sub_C_ne_zero (-1:ℝ)))
    have hz' : (a:ℝ)+c=A+C' := by exact_mod_cast hz
    have ho' : (b:ℝ)+d=B+D := by exact_mod_cast ho
    exact ⟨ho,(classify_fixed_totals a b c d A B C' D s hz' ho' hs1 hs2 hb' hc' hB' hC' hne').mp hpol⟩
  · rintro ⟨ho,r,hr,hcr,hCr,har,hAr,hs⟩
    have ho' : (b:ℝ)+d=B+D := by exact_mod_cast ho
    have hz' : (a:ℝ)+c=A+C' := by rw [hcr,hCr,har,hAr]; linear_combination -r*ho'
    have hz : a+c=A+C' := by exact_mod_cast hz'
    have hpol := (classify_fixed_totals a b c d A B C' D s hz' ho' hs1 hs2 hb' hc' hB' hC' hne').mpr ⟨r,hr,hcr,hCr,har,hAr,hs⟩
    unfold fullPoly
    rw [hz,ho,hpol]
end ThresholdRun
namespace ThresholdRun
theorem full_invariants (a b c d A B C' D : ℕ) (s : ℝ)
    (ha : 2≤a) (hA : 2≤A) (hb : 1≤b) (hc : 1≤c) (hd : 1≤d)
    (hB : 1≤B) (hC : 1≤C') (hD : 1≤D)
    (hs1 : s≠ -1) (hs2 : s≠ -(1/2))
    (h : fullPoly a b c d s=fullPoly A B C' D s) :
    a+c=A+C' ∧ b+d=B+D ∧ b*c=B*C' := by
  have hb' : (0:ℝ)<b := by exact_mod_cast (show 0<b by omega)
  have hc' : (0:ℝ)<c := by exact_mod_cast (show 0<c by omega)
  have hB' : (0:ℝ)<B := by exact_mod_cast (show 0<B by omega)
  have hC' : (0:ℝ)<C' := by exact_mod_cast (show 0<C' by omega)
  have hn := congrArg Polynomial.natDegree h
  rw [full_degree a b c d s ha hb hc hd,full_degree A B C' D s hA hB hC hD] at hn
  have hm := congrArg (Polynomial.rootMultiplicity (-1)) h
  rw [full_neg_one_mult a b c d s ha hb hc hd hs1,full_neg_one_mult A B C' D s hA hB hC hD hs1] at hm
  have ho : b+d=B+D := by omega
  have hz : a+c=A+C' := by omega
  unfold fullPoly at h
  rw [hz,ho] at h
  have hpol : poly a b c d s=poly A B C' D s := by
    apply (mul_left_cancel₀ (a:=(X:ℝ[X])^(A+C'-2)*(X+1)^(B+D-2)) _ h)
    apply mul_ne_zero (pow_ne_zero _ X_ne_zero)
    exact pow_ne_zero _ (by simpa using (X_sub_C_ne_zero (-1:ℝ)))
  have hz' : (a:ℝ)+c=A+C' := by exact_mod_cast hz
  have ho' : (b:ℝ)+d=B+D := by exact_mod_cast ho
  have hp := ((fixed_totals_poly_iff a b c d A B C' D s hz' ho' hs1 hs2 hb' hc' hB' hC').mp hpol).1
  exact ⟨hz,ho,by exact_mod_cast hp⟩

theorem positive_r_exterior (r s : ℝ) (hr : 0<r) (hs : s*(r-1)=1) :
    s< -1 ∨ 0<s := by
  by_contra! hn
  have hp : s*r≤0 := mul_nonpos_of_nonpos_of_nonneg hn.2 hr.le
  have hsq : 0≤s+1 := by linarith
  have he : s*r=s+1 := by linear_combination hs
  have hzero : s*r=0 := by linarith
  rcases mul_eq_zero.mp hzero with h|h <;> linarith

theorem full_complete (a b c d A B C' D : ℕ) (s : ℝ)
    (ha : 2≤a) (hA : 2≤A) (hb : 1≤b) (hc : 1≤c) (hd : 1≤d)
    (hB : 1≤B) (hC : 1≤C') (hD : 1≤D)
    (hs1 : s≠ -1) (hs2 : s≠ -(1/2)) :
    fullPoly a b c d s=fullPoly A B C' D s ↔
    (a=A ∧ b=B ∧ c=C' ∧ d=D) ∨
    (b≠B ∧ b+d=B+D ∧ ∃ r : ℝ, 0<r ∧ (c:ℝ)=r*B ∧ (C':ℝ)=r*b ∧ (a:ℝ)=r*D+1 ∧ (A:ℝ)=r*d+1 ∧ s*(r-1)=1) := by
  by_cases hbe : b=B
  · subst B
    constructor
    · intro h
      obtain ⟨hz,ho,hp⟩ := full_invariants a b c d A b C' D s ha hA hb hc hd hB hC hD hs1 hs2 h
      have hce : c=C' := Nat.eq_of_mul_eq_mul_left (by omega) hp
      exact Or.inl ⟨by omega,rfl,hce,by omega⟩
    · rintro (⟨rfl,_,rfl,rfl⟩|h)
      · rfl
      · exact (h.1 rfl).elim
  · rw [full_classify a b c d A B C' D s ha hA hb hc hd hB hC hD hs1 hs2 hbe]
    simp [hbe]
end ThresholdRun
namespace ThresholdRun
theorem mixed_class_obstruction (a b c d B C' D : ℝ)
    (ha : 1<a) (hb : 0<b) (hc : 0<c) (hd : 1<d) (hB : 0<B)
    (hC : C'=a+c) (ho : B+D=b+d-1)
    (hlinear : (d-1)*(B*C'-b*c)=-(d-1)*C')
    (hconstant : -b*(a+d*c)+b*c*d*(1-a)=B*C'*(D-d)) : False := by
  have hprod : (B+1)*C'=b*c := by
    have he : (d-1)*((B+1)*C'-b*c)=0 := by linear_combination hlinear
    exact sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left (by linarith))
  have hCb : c<C' := by linarith
  have hh : (B+1)*c < b*c := by rw [←hprod]; exact mul_lt_mul_of_pos_left hCb (by linarith)
  have hq : B+1<b := lt_of_mul_lt_mul_right hh hc.le
  have hD : 0<D-d := by linarith
  have hpos : 0<B*C'*(D-d) := mul_pos (mul_pos hB (by linarith)) hD
  have hneg : -b*(a+d*c)+b*c*d*(1-a)<0 := by
    have h : -b*(a+d*c)+b*c*d*(1-a)=-(a*b*(1+d*c)) := by ring
    rw [h]
    have hdc : 0<d*c := mul_pos (by linarith) hc
    exact neg_lt_zero.mpr (mul_pos (mul_pos (by linarith) hb) (by linarith))
  linarith
end ThresholdRun
namespace ThresholdRun
theorem rational_exterior_representation (s : ℚ) (hs : s< -1 ∨ 0<s) :
    ∃ p q : ℕ, 0<p ∧ 0<q ∧ p≠q ∧ (s:ℝ)=(q:ℝ)/((p:ℝ)-q) := by
  have hs0 : s≠0 := by rcases hs with h|h <;> linarith
  let r : ℚ := (s+1)/s
  have hr : 0<r := by
    dsimp [r]
    rcases hs with h|h
    · exact div_pos_of_neg_of_neg (by linarith) (by linarith)
    · exact div_pos (by linarith) h
  have hnum := Rat.num_pos.mpr hr
  let p := r.num.natAbs
  let q := r.den
  have hp : 0<p := Int.natAbs_pos.mpr (ne_of_gt hnum)
  have hq : 0<q := r.den_pos
  have hn : (p:ℤ)=r.num := Int.natAbs_of_nonneg hnum.le
  have hrr : (r:ℝ)=(p:ℝ)/q := by
    rw [Rat.cast_def,←hn]
    simp [q]
  have hsr : (s:ℝ)*((r:ℝ)-1)=1 := by
    have hh : s*(r-1)=1 := by dsimp [r]; field_simp; ring
    exact_mod_cast hh
  have hneq : p≠q := by
    intro h
    rw [h] at hrr
    have hq' : (q:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hq)
    rw [div_self hq'] at hrr
    rw [hrr] at hsr
    norm_num at hsr
  have hq' : (q:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hq)
  have hneq' : (p:ℝ)≠q := by exact_mod_cast hneq
  refine ⟨p,q,hp,hq,hneq,?_⟩
  rw [hrr] at hsr
  apply (eq_div_iff (sub_ne_zero.mpr hneq')).mpr
  field_simp at hsr
  linear_combination hsr
end ThresholdRun
namespace ThresholdRun
theorem rationalize_parameter (c B : ℕ) (s r : ℝ)
    (hB : 0<B) (hr : 0<r) (hcr : (c:ℝ)=r*B) (hs : s*(r-1)=1) :
    ∃ q : ℚ, 0<q ∧ (q:ℝ)=r ∧ q≠1 := by
  let q : ℚ := (c:ℚ)/B
  have hB' : (B:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hB)
  have hq : (q:ℝ)=r := by
    dsimp [q]
    push_cast
    apply (div_eq_iff hB').mpr
    exact hcr
  refine ⟨q,?_,hq,?_⟩
  · exact_mod_cast (show 0<(q:ℝ) by rw [hq]; exact hr)
  · intro he
    rw [he,Rat.cast_one] at hq
    rw [←hq] at hs
    norm_num at hs
end ThresholdRun

#print axioms ThresholdRun.four_formula
#print axioms ThresholdRun.four_at_neg_one
#print axioms ThresholdRun.four_at_zero
#print axioms ThresholdRun.interior_symbolic
#print axioms ThresholdRun.interior_coefficients
#print axioms ThresholdRun.poly_expansion
#print axioms ThresholdRun.coeff_three
#print axioms ThresholdRun.coeff_two
#print axioms ThresholdRun.coeff_one
#print axioms ThresholdRun.coeff_zero
#print axioms ThresholdRun.coeff_four
#print axioms ThresholdRun.poly_nonzero
#print axioms ThresholdRun.poly_neg_one
#print axioms ThresholdRun.poly_zero
#print axioms ThresholdRun.poly_degree
#print axioms ThresholdRun.full_degree
#print axioms ThresholdRun.full_neg_one_mult
#print axioms ThresholdRun.fixed_totals_poly_iff
#print axioms ThresholdRun.classify_fixed_totals
#print axioms ThresholdRun.full_classify
#print axioms ThresholdRun.full_invariants
#print axioms ThresholdRun.positive_r_exterior
#print axioms ThresholdRun.full_complete
#print axioms ThresholdRun.mixed_class_obstruction
#print axioms ThresholdRun.rational_exterior_representation
#print axioms ThresholdRun.rationalize_parameter
