import Quadratic.Det
open scoped BigOperators
namespace Quadratic
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

structure Quad where
  a : V F
  c : V F
  b : V F
  d : V F
  e : V F
  k : V F

def eval (Q : Quad F) (x : V F) : V F :=
  x.1^2 • Q.a+(x.1*x.2) • Q.c+x.2^2 • Q.b+x.1 • Q.d+x.2 • Q.e+Q.k

def homogeneous (Q : Quad F) (h : V F) : V F :=
  h.1^2 • Q.a+(h.1*h.2) • Q.c+h.2^2 • Q.b

def linear (Q : Quad F) (h : V F) : V F := h.1 • Q.d+h.2 • Q.e

def Bform (Q : Quad F) (w h : V F) : V F :=
  (2*w.1*h.1) • Q.a+(w.1*h.2+w.2*h.1) • Q.c+(2*w.2*h.2) • Q.b

omit [Fintype F] [DecidableEq F] in
theorem polar_identity (Q : Quad F) (w h : V F) :
    eval F Q (w+h)-eval F Q w=Bform F Q w h+homogeneous F Q h+linear F Q h := by
  apply Prod.ext <;> simp [eval,Bform,homogeneous,linear,smul_eq_mul] <;> ring

omit [Fintype F] [DecidableEq F] in
theorem polar_char_two (Q : Quad F) (w h : V F) (h2 : (2:F)=0) :
    Bform F Q w h=det F w h • Q.c := by
  have he : w.1*h.2+w.2*h.1=det F w h := by
    unfold det
    linear_combination w.2*h.1*h2
  simp [Bform,h2,he]

omit [Fintype F] [DecidableEq F] in
theorem det_polar_char_two (Q : Quad F) (w h : V F) (h2 : (2:F)=0) :
    det F h (eval F Q (w+h)-eval F Q w)=
      det F h Q.c*h.2*w.1+(-det F h Q.c*h.1)*w.2+
      det F h (homogeneous F Q h+linear F Q h) := by
  rw [polar_identity,polar_char_two F Q w h h2]
  simp [det,smul_eq_mul]
  ring

theorem nonexception_count (Q : Quad F) (h : V F) (h2 : (2:F)=0) (hc : det F h Q.c≠0) :
    ∑ w : V F,slopeCount F (eval F Q) w h=Fintype.card F := by
  have hh : h≠0 := by intro he; apply hc; simp [he,det]
  simp_rw [slope_count_nonzero F (eval F Q) _ h hh,det_polar_char_two F Q _ h h2]
  have he (w : V F) : det F h Q.c*h.2*w.1+(-det F h Q.c*h.1)*w.2+
      det F h (homogeneous F Q h+linear F Q h)=0 ↔
      (det F h Q.c*h.2)*w.1+(-det F h Q.c*h.1)*w.2 = -det F h (homogeneous F Q h+linear F Q h) := by
    constructor <;> intro h <;> linear_combination h
  simp_rw [he]
  apply affine_count F
  rcases coord_nonzero F hh with h1|h2'
  · exact Or.inr (mul_ne_zero (neg_ne_zero.mpr hc) h1)
  · exact Or.inl (mul_ne_zero hc h2')

theorem arbitrary_nonzero_count (P : V F→V F) (h : V F) (hh : h≠0) :
    ∑ w : V F,slopeCount F P w h≤(Fintype.card F)^2 := by
  simp_rw [slope_count_nonzero F P _ h hh]
  calc _ ≤ ∑ _w : V F,1 := Finset.sum_le_sum (fun w _=>by split_ifs <;> omega)
    _=_:=by simp [Fintype.card_prod,pow_two]

theorem zero_count (P : V F→V F) :
    ∑ w : V F,slopeCount F P w 0=(Fintype.card F)^3 := by
  simp_rw [slope_zero]
  simp [Fintype.card_prod,pow_succ]

theorem polar_count_bound (Q : Quad F) (h2 : (2:F)=0) (hc : Q.c≠0) :
    ∑ h : V F,∑ w : V F,slopeCount F (eval F Q) w h≤3*(Fintype.card F)^3-2*(Fintype.card F)^2 := by
  let q := Fintype.card F
  have hq : 1≤q := Fintype.card_pos
  have hq2 : q≤q^2 := by nlinarith
  have hq3 : q^2≤q^3 := by nlinarith
  have hpoint (v : V F) : (∑ w : V F,slopeCount F (eval F Q) w v)≤
      q+(if det F v Q.c=0 then q^2-q else 0)+(if v=0 then q^3-q^2 else 0) := by
    by_cases hv : v=0
    · subst v
      rw [zero_count]
      have hd : det F 0 Q.c=0 := by simp [det]
      simp [hd,q]
      omega
    · by_cases hd : det F v Q.c=0
      · rw [if_pos hd,if_neg hv,add_zero]
        have hh := arbitrary_nonzero_count F (eval F Q) v hv
        change _≤q^2 at hh
        omega
      · rw [if_neg hd,if_neg hv,add_zero,add_zero]
        exact (nonexception_count F Q v h2 hd).le
  have he := Finset.sum_le_sum (fun h (_:h∈Finset.univ)=>hpoint h)
  have hsum1 : (∑ h : V F,if det F h Q.c=0 then q^2-q else 0)=(q^2-q)*q := by
    have h := det_zero_count F Q.c hc
    calc _=∑ h : V F,(q^2-q)*(if det F h Q.c=0 then 1 else 0) := by
          apply Finset.sum_congr rfl;intro h _;split_ifs <;> simp
      _=_:=by rw [←Finset.mul_sum,h]
  have hsum2 : (∑ h : V F,if h=0 then q^3-q^2 else 0)=q^3-q^2 := by simp
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib,hsum1,hsum2] at he
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_prod,nsmul_eq_mul] at he
  change _≤3*q^3-2*q^2
  change _≤q*q*q+(q^2-q)*q+(q^3-q^2) at he
  have heq : q*q*q+(q^2-q)*q+(q^3-q^2)=3*q^3-2*q^2 := by
    rw [Nat.sub_mul,show q^2*q=q^3 by ring,show q*q=q^2 by ring,show q^2*q=q^3 by ring]
    omega
  rwa [heq] at he

