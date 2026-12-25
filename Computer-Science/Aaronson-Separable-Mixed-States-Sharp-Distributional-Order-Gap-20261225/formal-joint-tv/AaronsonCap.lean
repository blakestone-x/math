module
public import Mathlib.Data.Real.Sqrt
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Abel

@[expose] public section
namespace AaronsonCap
open scoped BigOperators
open Finset

variable {ι : Type*} [DecidableEq ι]

/-- Exact capped-simplex squared-mass upper bound for a sum between k and k+1. -/
theorem cap_unit_exact (s : Finset ι) (u : ι → ℝ)
    (hn : ∀ i ∈ s, 0 ≤ u i) (hc : ∀ i ∈ s, u i ≤ 1) (k : ℕ)
    (hlo : (k : ℝ) ≤ ∑ i ∈ s,u i)
    (hhi : (∑ i ∈ s,u i) ≤ (k : ℝ)+1) :
    (∑ i ∈ s,(u i)^2) ≤ (k : ℝ)+((∑ i ∈ s,u i)-(k : ℝ))^2 := by
  induction s using Finset.induction_on generalizing k with
  | empty =>
    simp only [Finset.sum_empty] at hlo hhi ⊢
    positivity
  | @insert a s ha ih =>
    have han:=hn a (mem_insert_self a s)
    have hac:=hc a (mem_insert_self a s)
    have hsn : ∀ i ∈ s, 0 ≤ u i := fun i hi => hn i (mem_insert_of_mem hi)
    have hsc : ∀ i ∈ s, u i ≤ 1 := fun i hi => hc i (mem_insert_of_mem hi)
    have hspos : 0 ≤ ∑ i ∈ s,u i := Finset.sum_nonneg hsn
    simp only [Finset.sum_insert ha] at hlo hhi ⊢
    by_cases hsk : (k : ℝ) ≤ ∑ i ∈ s,u i
    · have hb : (∑ i ∈ s,u i) ≤ (k : ℝ)+1 := by linarith
      have hi := ih hsn hsc k hsk hb
      have hp:=mul_nonneg han (sub_nonneg.mpr hsk)
      nlinarith
    · have hkt : (∑ i ∈ s,u i) < (k : ℝ) := lt_of_not_ge hsk
      cases k with
      | zero => norm_num at hkt; linarith
      | succ k =>
        push_cast at hlo hhi hkt ⊢
        have hsl : (k : ℝ) ≤ ∑ i ∈ s,u i := by linarith
        have hsu : (∑ i ∈ s,u i) ≤ (k : ℝ)+1 := le_of_lt hkt
        have hi := ih hsn hsc k hsl hsu
        have hp := mul_nonneg (sub_nonneg.mpr hac)
          (show 0 ≤ (k : ℝ)+1-(∑ i ∈ s,u i) by linarith)
        nlinarith

/-- At most S total unit-capped mass; the same sharp envelope. -/
theorem cap_unit_le (s : Finset ι) (u : ι → ℝ)
    (hn : ∀ i ∈ s, 0 ≤ u i) (hc : ∀ i ∈ s, u i ≤ 1)
    (k : ℕ) (S : ℝ) (hlo : (k : ℝ) ≤ S) (hhi : S ≤ (k : ℝ)+1)
    (hs : (∑ i ∈ s,u i) ≤ S) :
    (∑ i ∈ s,(u i)^2) ≤ (k : ℝ)+(S-(k : ℝ))^2 := by
  by_cases hsk : (k : ℝ) ≤ ∑ i ∈ s,u i
  · have hi:=cap_unit_exact s u hn hc k hsk (le_trans hs hhi)
    have hp:=mul_nonneg (sub_nonneg.mpr hs)
      (show 0 ≤ S+(∑ i ∈ s,u i)-2*(k:ℝ) by linarith)
    nlinarith
  · have hb : (∑ i ∈ s,u i^2) ≤ ∑ i ∈ s,u i := by
      apply Finset.sum_le_sum
      intro i hi
      have hp:=mul_nonneg (hn i hi) (sub_nonneg.mpr (hc i hi))
      nlinarith
    have hk : (∑ i ∈ s,u i) < (k : ℝ) := lt_of_not_ge hsk
    nlinarith [sq_nonneg (S-(k:ℝ))]

