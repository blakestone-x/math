import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Algebra.Polynomial.Degree.TrailingDegree
import Mathlib.Algebra.Polynomial.Degree.SmallDegree
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.BigOperators.Associated

namespace FlagDenominator
open scoped Polynomial
open Finset
noncomputable section
variable {K σ : Type*} [CommRing K] [IsDomain K]

def fiber (m : σ →₀ ℕ) (P : (MvPolynomial σ K)[X]) : K[X] :=
  P.sum fun n c => Polynomial.monomial n (MvPolynomial.coeff m c)

omit [IsDomain K] in
theorem coeff_fiber (m : σ →₀ ℕ) (P : (MvPolynomial σ K)[X]) (n : ℕ) :
    (fiber m P).coeff n = MvPolynomial.coeff m (P.coeff n) := by
  classical
  rw [fiber, Polynomial.coeff_sum, Polynomial.sum_def]
  simp only [Polynomial.coeff_monomial]
  rw [Finset.sum_eq_single n]
  · simp
  · intro b hb hne
    simp [hne]
  · intro hn
    simp [show P.coeff n = 0 from by simpa [Polynomial.mem_support_iff] using hn]

omit [IsDomain K] in
theorem fiber_mul_parallel (m : σ →₀ ℕ) (M : K[X]) (P : (MvPolynomial σ K)[X]) :
    fiber m (M.map (MvPolynomial.C : K →+* MvPolynomial σ K) * P) = M * fiber m P := by
  ext n
  rw [coeff_fiber, Polynomial.coeff_mul, MvPolynomial.coeff_sum, Polynomial.coeff_mul]
  simp only [Polynomial.coeff_map, MvPolynomial.coeff_C_mul, coeff_fiber]

def split (P : MvPolynomial (Option σ) K) := MvPolynomial.optionEquivLeft K σ P
def order (P : MvPolynomial (Option σ) K) : ℕ := (split P).natTrailingDegree
def firstCoeff (P : MvPolynomial (Option σ) K) : MvPolynomial σ K :=
  (split P).coeff (order P)

omit [IsDomain K] in
theorem split_ne_zero {P : MvPolynomial (Option σ) K} (h : P ≠ 0) :
    split P ≠ 0 := by
  intro he
  apply h
  exact (MvPolynomial.optionEquivLeft K σ).injective (by simpa [split] using he)

omit [IsDomain K] in
theorem first_nonzero {P : MvPolynomial (Option σ) K} (h : P ≠ 0) :
    firstCoeff P ≠ 0 := Polynomial.coeff_natTrailingDegree_ne_zero.mpr (split_ne_zero h)

