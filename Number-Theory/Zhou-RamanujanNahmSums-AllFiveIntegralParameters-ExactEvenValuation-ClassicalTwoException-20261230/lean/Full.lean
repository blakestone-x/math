import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic
namespace ZhouDifferences
section
variable {R : Type*} [CommRing R]

def delta (f : ℕ → R) (m : ℕ) := f (m+1)-f m

def iter : ℕ → (ℕ → R) → ℕ → R
  | 0,f => f
  | n+1,f => iter n (delta f)

theorem iter_succ (n : ℕ) (f : ℕ → R) : iter (n+1) f = delta (iter n f) := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    change iter (n+1) (delta f) = delta (iter n (delta f))
    exact ih _

theorem iter_add (n : ℕ) (f g : ℕ → R) : iter n (fun m => f m+g m) =
    fun m => iter n f m+iter n g m := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    change iter n (delta (fun m => f m+g m)) = fun m => iter n (delta f) m+iter n (delta g) m
    have he : delta (fun m => f m+g m) = fun m => delta f m+delta g m := by
      funext m
      unfold delta
      ring
    rw [he,ih]

theorem iter_scale (n : ℕ) (c : R) (f : ℕ → R) :
    iter n (fun m => c*f m) = fun m => c*iter n f m := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    change iter n (delta (fun m => c*f m)) = fun m => c*iter n (delta f) m
    have he : delta (fun m => c*f m) = fun m => c*delta f m := by
      funext m
      unfold delta
      ring
    rw [he,ih]

theorem iter_sub (n : ℕ) (f g : ℕ → R) : iter n (fun m => f m-g m) =
    fun m => iter n f m-iter n g m := by
  have he : (fun m => f m-g m) = fun m => f m+(-1)*g m := by funext m; ring
  rw [he,iter_add,iter_scale]
  funext m
  ring

theorem iter_shift (n s : ℕ) (f : ℕ → R) :
    iter n (fun m => f (m+s)) = fun m => iter n f (m+s) := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    change iter n (delta (fun m => f (m+s))) = fun m => iter n (delta f) (m+s)
    have he : delta (fun m => f (m+s)) = fun m => delta f (m+s) := by
      funext m
      simp [delta,Nat.add_right_comm]
    rw [he,ih]

theorem delta_product (f g : ℕ → R) :
    delta (fun m => f m*g m) = fun m => delta f m*g (m+1)+f m*delta g m := by
  funext m
  unfold delta
  ring

theorem iter_product_dvd (n : ℕ) (f g : ℕ → R) (d : R)
    (h : ∀ k ≤ n, ∀ i j, d ∣ iter k f i * iter (n-k) g j) :
    ∀ m, d ∣ iter n (fun m => f m*g m) m := by
  induction n generalizing f g with
  | zero =>
    intro m
    simpa [iter] using h 0 (by simp) m m
  | succ n ih =>
    intro m
    change d ∣ iter n (delta (fun m => f m*g m)) m
    rw [delta_product,iter_add]
    apply dvd_add
    · apply ih
      intro k hk i j
      change d ∣ iter (k+1) f i * iter (n-k) (fun m => g (m+1)) j
      rw [iter_shift]
      have he : n+1-(k+1)=n-k := by omega
      exact he ▸ h (k+1) (by omega) i (j+1)
    · apply ih
      intro k hk i j
      change d ∣ iter k f i * iter (n-k+1) g j
      have he : n+1-k=n-k+1 := by omega
      exact he ▸ h k (by omega) i j

def geom (e r : R) (m : ℕ) := e*r^m

theorem delta_geom (e r : R) :
    delta (geom e r) = fun m => (r-1)*geom e r m := by
  funext m
  simp [delta,geom,pow_succ]
  ring

theorem iter_geom (e r : R) (n : ℕ) :
    iter n (geom e r) = fun m => (r-1)^n*geom e r m := by
  induction n with
  | zero => simp [iter]
  | succ n ih =>
    change iter n (delta (geom e r)) = _
    rw [delta_geom,iter_scale,ih]
    funext m
    rw [pow_succ]
    ring