/-- Arbitrary positive cap c; the total mass is at most one. -/
theorem cap_mass_bound (s : Finset ι) (u : ι → ℝ) (c : ℝ)
    (hcpos : 0 < c) (hn : ∀ i ∈ s, 0 ≤ u i) (hc : ∀ i ∈ s, u i ≤ c)
    (k : ℕ) (hlo : (k : ℝ)*c ≤ 1) (hhi : 1 ≤ ((k : ℝ)+1)*c)
    (hs : (∑ i ∈ s,u i) ≤ 1) :
    (∑ i ∈ s,(u i)^2) ≤ (k : ℝ)*c^2+(1-(k : ℝ)*c)^2 := by
  have h := cap_unit_le s (fun i => u i/c)
    (fun i hi => div_nonneg (hn i hi) (le_of_lt hcpos))
    (fun i hi => (div_le_iff₀ hcpos).mpr (by simpa using hc i hi))
    k (1/c) ((le_div_iff₀ hcpos).mpr hlo) ((div_le_iff₀ hcpos).mpr hhi)
    (by simp only [div_eq_mul_inv, ← Finset.sum_mul]; exact mul_le_mul_of_nonneg_right hs (inv_nonneg.mpr (le_of_lt hcpos)))
  simp only [div_pow] at h
  simp only [div_eq_mul_inv, ← Finset.sum_mul] at h
  rw [← div_eq_mul_inv] at h
  have h1 := (div_le_iff₀ (sq_pos_of_pos hcpos)).mp h
  have hne : c ≠ 0 := ne_of_gt hcpos
  have he : ((k:ℝ)+(1/c-(k:ℝ))^2)*c^2=(k:ℝ)*c^2+(1-(k:ℝ)*c)^2 := by
    field_simp
    <;> ring
  simp only [div_eq_mul_inv] at he
  rwa [he] at h1

/-- Cauchy-Schwarz on the capped overlap of two stochastic rows. -/
theorem capped_overlap_bound (s : Finset ι) (x r : ι → ℝ) (c : ℝ) (k : ℕ)
    (hc : 0 < c) (hx : ∀ i ∈ s, 0 ≤ x i) (hr : ∀ i ∈ s, 0 ≤ r i)
    (hsx : (∑ i ∈ s,x i)=1) (hsr : (∑ i ∈ s,r i)=1)
    (hlo : (k : ℝ)*c ≤ 1) (hhi : 1 ≤ ((k : ℝ)+1)*c) :
    (∑ i ∈ s,min (c^2) (x i*r i)) ≤ (k : ℝ)*c^2+(1-(k : ℝ)*c)^2 := by
  let u : ι → ℝ := fun i => Real.sqrt (min (c^2) (x i*r i))
  let y : ι → ℝ := fun i => Real.sqrt (x i*r i)
  have hu : ∀ i ∈ s, u i ^ 2 = min (c^2) (x i*r i) := by
    intro i hi
    exact Real.sq_sqrt (le_min (sq_nonneg c) (mul_nonneg (hx i hi) (hr i hi)))
  have hy : ∀ i ∈ s, y i ^ 2 = x i*r i := fun i hi => Real.sq_sqrt (mul_nonneg (hx i hi) (hr i hi))
  have hcs := Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul s hx hr hy
  rw [hsx,hsr,mul_one] at hcs
  have hys : 0 ≤ ∑ i ∈ s,y i := Finset.sum_nonneg (fun i hi => Real.sqrt_nonneg _)
  have hys1 : (∑ i ∈ s,y i) ≤ 1 := by nlinarith
  have hun : ∀ i ∈ s, 0 ≤ u i := fun i hi => Real.sqrt_nonneg _
  have huc : ∀ i ∈ s, u i ≤ c := by
    intro i hi
    have hm := min_le_left (c^2) (x i*r i)
    have hs := hu i hi
    have hnon := hun i hi
    nlinarith
  have hus : (∑ i ∈ s,u i) ≤ 1 := by
    refine le_trans (Finset.sum_le_sum ?_) hys1
    intro i hi
    exact Real.sqrt_le_sqrt (min_le_right _ _)
  have h := cap_mass_bound s u c hc hun huc k hlo hhi hus
  have he : (∑ i ∈ s,u i^2) = ∑ i ∈ s,min (c^2) (x i*r i) := Finset.sum_congr rfl hu
  rwa [he] at h


