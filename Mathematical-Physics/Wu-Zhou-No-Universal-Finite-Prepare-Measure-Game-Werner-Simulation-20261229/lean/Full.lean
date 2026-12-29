import Mathlib.Tactic
open scoped BigOperators
namespace WernerSimulationFormal
variable {X Y P Q I J : Type*}
abbrev Coeff (X Y P Q : Type*) := X×Y×P×Q
abbrev Atom (X Y P Q : Type*) := Option (Coeff X Y P Q×Bool)
variable [Fintype X] [Fintype Y] [Fintype P] [Fintype Q]
def coeff (h : X→Y→P→Q→ℝ) (k : Coeff X Y P Q) : ℝ := h k.1 k.2.1 k.2.2.1 k.2.2.2
noncomputable def total (h : X→Y→P→Q→ℝ) : ℝ := ∑ k : Coeff X Y P Q, |coeff h k|
noncomputable def weight (h : X→Y→P→Q→ℝ) : Atom X Y P Q→ℝ
  | none => 1-total h
  | some (k,_) => |coeff h k|/2
def eps (b : Bool) : ℂ := if b then 1 else -1
noncomputable def sg (h : ℝ) : ℂ := if 0≤h then 1 else -1
theorem abs_sign (h : ℝ) : ((|h|:ℝ):ℂ)*sg h=(h:ℂ) := by
  by_cases hh:0≤h
  · simp [sg,hh,abs_of_nonneg hh]
  · simp [sg,hh,abs_of_neg (lt_of_not_ge hh)]
theorem weight_nonneg (h : X→Y→P→Q→ℝ) (hh : total h≤1) (a : Atom X Y P Q) :
    0≤weight h a := by
  rcases a with _|⟨k,b⟩
  · simp [weight,hh]
  · exact div_nonneg (abs_nonneg _) (by norm_num)
theorem weight_sum (h : X→Y→P→Q→ℝ) : (∑ a : Atom X Y P Q, weight h a)=1 := by
  rw [Fintype.sum_option,Fintype.sum_prod_type]
  simp only [weight,Fintype.sum_bool]
  have he : (∑ k : Coeff X Y P Q, (|coeff h k|/2+|coeff h k|/2))=total h := by
    unfold total
    apply Finset.sum_congr rfl
    intro k _
    ring
  rw [he]
  ring
variable [DecidableEq X] [DecidableEq Y]
noncomputable def alice (A : X→I→ℂ) (D : X→P→I→ℂ) (u : X) :
    Atom X Y P Q→I→ℂ
  | none => A u
  | some (k,b) => fun i => A u i + if u=k.1 then eps b*D u k.2.2.1 i else 0
noncomputable def bob (h : X→Y→P→Q→ℝ) (B : Y→J→ℂ) (E : Y→Q→J→ℂ) (v : Y) :
    Atom X Y P Q→J→ℂ
  | none => B v
  | some (k,b) => fun j => B v j + if v=k.2.1 then eps b*sg (coeff h k)*E v k.2.2.2 j else 0
theorem sign_average (h : X→Y→P→Q→ℝ) (A : X→I→ℂ) (D : X→P→I→ℂ)
    (B : Y→J→ℂ) (E : Y→Q→J→ℂ) (u : X) (v : Y) (i : I) (j : J)
    (k : Coeff X Y P Q) :
    (∑ b : Bool, (weight h (some (k,b)):ℂ)*alice A D u (some (k,b)) i*bob h B E v (some (k,b)) j) =
      ((|coeff h k|:ℝ):ℂ)*A u i*B v j +
      (if u=k.1 ∧ v=k.2.1 then (coeff h k:ℂ)*D u k.2.2.1 i*E v k.2.2.2 j else 0) := by
  rw [Fintype.sum_bool]
  by_cases hu:u=k.1 <;> by_cases hv:v=k.2.1 <;>
    simp [weight,alice,bob,eps,hu,hv] <;> ring_nf
  have hh := abs_sign (coeff h k)
  linear_combination (D k.1 k.2.2.1 i*E k.2.1 k.2.2.2 j)*hh