theorem order_mul_left_const {A P : MvPolynomial (Option σ) K}
    (ha : (split A).coeff 0 ≠ 0) (hp : P ≠ 0) :
    order (A*P) = order P := by
  have ha' : split A ≠ 0 := by
    intro he
    exact ha (by simp [he])
  have hz : (split A).natTrailingDegree = 0 := Polynomial.natTrailingDegree_eq_zero.mpr (Or.inr ha)
  simp only [order,split,map_mul]
  change (split A * split P).natTrailingDegree = (split P).natTrailingDegree
  rw [Polynomial.natTrailingDegree_mul ha' (split_ne_zero hp),hz,zero_add]

theorem firstCoeff_mul_left_const {A P : MvPolynomial (Option σ) K}
    (ha : (split A).coeff 0 ≠ 0) (hp : P ≠ 0) :
    firstCoeff (A*P) = (split A).coeff 0 * firstCoeff P := by
  have hz : (split A).natTrailingDegree = 0 := Polynomial.natTrailingDegree_eq_zero.mpr (Or.inr ha)
  have he := Polynomial.coeff_mul_natTrailingDegree_add_natTrailingDegree
    (p := split A) (q := split P)
  rw [hz,zero_add] at he
  rw [Polynomial.trailingCoeff_eq_coeff_zero ha] at he
  unfold firstCoeff
  rw [order_mul_left_const ha hp]
  simpa only [split,order,map_mul,Polynomial.trailingCoeff] using he

omit [IsDomain K] in
theorem order_bound_from_coeff {P : MvPolynomial (Option σ) K} {r : ℕ}
    (hp : P ≠ 0) (hzero : ∀ n < r, (split P).coeff n = 0) : r ≤ order P := by
  by_contra hc
  have hh := hzero (order P) (by omega)
  exact first_nonzero hp hh

theorem coeff_transfer {A P : MvPolynomial (Option σ) K} {r : ℕ}
    (ha : (split A).coeff 0 ≠ 0)
    (hzero : ∀ n < r, (split (A*P)).coeff n = 0) :
    (split (A*P)).coeff r = (split A).coeff 0 * (split P).coeff r := by
  by_cases hp : P = 0
  · simp [hp,split]
  have ha0 : A ≠ 0 := by
    intro he
    exact ha (by simp [he,split])
  have hlow := order_bound_from_coeff (mul_ne_zero ha0 hp) hzero
  rw [order_mul_left_const ha hp] at hlow
  rcases lt_or_eq_of_le hlow with hr | hr
  · have hq : (split (A*P)).coeff r = 0 :=
      Polynomial.coeff_eq_zero_of_lt_natTrailingDegree (by
        change r < order (A*P); rw [order_mul_left_const ha hp]; exact hr)
    rw [hq,Polynomial.coeff_eq_zero_of_lt_natTrailingDegree hr,mul_zero]
  · subst r
    exact firstCoeff_mul_left_const ha hp |> fun he => by
      simpa only [firstCoeff, order_mul_left_const ha hp] using he

theorem factor_survives {A T P : MvPolynomial (Option σ) K} {r : ℕ}
    (ha : (split A).coeff 0 ≠ 0) (hprod : P = A*T)
    (hzero : ∀ n < r, (split P).coeff n = 0) :
    (split A).coeff 0 ∣ (split P).coeff r := by
  subst P
  exact ⟨(split T).coeff r, coeff_transfer ha hzero⟩

omit [IsDomain K] in
theorem coeff_degree_bound (P : MvPolynomial (Option σ) K) (n : ℕ)
    (hn : (split P).coeff n ≠ 0) :
    ((split P).coeff n).totalDegree + n ≤ P.totalDegree := by
  have hh := Polynomial.le_natDegree_of_ne_zero hn
  change n ≤ (MvPolynomial.optionEquivLeft K σ P).natDegree at hh
  rw [MvPolynomial.natDegree_optionEquivLeft] at hh
  exact MvPolynomial.totalDegree_coeff_optionEquivLeft_add_le K σ P n
    (hh.trans (MvPolynomial.degreeOf_le_totalDegree P none))

theorem parallel_degree_loss (M : K[X]) (P Q : MvPolynomial (Option σ) K)
    (hM0 : M.coeff 0 ≠ 0) (hp : P ≠ 0)
    (hprod : split Q = M.map (MvPolynomial.C : K →+* MvPolynomial σ K) * split P) :
    M.natDegree + order Q + (firstCoeff Q).totalDegree ≤ Q.totalDegree := by
  classical
  let A : MvPolynomial (Option σ) K :=
    (MvPolynomial.optionEquivLeft K σ).symm (M.map MvPolynomial.C)
  have hsA : split A = M.map MvPolynomial.C := by simp [A,split]
  have heq : Q = A*P := by
    apply (MvPolynomial.optionEquivLeft K σ).injective
    change split Q = split (A*P)
    simp [split] at hprod hsA ⊢
    rw [hprod,hsA]
  have ha : (split A).coeff 0 ≠ 0 := by
    rw [hsA, Polynomial.coeff_map]
    intro he
    exact hM0 ((MvPolynomial.C_injective σ K) (by simpa using he))
  have hq : Q ≠ 0 := by
    rw [heq]
    apply mul_ne_zero _ hp
    intro hz
    exact ha (by simp [hz,split])
  have ho : order Q = order P := by rw [heq,order_mul_left_const ha hp]
  have hf : firstCoeff Q = MvPolynomial.C (M.coeff 0) * firstCoeff P := by
    rw [heq,firstCoeff_mul_left_const ha hp,hsA,Polynomial.coeff_map]
  have hn : (firstCoeff Q).support.Nonempty := MvPolynomial.support_nonempty.mpr (first_nonzero hq)
  obtain ⟨m,hm,hmdeg⟩ := Finset.exists_mem_eq_sup (firstCoeff Q).support hn
    (fun m => m.sum fun _ e => e)
  have hd : (firstCoeff Q).totalDegree = m.sum (fun _ e => e) := hmdeg
  have hmne := MvPolynomial.mem_support_iff.mp hm
  have hmr : MvPolynomial.coeff m (firstCoeff P) ≠ 0 := by
    rw [hf,MvPolynomial.coeff_C_mul] at hmne
    intro hz
    exact hmne (by simp [hz])
  have hfr : (fiber m (split P)).coeff (order P) ≠ 0 := by
    rw [coeff_fiber]
    exact hmr
  have hfr0 : fiber m (split P) ≠ 0 := by
    intro hz
    exact hfr (by simp [hz])
  have hM : M ≠ 0 := by
    intro hz
    exact hM0 (by simp [hz])
  have hFprod : fiber m (split Q) = M * fiber m (split P) := by
    rw [hprod,fiber_mul_parallel]
  have hF0 : fiber m (split Q) ≠ 0 := by
    rw [hFprod]; exact mul_ne_zero hM hfr0
  let n := (fiber m (split Q)).natDegree
  have hnle : M.natDegree + order Q ≤ n := by
    have hrr := Polynomial.le_natDegree_of_ne_zero hfr
    dsimp [n]
    rw [hFprod, Polynomial.natDegree_mul hM hfr0,ho]
    omega
  have hfm : MvPolynomial.coeff m ((split Q).coeff n) ≠ 0 := by
    rw [← coeff_fiber]
    change (fiber m (split Q)).coeff (fiber m (split Q)).natDegree ≠ 0
    rw [Polynomial.coeff_natDegree]
    exact Polynomial.leadingCoeff_ne_zero.mpr hF0
  have hcn : (split Q).coeff n ≠ 0 := by
    intro hz
    exact hfm (by simp [hz])
  have hdn := coeff_degree_bound Q n hcn
  have hd' := MvPolynomial.le_totalDegree (MvPolynomial.mem_support_iff.mpr hfm)
  rw [hd] 
  omega

section Multiplicity
variable {R ι : Type*} [CommRing R] [IsDomain R]

omit [IsDomain R] in
theorem precision_power_dvd (s : Finset ι) (h L Q : R) (a : ℕ)
    (c P : ι → R) (hprec : L*Q = ∑ v ∈ s, c v * P v)
    (hterms : ∀ v ∈ s, c v = 0 ∨ h^a ∣ P v) : h^a ∣ L*Q := by
  rw [hprec]
  apply Finset.dvd_sum
  intro v hv
  rcases hterms v hv with he|hd
  · simp [he]
  · exact dvd_mul_of_dvd_right hd _

theorem facet_power (h Q : R) (a : ℕ) (hh : h ≠ 0)
    (hd : h^(a+1) ∣ h*Q) : h^a ∣ Q := by
  obtain ⟨z,hz⟩ := hd
  refine ⟨z, mul_left_cancel₀ hh ?_⟩
  simpa only [pow_succ',mul_assoc] using hz

theorem nonfacet_power (h L Q : R) (a : ℕ) (hp : Prime h)
    (hnot : ¬h ∣ L) (hd : h^a ∣ L*Q) : h^a ∣ Q :=
  hp.pow_dvd_of_dvd_mul_left a hnot hd

theorem prime_product_power (s : Finset ι) (h : ι → R) (a : ι → ℕ) (Q : R)
    (hp : ∀ i ∈ s, Prime (h i))
    (hpair : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → ¬h i ∣ h j)
    (hd : ∀ i ∈ s, h i ^ a i ∣ Q) :
    (∏ i ∈ s, h i ^ a i) ∣ Q := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    have hp' := hp i (Finset.mem_insert_self i s)
    have hprod := ih
      (fun j hj => hp j (Finset.mem_insert_of_mem hj))
      (fun j hj k hk hne => hpair j (Finset.mem_insert_of_mem hj) k (Finset.mem_insert_of_mem hk) hne)
      (fun j hj => hd j (Finset.mem_insert_of_mem hj))
    obtain ⟨z,hz⟩ := hprod
    have hnot : ¬h i ∣ ∏ j ∈ s, h j ^ a j := hp'.not_dvd_finset_prod fun j hj hpow =>
      (hpair i (Finset.mem_insert_self i s) j (Finset.mem_insert_of_mem hj)
        (fun he => hi (he ▸ hj))) (hp'.dvd_of_dvd_pow hpow)
    have hit := hd i (Finset.mem_insert_self i s)
    rw [hz] at hit
    obtain ⟨w,hw⟩ := hp'.pow_dvd_of_dvd_mul_left (a i) hnot hit
    rw [Finset.prod_insert hi]
    refine ⟨w, ?_⟩
    rw [hz,hw]
    ac_rfl
end Multiplicity

def parallelProduct {ι : Type*} (s : Finset ι) (a b : ι → K) (e : ι → ℕ) : K[X] :=
  ∏ i ∈ s, (Polynomial.C (a i) * Polynomial.X + Polynomial.C (b i))^e i

omit [IsDomain K] in
theorem parallelProduct_constant {ι : Type*} (s : Finset ι) (a b : ι → K) (e : ι → ℕ) :
    (parallelProduct s a b e).coeff 0 = ∏ i ∈ s, b i ^ e i := by
  rw [← Polynomial.constantCoeff_apply, parallelProduct, map_prod]
  apply Finset.prod_congr rfl
  intro i hi
  rw [map_pow,map_add,map_mul]
  simp [Polynomial.constantCoeff_apply]

theorem parallelProduct_degree {ι : Type*} (s : Finset ι) (a b : ι → K) (e : ι → ℕ)
    (ha : ∀ i ∈ s, a i ≠ 0) (hb : ∀ i ∈ s, b i ≠ 0) :
    (parallelProduct s a b e).natDegree = ∑ i ∈ s, e i := by
  unfold parallelProduct
  rw [Polynomial.natDegree_prod]
  · apply Finset.sum_congr rfl
    intro i hi
    rw [Polynomial.natDegree_pow, Polynomial.natDegree_linear (ha i hi),mul_one]
  · intro i hi
    apply pow_ne_zero
    intro hz
    have hzero : (Polynomial.C (a i) * Polynomial.X + Polynomial.C (b i)).coeff 0 = 0 := by rw [hz]; simp
    exact hb i hi (by simpa [Polynomial.coeff_add,Polynomial.coeff_mul] using hzero)

theorem parallelProduct_nonzero_const {ι : Type*} (s : Finset ι) (a b : ι → K) (e : ι → ℕ)
    (hb : ∀ i ∈ s, b i ≠ 0) :
    (parallelProduct s a b e).coeff 0 ≠ 0 := by
  rw [parallelProduct_constant]
  exact Finset.prod_ne_zero_iff.mpr fun i hi => pow_ne_zero _ (hb i hi)

theorem local_flag_loss (M : K[X]) (P Q : MvPolynomial (Option σ) K)
    (c0 c1 η : ℕ) (hc0 : 1 ≤ c0) (hM0 : M.coeff 0 ≠ 0) (hp : P ≠ 0)
    (hprod : split Q = M.map (MvPolynomial.C : K →+* MvPolynomial σ K) * split P)
    (hparallel : c1 ≤ M.natDegree + η)
    (hfacet : Polynomial.X^(c0-1) ∣ split Q) :
    (firstCoeff Q).totalDegree + c0 + c1 ≤ Q.totalDegree + 1 + η := by
  have hM : M ≠ 0 := by intro hz; exact hM0 (by simp [hz])
  have hm : M.map (MvPolynomial.C : K →+* MvPolynomial σ K) ≠ 0 :=
    (Polynomial.map_eq_zero_iff (MvPolynomial.C_injective σ K)).not.mpr hM
  have hq : Q ≠ 0 := by
    intro hz
    rw [hz] at hprod
    have he : (0 : (MvPolynomial σ K)[X]) =
        M.map (MvPolynomial.C : K →+* MvPolynomial σ K) * split P := by simpa [split] using hprod
    exact mul_ne_zero hm (split_ne_zero hp) he.symm
  have hr : c0-1 ≤ order Q :=
    order_bound_from_coeff hq (Polynomial.X_pow_dvd_iff.mp hfacet)
  have hl := parallel_degree_loss M P Q hM0 hp hprod
  omega

theorem flag_accounting (d : ℕ) (active deg c0 c1 eta : ℕ → ℕ)
    (ha0 : active 0 = 0) (hd0 : deg 0 = 0)
    (ha : ∀ j < d, active (j+1) = active j + c0 j + c1 j)
    (hl : ∀ j < d, deg j + c0 j + c1 j ≤ deg (j+1) + 1 + eta j) :
    active d ≤ deg d + d + ∑ j ∈ Finset.range d, eta j := by
  have hall : ∀ n ≤ d, active n ≤ deg n + n + ∑ j ∈ Finset.range n, eta j := by
    intro n
    induction n with
    | zero => simp [ha0,hd0]
    | succ n ih =>
      intro hn
      have hnd : n < d := by omega
      have hprev := ih (by omega)
      have he := ha n hnd
      have hs := hl n hnd
      rw [Finset.sum_range_succ]
      omega
  exact hall d le_rfl

theorem flag_bound (d : ℕ) (active deg c0 c1 eta : ℕ → ℕ)
    (ha0 : active 0 = 0) (hd0 : deg 0 = 0)
    (ha : ∀ j < d, active (j+1) = active j + c0 j + c1 j)
    (hl : ∀ j < d, deg j + c0 j + c1 j ≤ deg (j+1) + 1 + eta j)
    (hη : ∀ j < d, eta j ≤ 1) :
    active d - d - (∑ j ∈ Finset.range d, eta j) ≤ deg d ∧
    active d - 2*d ≤ deg d := by
  have h := flag_accounting d active deg c0 c1 eta ha0 hd0 ha hl
  have he : (∑ j ∈ Finset.range d, eta j) ≤ d := by
    calc
      _ ≤ ∑ j ∈ Finset.range d, (1 : ℕ) :=
        Finset.sum_le_sum fun j hj => hη j (Finset.mem_range.mp hj)
      _ = d := by simp
  omega

theorem inherited_product {ι : Type*} (s : Finset ι)
    (A : ι → MvPolynomial (Option σ) K) (P : MvPolynomial (Option σ) K) (r : ℕ)
    (ha : ∀ i ∈ s, (split (A i)).coeff 0 ≠ 0)
    (hdiv : (∏ i ∈ s, A i) ∣ P)
    (hzero : ∀ n < r, (split P).coeff n = 0) :
    (∏ i ∈ s, (split (A i)).coeff 0) ∣ (split P).coeff r := by
  have hc : (split (∏ i ∈ s, A i)).coeff 0 = ∏ i ∈ s, (split (A i)).coeff 0 := by
    simp only [split, ← Polynomial.constantCoeff_apply, map_prod]
  obtain ⟨T,hT⟩ := hdiv
  have hn : (split (∏ i ∈ s, A i)).coeff 0 ≠ 0 := by
    rw [hc]
    exact Finset.prod_ne_zero_iff.mpr ha
  rw [← hc]
  exact factor_survives hn hT hzero

theorem local_flag_loss_of_factors {ι : Type*} (s : Finset ι)
    (a b : ι → K) (e : ι → ℕ) (P Q : MvPolynomial (Option σ) K)
    (c0 c1 η : ℕ) (hc0 : 1 ≤ c0) (hp : P ≠ 0)
    (ha : ∀ i ∈ s, a i ≠ 0) (hb : ∀ i ∈ s, b i ≠ 0)
    (hprod : split Q = (parallelProduct s a b e).map
      (MvPolynomial.C : K →+* MvPolynomial σ K) * split P)
    (hexp : c1 ≤ (∑ i ∈ s, e i) + η)
    (hfacet : Polynomial.X^(c0-1) ∣ split Q) :
    (firstCoeff Q).totalDegree + c0 + c1 ≤ Q.totalDegree + 1 + η := by
  apply local_flag_loss (parallelProduct s a b e) P Q c0 c1 η hc0
    (parallelProduct_nonzero_const s a b e hb) hp hprod _ hfacet
  rwa [parallelProduct_degree s a b e ha hb]

#print axioms coeff_fiber
#print axioms fiber_mul_parallel
#print axioms split_ne_zero
#print axioms first_nonzero
#print axioms order_mul_left_const
#print axioms firstCoeff_mul_left_const
#print axioms order_bound_from_coeff
#print axioms coeff_transfer
#print axioms factor_survives
#print axioms coeff_degree_bound
#print axioms parallel_degree_loss
#print axioms precision_power_dvd
#print axioms facet_power
#print axioms nonfacet_power
#print axioms prime_product_power
#print axioms parallelProduct_constant
#print axioms parallelProduct_degree
#print axioms parallelProduct_nonzero_const
#print axioms local_flag_loss
#print axioms flag_accounting
#print axioms flag_bound
#print axioms inherited_product
#print axioms local_flag_loss_of_factors
end
end FlagDenominator