noncomputable def profile (k : ℕ) (c : ℝ) (i : ℕ) : ℝ :=
  if i < k then c else if i = k then 1-(k:ℝ)*c else 0

theorem profile_bounds (k : ℕ) (c : ℝ) (hc : 0 ≤ c)
    (hlo : (k:ℝ)*c ≤ 1) (hhi : 1 ≤ ((k:ℝ)+1)*c) (i : ℕ) :
    0 ≤ profile k c i ∧ profile k c i ≤ c := by
  unfold profile
  split_ifs <;> constructor <;> linarith

theorem profile_sum (q k : ℕ) (c : ℝ) (hk : k+1 ≤ q) :
    (∑ i ∈ range q,profile k c i)=1 := by
  have hi : ∑ i ∈ range k,profile k c i = (k:ℝ)*c := by
    calc
      _ = ∑ _i ∈ range k,c := Finset.sum_congr rfl (fun i hi => by simp [profile,mem_range.mp hi])
      _ = _ := by simp
  have hs : range (k+1) ⊆ range q := Finset.range_mono hk
  rw [← Finset.sum_subset hs (fun i hi hni => by
    have hn : k < i := by
      have hh : ¬ i < k+1 := fun h => hni (mem_range.mpr h)
      omega
    simp [profile,not_lt.mpr (le_of_lt hn),ne_of_gt hn])]
  rw [Finset.sum_range_succ,hi]
  simp [profile]

theorem profile_sum_sq (q k : ℕ) (c : ℝ) (hk : k+1 ≤ q) :
    (∑ i ∈ range q,(profile k c i)^2)=(k:ℝ)*c^2+(1-(k:ℝ)*c)^2 := by
  have hi : ∑ i ∈ range k,(profile k c i)^2 = (k:ℝ)*c^2 := by
    calc
      _ = ∑ _i ∈ range k,c^2 := Finset.sum_congr rfl (fun i hi => by simp [profile,mem_range.mp hi])
      _ = _ := by simp
  have hs : range (k+1) ⊆ range q := Finset.range_mono hk
  rw [← Finset.sum_subset hs (fun i hi hni => by
    have hn : k < i := by
      have hh : ¬ i < k+1 := fun h => hni (mem_range.mpr h)
      omega
    simp [profile,not_lt.mpr (le_of_lt hn),ne_of_gt hn])]
  rw [Finset.sum_range_succ,hi]
  simp [profile]

variable (q : ℕ) [NeZero q]

noncomputable def cyclicProfile (k : ℕ) (c : ℝ) (i : ZMod q) : ℝ :=
  profile k c ((ZMod.finEquiv q).symm i).val

theorem cyclicProfile_sum (k : ℕ) (c : ℝ) (hk : k+1 ≤ q) :
    (∑ i : ZMod q,cyclicProfile q k c i)=1 := by
  have h := (ZMod.finEquiv q).toEquiv.sum_comp (cyclicProfile q k c)
  simp only [cyclicProfile, RingEquiv.toEquiv_eq_coe, EquivLike.coe_coe, RingEquiv.symm_apply_apply] at h
  unfold cyclicProfile
  rw [← h, Fin.sum_univ_eq_sum_range]
  exact profile_sum q k c hk

theorem cyclicProfile_sum_sq (k : ℕ) (c : ℝ) (hk : k+1 ≤ q) :
    (∑ i : ZMod q,(cyclicProfile q k c i)^2)=(k:ℝ)*c^2+(1-(k:ℝ)*c)^2 := by
  have h := (ZMod.finEquiv q).toEquiv.sum_comp (fun i => (cyclicProfile q k c i)^2)
  simp only [cyclicProfile, RingEquiv.toEquiv_eq_coe, EquivLike.coe_coe, RingEquiv.symm_apply_apply] at h
  unfold cyclicProfile
  rw [← h, Fin.sum_univ_eq_sum_range (fun i => (profile k c i)^2)]
  exact profile_sum_sq q k c hk

/-- The permutation z ↦ z-j-a on the cyclic label group. -/
def transEquiv (j a : ZMod q) : ZMod q ≃ ZMod q where
  toFun z := z-j-a
  invFun z := z+a+j
  left_inv z := by ring
  right_inv z := by ring