theorem exact_simultaneous (h : X→Y→P→Q→ℝ) (A : X→I→ℂ) (D : X→P→I→ℂ)
    (B : Y→J→ℂ) (E : Y→Q→J→ℂ) (u : X) (v : Y) (i : I) (j : J) :
    (∑ a : Atom X Y P Q, (weight h a:ℂ)*alice A D u a i*bob h B E v a j) =
      A u i*B v j+∑ p : P,∑ q : Q,(h u v p q:ℂ)*D u p i*E v q j := by
  rw [Fintype.sum_option,Fintype.sum_prod_type]
  have hstep : (∑ k : Coeff X Y P Q, ∑ b : Bool,
      (weight h (some (k,b)):ℂ)*alice A D u (some (k,b)) i*bob h B E v (some (k,b)) j) =
      ∑ k : Coeff X Y P Q, (((|coeff h k|:ℝ):ℂ)*A u i*B v j +
      (if u=k.1 ∧ v=k.2.1 then (coeff h k:ℂ)*D u k.2.2.1 i*E v k.2.2.2 j else 0)) := by
    apply Finset.sum_congr rfl
    intro k _
    exact sign_average h A D B E u v i j k
  rw [hstep,Finset.sum_add_distrib,←Finset.sum_mul,←Finset.sum_mul]
  simp only [weight,alice,bob,Complex.ofReal_sub,Complex.ofReal_one]
  have ht : (∑ k : Coeff X Y P Q, ((|coeff h k|:ℝ):ℂ)) = (total h:ℂ) := by
    unfold total
    push_cast
    rfl
  rw [ht]
  have hs : (∑ k : Coeff X Y P Q, if u=k.1 ∧ v=k.2.1 then (coeff h k:ℂ)*D u k.2.2.1 i*E v k.2.2.2 j else 0) =
      ∑ p : P,∑ q : Q,(h u v p q:ℂ)*D u p i*E v q j := by
    simp only [Fintype.sum_prod_type,coeff]
    have hs1 : ∀ x : X, (∑ y : Y,∑ p : P,∑ q : Q, if u=x ∧ v=y then (h x y p q:ℂ)*D u p i*E v q j else 0)=
        if u=x then ∑ y : Y,∑ p : P,∑ q : Q, if v=y then (h x y p q:ℂ)*D u p i*E v q j else 0 else 0 := by
      intro x
      by_cases hx:u=x <;> simp [hx]
    simp only [hs1,Finset.sum_ite_eq,Finset.mem_univ,if_true]
    have hs2 : ∀ y : Y, (∑ p : P,∑ q : Q, if v=y then (h u y p q:ℂ)*D u p i*E v q j else 0)=
        if v=y then ∑ p : P,∑ q : Q,(h u y p q:ℂ)*D u p i*E v q j else 0 := by
      intro y
      by_cases hy:v=y <;> simp [hy]
    simp only [hs2,Finset.sum_ite_eq,Finset.mem_univ,if_true]
  rw [hs]
  ring
def density {N : Type*} [Fintype N] (M : N×N→ℂ) : Prop :=
  (∀ i j, star (M (i,j))=M (j,i)) ∧
  ((∑ i,M (i,i))=1) ∧
  (∀ v : N→ℂ, 0≤(∑ i,∑ j,star (v i)*M (i,j)*v j).re)
omit [Fintype X] [Fintype Y] [Fintype P] [Fintype Q] [DecidableEq Y] in
theorem alice_density {N : Type*} [Fintype N] (A : X→N×N→ℂ) (D : X→P→N×N→ℂ)
    (hA : ∀ u,density (A u)) (hplus : ∀ u p,density (fun i => A u i+D u p i))
    (hminus : ∀ u p,density (fun i => A u i-D u p i)) (u : X) (a : Atom X Y P Q) :
    density (alice A D u a) := by
  rcases a with _|⟨k,b⟩
  · exact hA u
  · by_cases hu:u=k.1
    · cases b
      · simpa [alice,eps,hu,sub_eq_add_neg] using hminus u k.2.2.1
      · simpa [alice,eps,hu] using hplus u k.2.2.1
    · simpa [alice,hu] using hA u
