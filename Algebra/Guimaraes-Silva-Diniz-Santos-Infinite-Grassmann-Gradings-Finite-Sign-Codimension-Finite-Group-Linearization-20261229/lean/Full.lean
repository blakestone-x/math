import Mathlib.Tactic
open Finset
namespace FiniteLinearization
variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

theorem cocycle_average {G : Type*} [Group G] [Fintype G]
    (ρ : G → M →ₗ[R] M) (d : G → M)
    (h : ∀ g k, d (g*k)=d g+ρ g (d k))
    (u : Rˣ) (hu : (u:R)=(Fintype.card G:R)) :
    ∃ v : M, ∀ g, d g=v-ρ g v := by
  let v := (↑u⁻¹:R) • ∑ k, d k
  refine ⟨v,?_⟩
  intro g
  have hp : ∑ k, d (g*k) = ∑ k, d k := Equiv.sum_comp (Equiv.mulLeft g) d
  simp_rw [h,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,← map_sum] at hp
  have h' := congrArg (fun x : M => (↑u⁻¹:R) • x) hp
  dsimp only at h'
  rw [smul_add,← Nat.cast_smul_eq_nsmul R,smul_smul,← hu,Units.inv_mul,one_smul] at h'
  change d g = v-ρ g v
  rw [show ρ g v=(↑u⁻¹:R) • ρ g (∑ k,d k) from map_smul _ _ _]
  exact eq_sub_of_add_eq h'

theorem cocycle_average_field {F G : Type*} [Field F] [Group G] [Fintype G]
    {V : Type*} [AddCommGroup V] [Module F V]
    (ρ : G → V →ₗ[F] V) (d : G → V)
    (h : ∀ g k, d (g*k)=d g+ρ g (d k))
    (hcard : (Fintype.card G:F)≠0) :
    ∃ v : V,∀ g,d g=v-ρ g v :=
  cocycle_average ρ d h (Units.mk0 _ hcard) rfl

theorem reynolds_equivariance {G V : Type*} [Group G] [Fintype G]
    [AddCommGroup V] [Module R V]
    (ρ : G → M →ₗ[R] M) (σ : G → V →ₗ[R] V)
    (hr : ∀ g h x, ρ (g*h) x=ρ g (ρ h x))
    (hs : ∀ g h x, σ (g*h) x=σ g (σ h x))
    (s : V →ₗ[R] M) (a : R) (g : G) (x : V) :
    a • (∑ h, ρ h (s (σ h⁻¹ (σ g x)))) =
      ρ g (a • (∑ h, ρ h (s (σ h⁻¹ x)))) := by
  rw [map_smul,map_sum]
  congr 1
  rw [← Equiv.sum_comp (Equiv.mulLeft g) (fun h => ρ h (s (σ h⁻¹ (σ g x))))]
  apply Finset.sum_congr rfl
  intro h _
  change ρ (g*h) (s (σ (g*h)⁻¹ (σ g x))) = ρ g (ρ h (s (σ h⁻¹ x)))
  rw [hr, ← hs,mul_inv_rev, mul_assoc, inv_mul_cancel, mul_one]

def neumann {A : Type*} [Ring A] (D : A) (n : ℕ) : A :=
  ∑ j ∈ Finset.range n, (-D)^j