/-- The permutation z ↦ b-j-z on the cyclic label group. -/
def reflectEquiv (b j : ZMod q) : ZMod q ≃ ZMod q where
  toFun z := b-j-z
  invFun z := b-j-z
  left_inv z := by ring
  right_inv z := by ring

noncomputable def cyclicKernel (k : ℕ) (c : ℝ) (a j b : ZMod q) : ℝ :=
  cyclicProfile q k c (b-j-a)

theorem cyclicKernel_stochastic (k : ℕ) (c : ℝ) (hk : k+1 ≤ q)
    (hc : 0 ≤ c) (hlo : (k:ℝ)*c ≤ 1) (hhi : 1 ≤ ((k:ℝ)+1)*c) :
    (∀ a j b, 0 ≤ cyclicKernel q k c a j b ∧ cyclicKernel q k c a j b ≤ c) ∧
    (∀ a j, (∑ b : ZMod q,cyclicKernel q k c a j b)=1) ∧
    (∀ a b, (∑ j : ZMod q,cyclicKernel q k c a j b)=1) ∧
    (∀ j b, (∑ a : ZMod q,cyclicKernel q k c a j b)=1) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro a j b
    exact profile_bounds k c hc hlo hhi _
  · intro a j
    change (∑ b : ZMod q,cyclicProfile q k c (transEquiv q j a b))=1
    rw [(transEquiv q j a).sum_comp]
    exact cyclicProfile_sum q k c hk
  · intro a b
    have h := (reflectEquiv q b a).sum_comp (cyclicProfile q k c)
    calc
      _ = ∑ j : ZMod q,cyclicProfile q k c (reflectEquiv q b a j) := by
        apply Finset.sum_congr rfl
        intro j hj
        change cyclicProfile q k c (b-j-a) = cyclicProfile q k c (b-a-j)
        congr 1
        ring
      _ = _ := h.trans (cyclicProfile_sum q k c hk)
  · intro j b
    change (∑ a : ZMod q,cyclicProfile q k c (reflectEquiv q b j a))=1
    rw [(reflectEquiv q b j).sum_comp]
    exact cyclicProfile_sum q k c hk

theorem cyclicKernel_overlap (k : ℕ) (c : ℝ) (hk : k+1 ≤ q)
    (hc : 0 ≤ c) (hlo : (k:ℝ)*c ≤ 1) (hhi : 1 ≤ ((k:ℝ)+1)*c) (a j : ZMod q) :
    (∑ b : ZMod q,min (c^2) (cyclicKernel q k c a j b * cyclicKernel q k c a j b))
      = (k:ℝ)*c^2+(1-(k:ℝ)*c)^2 := by
  have hn := (cyclicKernel_stochastic q k c hk hc hlo hhi).1
  calc
    _ = ∑ b : ZMod q, (cyclicKernel q k c a j b)^2 := by
      apply Finset.sum_congr rfl
      intro b hb
      obtain ⟨hp,hb⟩:=hn a j b
      have hmul:=mul_nonneg (sub_nonneg.mpr hb) (show 0≤c+cyclicKernel q k c a j b by linarith)
      rw [← sq]
      exact min_eq_right (by nlinarith)
    _ = ∑ b : ZMod q, (cyclicProfile q k c b)^2 := by
      exact (transEquiv q j a).sum_comp (fun b => (cyclicProfile q k c b)^2)
    _ = _ := cyclicProfile_sum_sq q k c hk


/-- The normalized overlap of two local Markov kernels, on the matching
    output labels of the forced reference law. -/
noncomputable def overlap (c : ℝ) (X R : ZMod q → ZMod q → ZMod q → ℝ) : ℝ :=
  (∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,min (c^2) (X a j b*R j b a))/(q:ℝ)^2

noncomputable def optimalOverlap (k : ℕ) (c : ℝ) : ℝ :=
  (k:ℝ)*c^2+(1-(k:ℝ)*c)^2