omit [Fintype X] [Fintype Y] [Fintype P] [Fintype Q] [DecidableEq X] in
theorem bob_density {N : Type*} [Fintype N] (h : X→Y→P→Q→ℝ) (B : Y→N×N→ℂ) (E : Y→Q→N×N→ℂ)
    (hB : ∀ v,density (B v)) (hplus : ∀ v q,density (fun i => B v i+E v q i))
    (hminus : ∀ v q,density (fun i => B v i-E v q i)) (v : Y) (a : Atom X Y P Q) :
    density (bob h B E v a) := by
  rcases a with _|⟨k,b⟩
  · exact hB v
  · by_cases hv:v=k.2.1
    · by_cases hk:0≤coeff h k <;> cases b
      · simpa [bob,eps,sg,hv,hk,sub_eq_add_neg] using hminus v k.2.2.2
      · simpa [bob,eps,sg,hv,hk] using hplus v k.2.2.2
      · simpa [bob,eps,sg,hv,hk] using hplus v k.2.2.2
      · simpa [bob,eps,sg,hv,hk,sub_eq_add_neg] using hminus v k.2.2.2
    · simpa [bob,hv] using hB v
theorem actual_matrix_simulation {N M : Type*} [Fintype N] [Fintype M]
    (h : X→Y→P→Q→ℝ) (ht : total h≤1)
    (A : X→N×N→ℂ) (D : X→P→N×N→ℂ)
    (B : Y→M×M→ℂ) (E : Y→Q→M×M→ℂ)
    (hA : ∀ u,density (A u)) (hAp : ∀ u p,density (fun i => A u i+D u p i))
    (hAm : ∀ u p,density (fun i => A u i-D u p i))
    (hB : ∀ v,density (B v)) (hBp : ∀ v q,density (fun j => B v j+E v q j))
    (hBm : ∀ v q,density (fun j => B v j-E v q j)) :
    ∃ (w : Atom X Y P Q→ℝ) (a : X→Atom X Y P Q→N×N→ℂ) (b : Y→Atom X Y P Q→M×M→ℂ),
      (∀ l,0≤w l) ∧ (∑ l,w l=1) ∧ (∀ u l,density (a u l)) ∧ (∀ v l,density (b v l)) ∧
      ∀ u v i j, (∑ l,(w l:ℂ)*a u l i*b v l j)=
        A u i*B v j+∑ p:P,∑ q:Q,(h u v p q:ℂ)*D u p i*E v q j := by
  refine ⟨weight h,alice A D,bob h B E,weight_nonneg h ht,weight_sum h,?_,?_,?_⟩
  · exact alice_density A D hA hAp hAm
  · exact bob_density h B E hB hBp hBm
  · exact exact_simultaneous h A D B E
noncomputable def quadratic {N : Type*} [Fintype N] (M : N×N→ℂ) (v : N→ℂ) : ℂ :=
  ∑ i,∑ j,star (v i)*M (i,j)*v j
theorem quadratic_add {N : Type*} [Fintype N] (A D : N×N→ℂ) (v : N→ℂ) :
    quadratic (fun i => A i+D i) v=quadratic A v+quadratic D v := by
  simp only [quadratic,mul_add,add_mul,Finset.sum_add_distrib]
theorem quadratic_sub {N : Type*} [Fintype N] (A D : N×N→ℂ) (v : N→ℂ) :
    quadratic (fun i => A i-D i) v=quadratic A v-quadratic D v := by
  simp only [quadratic,mul_sub,sub_mul,Finset.sum_sub_distrib]
theorem density_perturbations {N : Type*} [Fintype N] (A D : N×N→ℂ)
    (hA : density A) (hD : ∀ i j,star (D (i,j))=D (j,i))
    (htrace : (∑ i,D (i,i))=0)
    (hbound : ∀ v, |(quadratic D v).re|≤(quadratic A v).re) :
    density (fun i => A i+D i) ∧ density (fun i => A i-D i) := by
  rcases hA with ⟨hAh,hAt,hAp⟩
  constructor
  · refine ⟨?_,?_,?_⟩
    · intro i j
      simp [hAh,hD]
    · rw [Finset.sum_add_distrib,hAt,htrace,add_zero]
    · intro v
      change 0≤(quadratic (fun i => A i+D i) v).re
      rw [quadratic_add,Complex.add_re]
      have h := (abs_le.mp (hbound v)).1
      linarith
  · refine ⟨?_,?_,?_⟩
    · intro i j
      simp [hAh,hD]
    · rw [Finset.sum_sub_distrib,hAt,htrace,sub_zero]
    · intro v
      change 0≤(quadratic (fun i => A i-D i) v).re
      rw [quadratic_sub,Complex.sub_re]
      have h := (abs_le.mp (hbound v)).2
      linarith
