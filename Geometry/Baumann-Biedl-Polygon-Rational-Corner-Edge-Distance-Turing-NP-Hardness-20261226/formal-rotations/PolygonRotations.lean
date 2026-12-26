import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.RingTheory.UniqueFactorizationDomain.Basic
import Mathlib.Tactic
namespace PolygonRotations
def scale (m Q : ℕ) := (4*m+4).factorial * Q
def A (m Q j : ℕ) := scale m Q * (m+j+1)
def g (m Q j : ℕ) : GaussianInt := ⟨A m Q j, 1⟩
def h (m Q j : ℕ) : GaussianInt := ⟨A m Q j, -1⟩
def N (m Q j : ℕ) := (A m Q j)^2+1
theorem norm_g (m Q j : ℕ) : (g m Q j).norm.natAbs = N m Q j := by
  have he : (g m Q j).norm = (N m Q j : ℤ) := by
    simp [g,N,Zsqrtd.norm_def,pow_two]
  rw [he, Int.natAbs_natCast]
theorem norm_h (m Q j : ℕ) : (h m Q j).norm.natAbs = N m Q j := by
  have he : (h m Q j).norm = (N m Q j : ℤ) := by
    simp [h,N,Zsqrtd.norm_def,pow_two]
  rw [he, Int.natAbs_natCast]
theorem norm_dvd {x y : GaussianInt} (hxy : x ∣ y) : x.norm.natAbs ∣ y.norm.natAbs := by
  obtain ⟨z,rfl⟩ := hxy
  rw [Zsqrtd.norm_mul,Int.natAbs_mul]
  exact dvd_mul_right _ _
theorem g_nonzero (m Q j : ℕ) : g m Q j ≠ 0 := by
  intro hz
  have := congrArg Zsqrtd.im hz
  simp [g] at this
theorem g_nonunit (m Q j : ℕ) (hQ : 0<Q) : ¬IsUnit (g m Q j) := by
  rw [← Zsqrtd.norm_eq_one_iff, norm_g]
  have hA : 0 < A m Q j := by
    unfold A scale
    positivity
  unfold N
  nlinarith
theorem prime_not_dvd_N_of_dvd_scale {m Q j p : ℕ}
    (hp : p.Prime) (hs : p ∣ scale m Q) : ¬p ∣ N m Q j := by
  have ha : p ∣ A m Q j := dvd_trans hs (dvd_mul_right _ _)
  have hp2 : p ∣ (A m Q j)^2 := dvd_trans ha (by rw [pow_two]; exact dvd_mul_right _ _)
  intro hn
  exact hp.not_dvd_one ((Nat.dvd_add_iff_right hp2).2 hn)