theorem iter_geom_sub_one (e r : R) (n : ℕ) :
    iter (n+1) (fun m => geom e r m-1) =
      fun m => (r-1)^(n+1)*geom e r m := by
  change iter n (delta (fun m => geom e r m-1)) = _
  have he : delta (fun m => geom e r m-1) = delta (geom e r) := by
    funext m
    unfold delta
    ring
  rw [he]
  exact iter_geom e r (n+1)

theorem geom_zero_dvd (pi e r : R) (he : pi^2 ∣ e-1) (hr : pi^2 ∣ r-1) (m : ℕ) :
    pi^2 ∣ geom e r m-1 := by
  induction m with
  | zero => simpa [geom] using he
  | succ m ih =>
    have hmul := dvd_mul_of_dvd_right hr (geom e r m)
    have heq : geom e r (m+1)-1 = geom e r m*(r-1)+(geom e r m-1) := by
      simp [geom,pow_succ]
      ring
    rw [heq]
    exact dvd_add hmul ih

theorem geom_pos_dvd (pi e r : R) (hr : pi^2 ∣ r-1) (k m : ℕ) :
    pi^(2*(k+1)) ∣ iter (k+1) (fun m => geom e r m-1) m := by
  rw [iter_geom_sub_one,pow_mul]
  exact dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd hr _) _

/-- The numerator ceil(2(h-1)/3), truncated at zero. -/
def alpha (h : ℕ) : ℕ := (2*(h-1)+2)/3

theorem alpha_step (n : ℕ) : alpha (n+2) ≤ 1+alpha (n+1) := by
  unfold alpha
  omega

theorem alpha_two (n : ℕ) : alpha (n+2) ≤ 2+alpha n := by
  unfold alpha
  omega

theorem alpha_product (n k : ℕ) (hk : k ≤ n) (hk1 : 0 < k) :
    alpha (n+2) ≤ 2*k+alpha (n-k) := by
  unfold alpha
  omega

theorem dvd_power_mono (pi : R) {a b : ℕ} (h : a ≤ b) {x : R}
    (hx : pi^b ∣ x) : pi^a ∣ x :=
  (pow_dvd_pow pi h).trans hx

theorem iter_recurrence (pi q c Q e r : R) (U : ℕ → R)
    (h1 : c+1=pi*q) (h2 : c*Q+2=pi*q)
    (hr : ∀ m, U (m+2)=c*geom e r m*(U m-Q*U (m+1))) :
    iter 2 U = fun m => -(pi*q)*delta U m + c*(geom e r m-1)*(U m-Q*U (m+1)) := by
  funext m
  change delta (delta U) m = _
  unfold delta
  rw [hr m]
  have h1' := congrArg (fun x : R => x*U m) h1
  have h2' := congrArg (fun x : R => x*U (m+1)) h2
  linear_combination h1' - h2'