theorem overlap_upper (k : ℕ) (c : ℝ) (hc : 0<c)
    (hlo : (k:ℝ)*c≤1) (hhi : 1≤((k:ℝ)+1)*c)
    (X R : ZMod q → ZMod q → ZMod q → ℝ)
    (hx : ∀ a j b,0≤X a j b) (hr : ∀ j b a,0≤R j b a)
    (hsx : ∀ a j,(∑ b : ZMod q,X a j b)=1)
    (hsr : ∀ j a,(∑ b : ZMod q,R j b a)=1) :
    overlap q c X R ≤ optimalOverlap k c := by
  have hq : (0:ℝ)<q := by exact_mod_cast (Nat.pos_of_ne_zero (NeZero.ne q))
  have h : (∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,min (c^2) (X a j b*R j b a))
      ≤ ∑ _a : ZMod q,∑ _j : ZMod q,optimalOverlap k c := by
    apply Finset.sum_le_sum
    intro a ha
    apply Finset.sum_le_sum
    intro j hj
    exact capped_overlap_bound univ (X a j) (fun b => R j b a) c k hc
      (fun b _=>hx a j b) (fun b _=>hr j b a) (hsx a j) (hsr j a) hlo hhi
  simp only [sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul] at h
  unfold overlap
  apply (div_le_iff₀ (sq_pos_of_pos hq)).mpr
  calc
    _ ≤ (q:ℝ)*((q:ℝ)*optimalOverlap k c) := h
    _ = _ := by ring

theorem overlap_cyclic_exact (k : ℕ) (c : ℝ) (hk : k+1≤q)
    (hc : 0≤c) (hlo : (k:ℝ)*c≤1) (hhi : 1≤((k:ℝ)+1)*c) :
    overlap q c (cyclicKernel q k c) (fun j b a=>cyclicKernel q k c a j b)
      = optimalOverlap k c := by
  have hq : (0:ℝ)<q := by exact_mod_cast (Nat.pos_of_ne_zero (NeZero.ne q))
  unfold overlap
  simp_rw [cyclicKernel_overlap q k c hk hc hlo hhi]
  simp only [sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul]
  unfold optimalOverlap
  field_simp
  <;> ring

theorem sqrt_cap_arithmetic (hq : 2≤q) :
    0 < 1/Real.sqrt (q:ℝ) ∧
    (Nat.sqrt q:ℝ)*(1/Real.sqrt (q:ℝ)) ≤ 1 ∧
    1 ≤ ((Nat.sqrt q:ℝ)+1)*(1/Real.sqrt (q:ℝ)) ∧
    Nat.sqrt q+1≤q := by
  have hp : (0:ℝ)<q := by exact_mod_cast (show 0<q by omega)
  have hs : 0<Real.sqrt (q:ℝ) := Real.sqrt_pos.2 hp
  have h1 := Real.nat_sqrt_le_real_sqrt (a:=q)
  have h2 := Real.real_sqrt_lt_nat_sqrt_succ (a:=q)
  refine ⟨one_div_pos.mpr hs,?_,?_,?_⟩
  · rw [mul_one_div]
    exact (div_le_iff₀ hs).mpr (by simpa using h1)
  · rw [mul_one_div]
    exact (le_div_iff₀ hs).mpr (by simpa using le_of_lt h2)
  · have hq1 : (1:ℝ)<q := by exact_mod_cast (show 1<q by omega)
    have hsq := Real.sq_sqrt (le_of_lt hp)
    have hlt : Real.sqrt (q:ℝ)<q := by nlinarith
    have hh : (Nat.sqrt q:ℝ)<q := lt_of_le_of_lt h1 hlt
    exact Nat.succ_le_of_lt (by exact_mod_cast hh)

theorem optimalOverlap_formula (hq : 2≤q) :
    optimalOverlap (Nat.sqrt q) (1/Real.sqrt (q:ℝ))
      = (Nat.sqrt q:ℝ)/(q:ℝ)+(1-(Nat.sqrt q:ℝ)/Real.sqrt (q:ℝ))^2 := by
  have hp : (0:ℝ)<q := by exact_mod_cast (show 0<q by omega)
  have hs : 0<Real.sqrt (q:ℝ) := Real.sqrt_pos.2 hp
  unfold optimalOverlap
  rw [mul_one_div,div_pow,Real.sq_sqrt (le_of_lt hp)]
  simp [div_eq_mul_inv]

/-- The exact upper overlap for all local stochastic rows in dimension q,
    attained by an explicit pair of cyclic doubly stochastic kernels. -/