theorem whitened_norm_bound (t d : ℝ) (ht : 0≤t) (ht1 : t≤1/4) (hd : 5≤d) :
    t*(1+1/d)/(1-t/d)≤2*t := by
  have hd0 : 0<d := by linarith
  have h1 : t/d≤(1:ℝ)/20 := by
    apply (div_le_iff₀ hd0).mpr
    linarith
  have h2 : 1/d≤(1:ℝ)/5 := by
    apply (div_le_iff₀ hd0).mpr
    linarith
  have h3 : 0<1-t/d := by linarith
  apply (div_le_iff₀ h3).mpr
  nlinarith [mul_nonneg ht (show 0≤(1:ℝ)/20-t/d by linarith),mul_nonneg ht (show 0≤(1:ℝ)/5-1/d by linarith)]
theorem distance_lower_t (t d : ℝ) (ht : 0<t) (ht1 : t≤1/4) (hd : 2≤t*d) (_hd0 : 0<d) :
    t/4≤(t*d-1)/(2*(d-t)) := by
  have hdt : d>t := by nlinarith
  apply (le_div_iff₀ (by linarith : 0<2*(d-t))).mpr
  nlinarith [sq_nonneg t]
theorem coefficient_l1_bound {K : Type*} [Fintype K] (h : K→ℝ) (m t : ℝ)
    (hm : 0≤m) (ht : 0≤t) (hcard : (Fintype.card K:ℝ)≤m^4)
    (hsq : (∑ k,h k^2)≤4*t^2*m^2) :
    (∑ k,|h k|)≤2*t*m^3 := by
  have hc := Real.sum_mul_le_sqrt_mul_sqrt Finset.univ (fun _ : K => (1:ℝ)) (fun k => |h k|)
  simp only [one_mul,one_pow,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,mul_one,sq_abs] at hc
  have ha : √(Fintype.card K:ℝ)≤m^2 := by
    have h0 := Real.sqrt_le_sqrt hcard
    have h1 : √(m^4)=m^2 := by
      rw [show m^4=(m^2)^2 by ring,Real.sqrt_sq (sq_nonneg m)]
    rwa [h1] at h0
  have hb : √(∑ k,h k^2)≤2*t*m := by
    have h0 := Real.sqrt_le_sqrt hsq
    have h1 : √(4*t^2*m^2)=2*t*m := by
      rw [show 4*t^2*m^2=(2*t*m)^2 by ring,Real.sqrt_sq (by positivity)]
    rwa [h1] at h0
  calc
    _ ≤ √(Fintype.card K:ℝ)*√(∑ k,h k^2) := hc
    _ ≤ m^2*(2*t*m) := mul_le_mul ha hb (Real.sqrt_nonneg _) (sq_nonneg m)
    _ = _ := by ring
omit [DecidableEq X] [DecidableEq Y] in
theorem total_half_bound (h : X→Y→P→Q→ℝ) (m t : ℝ)
    (hpair : ∀ x y,(∑ p:P,∑ q:Q,|h x y p q|)≤2*t*m^3)
    (hbudget : 2*t*m^3*(Fintype.card X:ℝ)*(Fintype.card Y:ℝ)≤1/2) :
    total h≤1/2 := by
  unfold total
  simp only [Fintype.sum_prod_type,coeff]
  calc
    _ ≤ ∑ x:X,∑ _y:Y,2*t*m^3 := by
      apply Finset.sum_le_sum
      intro x _
      apply Finset.sum_le_sum
      intro y _
      exact hpair x y
    _ ≤ 1/2 := by
      simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
      convert hbudget using 1
      ring
#print axioms weight_nonneg
#print axioms weight_sum
#print axioms sign_average
#print axioms exact_simultaneous
#print axioms abs_sign
#print axioms alice_density
#print axioms bob_density
#print axioms actual_matrix_simulation
#print axioms quadratic_add
#print axioms quadratic_sub
#print axioms density_perturbations
#print axioms whitened_norm_bound
#print axioms distance_lower_t
#print axioms coefficient_l1_bound
#print axioms total_half_bound
end WernerSimulationFormal
