import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Algebra.BigOperators.Associated
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic

open scoped BigOperators
namespace OrbitalDesign

section PrimeCapacity
variable {G : Type*} [CommGroup G] [DecidableEq G]

def powered (S : Finset G) (n : ℕ) : Finset G := S.image (fun x => x^n)

def Supports (S : Finset G) (p : ℕ) : Prop :=
  ∃ x∈S, ∃ y∈S, orderOf (x/y)=p

theorem powered_mul (S : Finset G) (m p : ℕ) :
    powered S (m*p)=(powered S m).image (fun z=>z^p) := by
  simp [powered,Finset.image_image,pow_mul,Function.comp_def]

theorem powered_strict_drop (S : Finset G) {p m : ℕ}
    (hs : Supports S p) (hnd : ¬p∣m) :
    (powered S (m*p)).card<(powered S m).card := by
  obtain ⟨x,hx,y,hy,ho⟩ := hs
  rw [powered_mul]
  have hx' : x^m∈powered S m := Finset.mem_image.mpr ⟨x,hx,rfl⟩
  have hy' : y^m∈powered S m := Finset.mem_image.mpr ⟨y,hy,rfl⟩
  have hne : x^m≠y^m := by
    intro he
    have hpow : (x/y)^m=1 := by rw [div_pow,he,div_self']
    exact hnd (ho ▸ orderOf_dvd_iff_pow_eq_one.mpr hpow)
  have heq : (x^m)^p=(y^m)^p := by
    have hpow : (x/y)^p=1 := orderOf_dvd_iff_pow_eq_one.mp (by rw [ho])
    have hp : (x/y)^(m*p)=1 := by rw [Nat.mul_comm,pow_mul,hpow,one_pow]
    rw [div_pow,div_eq_one] at hp
    simpa only [←pow_mul] using hp
  have hle := Finset.card_image_le (s:=powered S m) (f:=fun z=>z^p)
  by_contra! hlt
  have hinj := Finset.card_image_iff.mp (le_antisymm hle hlt)
  exact hne (hinj hx' hy' heq)

theorem prime_not_dvd_prod (P : Finset ℕ) (p : ℕ) (hp : p.Prime)
    (hP : ∀ q∈P,q.Prime) (hn : p∉P) : ¬p∣∏ q∈P,q := by
  intro h
  have hp' : Prime p := Nat.prime_iff.mp hp
  obtain ⟨q,hq,hdiv⟩ := (Prime.dvd_finset_prod_iff hp' (fun q:ℕ=>q)).mp h
  have he := (Nat.prime_dvd_prime_iff_eq hp (hP q hq)).mp hdiv
  exact hn (he ▸ hq)

theorem prime_capacity_power (S : Finset G) (P : Finset ℕ)
    (hP : ∀ p∈P,p.Prime ∧ Supports S p) :
    (powered S (∏ p∈P,p)).card + P.card≤S.card := by
  induction P using Finset.induction_on with
  | empty => simp [powered]
  | @insert p P hp ih =>
    have hP' : ∀ q∈P,q.Prime ∧ Supports S q := fun q hq=>hP q (Finset.mem_insert_of_mem hq)
    have hp' := hP p (Finset.mem_insert_self p P)
    have hnot := prime_not_dvd_prod P p hp'.1 (fun q hq=>(hP' q hq).1) hp
    have hh := powered_strict_drop S hp'.2 hnot
    have hih := ih hP'
    rw [Finset.prod_insert hp,Finset.card_insert_of_notMem hp,Nat.mul_comm]
    omega

theorem prime_capacity (S : Finset G) (hs : S.Nonempty) (P : Finset ℕ)
    (hP : ∀ p∈P,p.Prime ∧ Supports S p) :
    P.card≤S.card-1 := by
  have hh := prime_capacity_power S P hP
  have hpos : 0<(powered S (∏ p∈P,p)).card :=
    Finset.card_pos.mpr (hs.image _)
  omega

theorem finite_factor_lower {ι : Type*} [Fintype ι] [DecidableEq ι]
    (S : ι→Finset G) (d : ℕ) (hs : ∀ i,(S i).Nonempty)
    (hd : ∀ i,(S i).card≤d) (P : Finset ℕ) (hP : ∀ p∈P,p.Prime)
    (hcover : ∀ p∈P,∃ i,Supports (S i) p) :
    P.card≤Fintype.card ι*(d-1) := by
  classical
  let T : ι→Finset ℕ := fun i=>P.filter (Supports (S i))
  have ht : ∀ i,(T i).card≤d-1 := by
    intro i
    have h := prime_capacity (S i) (hs i) (T i)
      (fun p hp=>⟨hP p (Finset.mem_filter.mp hp).1,(Finset.mem_filter.mp hp).2⟩)
    have hi := hd i
    omega
  have hsub : P⊆Finset.univ.biUnion T := by
    intro p hp
    obtain ⟨i,hi⟩ := hcover p hp
    exact Finset.mem_biUnion.mpr ⟨i,Finset.mem_univ _,Finset.mem_filter.mpr ⟨hp,hi⟩⟩
  calc
    P.card≤(Finset.univ.biUnion T).card := Finset.card_le_card hsub
    _≤∑ i, (T i).card := Finset.card_biUnion_le
    _≤∑ _i:ι,(d-1) := Finset.sum_le_sum (fun i _=>ht i)
    _=Fintype.card ι*(d-1) := by simp

end PrimeCapacity

