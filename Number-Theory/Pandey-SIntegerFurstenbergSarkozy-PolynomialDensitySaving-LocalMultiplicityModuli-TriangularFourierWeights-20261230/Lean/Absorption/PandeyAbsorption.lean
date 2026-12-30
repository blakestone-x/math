import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.Algebra.Polynomial.Div
import Mathlib.RingTheory.Polynomial.ScaleRoots
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Rat.Lemmas
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

open scoped BigOperators Polynomial
namespace PandeyAbsorption

-- Integral formulation of an exact finite p-adic valuation.
def ExactPower (p e : ℕ) (z : ℤ) : Prop :=
  (p:ℤ)^e∣z ∧ ¬(p:ℤ)^(e+1)∣z

theorem int_pow_dvd_iff (p e : ℕ) (z : ℤ) :
    (p:ℤ)^e∣z ↔ p^e∣z.natAbs := by
  rw [←Int.natAbs_dvd_natAbs,Int.natAbs_pow]
  simp

theorem exact_iff_factorization {p e : ℕ} (hp : p.Prime) (z : ℤ) :
    ExactPower p e z ↔ z≠0 ∧ z.natAbs.factorization p=e := by
  unfold ExactPower
  rw [int_pow_dvd_iff,int_pow_dvd_iff]
  constructor
  · intro hh
    have hz : z≠0 := by
      intro h
      subst z
      exact hh.2 (dvd_zero _)
    have hnat : z.natAbs≠0 := by simpa using hz
    rw [hp.pow_dvd_iff_le_factorization hnat,hp.pow_dvd_iff_le_factorization hnat] at hh
    exact ⟨hz,by omega⟩
  · rintro ⟨hz,he⟩
    have hnat : z.natAbs≠0 := by simpa using hz
    rw [hp.pow_dvd_iff_le_factorization hnat,hp.pow_dvd_iff_le_factorization hnat,he]
    omega

theorem exact_mul {p e f : ℕ} (hp : p.Prime) {x y : ℤ}
    (hx : ExactPower p e x) (hy : ExactPower p f y) : ExactPower p (e+f) (x*y) := by
  rw [exact_iff_factorization hp] at hx hy ⊢
  refine ⟨mul_ne_zero hx.1 hy.1,?_⟩
  rw [Int.natAbs_mul,Nat.factorization_mul (by simpa using hx.1) (by simpa using hy.1),
    Finsupp.add_apply,hx.2,hy.2]

theorem exact_pow {p e : ℕ} (hp : p.Prime) {x : ℤ} (hx : ExactPower p e x) (r : ℕ) :
    ExactPower p (r*e) (x^r) := by
  rw [exact_iff_factorization hp] at hx ⊢
  refine ⟨pow_ne_zero _ hx.1,?_⟩
  simp [Int.natAbs_pow,Nat.factorization_pow,hx.2]

theorem exact_congr {p κ e : ℕ} {a b : ℤ} (hκ : κ<e)
    (ha : ExactPower p κ a) (hab : (p:ℤ)^e∣b-a) : ExactPower p κ b := by
  have hh : (p:ℤ)^(κ+1)∣b-a := (pow_dvd_pow _ (by omega)).trans hab
  have hh' : (p:ℤ)^κ∣b-a := (pow_dvd_pow _ (by omega)).trans hab
  refine ⟨?_,?_⟩
  · have h := dvd_add hh' ha.1
    simpa using h
  · intro h
    apply ha.2
    have he := dvd_sub h hh
    simpa using he

-- The exact coefficient of order r at a nearby integer argument is
-- unchanged modulo p^(κ+1), by the Hasse-derivative evaluation identity.
theorem taylor_exact_near {p κ e r : ℕ} (H : ℤ[X]) (z x : ℤ)
    (hκ : κ<e) (hx : (p:ℤ)^e∣x-z)
    (hr : ExactPower p κ ((H.taylor z).coeff r)) :
    ExactPower p κ ((H.taylor x).coeff r) := by
  apply exact_congr hκ hr
  rw [Polynomial.taylor_coeff,Polynomial.taylor_coeff]
  exact hx.trans (Polynomial.sub_dvd_eval_sub x z (H.hasseDeriv r))