theorem finite_difference_divisibility (pi q c Q e r : R) (U : ℕ → R)
    (he : pi^2 ∣ e-1) (hr : pi^2 ∣ r-1)
    (h1 : c+1=pi*q) (h2 : c*Q+2=pi*q)
    (hU : ∀ m, U (m+2)=c*geom e r m*(U m-Q*U (m+1))) :
    ∀ h m, pi^(alpha h) ∣ iter h U m := by
  intro h
  induction h using Nat.strong_induction_on with
  | h h ih =>
    rcases h with _|h
    · intro m
      simp [alpha]
    rcases h with _|n
    · intro m
      simp [alpha]
    · intro m
      have heq : iter (n+1+1) U = iter n (iter 2 U) := rfl
      rw [heq,iter_recurrence pi q c Q e r U h1 h2 hU,iter_add,iter_scale]
      have heq2 : iter n (fun m => c*(geom e r m-1)*(U m-Q*U (m+1))) =
          fun m => c*iter n (fun m => (geom e r m-1)*(U m-Q*U (m+1))) m := by
        have h : (fun m => c*(geom e r m-1)*(U m-Q*U (m+1))) =
            fun m => c*((geom e r m-1)*(U m-Q*U (m+1))) := by funext m; ring
        rw [h,iter_scale]
      rw [heq2]
      apply dvd_add
      · have hsmall := ih (n+1) (by omega) m
        have hprod : pi^(1+alpha (n+1)) ∣ -(pi*q)*iter n (delta U) m := by
          rw [pow_add,pow_one]
          exact mul_dvd_mul (show pi ∣ -(pi*q) from ⟨-q,by ring⟩) hsmall
        exact dvd_power_mono pi (alpha_step n) hprod
      · apply dvd_mul_of_dvd_right
        apply iter_product_dvd
        intro k hk i j
        rw [iter_sub (n-k) U (fun m => Q*U (m+1)),iter_scale,iter_shift]
        have hU0 := ih (n-k) (by omega) j
        have hU1 := ih (n-k) (by omega) (j+1)
        have hrest : pi^(alpha (n-k)) ∣
            iter (n-k) U j-Q*iter (n-k) U (j+1) :=
          dvd_sub hU0 (dvd_mul_of_dvd_right hU1 _)
        cases k with
        | zero =>
          simp only [iter,Nat.sub_zero] at *
          have hh := mul_dvd_mul (geom_zero_dvd pi e r he hr i) hrest
          rw [← pow_add] at hh
          exact dvd_power_mono pi (alpha_two n) hh
        | succ k =>
          have hh := mul_dvd_mul (geom_pos_dvd pi e r hr k i) hrest
          rw [← pow_add] at hh
          exact dvd_power_mono pi (alpha_product n (k+1) hk (by omega)) hh


end

/-- Legendre's ramified exponent is strictly below the finite-difference exponent. -/
theorem factorial_gap (h : ℕ) (hh : 2 ≤ h) :
    2*(Nat.factorial h).factorization 5 < alpha h := by
  have hp : Nat.Prime 5 := by decide
  have he := Nat.sub_one_mul_factorization_factorial (n := h) hp
  have hsum : (Nat.digits 5 h).sum ≠ 0 := by
    intro hz
    have hzero (L : List ℕ) (hL : L.sum=0) : Nat.ofDigits 5 L = 0 := by
      induction L with
      | nil => rfl
      | cons a L ih =>
        simp only [List.sum_cons] at hL
        have ha : a=0 := by omega
        have hL0 : L.sum=0 := by omega
        simp [Nat.ofDigits,ha,ih hL0]
    have h0 := hzero (Nat.digits 5 h) hz
    rw [Nat.ofDigits_digits] at h0
    omega
  norm_num at he
  unfold alpha
  omega

section Poly
open Polynomial
abbrev F5 := ZMod 5
local instance : Fact (Nat.Prime 5) := ⟨by decide⟩

noncomputable def T : ℕ → F5[X]
  | 0 => X
  | n+1 => (C 4-X^2)*derivative (T n)

theorem T1 : T 1 = C 4-X^2 := by simp [T]

theorem five_zero_poly : (5 : F5[X]) = 0 := by
  rw [← C_ofNat,show (5 : F5)=0 by decide,C_0]

theorem T2 : T 2 = C 2*X+C 2*X^3 := by
  rw [show T 2=(C 4-X^2)*derivative (T 1) from rfl,T1]
  simp
  simp only [C_ofNat]
  linear_combination (-2*X)*five_zero_poly

theorem T3 : T 3 = C 3+C 2*X^2+C 4*X^4 := by
  rw [show T 3=(C 4-X^2)*derivative (T 2) from rfl,T2]
  simp
  simp only [C_ofNat]
  linear_combination (1+4*X^2-2*X^4)*five_zero_poly

theorem T4 : T 4 = X+C 4*X^5 := by
  rw [show T 4=(C 4-X^2)*derivative (T 3) from rfl,T3]
  simp
  simp only [C_ofNat]
  linear_combination (3*X+12*X^3-4*X^5)*five_zero_poly