theorem exact_cyclic_optimization (hq : 2≤q) :
    let c := 1/Real.sqrt (q:ℝ)
    let k := Nat.sqrt q
    (∀ X R : ZMod q → ZMod q → ZMod q → ℝ,
      (∀ a j b,0≤X a j b) → (∀ j b a,0≤R j b a) →
      (∀ a j,(∑ b : ZMod q,X a j b)=1) →
      (∀ j a,(∑ b : ZMod q,R j b a)=1) →
      overlap q c X R ≤ (k:ℝ)/(q:ℝ)+(1-(k:ℝ)/Real.sqrt (q:ℝ))^2) ∧
    (∃ X R : ZMod q → ZMod q → ZMod q → ℝ,
      (∀ a j b,0≤X a j b) ∧ (∀ j b a,0≤R j b a) ∧
      (∀ a j,(∑ b : ZMod q,X a j b)=1) ∧
      (∀ a b,(∑ j : ZMod q,X a j b)=1) ∧
      (∀ j a,(∑ b : ZMod q,R j b a)=1) ∧
      (∀ j b,(∑ a : ZMod q,R j b a)=1) ∧
      overlap q c X R = (k:ℝ)/(q:ℝ)+(1-(k:ℝ)/Real.sqrt (q:ℝ))^2) := by
  dsimp only
  obtain ⟨hc,hlo,hhi,hk⟩:=sqrt_cap_arithmetic q hq
  constructor
  · intro X R hx hr hsx hsr
    rw [← optimalOverlap_formula q hq]
    exact overlap_upper q _ _ hc hlo hhi X R hx hr hsx hsr
  · let X := cyclicKernel q (Nat.sqrt q) (1/Real.sqrt (q:ℝ))
    let R := fun j b a=>X a j b
    obtain ⟨hn,hs1,hs2,hs3⟩ := cyclicKernel_stochastic q _ _ hk (le_of_lt hc) hlo hhi
    refine ⟨X,R,fun a j b=>(hn a j b).1,fun j b a=>(hn a j b).1,hs1,hs2,(fun j a=>hs1 a j),?_,?_⟩
    · intro j b
      exact hs3 j b
    · rw [← optimalOverlap_formula q hq]
      exact overlap_cyclic_exact q _ _ hk (le_of_lt hc) hlo hhi


noncomputable def referenceJoint (a j b h : ZMod q) : ℝ :=
  (if h=b then 1 else 0)/(q:ℝ)^3

noncomputable def reverseJoint (X R : ZMod q → ZMod q → ZMod q → ℝ)
    (a j b h : ZMod q) : ℝ := X a j b*R j h a/(q:ℝ)^2

noncomputable def jointSum (P : ZMod q → ZMod q → ZMod q → ZMod q → ℝ) : ℝ :=
  ∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,∑ h : ZMod q,P a j b h

noncomputable def jointTV (P Q : ZMod q → ZMod q → ZMod q → ZMod q → ℝ) : ℝ :=
  jointSum q (fun a j b h=>|P a j b h-Q a j b h|)/2

theorem referenceJoint_mass : jointSum q (referenceJoint q)=1 := by
  have hq : (0:ℝ)<q := by exact_mod_cast (Nat.pos_of_ne_zero (NeZero.ne q))
  have h : ∀ a j b : ZMod q, (∑ h : ZMod q,referenceJoint q a j b h)=1/(q:ℝ)^3 := by
    intro a j b
    classical
    rw [Finset.sum_eq_single b]
    · simp [referenceJoint]
    · intro i hi hne
      simp [referenceJoint,hne]
    · simp
  unfold jointSum
  simp_rw [h]
  simp only [sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul]
  field_simp

theorem reverseJoint_mass (X R : ZMod q → ZMod q → ZMod q → ℝ)
    (hsx : ∀ a j,(∑ b : ZMod q,X a j b)=1)
    (hsr : ∀ j a,(∑ b : ZMod q,R j b a)=1) :
    jointSum q (reverseJoint q X R)=1 := by
  have hq : (0:ℝ)<q := by exact_mod_cast (Nat.pos_of_ne_zero (NeZero.ne q))
  have h : ∀ a j b : ZMod q,(∑ h : ZMod q,reverseJoint q X R a j b h)=X a j b/(q:ℝ)^2 := by
    intro a j b
    unfold reverseJoint
    simp only [div_eq_mul_inv,← Finset.sum_mul,← Finset.mul_sum,hsr,mul_one]
  have h2 : ∀ a j : ZMod q,(∑ b : ZMod q,X a j b/(q:ℝ)^2)=1/(q:ℝ)^2 := by
    intro a j
    simp only [div_eq_mul_inv,← Finset.sum_mul,hsx]
  unfold jointSum
  simp_rw [h,h2]
  simp only [sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul]
  field_simp