-- Finite local-root certificate: the lower coefficients vanish modulo
-- the requested target precision (as they do at an exact p-adic root).
theorem local_value_divisible {p κ e r : ℕ} (H : ℤ[X]) (z x : ℤ)
    (hκ : κ<e) (hx : (p:ℤ)^e∣x-z)
    (hlow : ∀ i<r,(p:ℤ)^(κ+r*e)∣(H.taylor z).coeff i)
    (hr : (p:ℤ)^κ∣(H.taylor z).coeff r) :
    (p:ℤ)^(κ+r*e)∣H.eval x := by
  rw [←Polynomial.taylor_eval_sub z H x,
    Polynomial.eval_eq_sum_range' (n:=(H.taylor z).natDegree+1) (by omega)]
  apply Finset.dvd_sum
  intro i hi
  by_cases hlt : i<r
  · exact dvd_mul_of_dvd_left (hlow i hlt) _
  · by_cases he : i=r
    · subst i
      rw [pow_add, Nat.mul_comm r e, pow_mul]
      exact mul_dvd_mul hr (pow_dvd_pow_of_dvd hx r)
    · have hi' : r+1 ≤ i := by omega
      have hmul := Nat.mul_le_mul_right e hi'
      rw [Nat.add_mul,Nat.one_mul] at hmul
      have hle : κ+r*e≤e*i := by rw [Nat.mul_comm e i]; omega
      have hpw : (p:ℤ)^(e*i)∣(x-z)^i := by rw [pow_mul]; exact pow_dvd_pow_of_dvd hx i
      exact dvd_mul_of_dvd_right ((pow_dvd_pow _ hle).trans hpw) _

-- Actual Taylor coefficient of the progression polynomial H(x+D*T).
noncomputable def progression (H : ℤ[X]) (x D : ℤ) : ℤ[X] :=
  (H.taylor x).comp (Polynomial.C D*Polynomial.X)

theorem progression_eval (H : ℤ[X]) (x D t : ℤ) :
    (progression H x D).eval t=H.eval (D*t+x) := by
  simp [progression,Polynomial.eval_comp,Polynomial.taylor_eval]

theorem coeff_scale (H : ℤ[X]) (D : ℤ) (r : ℕ) :
    (H.comp (Polynomial.C D*Polynomial.X)).coeff r=H.coeff r*D^r := by
  classical
  rw [Polynomial.comp_eq_sum_left,Polynomial.coeff_sum]
  simp only [Polynomial.sum,mul_pow,←Polynomial.C_pow,←mul_assoc,←Polynomial.C_mul,
    Polynomial.coeff_C_mul,Polynomial.coeff_X_pow,mul_ite,mul_zero,mul_one]
  rw [Finset.sum_ite_eq]
  by_cases h : r∈H.support
  · simp [h]
  · simp [h,Polynomial.notMem_support_iff.mp h]

theorem progression_coeff (H : ℤ[X]) (x D : ℤ) (r : ℕ) :
    (progression H x D).coeff r=(H.taylor x).coeff r*D^r := coeff_scale _ _ _

theorem progression_local_exact {p κ e r : ℕ} (hp : p.Prime) (H : ℤ[X]) (z x D : ℤ)
    (hκ : κ<e) (hx : (p:ℤ)^e∣x-z) (hD : ExactPower p e D)
    (hr : ExactPower p κ ((H.taylor z).coeff r)) :
    ExactPower p (κ+r*e) ((progression H x D).coeff r) := by
  rw [progression_coeff]
  exact exact_mul hp (taylor_exact_near H z x hκ hx hr) (exact_pow hp hD r)

theorem progression_local_values {p κ e r : ℕ} (H : ℤ[X]) (z x D : ℤ)
    (hκ : κ<e) (hx : (p:ℤ)^e∣x-z) (hD : (p:ℤ)^e∣D)
    (hlow : ∀ i<r,(p:ℤ)^(κ+r*e)∣(H.taylor z).coeff i)
    (hr : (p:ℤ)^κ∣(H.taylor z).coeff r) (t : ℤ) :
    (p:ℤ)^(κ+r*e)∣(progression H x D).eval t := by
  rw [progression_eval]
  apply local_value_divisible H z (D*t+x) hκ _ hlow hr
  rw [add_sub_assoc]
  exact dvd_add (dvd_mul_of_dvd_left hD _) hx

-- Any rational of denominator W is separated from every distinct
-- integer by at least 1/W.  Work with Mathlib's reduced rational.
theorem rational_gap_exact (lam : ℚ) (b c a : ℤ)
    (h : |(b:ℚ)*lam*(c:ℚ)-(a:ℚ)|<1/(lam.den:ℚ)) :
    b*lam.num*c=a*(lam.den:ℤ) := by
  have hd : 0<(lam.den:ℚ) := by exact_mod_cast lam.den_pos
  have he : ((b:ℚ)*(lam.num:ℚ)*(c:ℚ)-(a:ℚ)*(lam.den:ℚ))/(lam.den:ℚ) =
      (b:ℚ)*lam*(c:ℚ)-(a:ℚ) := by
    calc
      _ = (b:ℚ)*((lam.num:ℚ)/(lam.den:ℚ))*(c:ℚ)-(a:ℚ) := by field_simp
      _ = _ := by rw [Rat.num_div_den]
  rw [←he,abs_div,abs_of_pos hd] at h
  have hh := (div_lt_div_iff_of_pos_right hd).1 h
  have hi : |b*lam.num*c-a*(lam.den:ℤ)|<1 := by exact_mod_cast hh
  exact sub_eq_zero.mp (Int.abs_lt_one_iff.mp hi)

theorem rational_gap_den_dvd (lam : ℚ) (b c a : ℤ)
    (h : |(b:ℚ)*lam*(c:ℚ)-(a:ℚ)|<1/(lam.den:ℚ)) :
    lam.den∣b.natAbs*c.natAbs := by
  have he := rational_gap_exact lam b c a h
  have hd : (lam.den:ℤ)∣b*lam.num*c := ⟨a,by rw [he,mul_comm]⟩
  have hd' := Int.natAbs_dvd_natAbs.mpr hd
  have hh : lam.den∣lam.num.natAbs*(b.natAbs*c.natAbs) := by
    simpa [Int.natAbs_mul,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hd'
  exact lam.reduced.symm.dvd_of_dvd_mul_left hh

theorem rational_gap_integral (lam : ℚ) (b c a : ℤ)
    (h : |(b:ℚ)*lam*(c:ℚ)-(a:ℚ)|<1/(lam.den:ℚ)) :
    (lam.den:ℤ)∣b*c := by
  apply Int.natAbs_dvd_natAbs.mp
  simpa [Int.natAbs_mul] using rational_gap_den_dvd lam b c a h

theorem rational_absorbed (lam : ℚ) (z : ℤ) (hd : (lam.den:ℤ)∣z) :
    ∃ a : ℤ, lam*(z:ℚ)=(a:ℚ) := by
  obtain ⟨k,rfl⟩ := hd
  refine ⟨lam.num*k,?_⟩
  have hden : (lam.den:ℚ)≠0 := by exact_mod_cast lam.den_nz
  calc
    _ = ((lam.num:ℚ)/(lam.den:ℚ))*((lam.den:ℤ)*k:ℤ) := by rw [Rat.num_div_den]
    _ = _ := by push_cast; field_simp

-- Exactness holds simultaneously for every coefficient; no assumption
-- on a common approximating integer is needed.
theorem all_coefficients_exact {ι : Type*} (lam : ℚ) (b : ℤ) (C : ι→ℤ)
    (h : ∀ i,∃ a : ℤ, |(b:ℚ)*lam*(C i:ℚ)-(a:ℚ)|<1/(lam.den:ℚ)) :
    ∀ i, lam.den∣b.natAbs*(C i).natAbs := by
  intro i
  obtain ⟨a,ha⟩ := h i
  exact rational_gap_den_dvd lam b (C i) a ha

-- The denominator bound is read one prime at a time from any nonzero
-- coefficient, rather than from the leading coefficient alone.
def val (p : ℕ) (z : ℤ) : ℕ := z.natAbs.factorization p

theorem exact_val {p e : ℕ} (hp : p.Prime) {z : ℤ} (h : ExactPower p e z) :
    z≠0 ∧ val p z=e := (exact_iff_factorization hp z).1 h

theorem denominator_val_le (lam : ℚ) (b c : ℤ) (hb : b≠0) (hc : c≠0)
    (hd : lam.den∣b.natAbs*c.natAbs) (p : ℕ) :
    lam.den.factorization p≤val p b+val p c := by
  have hh := (Nat.factorization_le_iff_dvd lam.den_nz
    (mul_ne_zero (by simpa using hb) (by simpa using hc))).2 hd
  have hp := hh p
  rw [Nat.factorization_mul (by simpa using hb) (by simpa using hc),Finsupp.add_apply] at hp
  exact hp

theorem val_le_of_dvd {a b : ℕ} (ha : a≠0) (hb : b≠0) (hd : a∣b) (p : ℕ) :
    a.factorization p≤b.factorization p := ((Nat.factorization_le_iff_dvd ha hb).2 hd) p

-- Additive progression of local exponents, exactly as in the source.
def precision (κ ell j : ℕ) := κ+1+j*(ell+1)

theorem precision_step (κ ell j : ℕ) :
    precision κ ell (j+1)=precision κ ell j+ell+1 := by
  unfold precision
  rw [Nat.add_mul,Nat.one_mul]
  omega

theorem precision_mono (κ ell : ℕ) {j k : ℕ} (hjk : j≤k) :
    precision κ ell j≤precision κ ell k := by
  unfold precision
  have hh := Nat.mul_le_mul_right (ell+1) hjk
  omega

theorem nested_precision_absorbs (κ ell r j k : ℕ) (hr : 0<r) (hjk : j<k) :
    ell+κ+r*precision κ ell j≤κ+r*precision κ ell k := by
  have h1 := Nat.mul_le_mul_left r (precision_mono κ ell (Nat.succ_le_of_lt hjk))
  rw [precision_step,Nat.mul_add,Nat.mul_one,Nat.mul_add] at h1
  have h2 : ell≤r*ell := by
    have hh := Nat.mul_le_mul_right ell (show 1≤r by omega)
    simpa using hh
  omega

theorem noninverted_prime_absorbed (lam : ℚ) (b c y : ℤ)
    (hb : b≠0) (hd : lam.den∣b.natAbs*c.natAbs)
    {p κ ell r j k : ℕ} (hp : p.Prime) (hr : 0<r) (hjk : j<k)
    (hbell : val p b≤ell)
    (hC : ExactPower p (κ+r*precision κ ell j) c)
    (hy : (p:ℤ)^(κ+r*precision κ ell k)∣y) :
    (p:ℤ)^(lam.den.factorization p)∣y := by
  obtain ⟨hc,he⟩ := exact_val hp hC
  have hh := denominator_val_le lam b c hb hc hd p
  rw [he] at hh
  have hnext := nested_precision_absorbs κ ell r j k hr hjk
  exact (pow_dvd_pow _ (show lam.den.factorization p≤κ+r*precision κ ell k by omega)).trans hy

-- The inverted-prime leading term has exact valuation a+A when q is
-- squarefree at p and the progression modulus is a p-unit.
theorem inverted_leading_exact {p a A d : ℕ} (hp : p.Prime) {head q D : ℤ}
    (ha : ExactPower p a head) (hq : ExactPower p 1 q) (hD : ExactPower p 0 D) :
    ExactPower p (a+A) (head*q^A*D^d) := by
  simpa using exact_mul hp (exact_mul hp ha (exact_pow hp hq A)) (exact_pow hp hD d)

theorem inverted_prime_absorbed (lam : ℚ) (b c y : ℤ) (hb : b≠0)
    (hd : lam.den∣b.natAbs*c.natAbs) {p a A A' d U : ℕ} (hp : p.Prime)
    (hC : ExactPower p (a+A) c) (hu : val p b+a≤d*U)
    (hstep : A+d*U≤A') (hy : (p:ℤ)^A'∣y) :
    (p:ℤ)^(lam.den.factorization p)∣y := by
  obtain ⟨hc,he⟩ := exact_val hp hC
  have hh := denominator_val_le lam b c hb hc hd p
  rw [he] at hh
  exact (pow_dvd_pow _ (show lam.den.factorization p≤A' by omega)).trans hy

theorem all_prime_powers_dvd {W : ℕ} (hW : W≠0) (y : ℤ)
    (h : ∀ p : ℕ,p.Prime→p∣W→(p:ℤ)^(W.factorization p)∣y) : (W:ℤ)∣y := by
  by_cases hy : y=0
  · simp [hy]
  · apply Int.natAbs_dvd_natAbs.mp
    simp only [Int.natAbs_natCast]
    apply (Nat.factorization_le_iff_dvd hW (by simpa using hy)).1
    intro p
    by_cases hp : p.Prime
    · by_cases hd : p∣W
      · exact (hp.pow_dvd_iff_le_factorization (by simpa using hy)).1
          ((int_pow_dvd_iff p _ y).1 (h p hp hd))
      · rw [(Nat.factorization_eq_zero_iff W p).2 (Or.inr (Or.inl hd))]
        exact Nat.zero_le _
    · rw [Nat.factorization_eq_zero_of_not_prime _ hp]
      exact Nat.zero_le _

-- Prime support of the reduced phase denominator is confined to the
-- integer leading coefficient, q, D, or the Weyl multiplier.
theorem denominator_prime_support (lam : ℚ) {b a q D A d p : ℕ} (hp : p.Prime)
    (h : lam.den∣b*a*q^A*D^d) (hpW : p∣lam.den) :
    p∣b ∨ p∣a ∨ p∣q ∨ p∣D := by
  rcases hp.dvd_mul.mp (hpW.trans h) with h1|h2
  · rcases hp.dvd_mul.mp h1 with h3|h4
    · rcases hp.dvd_mul.mp h3 with h5|h6
      · exact Or.inl h5
      · exact Or.inr (Or.inl h6)
    · exact Or.inr (Or.inr (Or.inl (hp.dvd_of_dvd_pow h4)))
  · exact Or.inr (Or.inr (Or.inr (hp.dvd_of_dvd_pow h2)))

-- All coefficient closeness hypotheses and finite local bounds combine
-- to absorb the rational phase exactly at a later stage.
theorem absorb_rational_all_primes {ι : Type*} (lam : ℚ) (b y : ℤ) (C : ι→ℤ) (hb : b≠0)
    (hsmall : ∀ i,∃ a : ℤ,|(b:ℚ)*lam*(C i:ℚ)-(a:ℚ)|<1/(lam.den:ℚ))
    (hlocal : ∀ p : ℕ,p.Prime→p∣lam.den→
      (∃ i κ ell r j k,0<r ∧ j<k ∧ val p b≤ell ∧
        ExactPower p (κ+r*precision κ ell j) (C i) ∧
        (p:ℤ)^(κ+r*precision κ ell k)∣y) ∨
      (∃ i a A A' d U,ExactPower p (a+A) (C i) ∧ val p b+a≤d*U ∧ A+d*U≤A' ∧
        (p:ℤ)^A'∣y)) :
    ∃ z : ℤ,lam*(y:ℚ)=(z:ℚ) := by
  apply rational_absorbed
  apply all_prime_powers_dvd lam.den_nz
  intro p hp hd
  have hh := all_coefficients_exact lam b C hsmall
  rcases hlocal p hp hd with ⟨i,κ,ell,r,j,k,hr,hjk,hb',hC,hy⟩|⟨i,a,A,A',d,U,hC,hu,hs,hy⟩
  · exact noninverted_prime_absorbed lam b (C i) y hb (hh i) hp hr hjk hb' hC hy
  · exact inverted_prime_absorbed lam b (C i) y hb (hh i) hp hC hu hs hy

-- Clearing the mesh denominator is literally Mathlib's scaleRoots.
noncomputable def cleared (H : ℤ[X]) (q : ℤ) (m A : ℕ) : ℤ[X] :=
  Polynomial.C (q^A)*(H.scaleRoots (q^m))

theorem cleared_coeff (H : ℤ[X]) (q : ℤ) (m A i : ℕ) :
    (cleared H q m A).coeff i=H.coeff i*q^(A+(H.natDegree-i)*m) := by
  rw [cleared,Polynomial.coeff_C_mul,Polynomial.coeff_scaleRoots,pow_add,Nat.mul_comm (H.natDegree-i) m,pow_mul]
  ring

theorem cleared_eval_scaled (H : ℤ[X]) (q z : ℤ) (m A : ℕ) :
    (cleared H q m A).eval (q^m*z)=q^(A+m*H.natDegree)*H.eval z := by
  rw [cleared,Polynomial.eval_mul,Polynomial.eval_C,Polynomial.scaleRoots_eval_mul,pow_add,pow_mul,mul_assoc]

theorem scale_comp_identity (H : ℤ[X]) (Q : ℤ) :
    (H.scaleRoots Q).comp (Polynomial.C Q*Polynomial.X)=Polynomial.C (Q^H.natDegree)*H := by
  ext i
  rw [coeff_scale,Polynomial.coeff_C_mul,Polynomial.coeff_scaleRoots]
  by_cases hi : i≤H.natDegree
  · rw [mul_assoc,←pow_add,Nat.sub_add_cancel hi]
    ring
  · rw [Polynomial.coeff_eq_zero_of_natDegree_lt (by omega : H.natDegree < i)]
    simp

theorem taylor_comp_scale (P : ℤ[X]) (Q z : ℤ) :
    (P.taylor (Q*z)).comp (Polynomial.C Q*Polynomial.X)=
    (P.comp (Polynomial.C Q*Polynomial.X)).taylor z := by
  simp only [Polynomial.taylor_apply,Polynomial.comp_assoc,Polynomial.add_comp,Polynomial.mul_comp,
    Polynomial.X_comp,Polynomial.C_comp,mul_add,←Polynomial.C_mul]

theorem scaled_taylor_coefficient (H : ℤ[X]) (Q z : ℤ) (i : ℕ) :
    ((H.scaleRoots Q).taylor (Q*z)).coeff i * Q^i =
      Q^H.natDegree*(H.taylor z).coeff i := by
  rw [←coeff_scale,taylor_comp_scale,scale_comp_identity,Polynomial.taylor_mul,Polynomial.taylor_C,
    Polynomial.coeff_C_mul]

-- A p-unit cannot change divisibility by any power of p.
theorem unit_mul_dvd_iff {p e : ℕ} (hp : p.Prime) {x u : ℤ} (hu : ExactPower p 0 u) :
    (p:ℤ)^e∣x*u ↔ (p:ℤ)^e∣x := by
  by_cases hx : x=0
  · simp [hx]
  obtain ⟨hun,huv⟩ := exact_val hp hu
  rw [int_pow_dvd_iff,int_pow_dvd_iff,Int.natAbs_mul,hp.pow_dvd_iff_le_factorization
      (mul_ne_zero (by simpa using hx) (by simpa using hun)),
    hp.pow_dvd_iff_le_factorization (by simpa using hx),Nat.factorization_mul (by simpa using hx) (by simpa using hun),
    Finsupp.add_apply]
  change val p u=0 at huv
  rw [show u.natAbs.factorization p=0 from huv,Nat.add_zero]

theorem unit_mul_exact_iff {p e : ℕ} (hp : p.Prime) {x u : ℤ} (hu : ExactPower p 0 u) :
    ExactPower p e (x*u) ↔ ExactPower p e x := by
  unfold ExactPower
  rw [unit_mul_dvd_iff hp hu,unit_mul_dvd_iff hp hu]

theorem unit_pow {p : ℕ} (hp : p.Prime) {Q : ℤ} (hQ : ExactPower p 0 Q) (i : ℕ) :
    ExactPower p 0 (Q^i) := by simpa using exact_pow hp hQ i

theorem scaled_taylor_dvd_iff {p e : ℕ} (hp : p.Prime) (H : ℤ[X]) (Q z : ℤ)
    (hQ : ExactPower p 0 Q) (i : ℕ) :
    (p:ℤ)^e∣((H.scaleRoots Q).taylor (Q*z)).coeff i ↔
    (p:ℤ)^e∣(H.taylor z).coeff i := by
  rw [←unit_mul_dvd_iff hp (unit_pow hp hQ i),scaled_taylor_coefficient,mul_comm,
    unit_mul_dvd_iff hp (unit_pow hp hQ H.natDegree)]

theorem scaled_taylor_exact_iff {p e : ℕ} (hp : p.Prime) (H : ℤ[X]) (Q z : ℤ)
    (hQ : ExactPower p 0 Q) (i : ℕ) :
    ExactPower p e (((H.scaleRoots Q).taylor (Q*z)).coeff i) ↔
    ExactPower p e ((H.taylor z).coeff i) := by
  unfold ExactPower
  rw [scaled_taylor_dvd_iff hp H Q z hQ i,scaled_taylor_dvd_iff hp H Q z hQ i]

theorem cleared_taylor_dvd_iff {p e : ℕ} (hp : p.Prime) (H : ℤ[X]) (q z : ℤ) (m A i : ℕ)
    (hq : ExactPower p 0 q) :
    (p:ℤ)^e∣((cleared H q m A).taylor (q^m*z)).coeff i ↔
    (p:ℤ)^e∣(H.taylor z).coeff i := by
  rw [cleared,Polynomial.taylor_mul,Polynomial.taylor_C,Polynomial.coeff_C_mul,mul_comm,
    unit_mul_dvd_iff hp (unit_pow hp hq A),scaled_taylor_dvd_iff hp H (q^m) z (unit_pow hp hq m) i]

theorem cleared_taylor_exact_iff {p e : ℕ} (hp : p.Prime) (H : ℤ[X]) (q z : ℤ) (m A i : ℕ)
    (hq : ExactPower p 0 q) :
    ExactPower p e ((cleared H q m A).taylor (q^m*z) |>.coeff i) ↔
    ExactPower p e ((H.taylor z).coeff i) := by
  unfold ExactPower
  rw [cleared_taylor_dvd_iff hp H q z m A i hq,cleared_taylor_dvd_iff hp H q z m A i hq]

-- The actual noninverted-prime progression after denominator clearing.
-- z is a finite precision integer representative of the local root;
-- the progression's start x is congruent to q^m*z modulo p^e.
theorem cleared_progression_local_exact {p κ e r : ℕ} (hp : p.Prime) (H : ℤ[X])
    (q z x D : ℤ) (m A : ℕ) (hq : ExactPower p 0 q)
    (hκ : κ<e) (hx : (p:ℤ)^e∣x-q^m*z) (hD : ExactPower p e D)
    (hr : ExactPower p κ ((H.taylor z).coeff r)) :
    ExactPower p (κ+r*e) ((progression (cleared H q m A) x D).coeff r) :=
  progression_local_exact hp _ _ _ _ hκ hx hD ((cleared_taylor_exact_iff hp H q z m A r hq).2 hr)

theorem cleared_progression_local_values {p κ e r : ℕ} (hp : p.Prime) (H : ℤ[X])
    (q z x D : ℤ) (m A : ℕ) (hq : ExactPower p 0 q)
    (hκ : κ<e) (hx : (p:ℤ)^e∣x-q^m*z) (hD : (p:ℤ)^e∣D)
    (hlow : ∀ i<r,(p:ℤ)^(κ+r*e)∣(H.taylor z).coeff i)
    (hr : (p:ℤ)^κ∣(H.taylor z).coeff r) (t : ℤ) :
    (p:ℤ)^(κ+r*e)∣(progression (cleared H q m A) x D).eval t :=
  progression_local_values _ _ _ _ hκ hx hD
    (fun i hi=>(cleared_taylor_dvd_iff hp H q z m A i hq).2 (hlow i hi))
    ((cleared_taylor_dvd_iff hp H q z m A r hq).2 hr) t

theorem cleared_progression_leading (H : ℤ[X]) (q x D : ℤ) (m A : ℕ) :
    (progression (cleared H q m A) x D).coeff H.natDegree=
      H.leadingCoeff*q^A*D^H.natDegree := by
  rw [progression_coeff,cleared,Polynomial.taylor_mul,Polynomial.taylor_C,Polynomial.coeff_C_mul]
  rw [←Polynomial.natDegree_scaleRoots H (q^m),Polynomial.coeff_taylor_natDegree,
    Polynomial.leadingCoeff_scaleRoots,Polynomial.natDegree_scaleRoots]
  ring

theorem cleared_inverted_values {p : ℕ} (H : ℤ[X]) (q x D : ℤ) (m A : ℕ) (hq : (p:ℤ)∣q) (t : ℤ) :
    (p:ℤ)^A∣(progression (cleared H q m A) x D).eval t := by
  rw [progression_eval,cleared,Polynomial.eval_mul,Polynomial.eval_C]
  exact dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd hq _) _

-- End-to-end finite arithmetic absorption for the literal cleared
-- polynomial and a later progression.  Local root representatives may
-- be chosen at any higher precision needed for the low-order residues.
theorem cleared_stage_absorption (H : ℤ[X]) (q : ℤ) (m0 A0 m1 A1 : ℕ) (x0 D0 x1 D1 : ℤ)
    (lam : ℚ) (b : ℤ) (hb : b≠0) (hd : 0<H.natDegree) (t : ℤ)
    (hsmall : ∀ i : Fin H.natDegree,∃ a : ℤ,
      |(b:ℚ)*lam*((progression (cleared H q m0 A0) x0 D0).coeff (i.val+1):ℚ)-(a:ℚ)|
        <1/(lam.den:ℚ))
    (hlocal : ∀ p : ℕ,p.Prime→p∣lam.den→
      (∃ (κ ell j k : ℕ) (i : Fin H.natDegree) (z0 z1 : ℤ), j<k ∧
        ExactPower p 0 q ∧ val p b≤ell ∧
        (p:ℤ)^(precision κ ell j)∣x0-q^m0*z0 ∧
        ExactPower p (precision κ ell j) D0 ∧
        ExactPower p κ ((H.taylor z0).coeff (i.val+1)) ∧
        (p:ℤ)^(precision κ ell k)∣x1-q^m1*z1 ∧
        (p:ℤ)^(precision κ ell k)∣D1 ∧
        (∀ l < i.val+1,(p:ℤ)^(κ+(i.val+1)*precision κ ell k)∣(H.taylor z1).coeff l) ∧
        (p:ℤ)^κ∣(H.taylor z1).coeff (i.val+1)) ∨
      (∃ a U, ExactPower p 1 q ∧ ExactPower p 0 D0 ∧
        ExactPower p a H.leadingCoeff ∧
        val p b+a≤H.natDegree*U ∧ A0+H.natDegree*U≤A1)) :
    ∃ z : ℤ,lam*(((progression (cleared H q m1 A1) x1 D1).eval t:ℤ):ℚ)=(z:ℚ) := by
  let C := fun i : Fin H.natDegree=>(progression (cleared H q m0 A0) x0 D0).coeff (i.val+1)
  let y := (progression (cleared H q m1 A1) x1 D1).eval t
  have hC := all_coefficients_exact lam b C hsmall
  apply rational_absorbed
  apply all_prime_powers_dvd lam.den_nz
  intro p hp hpW
  rcases hlocal p hp hpW with
    ⟨κ,ell,j,k,i,z0,z1,hjk,hq,hbell,hx0,hD0,hr0,hx1,hD1,hlow,hr1⟩|
    ⟨a,U,hq,hD0,ha,hu,hA⟩
  · have he0 : κ<precision κ ell j := by unfold precision; omega
    have he1 : κ<precision κ ell k := by unfold precision; omega
    have hc := cleared_progression_local_exact hp H q z0 x0 D0 m0 A0 hq he0 hx0 hD0 hr0
    have hy := cleared_progression_local_values hp H q z1 x1 D1 m1 A1 hq he1 hx1 hD1 hlow hr1 t
    exact noninverted_prime_absorbed lam b (C i) y hb (hC i) hp (by omega) hjk hbell hc hy
  · let i : Fin H.natDegree := ⟨H.natDegree-1,by omega⟩
    have hi : i.val+1=H.natDegree := by dsimp [i]; omega
    have hc : ExactPower p (a+A0) (C i) := by
      change ExactPower p (a+A0) ((progression (cleared H q m0 A0) x0 D0).coeff (i.val+1))
      rw [hi,cleared_progression_leading]
      exact inverted_leading_exact hp ha hq hD0
    have hqp : (p:ℤ)∣q := by simpa using hq.1
    have hy := cleared_inverted_values H q x1 D1 m1 A1 hqp t
    exact inverted_prime_absorbed lam b (C i) y hb (hC i) hp hc hu hA hy

-- Transfer the inverse-Weyl error from alpha to its nearby rational
-- phase before using the strict reciprocal-denominator gap.
theorem rational_error_transfer (alpha lam beta : ℚ) (b c a : ℤ) (E F : ℚ)
    (he : alpha=lam+beta)
    (h1 : |(b:ℚ)*alpha*(c:ℚ)-(a:ℚ)|≤E)
    (h2 : |(b:ℚ)*beta*(c:ℚ)|≤F)
    (hs : E+F<1/(lam.den:ℚ)) : lam.den∣b.natAbs*c.natAbs := by
  apply rational_gap_den_dvd lam b c a
  calc
    |(b:ℚ)*lam*(c:ℚ)-(a:ℚ)| =
        |((b:ℚ)*alpha*(c:ℚ)-(a:ℚ))-(b:ℚ)*beta*(c:ℚ)| := by
      rw [he]
      congr 1
      ring
    _ ≤ |(b:ℚ)*alpha*(c:ℚ)-(a:ℚ)|+|(b:ℚ)*beta*(c:ℚ)| := by
      simpa [sub_eq_add_neg,abs_neg] using abs_add_le ((b:ℚ)*alpha*(c:ℚ)-(a:ℚ)) (-(b:ℚ)*beta*(c:ℚ))
    _ ≤ E+F := add_le_add h1 h2
    _ < _ := hs

end PandeyAbsorption

#print axioms PandeyAbsorption.int_pow_dvd_iff
#print axioms PandeyAbsorption.exact_iff_factorization
#print axioms PandeyAbsorption.exact_mul
#print axioms PandeyAbsorption.exact_pow
#print axioms PandeyAbsorption.exact_congr
#print axioms PandeyAbsorption.taylor_exact_near
#print axioms PandeyAbsorption.local_value_divisible
#print axioms PandeyAbsorption.progression_eval
#print axioms PandeyAbsorption.coeff_scale
#print axioms PandeyAbsorption.progression_coeff
#print axioms PandeyAbsorption.progression_local_exact
#print axioms PandeyAbsorption.progression_local_values
#print axioms PandeyAbsorption.rational_gap_exact
#print axioms PandeyAbsorption.rational_gap_den_dvd
#print axioms PandeyAbsorption.rational_gap_integral
#print axioms PandeyAbsorption.rational_absorbed
#print axioms PandeyAbsorption.all_coefficients_exact
#print axioms PandeyAbsorption.exact_val
#print axioms PandeyAbsorption.denominator_val_le
#print axioms PandeyAbsorption.val_le_of_dvd
#print axioms PandeyAbsorption.precision_step
#print axioms PandeyAbsorption.precision_mono
#print axioms PandeyAbsorption.nested_precision_absorbs
#print axioms PandeyAbsorption.noninverted_prime_absorbed
#print axioms PandeyAbsorption.inverted_leading_exact
#print axioms PandeyAbsorption.inverted_prime_absorbed
#print axioms PandeyAbsorption.all_prime_powers_dvd
#print axioms PandeyAbsorption.denominator_prime_support
#print axioms PandeyAbsorption.absorb_rational_all_primes
#print axioms PandeyAbsorption.cleared_coeff
#print axioms PandeyAbsorption.cleared_eval_scaled
#print axioms PandeyAbsorption.scale_comp_identity
#print axioms PandeyAbsorption.taylor_comp_scale
#print axioms PandeyAbsorption.scaled_taylor_coefficient
#print axioms PandeyAbsorption.unit_mul_dvd_iff
#print axioms PandeyAbsorption.unit_mul_exact_iff
#print axioms PandeyAbsorption.unit_pow
#print axioms PandeyAbsorption.scaled_taylor_dvd_iff
#print axioms PandeyAbsorption.scaled_taylor_exact_iff
#print axioms PandeyAbsorption.cleared_taylor_dvd_iff
#print axioms PandeyAbsorption.cleared_taylor_exact_iff
#print axioms PandeyAbsorption.cleared_progression_local_exact
#print axioms PandeyAbsorption.cleared_progression_local_values
#print axioms PandeyAbsorption.cleared_progression_leading
#print axioms PandeyAbsorption.cleared_inverted_values
#print axioms PandeyAbsorption.cleared_stage_absorption
#print axioms PandeyAbsorption.rational_error_transfer