theorem norm_coprime (m Q j k : ℕ) (hj : j≤m) (hk : k≤m) (hjk : j<k) :
    (N m Q j).Coprime (N m Q k) := by
  by_contra hc
  obtain ⟨p,hp,hpj,hpk⟩ := Nat.Prime.not_coprime_iff_dvd.mp hc
  have hd : N m Q k = N m Q j + (scale m Q)^2*(k-j)*(2*m+j+k+2) := by
    have hk' : k = j+(k-j) := by omega
    unfold N A
    rw [show k = j+(k-j) from hk'] -- avoid recursive rw issue
    simp only [Nat.add_sub_cancel_left]
    ring
  have hpD : p ∣ (scale m Q)^2*(k-j)*(2*m+j+k+2) := by
    rw [hd] at hpk
    exact (Nat.dvd_add_iff_right hpj).2 hpk
  have hs : p ∣ scale m Q := by
    rcases hp.dvd_mul.mp hpD with hpD|hpD
    · rcases hp.dvd_mul.mp hpD with hpD|hpD
      · exact hp.dvd_of_dvd_pow hpD
      · exact dvd_trans hpD (dvd_trans (Nat.dvd_factorial (by omega) (by omega)) (dvd_mul_right _ _))
    · exact dvd_trans hpD (dvd_trans (Nat.dvd_factorial (by omega) (by omega)) (dvd_mul_right _ _))
  exact prime_not_dvd_N_of_dvd_scale hp hs hpj
theorem prime_factor_separation (m Q : ℕ) (hQ : 0<Q) (j : ℕ) (hj : j≤m) :
    ∃ p : GaussianInt, Prime p ∧ p ∣ g m Q j ∧
      (∀ k≤m, k≠j → ¬p ∣ g m Q k) ∧ (∀ k≤m, ¬p ∣ h m Q k) := by
  obtain ⟨p,hpi,hpg⟩ := WfDvdMonoid.exists_irreducible_factor (g_nonunit m Q j hQ) (g_nonzero m Q j)
  have hp : Prime p := irreducible_iff_prime.mp hpi
  have hpn : p.norm.natAbs ≠ 1 := fun he => hp.not_unit (Zsqrtd.norm_eq_one_iff.mp he)
  obtain ⟨q,hq,hqp⟩ := Nat.exists_prime_and_dvd hpn
  have hqj : q ∣ N m Q j := by
    rw [← norm_g]
    exact dvd_trans hqp (norm_dvd hpg)
  have cross : ∀ k≤m, k≠j → ¬q ∣ N m Q k := by
    intro k hk hkj hqk
    have hc : (N m Q j).Coprime (N m Q k) := by
      by_cases hjk : j<k
      · exact norm_coprime m Q j k hj hk hjk
      · exact (norm_coprime m Q k j hk hj (by omega)).symm
    exact (Nat.Prime.not_coprime_iff_dvd.mpr ⟨q,hq,hqj,hqk⟩) hc
  refine ⟨p,hp,hpg,?_,?_⟩
  · intro k hk hkj hpk
    apply cross k hk hkj
    rw [← norm_g]
    exact dvd_trans hqp (norm_dvd hpk)
  · intro k hk hpk
    by_cases hkj : k=j
    · subst k
      have hd : p ∣ g m Q j - h m Q j := dvd_sub hpg hpk
      have hn4 : (g m Q j - h m Q j).norm.natAbs = 4 := by
        simp [g,h,Zsqrtd.norm_def]
      have hq4 : q ∣ 4 := by rw [← hn4]; exact dvd_trans hqp (norm_dvd hd)
      have hq2 : q ∣ 2 := by
        apply hq.dvd_of_dvd_pow (n:=2)
        norm_num
        exact hq4
      have hqs : q ∣ scale m Q := by
        exact dvd_trans hq2 (dvd_trans (Nat.dvd_factorial (by decide) (by omega)) (dvd_mul_right _ _))
      exact prime_not_dvd_N_of_dvd_scale hq hqs hqj
    · apply cross k hk hkj
      rw [← norm_h]
      exact dvd_trans hqp (norm_dvd hpk)
theorem exponent_eq_of_prime_separation {R : Type*} [CommMonoidWithZero R]
    [IsCancelMulZero R] {p a x y : R} (_hp : Prime p) (ha : a ≠ 0) (hpa : p ∣ a)
    (hx : ¬p ∣ x) (hy : ¬p ∣ y) (u v : ℕ) (he : a^u*x=a^v*y) : u=v := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with huv|hvu
  · obtain ⟨k,hk⟩ : ∃ k, v=u+(k+1) := ⟨v-u-1, by omega⟩
    rw [hk,pow_add,mul_assoc] at he
    have hcancel := mul_left_cancel₀ (pow_ne_zero u ha) he
    apply hx
    rw [hcancel,pow_succ]
    exact dvd_trans hpa (by
      rw [mul_comm (a^k) a,mul_assoc]
      exact dvd_mul_right _ _)
  · obtain ⟨k,hk⟩ : ∃ k, u=v+(k+1) := ⟨u-v-1, by omega⟩
    rw [hk,pow_add,mul_assoc] at he
    have hcancel := mul_left_cancel₀ (pow_ne_zero v ha) he
    apply hy
    rw [← hcancel,pow_succ,mul_comm (a^k) a,mul_assoc]
    exact dvd_trans hpa (dvd_mul_right _ _)

theorem cross_product_exponents_unique (m Q : ℕ) (hQ : 0<Q) (u v : ℕ → ℕ)
    (he : (∏ k ∈ Finset.range (m+1), (g m Q k)^(2*u k)) *
     (∏ k ∈ Finset.range (m+1), (h m Q k)^(2*v k)) =
     (∏ k ∈ Finset.range (m+1), (g m Q k)^(2*v k)) *
     (∏ k ∈ Finset.range (m+1), (h m Q k)^(2*u k))) :
     ∀ j≤m, u j=v j := by
  intro j hj
  obtain ⟨p,hp,hpg,hother,hconj⟩ := prime_factor_separation m Q hQ j hj
  have hjs : j∈Finset.range (m+1) := Finset.mem_range.mpr (by omega)
  have hleft (f : ℕ → ℕ) : ¬ p ∣ ∏ k ∈ (Finset.range (m+1)).erase j, (g m Q k)^(2*f k) := by
    intro hd
    obtain ⟨k,hk,hpk⟩ := (hp.dvd_finset_prod_iff _).mp hd
    have hk' := Finset.mem_erase.mp hk
    exact hother k (by have := Finset.mem_range.mp hk'.2; omega) hk'.1 (hp.dvd_of_dvd_pow hpk)
  have hright (f : ℕ → ℕ) : ¬ p ∣ ∏ k ∈ Finset.range (m+1), (h m Q k)^(2*f k) := by
    intro hd
    obtain ⟨k,hk,hpk⟩ := (hp.dvd_finset_prod_iff _).mp hd
    exact hconj k (by have := Finset.mem_range.mp hk; omega) (hp.dvd_of_dvd_pow hpk)
  have hrest (f1 f2 : ℕ → ℕ) :
      ¬p ∣ (∏ k ∈ (Finset.range (m+1)).erase j, (g m Q k)^(2*f1 k)) *
             (∏ k ∈ Finset.range (m+1), (h m Q k)^(2*f2 k)) := by
    intro hd
    exact (hp.dvd_mul.mp hd).elim (hleft f1) (hright f2)
  rw [← Finset.mul_prod_erase _ (fun k => (g m Q k)^(2*u k)) hjs,
      ← Finset.mul_prod_erase _ (fun k => (g m Q k)^(2*v k)) hjs,
      mul_assoc,mul_assoc] at he
  have h2 := exponent_eq_of_prime_separation hp (g_nonzero m Q j) hpg
    (hrest u v) (hrest v u) (2*u j) (2*v j) he
  omega
theorem h_nonzero (m Q j : ℕ) : h m Q j ≠ 0 := by
  intro hz
  have := congrArg Zsqrtd.im hz
  simp [h] at this

noncomputable def z (m Q j : ℕ) : ℂ :=
  (GaussianInt.toComplex (g m Q j) / GaussianInt.toComplex (h m Q j))^2

theorem rotation_product_unique (m Q : ℕ) (hQ : 0<Q) (u v : ℕ → ℕ) :
    (∏ j ∈ Finset.range (m+1), z m Q j ^ u j) =
    (∏ j ∈ Finset.range (m+1), z m Q j ^ v j) ↔ (∀ j≤m, u j=v j) := by
  constructor
  · intro he
    have hden (f : ℕ→ℕ) : (∏ j ∈ Finset.range (m+1), GaussianInt.toComplex (h m Q j)^(2*f j)) ≠ 0 := by
      apply Finset.prod_ne_zero_iff.mpr
      intro j _
      apply pow_ne_zero
      intro hz
      apply h_nonzero m Q j
      apply GaussianInt.toComplex_injective
      simpa using hz
    simp only [z, ← pow_mul, div_pow, Finset.prod_div_distrib] at he
    have hc := (div_eq_div_iff (hden u) (hden v)).mp he
    apply cross_product_exponents_unique m Q hQ u v
    apply GaussianInt.toComplex_injective
    simpa only [map_mul,map_prod,map_pow] using hc
  · intro hu
    apply Finset.prod_congr rfl
    intro j hj
    rw [hu j (by have := Finset.mem_range.mp hj; omega)]

theorem rotation_exact_cover_counts (m Q : ℕ) (hQ : 0<Q) {I : Type*} [DecidableEq I]
    (s : Finset I) (S : I→Finset ℕ) (e : I→ℕ)
    (hS : ∀ i∈s, ∃ j∈S i, 0<j ∧ j≤m) :
    let u := fun j => ∑ i∈s, if j∈S i then e i else 0
    (∏ j∈Finset.range (m+1), z m Q j ^ u j) =
      (∏ j∈Finset.range (m+1), z m Q j ^ (if j=0 then 0 else 1)) →
      (∀ j≤m, u j = if j=0 then 0 else 1) ∧ ∀ i∈s,e i≤1 := by
  dsimp
  intro he
  have hu := (rotation_product_unique m Q hQ _ _).mp he
  refine ⟨hu,?_⟩
  intro i hi
  obtain ⟨j,hji,hjpos,hjm⟩ := hS i hi
  have hle := Finset.single_le_sum (f:=fun i => if j∈S i then e i else 0) (fun _ _ => Nat.zero_le _) hi
  change (if j∈S i then e i else 0) ≤ ∑ x∈s, if j∈S x then e x else 0 at hle
  rw [if_pos hji, hu j hjm, if_neg (by omega)] at hle
  exact hle
theorem set_rotation_product_counts (m Q : ℕ) {I : Type*} [DecidableEq I]
    (s : Finset I) (S : I→Finset ℕ) (e : I→ℕ)
    (hS : ∀ i∈s,S i⊆Finset.range (m+1)) :
    (∏ i∈s, (∏ j∈S i,z m Q j)^e i) =
    (∏ j∈Finset.range (m+1), z m Q j ^ (∑ i∈s, if j∈S i then e i else 0)) := by
  calc
    _ = ∏ i∈s, ∏ j∈Finset.range (m+1), z m Q j ^ (if j∈S i then e i else 0) := by
      apply Finset.prod_congr rfl
      intro i hi
      rw [← Finset.prod_pow]
      calc
        (∏ j∈S i,z m Q j ^e i) = ∏ j∈S i,z m Q j ^ (if j∈S i then e i else 0) := by
          apply Finset.prod_congr rfl
          intro j hj
          rw [if_pos hj]
        _ = _ := Finset.prod_subset (hS i hi) (by intro j _ hj; simp [hj])
    _ = _ := by
      rw [Finset.prod_comm]
      apply Finset.prod_congr rfl
      intro j hj
      exact Finset.prod_pow_eq_pow_sum _ _ _
theorem mirrored_set_product_exact_cover (m Q : ℕ) (hQ : 0<Q) {I : Type*} [DecidableEq I]
    (s : Finset I) (S : I→Finset ℕ) (e : I→ℕ)
    (hS : ∀ i∈s,S i⊆Finset.range (m+1))
    (hSpos : ∀ i∈s, ∃ j∈S i, 0<j ∧ j≤m) :
    (∏ i∈s, (∏ j∈S i,z m Q j)^e i) =
      (∏ j∈Finset.range (m+1), z m Q j ^ (if j=0 then 0 else 1)) ↔
    (∀ j≤m, (∑ i∈s,if j∈S i then e i else 0) = if j=0 then 0 else 1) ∧
    (∀ i∈s,e i≤1) := by
  rw [set_rotation_product_counts m Q s S e hS]
  constructor
  · exact rotation_exact_cover_counts m Q hQ s S e hSpos
  · intro he
    exact (rotation_product_unique m Q hQ _ _).mpr he.1
end PolygonRotations
#print axioms PolygonRotations.norm_g
#print axioms PolygonRotations.norm_h
#print axioms PolygonRotations.norm_coprime
#print axioms PolygonRotations.prime_factor_separation
#print axioms PolygonRotations.cross_product_exponents_unique
#print axioms PolygonRotations.rotation_product_unique
#print axioms PolygonRotations.rotation_exact_cover_counts
#print axioms PolygonRotations.set_rotation_product_counts
#print axioms PolygonRotations.mirrored_set_product_exact_cover