theorem T5 : T 5 = T 1 := by
  rw [show T 5=(C 4-X^2)*derivative (T 4) from rfl,T4,T1]
  simp
  simp only [C_ofNat]
  linear_combination (16*X^4-4*X^6)*five_zero_poly

theorem T_odd_class (k : ℕ) : T (2*k+1) = T 1 ∨ T (2*k+1)=T 3 := by
  induction k with
  | zero => exact Or.inl rfl
  | succ k ih =>
    rw [show 2*(k+1)+1 = (2*k+1)+1+1 by omega]
    change (C 4-X^2)*derivative ((C 4-X^2)*derivative (T (2*k+1))) = T 1 ∨ _
    rcases ih with h|h
    · right
      change T (2*k+1+1+1) = T 3
      change (C 4-X^2)*derivative ((C 4-X^2)*derivative (T (2*k+1))) = T 3
      rw [h]
      rfl
    · left
      rw [h]
      exact T5

theorem T1_quotient :
    (T 1).comp (C 2-C 4*X) = X*(X-1)*(-1) := by
  rw [T1]
  simp [C_ofNat]
  linear_combination (3*X-3*X^2)*five_zero_poly

theorem T3_quotient :
    (T 3).comp (C 2-C 4*X) = X*(X-1)*(C 4*X^2+X+C 4) := by
  rw [T3]
  simp [C_ofNat]
  linear_combination (15-108*X+313*X^2-409*X^3+204*X^4)*five_zero_poly

theorem T_even_nonzero_quotient (k : ℕ) :
    ∃ P : F5[X], (T (2*k+1)).comp (C 2-C 4*X)=X*(X-1)*P ∧
      ∀ a : F5, P.eval a ≠ 0 := by
  rcases T_odd_class k with h|h
  · refine ⟨-1,?_,?_⟩
    · rw [h,T1_quotient]
    · intro a
      simp
  · refine ⟨C 4*X^2+X+C 4,?_,?_⟩
    · rw [h,T3_quotient]
    · intro a
      simp only [eval_add,eval_mul,eval_pow,eval_C,eval_X]
      have h : ∀ a : F5, 4*a^2+a+4 ≠ 0 := by decide
      exact h a

theorem quotient_unique_nonzero (k : ℕ) (P : F5[X])
    (hP : (T (2*k+1)).comp (C 2-C 4*X)=X*(X-1)*P) :
    ∀ a : F5, P.eval a ≠ 0 := by
  obtain ⟨Q,hQ,h⟩ := T_even_nonzero_quotient k
  have hX : (X : F5[X])*(X-1) ≠ 0 := mul_ne_zero X_ne_zero (sub_ne_zero.mpr (by simpa using (X_ne_C (1 : F5))))
  have hPQ : P=Q := mul_left_cancel₀ hX (hP.symm.trans hQ)
  simpa only [hPQ] using h


theorem integral_two_root_factor {R : Type*} [CommRing R] (P : R[X])
    (h0 : P.eval 0 = 0) (h1 : P.eval 1 = 0) :
    ∃ Q : R[X], P=X*(X-1)*Q := by
  obtain ⟨Q,hQ⟩ := (dvd_iff_isRoot (p := P) (a := (0 : R))).mpr h0
  simp only [C_0,sub_zero] at hQ
  have hQ1 : Q.eval 1 = 0 := by
    rw [hQ,eval_mul,eval_X,one_mul] at h1
    exact h1
  obtain ⟨C',hC⟩ := (dvd_iff_isRoot (p := Q) (a := (1 : R))).mpr hQ1
  refine ⟨C',?_⟩
  rw [hQ,hC,C_1,mul_assoc]