theorem neumann_left_aux {A : Type*} [Ring A] (D : A) (n : ℕ) :
    (1+D)*neumann D n=1-(-D)^n := by
  induction n with
  | zero => simp [neumann]
  | succ n ih =>
    rw [neumann,Finset.sum_range_succ,← neumann,mul_add,ih,pow_succ']
    noncomm_ring

theorem neumann_right_aux {A : Type*} [Ring A] (D : A) (n : ℕ) :
    neumann D n*(1+D)=1-(-D)^n := by
  induction n with
  | zero => simp [neumann]
  | succ n ih =>
    rw [neumann,Finset.sum_range_succ,← neumann,add_mul,ih,pow_succ]
    noncomm_ring

theorem finite_inverse {A : Type*} [Ring A] (D : A) (n : ℕ) (hn : D^n=0) :
    (1+D)*neumann D n=1 ∧ neumann D n*(1+D)=1 := by
  have h : (-D)^n=0 := by rw [neg_pow,hn,mul_zero]
  rw [neumann_left_aux,neumann_right_aux,h,sub_zero]
  exact ⟨rfl,rfl⟩

theorem filtration_power (D : M →ₗ[R] M) (W : ℕ → Submodule R M)
    (h : ∀ k x, x∈W k → D x∈W (k+1))
    (n k : ℕ) (x : M) (hx : x∈W k) : (D^n) x∈W (k+n) := by
  induction n with
  | zero => simpa using hx
  | succ n ih =>
    rw [pow_succ']
    change D ((D^n) x) ∈ W (k+(n+1))
    exact h _ _ ih

theorem filtration_nilpotent (D : M →ₗ[R] M) (W : ℕ → Submodule R M)
    (n : ℕ) (h0 : W 0=⊤) (hn : W n=⊥)
    (h : ∀ k x, x∈W k → D x∈W (k+1)) : D^n=0 := by
  ext x
  have hx : x∈W 0 := by rw [h0]; trivial
  have h' := filtration_power D W h n 0 x hx
  rwa [zero_add,hn,Submodule.mem_bot] at h'

theorem filtration_bijective (D : M →ₗ[R] M) (W : ℕ → Submodule R M)
    (n : ℕ) (h0 : W 0=⊤) (hn : W n=⊥)
    (h : ∀ k x, x∈W k → D x∈W (k+1)) :
    Function.Bijective (1+D : M →ₗ[R] M) := by
  obtain ⟨hl,hr⟩ := finite_inverse D n (filtration_nilpotent D W n h0 hn h)
  constructor
  · intro x y hxy
    have h' := congrArg (fun z => neumann D n z) hxy
    change (neumann D n*(1+D)) x=(neumann D n*(1+D)) y at h'
    simpa [hr] using h'
  · intro x
    refine ⟨neumann D n x,?_⟩
    change ((1+D)*neumann D n) x=x
    simp [hl]

theorem filtration_algebra_automorphism {A : Type*} [Ring A] [Algebra R A]
    (T : A →ₐ[R] A) (W : ℕ → Submodule R A) (n : ℕ)
    (h0 : W 0=⊤) (hn : W n=⊥)
    (h : ∀ k x, x∈W k → T x-x∈W (k+1)) :
    ∃ E : A ≃ₐ[R] A, ∀ x, E x=T x := by
  let D : A →ₗ[R] A := T.toLinearMap-1
  have hD : ∀ k x, x∈W k → D x∈W (k+1) := h
  have hb := filtration_bijective D W n h0 hn hD
  have he : (1+D : A →ₗ[R] A) = T.toLinearMap := by
    dsimp [D]
    abel
  rw [he] at hb
  exact ⟨AlgEquiv.ofBijective T hb,fun x => rfl⟩

theorem filtration_congr_power (T : M →ₗ[R] M) (W : ℕ → Submodule R M)
    (h : ∀ k x, x∈W k → T x-x∈W (k+1))
    (hnest : ∀ k, W (k+1) ≤ W k)
    (n k : ℕ) (x : M) (hx : x∈W k) :
    (T^n) x-x ∈ W (k+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hy : (T^n) x∈W k := by
      have hs := (W k).add_mem (hnest k ih) hx
      simpa using hs
    rw [pow_succ']
    change T ((T^n) x)-x ∈ W (k+1)
    have h' := (W (k+1)).add_mem (h k _ hy) ih
    convert h' using 1
    abel

theorem telescoping_power (T : M →ₗ[R] M) (x : M) (n : ℕ) :
    ∑ j ∈ Finset.range n, (T^j) (T x-x) = (T^n) x-x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,ih,map_sub,pow_succ]
    change (T^n) x-x+((T^n) (T x)-(T^n) x)=(T^n) (T x)-x
    abel

theorem finite_order_filtered_identity (T : M →ₗ[R] M) (W : ℕ → Submodule R M)
    (n : ℕ) (u : Rˣ) (hu : (u:R)=(n:R))
    (ht : T^n=1) (h0 : W 0=⊤)
    (h : ∀ k x, x∈W k → T x-x∈W (k+1))
    (hnest : ∀ k, W (k+1)≤W k)
    (hsep : ∀ x, (∀ k,x∈W k) → x=0) : T=1 := by
  ext x
  let y := T x-x
  suffices hy : y=0 by exact sub_eq_zero.mp hy
  apply hsep y
  intro k
  induction k with
  | zero => rw [h0]; trivial
  | succ k ih =>
    have hv : ∀ j, (T^j) y-y∈W (k+1) :=
      fun j => filtration_congr_power T W h hnest j k y ih
    have H : ∑ j ∈ Finset.range n, ((T^j) y-y) ∈ W (k+1) :=
      Submodule.sum_mem _ (fun j hj => hv j)
    rw [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_range] at H
    have hs : ∑ j ∈ Finset.range n,(T^j) y=0 := by
      change ∑ j ∈ Finset.range n,(T^j) (T x-x)=0
      rw [telescoping_power,ht]
      simp
    rw [hs,zero_sub,neg_mem_iff,← Nat.cast_smul_eq_nsmul R,← hu] at H
    have H' := (W (k+1)).smul_mem (↑u⁻¹:R) H
    rwa [smul_smul,Units.inv_mul,one_smul] at H'

end FiniteLinearization
#print axioms FiniteLinearization.cocycle_average
#print axioms FiniteLinearization.cocycle_average_field
#print axioms FiniteLinearization.reynolds_equivariance
#print axioms FiniteLinearization.neumann_left_aux
#print axioms FiniteLinearization.neumann_right_aux
#print axioms FiniteLinearization.finite_inverse
#print axioms FiniteLinearization.filtration_power
#print axioms FiniteLinearization.filtration_nilpotent
#print axioms FiniteLinearization.filtration_bijective
#print axioms FiniteLinearization.filtration_algebra_automorphism
#print axioms FiniteLinearization.filtration_congr_power
#print axioms FiniteLinearization.telescoping_power
#print axioms FiniteLinearization.finite_order_filtered_identity
