import Walsh.Family
open scoped BigOperators
namespace Walsh
noncomputable section
open Classical
variable {I : Type*} [Fintype I]
def Supported (p : I → ℕ) (q : ℚ) : Prop :=
  ∀ a ∈ q.den.primeFactors, ∃ i, p i=a
def Clears (p k : I → ℕ) (e : ℕ) (q : ℚ) : Prop :=
  ∃ z : ℤ, q = (z:ℚ)/(scale p k:ℚ)^e
theorem scale_support {p : I → ℕ} (hp : ∀ i,(p i).Prime) (k : I → ℕ) {a : ℕ}
    (ha : a ∈ (scale p k).primeFactors) : ∃ i, p i=a := by
  by_contra! h
  have hv : (scale p k).factorization a ≠ 0 :=
    Finsupp.mem_support_iff.mp (show a ∈ (scale p k).factorization.support by simpa using ha)
  unfold scale at hv
  rw [Nat.factorization_prod_apply (fun i _ => pow_ne_zero _ (hp i).ne_zero)] at hv
  apply hv
  apply Finset.sum_eq_zero
  intro i _
  rw [Nat.Prime.factorization_pow (hp i)]
  exact Finsupp.single_eq_of_ne' (h i)
theorem clears_supported {p k : I → ℕ} {e : ℕ} {q : ℚ} (hp : ∀ i,(p i).Prime)
    (h : Clears p k e q) : Supported p q := by
  obtain ⟨z,rfl⟩ := h
  have hden : ((z:ℚ)/(scale p k:ℚ)^e).den ∣ scale p k^e := by
    have hd := Rat.den_dvd z ((scale p k:ℤ)^e)
    rw [Rat.divInt_eq_div,Int.cast_pow,Int.cast_natCast] at hd
    exact_mod_cast hd
  intro a ha
  have hprime := (Nat.mem_primeFactors.mp ha).1
  have hadvd := ((Nat.mem_primeFactors.mp ha).2.1).trans hden
  have hadvd' := hprime.dvd_of_dvd_pow hadvd
  apply scale_support hp k
  exact Nat.mem_primeFactors.mpr ⟨hprime,hadvd',(scale_pos hp k).ne'⟩