theorem jointTV_overlap (P Q : ZMod q → ZMod q → ZMod q → ZMod q → ℝ)
    (hp : jointSum q P=1) (hq : jointSum q Q=1) :
    jointTV q P Q = 1-jointSum q (fun a j b h=>min (P a j b h) (Q a j b h)) := by
  have hid : ∀ x y : ℝ, |x-y|=x+y-2*min x y := by
    intro x y
    by_cases h : x≤y
    · rw [min_eq_left h,abs_of_nonpos (sub_nonpos.mpr h)]
      ring
    · have hh : y≤x := le_of_lt (lt_of_not_ge h)
      rw [min_eq_right hh,abs_of_nonneg (sub_nonneg.mpr hh)]
      ring
  unfold jointTV jointSum at *
  simp_rw [hid,Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum]
  rw [hp,hq]
  ring

theorem reference_reverse_overlap (X R : ZMod q → ZMod q → ZMod q → ℝ)
    (hx : ∀ a j b,0≤X a j b) (hr : ∀ j b a,0≤R j b a) :
    jointSum q (fun a j b h=>min (referenceJoint q a j b h) (reverseJoint q X R a j b h))
       = overlap q (1/Real.sqrt (q:ℝ)) X R := by
  have hq : (0:ℝ)<q := by exact_mod_cast (Nat.pos_of_ne_zero (NeZero.ne q))
  have hs : 0<Real.sqrt (q:ℝ) := Real.sqrt_pos.2 hq
  have hmatch : ∀ a j b : ZMod q,
      (∑ h : ZMod q,min (referenceJoint q a j b h) (reverseJoint q X R a j b h))
        = min (1/(q:ℝ)) (X a j b*R j b a)/(q:ℝ)^2 := by
    intro a j b
    classical
    rw [Finset.sum_eq_single b]
    · simp only [referenceJoint,reverseJoint,if_pos,eq_self]
      have he : (1/(q:ℝ)^3)=(1/(q:ℝ))/(q:ℝ)^2 := by field_simp
      rw [he]
      by_cases hh : 1/(q:ℝ) ≤ X a j b*R j b a
      · rw [min_eq_left hh, min_eq_left ((div_le_div_iff_of_pos_right (sq_pos_of_pos hq)).mpr hh)]
      · have hh' := le_of_lt (lt_of_not_ge hh)
        rw [min_eq_right hh', min_eq_right ((div_le_div_iff_of_pos_right (sq_pos_of_pos hq)).mpr hh')]
    · intro i hi hne
      simp only [referenceJoint,if_neg hne,zero_div,reverseJoint]
      exact min_eq_left (div_nonneg (mul_nonneg (hx a j b) (hr j i a)) (sq_nonneg _))
    · simp
  unfold jointSum overlap
  simp_rw [hmatch]
  rw [div_pow,Real.sq_sqrt (le_of_lt hq)]
  simp only [one_pow,div_eq_mul_inv,← Finset.sum_mul]

/-- Exact sharp TV lower bound for the actual finite joint tables
    in the paper, with equality at cyclic doubly stochastic kernels. -/