section ComplexSpectrum
open Finset
noncomputable def geomFactor (r : ℕ) (x y : ℂˣ) : ℂ :=
  ∑ i∈range r,(x:ℂ)^i*(y:ℂ)^(r-1-i)

theorem geomFactor_self (r : ℕ) (hr : 0<r) (x : ℂˣ) :
    geomFactor r x x≠0 := by
  rw [geomFactor,geom_sum₂_self]
  exact mul_ne_zero (by exact_mod_cast hr.ne') (pow_ne_zero _ x.ne_zero)

theorem geomFactor_mul (r : ℕ) (x y : ℂˣ) :
    geomFactor r x y*((x:ℂ)-(y:ℂ))=(x:ℂ)^r-(y:ℂ)^r :=
  geom_sum₂_mul _ _ _

theorem geomFactor_zero_iff (r : ℕ) (hr : 0<r) (x y : ℂˣ) :
    geomFactor r x y=0 ↔ (x/y)^r=1 ∧ x≠y := by
  constructor
  · intro h
    have hne : x≠y := fun he=>by subst y; exact geomFactor_self r hr x h
    have he := geomFactor_mul r x y
    rw [h,zero_mul] at he
    have he' : x^r=y^r := Units.ext (by simpa using sub_eq_zero.mp he.symm)
    refine ⟨?_,hne⟩
    rw [div_pow,he',div_self']
  · rintro ⟨h,hne⟩
    have he : x^r=y^r := div_eq_one.mp (by simpa only [div_pow] using h)
    have hc : (x:ℂ)^r=(y:ℂ)^r := by simpa using congrArg Units.val he
    have hh := geomFactor_mul r x y
    rw [hc,sub_self] at hh
    exact (mul_eq_zero.mp hh).resolve_right (sub_ne_zero.mpr (fun he=>hne (Units.ext he)))

theorem geomFactor_prime_iff {p : ℕ} (hp : p.Prime) (x y : ℂˣ) :
    geomFactor p x y=0 ↔ orderOf (x/y)=p := by
  letI : Fact p.Prime := ⟨hp⟩
  rw [geomFactor_zero_iff p hp.pos,orderOf_eq_prime_iff]
  exact and_congr_right (fun _=> not_congr div_eq_one.symm)

noncomputable def spectralSet {d : ℕ} (z : Fin d→ℂˣ) : Finset ℂˣ :=
  univ.image z

theorem spectralSet_card {d : ℕ} (z : Fin d→ℂˣ) :
    (spectralSet z).card≤d := by
  simpa [spectralSet] using (card_image_le (s:=univ) (f:=z))

noncomputable def staircase {d : ℕ} (r : ℕ) (z : Fin d→ℂˣ) : ℂ :=
  ∏ i:Fin d, ∏ j∈univ.filter (fun j : Fin d=>i<j),geomFactor r (z i) (z j)

theorem staircase_zero_iff {d r : ℕ} (hr : 0<r) (z : Fin d→ℂˣ) :
    staircase r z=0 ↔ ∃ i j:Fin d,i<j ∧ (z i/z j)^r=1 ∧ z i≠z j := by
  simp [staircase,Finset.prod_eq_zero_iff,geomFactor_zero_iff r hr]

theorem staircase_prime_iff {d p : ℕ} (hp : p.Prime) (z : Fin d→ℂˣ) :
    staircase p z=0 ↔ Supports (spectralSet z) p := by
  constructor
  · intro h
    rw [staircase_zero_iff hp.pos] at h
    obtain ⟨i,j,hij,hpow,hne⟩ := h
    exact ⟨z i,mem_image.mpr ⟨i,mem_univ _,rfl⟩,z j,
      mem_image.mpr ⟨j,mem_univ _,rfl⟩,
      (geomFactor_prime_iff hp _ _).mp ((geomFactor_zero_iff _ hp.pos _ _).mpr ⟨hpow,hne⟩)⟩
  · rintro ⟨x,hx,y,hy,ho⟩
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    obtain ⟨j,_,rfl⟩ := mem_image.mp hy
    have hne : i≠j := by
      intro he; subst j
      rw [div_self',orderOf_one] at ho
      have hp2 := hp.two_le
      omega
    rw [staircase_zero_iff hp.pos]
    rcases lt_or_gt_of_ne hne with hlt|hlt
    · exact ⟨i,j,hlt,(geomFactor_zero_iff _ hp.pos _ _).mp ((geomFactor_prime_iff hp _ _).mpr ho)⟩
    · have he : z j/z i=(z i/z j)⁻¹ := by rw [inv_div]
      have ho' : orderOf (z j/z i)=p := by rw [he,orderOf_inv,ho]
      exact ⟨j,i,hlt,(geomFactor_zero_iff _ hp.pos _ _).mp ((geomFactor_prime_iff hp _ _).mpr ho')⟩

theorem staircase_prime_capacity {d : ℕ} (hd : 0<d) (z : Fin d→ℂˣ)
    (P : Finset ℕ) (hP : ∀ p∈P,p.Prime ∧ staircase p z=0) :
    P.card≤d-1 := by
  have hS : (spectralSet z).Nonempty := ⟨z ⟨0,hd⟩,mem_image.mpr ⟨⟨0,hd⟩,mem_univ _,rfl⟩⟩
  have h := prime_capacity (spectralSet z) hS P
    (fun p hp=>⟨(hP p hp).1,(staircase_prime_iff (hP p hp).1 z).mp (hP p hp).2⟩)
  have hh := spectralSet_card z
  omega

theorem staircase_factor_count {d m : ℕ} (hd : 0<d) (Z : Fin m→Fin d→ℂˣ)
    (P : Finset ℕ) (hP : ∀ p∈P,p.Prime)
    (hprod : ∀ p∈P, (∏ i:Fin m,staircase p (Z i))=0) :
    P.card≤m*(d-1) := by
  have hcover : ∀ p∈P,∃ i : Fin m,Supports (spectralSet (Z i)) p := by
    intro p hp
    obtain ⟨i,_,hi⟩ := Finset.prod_eq_zero_iff.mp (hprod p hp)
    exact ⟨i,(staircase_prime_iff (hP p hp) _).mp hi⟩
  have h := finite_factor_lower (fun i=>spectralSet (Z i)) d
    (fun i=>⟨Z i ⟨0,hd⟩,mem_image.mpr ⟨⟨0,hd⟩,mem_univ _,rfl⟩⟩)
    (fun i=>spectralSet_card (Z i)) P hP hcover
  simpa using h


noncomputable def root (p : ℕ) : ℂˣ :=
  Units.mk0 (Complex.exp (2*Real.pi*Complex.I/p)) (Complex.exp_ne_zero _)

theorem root_order (p : ℕ) (hp : p≠0) : orderOf (root p)=p := by
  rw [← orderOf_units]
  exact (Complex.isPrimitiveRoot_exp p hp).eq_orderOf.symm

theorem root_norm (p : ℕ) : ‖(root p:ℂ)‖=1 := by
  change ‖Complex.exp (2*Real.pi*Complex.I/p)‖=1
  have he : (2*(Real.pi:ℂ)*Complex.I/(p:ℂ))=
      ((2*Real.pi/(p:ℝ):ℝ):ℂ)*Complex.I := by
    push_cast
    ring
  rw [he,Complex.norm_exp_ofReal_mul_I]

def oddPrimes (k : ℕ) : Finset ℕ :=
  (range (2*k+2)).filter (fun p=>p.Prime ∧ p≠2)

theorem oddPrimes_mem (k p : ℕ) :
    p∈oddPrimes k ↔ p.Prime ∧ p≠2 ∧ p≤2*k+1 := by
  rw [oddPrimes,Finset.mem_filter,Finset.mem_range]
  constructor
  · rintro ⟨h, hp, hn⟩
    exact ⟨hp,hn,by omega⟩
  · rintro ⟨hp,hn,h⟩
    exact ⟨by omega,hp,hn⟩

theorem odd_prime_divisor {j k : ℕ} (hj : 1≤j) (hjk : j≤k) :
    ∃ p∈oddPrimes k,p∣2*j+1 := by
  obtain ⟨p,hp,hd⟩ := Nat.exists_prime_and_dvd (show 2*j+1≠1 by omega)
  have hne : p≠2 := by
    intro he
    subst p
    omega
  have hle := Nat.le_of_dvd (by omega : 0<2*j+1) hd
  exact ⟨p,(oddPrimes_mem k p).mpr ⟨hp,hne,by omega⟩,hd⟩

theorem odd_prime_index {p k : ℕ} (hp : p∈oddPrimes k) :
    ∃ j,1≤j ∧ j≤k ∧ p=2*j+1 := by
  obtain ⟨hprime,hne,hle⟩ := (oddPrimes_mem k p).mp hp
  have hodd := hprime.odd_of_ne_two hne
  obtain ⟨j,hj⟩ := hodd
  have h2 := hprime.two_le
  exact ⟨j,by omega,by omega,by omega⟩

noncomputable def qubitSpectrum (p : ℕ) (i : Fin 2) : ℂˣ :=
  if i=0 then root p else 1

theorem qubitSpectrum_norm (p : ℕ) (i : Fin 2) :
    ‖(qubitSpectrum p i:ℂ)‖=1 := by
  unfold qubitSpectrum
  split_ifs <;> simp [root_norm]

theorem qubit_kills_multiple (p r : ℕ) (hp : p.Prime) (hr : 0<r) (hdvd : p∣r) :
    staircase r (qubitSpectrum p)=0 := by
  apply (staircase_zero_iff hr _).mpr
  have hpow : (root p)^r=1 := orderOf_dvd_iff_pow_eq_one.mp
    (by rw [root_order p hp.ne_zero]; exact hdvd)
  have hne : root p≠1 := by
    intro he
    have h := root_order p hp.ne_zero
    rw [he,orderOf_one] at h
    have h2 := hp.two_le
    omega
  refine ⟨0,1,by decide,?_⟩
  simpa [qubitSpectrum] using And.intro hpow hne

theorem qubit_optimal_family (k : ℕ) :
    ∃ Z : Fin (oddPrimes k).card→Fin 2→ℂˣ,
      (∀ i j, ‖(Z i j:ℂ)‖=1) ∧
      ∀ j : ℕ, 1≤j→j≤k→(∏ i, staircase (2*j+1) (Z i))=0 := by
  classical
  let P := oddPrimes k
  let e : P ≃ Fin P.card :=
    (Fintype.equivFin P).trans (finCongr (Fintype.card_coe P))
  let Z : Fin P.card→Fin 2→ℂˣ := fun i=>qubitSpectrum (e.symm i).val
  refine ⟨Z,fun i j=>qubitSpectrum_norm _ _,?_⟩
  intro j hj hjk
  obtain ⟨p,hp,hdiv⟩ := odd_prime_divisor hj hjk
  let i := e ⟨p,hp⟩
  have hZ : Z i=qubitSpectrum p := by simp [Z,i]
  exact Finset.prod_eq_zero_iff.mpr
    ⟨i,mem_univ _,by rw [hZ]; exact qubit_kills_multiple p (2*j+1) ((oddPrimes_mem k p).mp hp).1 (by omega) hdiv⟩

theorem qubit_optimal_lower (k m : ℕ) (Z : Fin m→Fin 2→ℂˣ)
    (hkill : ∀ j : ℕ, 1≤j→j≤k→(∏ i,staircase (2*j+1) (Z i))=0) :
    (oddPrimes k).card≤m := by
  have hf : ∀ p∈oddPrimes k,(∏ i,staircase p (Z i))=0 := by
    intro p hp
    obtain ⟨j,hj,hjk,hp'⟩ := odd_prime_index hp
    rw [hp']
    exact hkill j hj hjk
  have h := staircase_factor_count (show 0<2 by decide) Z (oddPrimes k)
    (fun p hp=>((oddPrimes_mem k p).mp hp).1) hf
  simpa using h

/-- Exact finite spectral zero-cover number for qubits. The source Weyl/central
representation bridge identifies this cover problem with the balanced orbital design count. -/
theorem qubit_exact_count (k m : ℕ) :
    (∃ Z : Fin m→Fin 2→ℂˣ,
      (∀ i j, ‖(Z i j:ℂ)‖=1) ∧
      ∀ j : ℕ,1≤j→j≤k→(∏ i,staircase (2*j+1) (Z i))=0) ↔
    (oddPrimes k).card≤m := by
  constructor
  · rintro ⟨Z,_,hZ⟩
    exact qubit_optimal_lower k m Z hZ
  · intro hm
    obtain ⟨Z,hnorm,hkill⟩ := qubit_optimal_family k
    let Z' : Fin m→Fin 2→ℂˣ := fun i=>
      if h:i.val<(oddPrimes k).card then Z ⟨i.val,h⟩ else fun _=>1
    refine ⟨Z',?_,?_⟩
    · intro i j
      unfold Z'
      split_ifs
      · exact hnorm _ _
      · simp
    · intro j hj hjk
      obtain ⟨i,_,hi⟩ := Finset.prod_eq_zero_iff.mp (hkill j hj hjk)
      let i' : Fin m := ⟨i.val,i.isLt.trans_le hm⟩
      refine Finset.prod_eq_zero_iff.mpr ⟨i',mem_univ _,?_⟩
      simpa [Z',i',i.isLt] using hi


noncomputable def principalSpectrum (d l : ℕ) (i : Fin d) : ℂˣ :=
  root l ^ i.val

theorem principalSpectrum_norm (d l : ℕ) (i : Fin d) :
    ‖(principalSpectrum d l i:ℂ)‖=1 := by
  simp [principalSpectrum,norm_pow,root_norm]

noncomputable def principalMatrix {d : ℕ} (l : ℕ) (a : Fin d→ℤ) :
    Matrix (Fin d) (Fin d) ℂ :=
  Matrix.of (fun i j => (((principalSpectrum d l i)^(a j):ℂˣ):ℂ))

theorem principalMatrix_vandermonde {d l : ℕ} (a : Fin d→ℤ) :
    principalMatrix l a =
      (Matrix.vandermonde (fun j=>(((root l)^(a j):ℂˣ):ℂ))).transpose := by
  ext i j
  change (((root l ^ i.val)^(a j):ℂˣ):ℂ)=((((root l)^(a j):ℂˣ):ℂ)^i.val)
  rw [← Units.val_pow_eq_pow_val]
  apply congrArg Units.val
  rw [← zpow_natCast,← zpow_mul,← zpow_natCast,← zpow_mul,mul_comm]

theorem principal_det_iff_collision {d l : ℕ} (a : Fin d→ℤ) :
    (principalMatrix l a).det=0 ↔
    ∃ i j:Fin d,i≠j ∧ (root l)^(a i)=(root l)^(a j) := by
  rw [principalMatrix_vandermonde,Matrix.det_transpose,Matrix.det_vandermonde_eq_zero_iff]
  constructor
  · rintro ⟨i,j,he,hn⟩
    exact ⟨i,j,hn,Units.ext he⟩
  · rintro ⟨i,j,hn,he⟩
    exact ⟨i,j,congrArg Units.val he,hn⟩

theorem principal_denominator_nonzero {d l : ℕ} (hl : d≤l) (hl0 : l≠0) :
    (principalMatrix l (fun j : Fin d => ((d-1-j.val : ℕ):ℤ))).det≠0 := by
  rw [principalMatrix_vandermonde,Matrix.det_transpose,Matrix.det_vandermonde_ne_zero_iff]
  intro i j he
  have he' : root l^(d-1-i.val)=root l^(d-1-j.val) := by
    exact Units.ext (by simpa only [zpow_natCast] using he)
  have hm := (pow_eq_pow_iff_modEq.mp he')
  rw [root_order l hl0] at hm
  have hi : d-1-i.val<l := by have := i.isLt; omega
  have hj : d-1-j.val<l := by have := j.isLt; omega
  change (d-1-i.val)%l=(d-1-j.val)%l at hm
  rw [Nat.mod_eq_of_lt hi,Nat.mod_eq_of_lt hj] at hm
  apply Fin.ext
  have := i.isLt
  have := j.isLt
  omega

theorem principal_collision_divisor {d l : ℕ} (hl : l≠0)
    (a : Fin d→ℤ) (i j : Fin d) (hij : i≠j)
    (hdvd : (l:ℤ)∣a i-a j) :
    (principalMatrix l a).det=0 := by
  refine (principal_det_iff_collision a).mpr ⟨i,j,hij,?_⟩
  rw [zpow_eq_zpow_iff_modEq,root_order l hl,Int.modEq_iff_dvd]
  simpa [neg_sub] using dvd_neg.mpr hdvd


def first (d : ℕ) (hd : 2≤d) : Fin d := ⟨0,by omega⟩
def last (d : ℕ) (hd : 2≤d) : Fin d := ⟨d-1,by omega⟩

theorem first_ne_last (d : ℕ) (hd : 2≤d) : first d hd≠last d hd := by
  intro he
  have hh := congrArg Fin.val he
  simp [first,last] at hh
  omega

def shiftedWeight {d : ℕ} (γ : Fin d→ℤ) (i : Fin d) : ℤ :=
  γ i + (d:ℤ)-1-(i.val:ℤ)

theorem balanced_gap {d k : ℕ} (hd : 2≤d) (γ : Fin d→ℤ)
    (hmono : Antitone γ) (hsum : ∑ i,γ i=0)
    (hpos : (∑ i,max (γ i) 0)≤(k:ℤ)) (hn : ∃ i,γ i≠0) :
    2≤γ (first d hd)-γ (last d hd) ∧
      γ (first d hd)-γ (last d hd)≤2*(k:ℤ) := by
  classical
  have hneg : (∑ i,max (-γ i) 0)≤(k:ℤ) := by
    have he : ∀ i : Fin d, γ i=max (γ i) 0 - max (-γ i) 0 := by
      intro i
      by_cases hp : 0≤γ i
      · rw [max_eq_left hp,max_eq_right (by omega)]; omega
      · rw [max_eq_right (by omega),max_eq_left (by omega)]; omega
    have hh : (∑ i,γ i)=(∑ i,max (γ i) 0)-(∑ i,max (-γ i) 0) := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl (fun i _=>he i)
    omega
  have hbound : ∀ i : Fin d, -(k:ℤ)≤γ i ∧ γ i≤(k:ℤ) := by
    intro i
    have h1 : max (γ i) 0≤∑ j,max (γ j) 0 :=
      Finset.single_le_sum (fun j _=>le_max_right _ _) (mem_univ i)
    have h2 : max (-γ i) 0≤∑ j,max (-γ j) 0 :=
      Finset.single_le_sum (f:=fun j : Fin d=>max (-γ j) 0) (fun j _=>le_max_right _ _) (mem_univ i)
    have h3 := le_max_left (γ i) 0
    have h4 := le_max_left (-γ i) 0
    omega
  have hfirst : 0<γ (first d hd) := by
    by_contra! hh
    have hall : ∀i:Fin d, γ i≤0 := by
      intro i
      have hle : first d hd ≤ i := by change 0 ≤ i.val; omega
      exact (hmono hle).trans hh
    obtain ⟨i,hi⟩ := hn
    have hlt : γ i<0 := lt_of_le_of_ne (hall i) hi
    have hss : (∑ j,γ j)<∑ _j:Fin d,(0:ℤ) :=
      Finset.sum_lt_sum (fun j _=>hall j) ⟨i,mem_univ _,hlt⟩
    simp [hsum] at hss
  have hlast : γ (last d hd)<0 := by
    by_contra! hh
    have hall : ∀ i:Fin d, 0≤γ i := by
      intro i
      have hle : i≤last d hd := by
        change i.val≤d-1
        have := i.isLt
        omega
      exact hh.trans (hmono hle)
    obtain ⟨i,hi⟩ := hn
    have hlt : 0<γ i := lt_of_le_of_ne (hall i) hi.symm
    have hss : (∑ _j:Fin d,(0:ℤ))<∑ j,γ j :=
      Finset.sum_lt_sum (fun j _=>hall j) ⟨i,mem_univ _,hlt⟩
    simp [hsum] at hss
  have hf := hbound (first d hd)
  have hl := hbound (last d hd)
  omega

theorem balanced_shifted_gap {d k : ℕ} (hd : 2≤d) (γ : Fin d→ℤ)
    (hmono : Antitone γ) (hsum : ∑ i,γ i=0)
    (hpos : (∑ i,max (γ i) 0)≤(k:ℤ)) (hn : ∃ i,γ i≠0) :
    ∃ L:ℕ, d+1≤L ∧ L≤d+2*k-1 ∧
      shiftedWeight γ (first d hd)-shiftedWeight γ (last d hd)=(L:ℤ) := by
  have hg := balanced_gap hd γ hmono hsum hpos hn
  let z := shiftedWeight γ (first d hd)-shiftedWeight γ (last d hd)
  have he : z=γ (first d hd)-γ (last d hd)+(d:ℤ)-1 := by
    dsimp [z,shiftedWeight,first,last]
    have hc : ((d-1:ℕ):ℤ)=(d:ℤ)-1 := by omega
    rw [hc]
    ring
  have hz : 0≤z := by omega
  refine ⟨z.toNat,by omega,by omega,?_⟩
  exact (Int.toNat_of_nonneg hz).symm

theorem balanced_direct_kill {d k : ℕ} (hd : 2≤d) (γ : Fin d→ℤ)
    (hmono : Antitone γ) (hsum : ∑ i,γ i=0)
    (hpos : (∑ i,max (γ i) 0)≤(k:ℤ)) (hn : ∃ i,γ i≠0) :
    ∃ L:ℕ, d+1≤L ∧ L≤d+2*k-1 ∧
      (principalMatrix L (shiftedWeight γ)).det=0 ∧
      (principalMatrix L (fun j : Fin d=>((d-1-j.val:ℕ):ℤ))).det≠0 := by
  obtain ⟨L,hL,hL',he⟩ := balanced_shifted_gap hd γ hmono hsum hpos hn
  refine ⟨L,hL,hL',?_ , principal_denominator_nonzero (by omega) (by omega)⟩
  apply principal_collision_divisor (by omega) _ _ _ (first_ne_last d hd)
  rw [he]


def MinimalLargeDivisor (d l : ℕ) : Prop :=
  d≤l ∧ ∀ a∈range l,d≤a → ¬a∣l

def divisorCandidates (d L : ℕ) : Finset ℕ :=
  (range (L+1)).filter (fun l=>d≤l ∧ l∣L)

theorem divisorCandidates_nonempty (d L : ℕ) (h : d≤L) :
    (divisorCandidates d L).Nonempty :=
  ⟨L,mem_filter.mpr ⟨mem_range.mpr (by omega),h,dvd_refl _⟩⟩

def divisorChoice (d L : ℕ) : ℕ :=
  if h:d≤L then (divisorCandidates d L).min' (divisorCandidates_nonempty d L h) else d

theorem divisorChoice_spec (d L : ℕ) (h : d≤L) :
    d≤divisorChoice d L ∧ divisorChoice d L≤L ∧ divisorChoice d L∣L := by
  have hm : divisorChoice d L∈divisorCandidates d L := by
    rw [divisorChoice,dif_pos h]
    exact Finset.min'_mem _ _
  obtain ⟨hm,h₁,h₂⟩ := mem_filter.mp hm
  exact ⟨h₁,by have := mem_range.mp hm; omega,h₂⟩

theorem divisorChoice_minimal (d L : ℕ) (h : d≤L) :
    MinimalLargeDivisor d (divisorChoice d L) := by
  obtain ⟨h₁,h₂,h₃⟩ := divisorChoice_spec d L h
  refine ⟨h₁,?_⟩
  intro a ha hd hdvd
  have hal : a<divisorChoice d L := mem_range.mp ha
  have ham : a∈divisorCandidates d L :=
    mem_filter.mpr ⟨mem_range.mpr (by omega),hd,hdvd.trans h₃⟩
  have hmin : divisorChoice d L≤a := by
    rw [divisorChoice,dif_pos h]
    exact Finset.min'_le _ _ ham
  omega

theorem minimal_composite_small {d l : ℕ} (hd : 2≤d) (h : MinimalLargeDivisor d l)
    (hn : ¬l.Prime) : l≤(d-1)^2 := by
  have hdl := h.1
  obtain ⟨a,b,ha,hb,he⟩ := (Nat.not_prime_iff_exists_mul_eq (by omega : 2≤l)).mp hn
  have ha' : a<d := by
    by_contra! h'
    exact h.2 a (mem_range.mpr ha) h' ⟨b,he.symm⟩
  have hb' : b<d := by
    by_contra! h'
    exact h.2 b (mem_range.mpr hb) h' ⟨a,by rw [mul_comm,he]⟩
  rw [← he,pow_two]
  exact Nat.mul_le_mul (by omega) (by omega)

def primesUpTo (M : ℕ) : Finset ℕ := (range (M+1)).filter Nat.Prime

noncomputable def primitiveSet (d M : ℕ) : Finset ℕ := by
  classical
  exact (Icc d M).filter (MinimalLargeDivisor d)

theorem primitiveSet_bound (d M : ℕ) (hd : 2≤d) :
    (primitiveSet d M).card≤(primesUpTo M).card+(d-1)^2 := by
  classical
  have hsub : primitiveSet d M⊆primesUpTo M ∪ Icc 1 ((d-1)^2) := by
    intro l hl
    unfold primitiveSet at hl
    obtain ⟨hi,hmin⟩ := mem_filter.mp hl
    obtain ⟨hlo,hhi⟩ := mem_Icc.mp hi
    by_cases hp:l.Prime
    · exact mem_union.mpr (Or.inl (mem_filter.mpr ⟨mem_range.mpr (by omega),hp⟩))
    · exact mem_union.mpr (Or.inr (mem_Icc.mpr ⟨by omega,minimal_composite_small hd hmin hp⟩))
  calc
    _≤(primesUpTo M ∪ Icc 1 ((d-1)^2)).card := card_le_card hsub
    _≤(primesUpTo M).card+(Icc 1 ((d-1)^2)).card := card_union_le _ _
    _=_ := by rw [Nat.card_Icc]; omega

def selectedFactors (d k : ℕ) : Finset ℕ :=
  (Icc (d+1) (d+2*k-1)).image (divisorChoice d)

theorem selectedFactors_bounds (d k : ℕ) (hd : 2≤d) :
    (selectedFactors d k).card≤2*k-1 ∧
      (selectedFactors d k).card≤(primesUpTo (d+2*k-1)).card+(d-1)^2 := by
  constructor
  · have h := card_image_le (s:=Icc (d+1) (d+2*k-1)) (f:=divisorChoice d)
    rw [Nat.card_Icc] at h
    exact h.trans (by omega)
  · classical
    have hsub : selectedFactors d k⊆primitiveSet d (d+2*k-1) := by
      intro l hl
      obtain ⟨L,hL,rfl⟩ := mem_image.mp hl
      obtain ⟨hlo,hhi⟩ := mem_Icc.mp hL
      have h := divisorChoice_spec d L (by omega)
      unfold primitiveSet
      exact mem_filter.mpr ⟨mem_Icc.mpr ⟨h.1,h.2.1.trans hhi⟩,
        divisorChoice_minimal d L (by omega)⟩
    exact (card_le_card hsub).trans (primitiveSet_bound _ _ hd)

theorem balanced_selected_kill {d k : ℕ} (hd : 2≤d) (γ : Fin d→ℤ)
    (hmono : Antitone γ) (hsum : ∑ i,γ i=0)
    (hpos : (∑ i,max (γ i) 0)≤(k:ℤ)) (hn : ∃ i,γ i≠0) :
    ∃ l∈selectedFactors d k,
      (principalMatrix l (shiftedWeight γ)).det=0 ∧
      (principalMatrix l (fun j : Fin d=>((d-1-j.val:ℕ):ℤ))).det≠0 := by
  obtain ⟨L,hL,hL',he⟩ := balanced_shifted_gap hd γ hmono hsum hpos hn
  let l := divisorChoice d L
  have hl := divisorChoice_spec d L (by omega)
  have hmem : l∈selectedFactors d k := mem_image.mpr ⟨L,mem_Icc.mpr ⟨hL,hL'⟩,rfl⟩
  refine ⟨l,hmem,?_ ,principal_denominator_nonzero hl.1 (by omega)⟩
  apply principal_collision_divisor (by omega) _ _ _ (first_ne_last d hd)
  rw [he]
  exact_mod_cast hl.2.2


theorem staircase_vandermonde_identity {d : ℕ} (r : ℕ) (z : Fin d→ℂˣ) :
    (Matrix.vandermonde (fun i : Fin d=>(z i:ℂ)^r)).det =
      staircase r z * (Matrix.vandermonde (fun i : Fin d=>(z i:ℂ))).det := by
  rw [Matrix.det_vandermonde,Matrix.det_vandermonde,staircase,← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i hi
  have hf : univ.filter (fun j : Fin d=>i<j)=Ioi i := by
    ext j
    simp
  rw [hf,← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro j hj
  have he := geomFactor_mul r (z i) (z j)
  linear_combination he

theorem staircase_vandermonde_ratio {d : ℕ} (r : ℕ) (z : Fin d→ℂˣ)
    (hz : Function.Injective z) :
    (Matrix.vandermonde (fun i : Fin d=>(z i:ℂ)^r)).det /
      (Matrix.vandermonde (fun i : Fin d=>(z i:ℂ))).det = staircase r z := by
  have hden : (Matrix.vandermonde (fun i : Fin d=>(z i:ℂ))).det≠0 :=
    Matrix.det_vandermonde_ne_zero_iff.mpr (fun i j h=>hz (Units.ext h))
  rw [staircase_vandermonde_identity]
  field_simp


def staircaseWeight (d m : ℕ) (i : Fin d) : ℤ :=
  (m:ℤ)*((d:ℤ)-1-2*(i.val:ℤ))

theorem arithmetic_weight_sum (d m n : ℕ) :
    (∑ i∈range n,(m:ℤ)*((d:ℤ)-1-2*(i:ℤ))) =
      (m:ℤ)*(n:ℤ)*((d:ℤ)-(n:ℤ)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,ih,Nat.cast_succ]
    ring

theorem staircaseWeight_sum (d m : ℕ) : ∑ i,staircaseWeight d m i=0 := by
  unfold staircaseWeight
  rw [Fin.sum_univ_eq_sum_range (fun i : ℕ => (m:ℤ)*((d:ℤ)-1-2*(i:ℤ)))]
  rw [arithmetic_weight_sum]
  ring

theorem staircaseWeight_antitone (d m : ℕ) : Antitone (staircaseWeight d m) := by
  intro i j hij
  unfold staircaseWeight
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have hij' : (i.val:ℤ)≤(j.val:ℤ) := by exact_mod_cast hij
  omega

theorem staircaseWeight_positive_sum (d m : ℕ) :
    (∑ i,max (staircaseWeight d m i) 0)=
      (m:ℤ)*(d/2:ℕ)*((d:ℤ)-(d/2:ℕ)) := by
  unfold staircaseWeight
  rw [Fin.sum_univ_eq_sum_range (fun i : ℕ => max ((m:ℤ)*((d:ℤ)-1-2*(i:ℤ))) 0)]
  let q := d/2
  have hq : q≤d := by dsimp [q]; omega
  let f : ℕ→ℤ := fun i=>max ((m:ℤ)*((d:ℤ)-1-2*(i:ℤ))) 0
  change (∑ i∈range d,f i) = _
  have he : (∑ i∈range q,f i)=∑ i∈range d,f i := by
    apply Finset.sum_subset (Finset.range_mono hq)
    intro i hi hnot
    have hi' := mem_range.mp hi
    have hni : q ≤ i := by simpa using hnot
    have hnon : (d:ℤ)-1-2*(i:ℤ)≤0 := by dsimp [q] at hni; omega
    exact max_eq_right (mul_nonpos_of_nonneg_of_nonpos (by positivity) hnon)
  rw [← he]
  have he' : (∑ i∈range q,f i)=∑ i∈range q,(m:ℤ)*((d:ℤ)-1-2*(i:ℤ)) := by
    apply Finset.sum_congr rfl
    intro i hi
    have hi' := mem_range.mp hi
    have hnon : 0≤(d:ℤ)-1-2*(i:ℤ) := by dsimp [q] at hi'; omega
    exact max_eq_left (mul_nonneg (by positivity) hnon)
  rw [he',arithmetic_weight_sum]

def C (d : ℕ) : ℕ := d*d/4

theorem C_factor (d : ℕ) : C d=(d/2)*(d-d/2) := by
  let q := d/2
  have hq : q≤d := by dsimp [q]; omega
  have hcases : d=2*q∨d=2*q+1 := by dsimp [q]; omega
  have hlow : 4*(q*(d-q))≤d*d := by
    have hsub : d-q+q=d := Nat.sub_add_cancel hq
    rcases hcases with h|h <;> nlinarith
  have hhigh : d*d<4*(q*(d-q)+1) := by
    have hsub : d-q+q=d := Nat.sub_add_cancel hq
    rcases hcases with h|h <;> nlinarith
  unfold C
  change d*d/4=q*(d-q)
  omega

theorem staircaseWeight_budget (d m : ℕ) :
    (∑ i,max (staircaseWeight d m i) 0)=(m*C d:ℕ) := by
  rw [staircaseWeight_positive_sum,C_factor]
  have hq : d/2≤d := by omega
  push_cast [Nat.cast_sub hq]
  ring

theorem staircaseWeight_shifted (d m : ℕ) (i : Fin d) :
    shiftedWeight (staircaseWeight d m) i =
      (2*(m:ℤ)+1)*((d:ℤ)-1-(i.val:ℤ))-(m:ℤ)*((d:ℤ)-1) := by
  unfold shiftedWeight staircaseWeight
  ring

theorem all_order_staircase_lower {d k m : ℕ} (hd : 2≤d) (Z : Fin m→Fin d→ℂˣ)
    (hkill : ∀ j:ℕ, 1≤j→j*C d≤k→(∏ i,staircase (2*j+1) (Z i))=0) :
    (oddPrimes (k/C d)).card≤m*(d-1) := by
  apply staircase_factor_count (by omega : 0<d) Z
  · intro p hp
    exact ((oddPrimes_mem _ _).mp hp).1
  · intro p hp
    obtain ⟨j,hj,hjk,he⟩ := odd_prime_index hp
    rw [he]
    apply hkill j hj
    exact (Nat.mul_le_mul_right _ hjk).trans (Nat.div_mul_le_self _ _)

end ComplexSpectrum






end OrbitalDesign


#print axioms OrbitalDesign.powered_mul
#print axioms OrbitalDesign.powered_strict_drop
#print axioms OrbitalDesign.prime_not_dvd_prod
#print axioms OrbitalDesign.prime_capacity_power
#print axioms OrbitalDesign.prime_capacity
#print axioms OrbitalDesign.finite_factor_lower
#print axioms OrbitalDesign.geomFactor_self
#print axioms OrbitalDesign.geomFactor_mul
#print axioms OrbitalDesign.geomFactor_zero_iff
#print axioms OrbitalDesign.geomFactor_prime_iff
#print axioms OrbitalDesign.spectralSet_card
#print axioms OrbitalDesign.staircase_zero_iff
#print axioms OrbitalDesign.staircase_prime_iff
#print axioms OrbitalDesign.staircase_prime_capacity
#print axioms OrbitalDesign.staircase_factor_count
#print axioms OrbitalDesign.root_order
#print axioms OrbitalDesign.root_norm
#print axioms OrbitalDesign.oddPrimes_mem
#print axioms OrbitalDesign.odd_prime_divisor
#print axioms OrbitalDesign.odd_prime_index
#print axioms OrbitalDesign.qubitSpectrum_norm
#print axioms OrbitalDesign.qubit_kills_multiple
#print axioms OrbitalDesign.qubit_optimal_family
#print axioms OrbitalDesign.qubit_optimal_lower
#print axioms OrbitalDesign.qubit_exact_count
#print axioms OrbitalDesign.principalSpectrum_norm
#print axioms OrbitalDesign.principalMatrix_vandermonde
#print axioms OrbitalDesign.principal_det_iff_collision
#print axioms OrbitalDesign.principal_denominator_nonzero
#print axioms OrbitalDesign.principal_collision_divisor
#print axioms OrbitalDesign.first_ne_last
#print axioms OrbitalDesign.balanced_gap
#print axioms OrbitalDesign.balanced_shifted_gap
#print axioms OrbitalDesign.balanced_direct_kill
#print axioms OrbitalDesign.divisorCandidates_nonempty
#print axioms OrbitalDesign.divisorChoice_spec
#print axioms OrbitalDesign.divisorChoice_minimal
#print axioms OrbitalDesign.minimal_composite_small
#print axioms OrbitalDesign.primitiveSet_bound
#print axioms OrbitalDesign.selectedFactors_bounds
#print axioms OrbitalDesign.balanced_selected_kill
#print axioms OrbitalDesign.staircase_vandermonde_identity
#print axioms OrbitalDesign.staircase_vandermonde_ratio
#print axioms OrbitalDesign.arithmetic_weight_sum
#print axioms OrbitalDesign.staircaseWeight_sum
#print axioms OrbitalDesign.staircaseWeight_antitone
#print axioms OrbitalDesign.staircaseWeight_positive_sum
#print axioms OrbitalDesign.C_factor
#print axioms OrbitalDesign.staircaseWeight_budget
#print axioms OrbitalDesign.staircaseWeight_shifted
#print axioms OrbitalDesign.all_order_staircase_lower