theorem den_dvd_scale {p : I → ℕ} (hp : ∀ i,(p i).Prime)
    (hinj : Function.Injective p) (q : ℚ) (hq : Supported p q) (k : I → ℕ)
    (hk : ∀ i,q.den.factorization (p i)≤k i) : q.den ∣ scale p k := by
  rw [← Nat.factorization_le_iff_dvd q.den_ne_zero (scale_pos hp k).ne']
  intro a
  by_cases ha : a ∈ q.den.primeFactors
  · obtain ⟨i,rfl⟩ := hq a ha
    rw [scale_factorization hp hinj]
    exact hk i
  · have hzero := Finsupp.notMem_support_iff.mp (show a ∉ q.den.factorization.support by simpa using ha)
    simp [hzero]
theorem clears_of_den_dvd {p k : I → ℕ} {e : ℕ} {q : ℚ}
    (hp : ∀ i,(p i).Prime) (h : q.den ∣ scale p k^e) : Clears p k e q := by
  obtain ⟨a,ha⟩ := h
  refine ⟨q.num*(a:ℤ),?_⟩
  have h0 : (scale p k:ℚ)^e≠0 := pow_ne_zero _ (by exact_mod_cast (scale_pos hp k).ne')
  have hd : (q.den:ℚ)≠0 := by exact_mod_cast q.den_ne_zero
  apply (eq_div_iff h0).2
  have hh : (scale p k:ℚ)^e=(q.den:ℚ)*(a:ℚ) := by exact_mod_cast ha
  rw [hh,Int.cast_mul,Int.cast_natCast,← mul_assoc]
  congr 1
  exact (eq_div_iff hd).1 (Rat.num_div_den q).symm
theorem clears_monotone {p k l : I → ℕ} {q : ℚ} {e : ℕ}
    (hp : ∀ i,(p i).Prime) (hkl : ∀ i,k i≤l i) (h : Clears p k e q) :
    Clears p l e q := by
  obtain ⟨x,hx⟩ := h
  obtain ⟨u,hu⟩ := scale_mono_dvd p k l hkl
  refine ⟨x*(u:ℤ)^e,?_⟩
  have h0 : (scale p k:ℚ)≠0 := by exact_mod_cast (scale_pos hp k).ne'
  have h1 : (scale p l:ℚ)≠0 := by exact_mod_cast (scale_pos hp l).ne'
  have hu0 : (u:ℚ)≠0 := by
    intro hz
    have hz' : u=0 := by exact_mod_cast hz
    rw [hz',mul_zero] at hu
    exact (scale_pos hp l).ne' hu
  rw [hx,hu,Nat.cast_mul,mul_pow,Int.cast_mul,Int.cast_pow,Int.cast_natCast]
  field_simp
theorem supported_pair_clears {p : I → ℕ} (hp : ∀ i,(p i).Prime)
    (hinj : Function.Injective p) {X Y : ℚ} (hX : Supported p X) (hY : Supported p Y) :
    ∃ k : I → ℕ, Clears p k 2 X ∧ Clears p k 3 Y := by
  let k := fun i => X.den.factorization (p i)+Y.den.factorization (p i)
  refine ⟨k,?_ ,?_⟩
  · apply clears_of_den_dvd hp
    exact (den_dvd_scale hp hinj X hX k (fun i => Nat.le_add_right _ _)).trans
      (dvd_pow_self _ (by decide : 2≠0))
  · apply clears_of_den_dvd hp
    exact (den_dvd_scale hp hinj Y hY k (fun i => Nat.le_add_left _ _)).trans
      (dvd_pow_self _ (by decide : 3≠0))
def SIntegralModel (p : I → ℕ) (r : I → Fin 4) (q : ℚ×ℚ) : Prop :=
  ReducedModel p r q.1 q.2 ∧ Supported p q.1 ∧ Supported p q.2
theorem normalized_SIntegral {p : I → ℕ} (hp : ∀ i,(p i).Prime) (u : Tuple I)
    (hu : OnModel p u) : SIntegralModel p u.r ((normalize p u).2) := by
  refine ⟨normalize_on_model hp u hu, clears_supported hp ⟨u.x,rfl⟩, clears_supported hp ⟨u.y,rfl⟩⟩
theorem lift_model {p : I → ℕ} (hp : ∀ i,(p i).Prime) {r : I → Fin 4}
    {k : I → ℕ} {X Y : ℚ} (hR : ReducedModel p r X Y)
    (hX : Clears p k 2 X) (hY : Clears p k 3 Y) :
    ∃ u : Tuple I, u.r=r ∧ u.k=k ∧ OnModel p u ∧ (normalize p u).2=(X,Y) := by
  obtain ⟨x,hx⟩ := hX
  obtain ⟨y,hy⟩ := hY
  refine ⟨⟨r,k,x,y⟩,rfl,rfl,?_,?_⟩
  · have h0 : (scale p k:ℚ)≠0 := by exact_mod_cast (scale_pos hp k).ne'
    unfold ReducedModel at hR
    rw [hx,hy] at hR
    field_simp at hR
    unfold OnModel
    rw [full_coefficient]
    exact_mod_cast (show (y:ℚ)^2=(x:ℚ)^3-(coefficient p r:ℚ)*(scale p k:ℚ)^4*(x:ℚ) by nlinarith)
  · simp [normalize,normalizeX,normalizeY,hx,hy]
end
end Walsh

#print axioms Walsh.Supported
#print axioms Walsh.Clears
#print axioms Walsh.scale_support
#print axioms Walsh.clears_supported
#print axioms Walsh.den_dvd_scale
#print axioms Walsh.clears_of_den_dvd
#print axioms Walsh.clears_monotone
#print axioms Walsh.supported_pair_clears
#print axioms Walsh.SIntegralModel
#print axioms Walsh.normalized_SIntegral
#print axioms Walsh.lift_model