theorem exact_joint_TV (hq : 2≤q) :
    let k:=Nat.sqrt q
    let D:=1-((k:ℝ)/(q:ℝ)+(1-(k:ℝ)/Real.sqrt (q:ℝ))^2)
    (∀ X R : ZMod q → ZMod q → ZMod q → ℝ,
      (∀ a j b,0≤X a j b) → (∀ j b a,0≤R j b a) →
      (∀ a j,(∑ b : ZMod q,X a j b)=1) →
      (∀ j a,(∑ b : ZMod q,R j b a)=1) →
      D≤jointTV q (referenceJoint q) (reverseJoint q X R)) ∧
    (∃ X R : ZMod q → ZMod q → ZMod q → ℝ,
      (∀ a j b,0≤X a j b) ∧ (∀ j b a,0≤R j b a) ∧
      (∀ a j,(∑ b : ZMod q,X a j b)=1) ∧
      (∀ a b,(∑ j : ZMod q,X a j b)=1) ∧
      (∀ j a,(∑ b : ZMod q,R j b a)=1) ∧
      (∀ j b,(∑ a : ZMod q,R j b a)=1) ∧
      jointTV q (referenceJoint q) (reverseJoint q X R)=D) := by
  dsimp only
  obtain ⟨hupper,heq⟩:=exact_cyclic_optimization q hq
  constructor
  · intro X R hx hr hsx hsr
    rw [jointTV_overlap q _ _ (referenceJoint_mass q) (reverseJoint_mass q X R hsx hsr),
      reference_reverse_overlap q X R hx hr]
    have h := hupper X R hx hr hsx hsr
    linarith
  · obtain ⟨X,R,hx,hr,hsx,hxc,hsr,hrc,h⟩:=heq
    refine ⟨X,R,hx,hr,hsx,hxc,hsr,hrc,?_⟩
    rw [jointTV_overlap q _ _ (referenceJoint_mass q) (reverseJoint_mass q X R hsx hsr),
      reference_reverse_overlap q X R hx hr,h]


theorem gap_positive (hq : 2≤q) :
    0<1-((Nat.sqrt q:ℝ)/(q:ℝ)+(1-(Nat.sqrt q:ℝ)/Real.sqrt (q:ℝ))^2) := by
  obtain ⟨hc,hlo,hhi,_⟩:=sqrt_cap_arithmetic q hq
  let c := 1/Real.sqrt (q:ℝ)
  let k : ℝ := Nat.sqrt q
  have hp : (0:ℝ)<q := by exact_mod_cast (show 0<q by omega)
  have hq1 : (1:ℝ)<q := by exact_mod_cast (show 1<q by omega)
  have hsq := Real.sq_sqrt (le_of_lt hp)
  have hs : 0≤Real.sqrt (q:ℝ) := Real.sqrt_nonneg _
  have hs1 : 1<Real.sqrt (q:ℝ) := by nlinarith
  have hc1 : c<1 := (div_lt_iff₀ (lt_trans zero_lt_one hs1)).mpr (by simpa using hs1)
  have hr : 0≤1-k*c := sub_nonneg.mpr hlo
  have hr1 : 1-k*c≤c := by change 1-k*c≤c; change 1≤(k+1)*c at hhi; linarith
  have hm:=mul_nonneg hr (sub_nonneg.mpr hr1)
  have hM : optimalOverlap (Nat.sqrt q) c ≤ c := by
    change k*c^2+(1-k*c)^2≤c
    nlinarith
  rw [← optimalOverlap_formula q hq]
  change 0<1-optimalOverlap (Nat.sqrt q) c
  linarith

theorem two_dimensional_gap :
    1-((Nat.sqrt 2:ℝ)/(2:ℝ)+(1-(Nat.sqrt 2:ℝ)/Real.sqrt 2)^2) = Real.sqrt 2-1 := by
  have hk : Nat.sqrt 2=1 := (Nat.eq_sqrt'.mpr (by norm_num : (1:ℕ)^2≤2 ∧ 2<(1+1)^2)).symm
  rw [hk]
  norm_cast
  have hs : Real.sqrt 2≠0 := ne_of_gt (Real.sqrt_pos.2 (by norm_num))
  have hsq : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
  field_simp
  nlinarith

#print axioms gap_positive
#print axioms two_dimensional_gap
#print axioms referenceJoint_mass
#print axioms reverseJoint_mass
#print axioms jointTV_overlap
#print axioms reference_reverse_overlap
#print axioms exact_joint_TV
#print axioms overlap_upper
#print axioms overlap_cyclic_exact
#print axioms sqrt_cap_arithmetic
#print axioms optimalOverlap_formula
#print axioms exact_cyclic_optimization
#print axioms profile_bounds
#print axioms profile_sum
#print axioms profile_sum_sq
#print axioms cyclicProfile_sum
#print axioms cyclicProfile_sum_sq
#print axioms cyclicKernel_stochastic
#print axioms cyclicKernel_overlap
#print axioms cap_unit_exact
#print axioms cap_unit_le
#print axioms cap_mass_bound
#print axioms capped_overlap_bound
end AaronsonCap