theorem integral_even_factor_nonzero {R : Type*} [CommRing R] (rho : R →+* F5)
    (P : R[X]) (k : ℕ) (h0 : P.eval 0 = 0) (h1 : P.eval 1 = 0)
    (hred : P.map rho = (T (2*k+1)).comp (C 2-C 4*X)) :
    ∃ Q : R[X], P=X*(X-1)*Q ∧ ∀ b : R, rho (Q.eval b) ≠ 0 := by
  obtain ⟨Q,hQ⟩ := integral_two_root_factor P h0 h1
  have hmap : (T (2*k+1)).comp (C 2-C 4*X) = X*(X-1)*(Q.map rho) := by
    rw [← hred,hQ]
    simp
  refine ⟨Q,hQ,fun b => ?_⟩
  have hnon := quotient_unique_nonzero k (Q.map rho) hmap (rho b)
  simpa [eval_map,eval₂_at_apply] using hnon

theorem integral_quotient_strict {R : Type*} [CommRing R] (rho : R →+* F5)
    (pi t d : R) (u : Rˣ) (a b : ℕ)
    (hpi : rho pi=0) (h : b<a) (ht : t=pi^b*(u : R)) (hd : pi^a ∣ d) :
    ∃ c : R, t*c=d ∧ rho c=0 := by
  obtain ⟨x,rfl⟩ := hd
  refine ⟨pi^(a-b)*(↑u⁻¹ : R)*x,?_,?_⟩
  · rw [ht]
    calc (pi^b*(u : R))*(pi^(a-b)*(↑u⁻¹ : R)*x) =
         pi^b*pi^(a-b)*((u : R)*(↑u⁻¹ : R))*x := by ring
      _ = pi^a*x := by rw [Units.mul_inv, mul_one,← pow_add,Nat.add_sub_of_le h.le]
  · simp [hpi,Nat.sub_ne_zero_of_lt h]


noncomputable def falling {R : Type*} [CommRing R] : ℕ → R[X]
  | 0 => 1
  | n+1 => falling n*(X-C (n : R))

noncomputable def newtonPoly {R : Type*} [CommRing R] (c : ℕ → R) (N : ℕ) : R[X] :=
  ∑ h ∈ Finset.range N, C (c h)*falling h

theorem falling_map {R S : Type*} [CommRing R] [CommRing S] (rho : R →+* S) (n : ℕ) :
    (falling (R := R) n).map rho = falling n := by
  induction n with
  | zero => simp [falling]
  | succ n ih => simp [falling,ih]

theorem newton_map {R S : Type*} [CommRing R] [CommRing S] (rho : R →+* S) (c : ℕ → R) (N : ℕ) :
    (newtonPoly c N).map rho = newtonPoly (rho ∘ c) N := by
  unfold newtonPoly
  change (Polynomial.mapRingHom rho) (∑ h ∈ Finset.range N, C (c h)*falling h) = _
  rw [map_sum]
  simp [falling_map]

theorem newton_linear_residue {R : Type*} [CommRing R] (rho : R →+* F5)
    (c : ℕ → R) (N : ℕ) (hN : 2≤N) (h : ∀ j, 2≤j → rho (c j)=0) :
    (newtonPoly c N).map rho = C (rho (c 0))+C (rho (c 1))*X := by
  rw [newton_map]
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le hN
  clear hN
  induction n with
  | zero => simp [newtonPoly,falling,Finset.sum_range_succ]
  | succ n ih =>
    rw [show 2+(n+1) = (2+n)+1 by omega, newtonPoly,Finset.sum_range_succ,← newtonPoly]
    rw [ih]
    simp [h (2+n) (by omega)]

/-- Construct integral Newton coefficients with all high residues zero, from the factorial unit
  decompositions and the proved ramified finite-difference exponents. -/