theorem polar_image_strict (Q : Quad F) (h2 : (2:F)=0) (hc : Q.c≠0) (hq4 : 4≤Fintype.card F) :
    (Fintype.card F)^2*(Fintype.card F+2)<4*(K F (eval F Q)).card := by
  let q := Fintype.card F
  let k := (K F (eval F Q)).card
  have h := (K_cauchy F (eval F Q)).trans (Nat.mul_le_mul_left k (polar_count_bound F Q h2 hc))
  have hsub : 2*q^2≤3*q^3 := by nlinarith
  have hq4' : (4:ℚ)≤q := by exact_mod_cast hq4
  have hk : (q:ℚ)^6≤(k:ℚ)*(3*(q:ℚ)^3-2*(q:ℚ)^2) := by
    have hnat : q^6≤k*(3*q^3-2*q^2) := h
    have hh : (↑(q^6):ℚ)≤((k*(3*q^3-2*q^2):ℕ):ℚ) := by exact_mod_cast hnat
    simp only [Nat.cast_pow,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_sub hsub] at hh
    exact hh
  by_contra! hn
  have hn' : (4:ℚ)*k≤(q:ℚ)^2*((q:ℚ)+2) := by exact_mod_cast hn
  have hN : 0≤3*(q:ℚ)^3-2*(q:ℚ)^2 := by
    nlinarith [mul_nonneg (sq_nonneg (q:ℚ)) (show 0≤3*(q:ℚ)-2 by linarith)]
  have hm := mul_le_mul_of_nonneg_right hn' hN
  have hp : 0<(q:ℚ)^4*((q:ℚ)-2)^2 := mul_pos (pow_pos (by linarith) _) (sq_pos_of_pos (by linarith))
  nlinarith

end Quadratic

#print axioms Quadratic.Quad
#print axioms Quadratic.eval
#print axioms Quadratic.homogeneous
#print axioms Quadratic.linear
#print axioms Quadratic.Bform
#print axioms Quadratic.polar_identity
#print axioms Quadratic.polar_char_two
#print axioms Quadratic.det_polar_char_two
#print axioms Quadratic.nonexception_count
#print axioms Quadratic.arbitrary_nonzero_count
#print axioms Quadratic.zero_count
#print axioms Quadratic.polar_count_bound
#print axioms Quadratic.polar_image_strict