theorem newton_integral_coefficients {R : Type*} [CommRing R] (rho : R →+* F5)
    (pi : R) (d : ℕ → R) (hpi : rho pi=0)
    (hfac : ∀ h, 2≤h → ∃ u : Rˣ, (Nat.factorial h : R)=pi^(2*(Nat.factorial h).factorization 5)*(u : R))
    (hd : ∀ h, 2≤h → pi^(alpha h) ∣ d h) :
    ∃ c : ℕ → R, c 0=d 0 ∧ c 1=d 1 ∧
      (∀ h, (Nat.factorial h : R)*c h=d h) ∧
      (∀ h, 2≤h → rho (c h)=0) := by
  classical
  have hc (h : ℕ) (hh : 2≤h) : ∃ c : R, (Nat.factorial h : R)*c=d h ∧ rho c=0 := by
    obtain ⟨u,hu⟩ := hfac h hh
    exact integral_quotient_strict rho pi _ _ u _ _ hpi (factorial_gap h hh) hu (hd h hh)
  let c (h : ℕ) := if hh : 2≤h then Classical.choose (hc h hh) else d h
  refine ⟨c,by simp [c],by simp [c],?_,?_⟩
  · intro h
    by_cases hh : 2 ≤ h
    · simp only [c,dif_pos hh]
      exact (Classical.choose_spec (hc h hh)).1
    · have hh' : h=0 ∨ h=1 := by omega
      rcases hh' with rfl|rfl <;> simp [c]
  · intro h hh
    simp only [c,dif_pos hh]
    exact (Classical.choose_spec (hc h hh)).2

theorem newton_integral_linear {R : Type*} [CommRing R] (rho : R →+* F5)
    (pi : R) (d : ℕ → R) (hpi : rho pi=0)
    (hfac : ∀ h, 2≤h → ∃ u : Rˣ, (Nat.factorial h : R)=pi^(2*(Nat.factorial h).factorization 5)*(u : R))
    (hd : ∀ h, 2≤h → pi^(alpha h) ∣ d h) (N : ℕ) (hN : 2≤N) :
    ∃ c : ℕ → R, (∀ h, (Nat.factorial h : R)*c h=d h) ∧
      (newtonPoly c N).map rho = C (rho (d 0))+C (rho (d 1))*X := by
  obtain ⟨c,h0,h1,hfac',hred⟩ := newton_integral_coefficients rho pi d hpi hfac hd
  refine ⟨c,hfac',?_⟩
  rw [newton_linear_residue rho c N hN hred,h0,h1]


end Poly
end ZhouDifferences
#print axioms ZhouDifferences.iter_succ
#print axioms ZhouDifferences.iter_add
#print axioms ZhouDifferences.iter_scale
#print axioms ZhouDifferences.iter_sub
#print axioms ZhouDifferences.iter_shift
#print axioms ZhouDifferences.delta_product
#print axioms ZhouDifferences.iter_product_dvd
#print axioms ZhouDifferences.delta_geom
#print axioms ZhouDifferences.iter_geom
#print axioms ZhouDifferences.iter_geom_sub_one
#print axioms ZhouDifferences.geom_zero_dvd
#print axioms ZhouDifferences.geom_pos_dvd
#print axioms ZhouDifferences.alpha_step
#print axioms ZhouDifferences.alpha_two
#print axioms ZhouDifferences.alpha_product
#print axioms ZhouDifferences.dvd_power_mono
#print axioms ZhouDifferences.iter_recurrence
#print axioms ZhouDifferences.finite_difference_divisibility
#print axioms ZhouDifferences.factorial_gap
#print axioms ZhouDifferences.T1
#print axioms ZhouDifferences.T2
#print axioms ZhouDifferences.T3
#print axioms ZhouDifferences.T4
#print axioms ZhouDifferences.T5
#print axioms ZhouDifferences.five_zero_poly
#print axioms ZhouDifferences.T_odd_class
#print axioms ZhouDifferences.T1_quotient
#print axioms ZhouDifferences.T3_quotient
#print axioms ZhouDifferences.T_even_nonzero_quotient
#print axioms ZhouDifferences.quotient_unique_nonzero
#print axioms ZhouDifferences.integral_two_root_factor
#print axioms ZhouDifferences.integral_even_factor_nonzero
#print axioms ZhouDifferences.integral_quotient_strict
#print axioms ZhouDifferences.falling_map
#print axioms ZhouDifferences.newton_map
#print axioms ZhouDifferences.newton_linear_residue
#print axioms ZhouDifferences.newton_integral_coefficients
#print axioms ZhouDifferences.newton_integral_linear
