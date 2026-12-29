import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Data.Finset.Card

namespace FalconerCapacity
open scoped BigOperators
noncomputable section
open Classical Set
variable {ι : Type*} [Fintype ι]

def mass (p : ι → ℝ) : ℝ := ∑ i, p i
def Prob (A : Finset ι) (p : ι → ℝ) : Prop :=
  (∀ i, 0 ≤ p i) ∧ mass p=1 ∧ ∀ i ∉ A, p i=0
def energy (K : ι → ι → ℝ) (p : ι → ℝ) : ℝ :=
  ∑ i, ∑ j, p i*p j*K i j
def energies (K : ι → ι → ℝ) (A : Finset ι) : Set ℝ :=
  {e | ∃ p, Prob A p ∧ e=energy K p}
def minEnergy (K : ι → ι → ℝ) (A : Finset ι) : ℝ := sInf (energies K A)
def capacity (K : ι → ι → ℝ) (A : Finset ι) : ℝ := 1/minEnergy K A

def dirac (i : ι) : ι → ℝ := fun j => if j=i then 1 else 0

theorem dirac_prob {A : Finset ι} {i : ι} (hi : i ∈ A) : Prob A (dirac i) := by
  refine ⟨fun j => by unfold dirac; split_ifs <;> norm_num,?_,?_⟩
  · simp [mass,dirac]
  · intro j hj
    have hne : j≠i := fun he => hj (he.symm ▸ hi)
    simp [dirac,hne]

theorem dirac_energy (K : ι → ι → ℝ) (i : ι) :
    energy K (dirac i) = K i i := by
  unfold energy
  have h : ∀ j k, dirac i j*dirac i k*K j k = if j=i then (if k=i then K i i else 0) else 0 := by
    intro j k
    by_cases hj : j=i <;> by_cases hk : k=i <;> simp [dirac,hj,hk]
  simp only [h]
  simp

theorem energy_lower (K : ι → ι → ℝ) (p : ι → ℝ) (κ : ℝ)
    (hp : ∀ i, 0 ≤ p i) (hK : ∀ i j, κ ≤ K i j) :
    κ*(mass p)^2 ≤ energy K p := by
  have h := Finset.sum_le_sum (s := (Finset.univ : Finset ι))
    (fun i _ => Finset.sum_le_sum (s := (Finset.univ : Finset ι))
    (fun j _ => mul_le_mul_of_nonneg_left (hK i j) (mul_nonneg (hp i) (hp j))))
  simp only [←Finset.sum_mul,←Finset.mul_sum] at h
  unfold mass energy
  nlinarith

theorem energies_nonempty (K : ι → ι → ℝ) {A : Finset ι} (hA : A.Nonempty) :
    (energies K A).Nonempty := by
  obtain ⟨i,hi⟩ := hA
  exact ⟨energy K (dirac i),dirac i,dirac_prob hi,rfl⟩

theorem energies_bddBelow (K : ι → ι → ℝ) (A : Finset ι) (κ : ℝ)
    (hK : ∀ i j, κ ≤ K i j) : BddBelow (energies K A) := by
  refine ⟨κ,?_⟩
  intro e he
  obtain ⟨p,hp,rfl⟩ := he
  have h := energy_lower K p κ hp.1 hK
  rw [hp.2.1,one_pow,mul_one] at h
  exact h

theorem minEnergy_lower (K : ι → ι → ℝ) {A : Finset ι} (hA : A.Nonempty)
    (κ : ℝ) (hK : ∀ i j, κ ≤ K i j) : κ ≤ minEnergy K A := by
  apply le_csInf (energies_nonempty K hA)
  intro e he
  obtain ⟨p,hp,rfl⟩ := he
  have h := energy_lower K p κ hp.1 hK
  simpa [hp.2.1] using h

theorem minEnergy_le (K : ι → ι → ℝ) (A : Finset ι) (p : ι → ℝ)
    (hp : Prob A p) (κ : ℝ) (hK : ∀ i j, κ ≤ K i j) :
    minEnergy K A ≤ energy K p :=
  csInf_le (energies_bddBelow K A κ hK) ⟨p,hp,rfl⟩

theorem capacity_pos (K : ι → ι → ℝ) {A : Finset ι} (hA : A.Nonempty)
    (κ : ℝ) (hκ : 0 < κ) (hK : ∀ i j, κ ≤ K i j) : 0 < capacity K A :=
  one_div_pos.mpr (hκ.trans_le (minEnergy_lower K hA κ hK))

theorem capacity_ge_one (K : ι → ι → ℝ) {A : Finset ι} (hA : A.Nonempty)
    (κ : ℝ) (hκ : 0 < κ) (hK : ∀ i j, κ ≤ K i j) (hdiag : ∀ i, K i i=1) :
    1 ≤ capacity K A := by
  obtain ⟨i,hi⟩ := hA
  have hp := minEnergy_le K A (dirac i) (dirac_prob hi) κ hK
  rw [dirac_energy,hdiag] at hp
  have hpos := hκ.trans_le (minEnergy_lower K ⟨i,hi⟩ κ hK)
  simpa [capacity] using one_div_le_one_div_of_le hpos hp

theorem energy_scale (K : ι → ι → ℝ) (p : ι → ℝ) (c : ℝ) :
    energy K (fun i => c*p i) = c^2*energy K p := by
  unfold energy
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem split_energy (K : ι → ι → ℝ) (p q : ι → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i) (hK : ∀ i j, 0 ≤ K i j) :
    energy K p+energy K q ≤ energy K (fun i => p i+q i) := by
  unfold energy
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro j _
  have h1 := mul_nonneg (mul_nonneg (hp i) (hq j)) (hK i j)
  have h2 := mul_nonneg (mul_nonneg (hq i) (hp j)) (hK i j)
  nlinarith

theorem subprob_energy (K : ι → ι → ℝ) {A : Finset ι}
    (p : ι → ℝ) (κ : ℝ) (hκ : 0 ≤ κ) (hK : ∀ i j, κ ≤ K i j)
    (hp : ∀ i, 0 ≤ p i) (hs : ∀ i ∉ A, p i=0) :
    (mass p)^2*minEnergy K A ≤ energy K p := by
  have hm : 0 ≤ mass p := Finset.sum_nonneg (fun i _ => hp i)
  by_cases hzero : mass p=0
  · rw [hzero,zero_pow (by decide : (2:ℕ)≠0),zero_mul]
    exact Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ =>
      mul_nonneg (mul_nonneg (hp i) (hp j)) (hκ.trans (hK i j))))
  · have hpos := lt_of_le_of_ne hm (Ne.symm hzero)
    let q : ι → ℝ := fun i => (mass p)⁻¹*p i
    have hq : Prob A q := by
      refine ⟨fun i => mul_nonneg (inv_nonneg.mpr hm) (hp i),?_,?_⟩
      · unfold mass q
        rw [←Finset.mul_sum]
        change (mass p)⁻¹*mass p=1
        exact inv_mul_cancel₀ hzero
      · intro i hi; simp [q,hs i hi]
    have h := minEnergy_le K A q hq κ hK
    have he : energy K p = (mass p)^2*energy K q := by
      rw [← energy_scale]
      congr 1
      funext i
      dsimp [q]
      field_simp
    rw [he]
    exact mul_le_mul_of_nonneg_left h (sq_nonneg _)

theorem two_partition_bound {a b t : ℝ} (ha : 0 < a) (hb : 0 < b) :
    1/(1/a+1/b) ≤ a*t^2+b*(1-t)^2 := by
  have hsum : 0 < 1/a+1/b := by positivity
  apply (div_le_iff₀ hsum).2
  have h : 0 ≤ (a*t-b*(1-t))^2 := sq_nonneg _
  have hm := mul_nonneg ha.le hb.le
  field_simp at *
  nlinarith

theorem capacity_union (K : ι → ι → ℝ) {A B : Finset ι} (hA : A.Nonempty) (hB : B.Nonempty)
    (κ : ℝ) (hκ : 0 < κ) (hK : ∀ i j, κ ≤ K i j) :
    capacity K (A∪B) ≤ capacity K A+capacity K B := by
  have hU : (A∪B).Nonempty := hA.mono Finset.subset_union_left
  have ha := hκ.trans_le (minEnergy_lower K hA κ hK)
  have hb := hκ.trans_le (minEnergy_lower K hB κ hK)
  have hu := hκ.trans_le (minEnergy_lower K hU κ hK)
  have hcap : 0 < capacity K A+capacity K B :=
    add_pos (capacity_pos K hA κ hκ hK) (capacity_pos K hB κ hκ hK)
  have hl : 1/(capacity K A+capacity K B) ≤ minEnergy K (A∪B) := by
    apply le_csInf (energies_nonempty K hU)
    intro e he
    obtain ⟨p,hp,rfl⟩ := he
    let pA : ι → ℝ := fun i => if i∈A then p i else 0
    let pB : ι → ℝ := fun i => if i∈A then 0 else p i
    have hpa : ∀ i, 0 ≤ pA i := by intro i; unfold pA; split_ifs; exact hp.1 i; exact le_rfl
    have hpb : ∀ i, 0 ≤ pB i := by intro i; unfold pB; split_ifs; exact le_rfl; exact hp.1 i
    have hsa : ∀ i ∉ A, pA i=0 := by intro i hi; simp [pA,hi]
    have hsb : ∀ i ∉ B, pB i=0 := by
      intro i hi
      by_cases h : i∈A
      · simp [pB,h]
      · have hz := hp.2.2 i (by simp [Finset.mem_union,h,hi])
        simp [pB,h,hz]
    have heq : (fun i => pA i+pB i)=p := by funext i; by_cases h:i∈A <;> simp [pA,pB,h]
    have hmass : mass pA+mass pB=1 := by
      unfold mass
      rw [←Finset.sum_add_distrib]
      change mass (fun i => pA i+pB i)=1
      rw [heq]
      exact hp.2.1
    have h1 := subprob_energy K (A:=A) pA κ hκ.le hK hpa hsa
    have h2 := subprob_energy K (A:=B) pB κ hκ.le hK hpb hsb
    have hsplit := split_energy K pA pB hpa hpb (fun i j => hκ.le.trans (hK i j))
    rw [heq] at hsplit
    have h3 := two_partition_bound (t:=mass pA) ha hb
    change 1/(capacity K A+capacity K B) ≤ _ at h3
    have heqB : mass pB = 1-mass pA := by linarith
    rw [heqB] at h2
    nlinarith
  have hh := one_div_le_one_div_of_le (one_div_pos.mpr hcap) hl
  simpa [capacity] using hh


theorem singleton_prob_dirac (i : ι) (p : ι → ℝ) (hp : Prob {i} p) : p=dirac i := by
  have he : mass p = p i := by
    unfold mass
    apply Finset.sum_eq_single i
    · intro j _ hj; exact hp.2.2 j (by simp [hj])
    · simp
  funext j
  by_cases h : j=i
  · subst j; simp [dirac,←he,hp.2.1]
  · simp [dirac,h,hp.2.2 j (by simp [h])]

theorem singleton_capacity (K : ι → ι → ℝ) (i : ι) (hdiag : K i i=1) :
    capacity K {i} = 1 := by
  have he : energies K {i} = {1} := by
    ext x
    constructor
    · rintro ⟨p,hp,rfl⟩
      rw [singleton_prob_dirac i p hp,dirac_energy,hdiag]
      exact Set.mem_singleton _
    · intro hx
      have h : x=1 := hx
      exact ⟨dirac i,dirac_prob (by simp),by rw [dirac_energy,hdiag,h]⟩
  unfold capacity minEnergy
  rw [he,csInf_singleton]
  norm_num

theorem capacity_add_finitely_many (K : ι → ι → ℝ) {A : Finset ι} (hA : A.Nonempty)
    (B : Finset ι) (κ : ℝ) (hκ : 0 < κ) (hK : ∀ i j, κ ≤ K i j) (hdiag : ∀ i, K i i=1) :
    capacity K (A∪B) ≤ capacity K A+B.card := by
  induction B using Finset.induction_on with
  | empty => simp
  | insert i B hi ih =>
    have hU : (A∪B).Nonempty := hA.mono Finset.subset_union_left
    have hu := capacity_union K hU (show ({i}:Finset ι).Nonempty from Finset.singleton_nonempty i) κ hκ hK
    rw [singleton_capacity K i (hdiag i)] at hu
    have he : A∪insert i B = (A∪B)∪{i} := by ext x; simp
    rw [he,Finset.card_insert_of_notMem hi]
    push_cast
    linarith

theorem capacity_mono (K : ι → ι → ℝ) {A B : Finset ι} (hA : A.Nonempty) (hAB : A⊆B)
    (κ : ℝ) (hκ : 0 < κ) (hK : ∀ i j, κ ≤ K i j) :
    capacity K A ≤ capacity K B := by
  have hB := hA.mono hAB
  apply one_div_le_one_div_of_le (hκ.trans_le (minEnergy_lower K hB κ hK))
  apply le_csInf (energies_nonempty K hA)
  intro e he
  obtain ⟨p,hp,rfl⟩ := he
  exact minEnergy_le K B p ⟨hp.1,hp.2.1,fun i hi => hp.2.2 i (fun h => hi (hAB h))⟩ κ hK

theorem energy_compare (K K' : ι → ι → ℝ) (p : ι → ℝ) (c : ℝ)
    (hp : ∀ i, 0 ≤ p i) (h : ∀ i j, K i j ≤ c*K' i j) :
    energy K p ≤ c*energy K' p := by
  unfold energy
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j _
  have hh := mul_le_mul_of_nonneg_left (h i j) (mul_nonneg (hp i) (hp j))
  linarith

theorem minEnergy_compare (K K' : ι → ι → ℝ) {A : Finset ι} (hA : A.Nonempty)
    (c κ κ' : ℝ) (hc : 0 < c)
    (hK : ∀ i j, κ ≤ K i j) (_hK' : ∀ i j, κ' ≤ K' i j)
    (h : ∀ i j, K i j ≤ c*K' i j) :
    minEnergy K A ≤ c*minEnergy K' A := by
  have hl : minEnergy K A/c ≤ minEnergy K' A := by
    apply le_csInf (energies_nonempty K' hA)
    intro e he
    obtain ⟨p,hp,rfl⟩ := he
    apply (div_le_iff₀ hc).2
    have h1 := minEnergy_le K A p hp κ hK
    have h2 := energy_compare K K' p c hp.1 h
    linarith
  exact (div_le_iff₀ hc).1 hl |>.trans_eq (mul_comm _ _)

theorem capacity_compare (K K' : ι → ι → ℝ) {A : Finset ι} (hA : A.Nonempty)
    (c κ κ' : ℝ) (hc : 0 < c) (hκ : 0 < κ) (hκ' : 0 < κ')
    (hK : ∀ i j, κ ≤ K i j) (hK' : ∀ i j, κ' ≤ K' i j)
    (h : ∀ i j, K i j ≤ c*K' i j) :
    capacity K' A ≤ c*capacity K A := by
  have he := minEnergy_compare K K' hA c κ κ' hc hK hK' h
  have ha := hκ.trans_le (minEnergy_lower K hA κ hK)
  have hb := hκ'.trans_le (minEnergy_lower K' hA κ' hK')
  unfold capacity
  rw [mul_one_div]
  apply (le_div_iff₀ ha).2
  rw [one_div,mul_comm,←div_eq_mul_inv]
  exact (div_le_iff₀ hb).2 he


def phi (r θ s m d : ℝ) : ℝ :=
  if d ≤ r then 1 else if d ≤ r^θ then (r/d)^s else r^(s+θ*(m-s))/d^m

def ell (r d : ℝ) : ℝ := if d=0 then 0 else max 0 (Real.log (d/r)/Real.log (1/r))
def exponent (θ s m l : ℝ) : ℝ :=
  s*min l (1-θ)+m*max 0 (l-(1-θ))

theorem phi_pos {r θ s m d : ℝ} (hr : 0 < r) : 0 < phi r θ s m d := by
  unfold phi
  split_ifs with h h'
  · norm_num
  · exact Real.rpow_pos_of_pos (div_pos hr (hr.trans (lt_of_not_ge h))) _
  · exact div_pos (Real.rpow_pos_of_pos hr _) (Real.rpow_pos_of_pos (hr.trans (lt_of_not_ge h)) _)

theorem exponent_exact {r θ s m d : ℝ}
    (hr : 0 < r) (hr1 : r < 1) (_hθ : 0 < θ) (hθ1 : θ ≤ 1) (hd : 0 ≤ d) :
    -Real.log (phi r θ s m d)/Real.log (1/r) = exponent θ s m (ell r d) := by
  have hT : 0 < Real.log (1/r) := Real.log_pos ((lt_div_iff₀ hr).2 (by linarith))
  have hlog : Real.log (1/r) = -Real.log r := by rw [Real.log_div one_ne_zero hr.ne',Real.log_one,zero_sub]
  have hlogneg : Real.log r < 0 := by linarith
  have hrθ : 0 < r^θ := Real.rpow_pos_of_pos hr _
  have ha : r ≤ r^θ := by
    simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_ge hr hr1.le hθ1
  unfold phi ell exponent
  by_cases hzero : d=0
  · subst d
    simp [hr.le,hθ1]
  · have hd' : 0 < d := lt_of_le_of_ne hd (Ne.symm hzero)
    rw [if_neg hzero]
    by_cases hsmall : d≤r
    · rw [if_pos hsmall]
      have hdl : d/r ≤ 1 := (div_le_iff₀ hr).2 (by simpa using hsmall)
      have hll : Real.log (d/r)/Real.log (1/r) ≤ 0 :=
        div_nonpos_of_nonpos_of_nonneg (Real.log_nonpos (div_nonneg hd hr.le) hdl) hT.le
      rw [max_eq_left hll,min_eq_left (by linarith),max_eq_left (by linarith)]
      simp
    · rw [if_neg hsmall]
      have hrd : r < d := lt_of_not_ge hsmall
      have hdl : 0 < Real.log (d/r) := Real.log_pos ((lt_div_iff₀ hr).2 (by simpa using hrd))
      rw [max_eq_right (div_nonneg hdl.le hT.le)]
      by_cases hmid : d≤r^θ
      · rw [if_pos hmid]
        have hl : Real.log d ≤ θ*Real.log r := by
          rw [← Real.log_rpow hr θ]
          exact Real.strictMonoOn_log.monotoneOn hd' hrθ hmid
        have ht : Real.log (d/r)/Real.log (1/r) ≤ 1-θ := by
          apply (div_le_iff₀ hT).2
          rw [Real.log_div hd'.ne' hr.ne',hlog]
          nlinarith
        rw [min_eq_left ht,max_eq_left (sub_nonpos.mpr ht)]
        rw [Real.log_rpow (div_pos hr hd'),Real.log_div hr.ne' hd'.ne',Real.log_div hd'.ne' hr.ne']
        ring
      · rw [if_neg hmid]
        have hl : θ*Real.log r ≤ Real.log d := by
          rw [← Real.log_rpow hr θ]
          exact Real.strictMonoOn_log.monotoneOn hrθ hd' (le_of_not_ge hmid)
        have ht : 1-θ ≤ Real.log (d/r)/Real.log (1/r) := by
          apply (le_div_iff₀ hT).2
          rw [Real.log_div hd'.ne' hr.ne',hlog]
          nlinarith
        rw [min_eq_right ht,max_eq_right (sub_nonneg.mpr ht)]
        rw [Real.log_div (Real.rpow_pos_of_pos hr _).ne' (Real.rpow_pos_of_pos hd' _).ne',
          Real.log_rpow hr,Real.log_rpow hd',Real.log_div hd'.ne' hr.ne',hlog]
        field_simp [ne_of_lt hlogneg]
        ring

theorem exponent_s_slope {θ s s' m l : ℝ}
    (_hθ : 0 ≤ θ) (hθ1 : θ ≤ 1) (hl : 0 ≤ l) (hs : s ≤ s') :
    0 ≤ exponent θ s' m l-exponent θ s m l ∧
      exponent θ s' m l-exponent θ s m l ≤ (1-θ)*(s'-s) := by
  have hmin : 0 ≤ min l (1-θ) := le_min hl (by linarith)
  have hmax := min_le_right l (1-θ)
  unfold exponent
  constructor <;> nlinarith [mul_nonneg (sub_nonneg.mpr hs) hmin,
    mul_le_mul_of_nonneg_left hmax (sub_nonneg.mpr hs)]


theorem min_abs (l a b : ℝ) : |min l a-min l b| ≤ |a-b| := by
  rcases le_total l a with h1 | h1 <;> rcases le_total l b with h2 | h2
  · rw [min_eq_left h1,min_eq_left h2,sub_self,abs_zero]; positivity
  · rw [min_eq_left h1,min_eq_right h2,abs_of_nonneg (by linarith),abs_of_nonneg (by linarith)]
    linarith
  · rw [min_eq_right h1,min_eq_left h2,abs_of_nonpos (by linarith),abs_of_nonpos (by linarith)]
    linarith
  · rw [min_eq_right h1,min_eq_right h2]

theorem max_abs (a b : ℝ) : |max 0 a-max 0 b| ≤ |a-b| := by
  rcases le_total a 0 with h1 | h1 <;> rcases le_total b 0 with h2 | h2
  · rw [max_eq_left h1,max_eq_left h2,sub_self,abs_zero]; positivity
  · rw [max_eq_left h1,max_eq_right h2,abs_of_nonpos (by linarith),abs_of_nonpos (by linarith)]
    linarith
  · rw [max_eq_right h1,max_eq_left h2,abs_of_nonneg (by linarith),abs_of_nonneg (by linarith)]
    linarith
  · rw [max_eq_right h1,max_eq_right h2]

theorem exponent_param_bound {θ θ' s s' m m' l L n : ℝ}
    (hθ : 0 ≤ θ) (hθ1 : θ ≤ 1) (_hθ' : 0 ≤ θ') (_hθ1' : θ' ≤ 1)
    (hs' : 0 ≤ s') (hsn : s'≤n) (hm' : 0 ≤ m') (hmn : m'≤n)
    (hl : 0 ≤ l) (hL : l ≤ L) :
    |exponent θ s m l-exponent θ' s' m' l| ≤ |s-s'|+L*|m-m'|+2*n*|θ-θ'| := by
  have hmin : 0 ≤ min l (1-θ) := le_min hl (by linarith)
  have hmin1 : min l (1-θ) ≤ 1 := (min_le_right _ _).trans (by linarith)
  have hmax : 0 ≤ max 0 (l-(1-θ)) := le_max_left _ _
  have hmaxL : max 0 (l-(1-θ)) ≤ L := max_le (hl.trans hL) (by linarith)
  have d1 : |exponent θ s m l-exponent θ s' m' l| ≤ |s-s'|+L*|m-m'| := by
    unfold exponent
    rw [show s*min l (1-θ)+m*max 0 (l-(1-θ))-(s'*min l (1-θ)+m'*max 0 (l-(1-θ))) =
      (s-s')*min l (1-θ)+(m-m')*max 0 (l-(1-θ)) by ring]
    have h := abs_add_le ((s-s')*min l (1-θ)) ((m-m')*max 0 (l-(1-θ)))
    rw [abs_mul,abs_mul,abs_of_nonneg hmin,abs_of_nonneg hmax] at h
    have z1 := mul_le_mul_of_nonneg_left hmin1 (abs_nonneg (s-s'))
    have z2 := mul_le_mul_of_nonneg_left hmaxL (abs_nonneg (m-m'))
    linarith
  have d2 : |exponent θ s' m' l-exponent θ' s' m' l| ≤ 2*n*|θ-θ'| := by
    unfold exponent
    rw [show s'*min l (1-θ)+m'*max 0 (l-(1-θ))-(s'*min l (1-θ')+m'*max 0 (l-(1-θ'))) =
      s'*(min l (1-θ)-min l (1-θ'))+m'*(max 0 (l-(1-θ))-max 0 (l-(1-θ'))) by ring]
    have h := abs_add_le (s'*(min l (1-θ)-min l (1-θ'))) (m'*(max 0 (l-(1-θ))-max 0 (l-(1-θ'))))
    rw [abs_mul,abs_mul,abs_of_nonneg hs',abs_of_nonneg hm'] at h
    have h1 := min_abs l (1-θ) (1-θ')
    have h2 := max_abs (l-(1-θ)) (l-(1-θ'))
    rw [show 1-θ-(1-θ') = -(θ-θ') by ring,abs_neg] at h1
    rw [show l-(1-θ)-(l-(1-θ')) = θ-θ' by ring] at h2
    have z1 := mul_le_mul_of_nonneg_left h1 hs'
    have z2 := mul_le_mul_of_nonneg_left h2 hm'
    have z3 := mul_le_mul_of_nonneg_right hsn (abs_nonneg (θ-θ'))
    have z4 := mul_le_mul_of_nonneg_right hmn (abs_nonneg (θ-θ'))
    linarith
  have hh := abs_add_le (exponent θ s m l-exponent θ s' m' l) (exponent θ s' m' l-exponent θ' s' m' l)
  rw [show exponent θ s m l-exponent θ s' m' l+(exponent θ s' m' l-exponent θ' s' m' l) =
    exponent θ s m l-exponent θ' s' m' l by ring] at hh
  linarith

theorem rate_root_exists_unique (D : ℝ → ℝ) (θ m : ℝ)
    (hθ : 0 < θ) (hm : 0 ≤ m) (hD : ContinuousOn D (Icc 0 m))
    (h0 : 0 ≤ D 0) (h1 : D m ≤ m)
    (hslope : ∀ s ∈ Icc 0 m, ∀ s' ∈ Icc 0 m, s ≤ s' → D s'-D s ≤ (1-θ)*(s'-s)) :
    ∃! s, s∈Icc 0 m ∧ D s=s := by
  let G : ℝ → ℝ := fun s => s-D s
  have hc : ContinuousOn G (Icc 0 m) := continuous_id.continuousOn.sub hD
  have hh : (0:ℝ) ∈ Icc (G 0) (G m) := ⟨by dsimp [G]; linarith,by dsimp [G]; linarith⟩
  obtain ⟨x,hx,he⟩ := intermediate_value_Icc hm hc hh
  have hxe : D x=x := by dsimp [G] at he; linarith
  refine ⟨x,⟨hx,hxe⟩,?_⟩
  intro y hy
  rcases lt_trichotomy y x with h | h | h
  · have he := hslope y hy.1 x hx h.le
    rw [hxe,hy.2] at he
    nlinarith [mul_pos hθ (sub_pos.mpr h)]
  · exact h
  · have he := hslope x hx y hy.1 h.le
    rw [hxe,hy.2] at he
    nlinarith [mul_pos hθ (sub_pos.mpr h)]

theorem rate_root_stability (D : ℝ → ℝ) (θ m x y : ℝ)
    (hθ : 0 < θ) (hx : x∈Icc 0 m) (hy : y∈Icc 0 m) (hroot : D x=x)
    (hslope : ∀ s ∈ Icc 0 m, ∀ s' ∈ Icc 0 m, s ≤ s' → D s'-D s ≤ (1-θ)*(s'-s)) :
    |x-y| ≤ |D y-y|/θ := by
  apply (le_div_iff₀ hθ).2
  rcases le_total x y with h | h
  · have he := hslope x hx y hy h
    rw [hroot] at he
    rw [abs_of_nonpos (sub_nonpos.mpr h)]
    have hh := (abs_le.mp (le_rfl : |D y-y| ≤ |D y-y|)).1
    nlinarith
  · have he := hslope y hy x hx h
    rw [hroot] at he
    rw [abs_of_nonneg (sub_nonneg.mpr h)]
    have hh := le_abs_self (D y-y)
    nlinarith


theorem phi_param_compare {r d θ θ' s s' m m' n L : ℝ}
    (hr : 0 < r) (hr1 : r < 1) (hd : 0 ≤ d)
    (hθ : 0 < θ) (hθ1 : θ ≤ 1) (hθ' : 0 < θ') (hθ1' : θ' ≤ 1)
    (_hs : 0 ≤ s) (_hsn : s ≤ n) (hs' : 0 ≤ s') (hsn' : s' ≤ n)
    (_hm : 0 ≤ m) (_hmn : m ≤ n) (hm' : 0 ≤ m') (hmn' : m' ≤ n)
    (hL : ell r d ≤ L) :
    let B := |s-s'|+L*|m-m'|+2*n*|θ-θ'|
    let c := Real.exp (Real.log (1/r)*B)
    phi r θ s m d ≤ c*phi r θ' s' m' d ∧
      phi r θ' s' m' d ≤ c*phi r θ s m d := by
  dsimp only
  let T := Real.log (1/r)
  let B := |s-s'|+L*|m-m'|+2*n*|θ-θ'|
  have hT : 0 < T := Real.log_pos ((lt_div_iff₀ hr).2 (by linarith))
  have hl : 0 ≤ ell r d := by
    unfold ell; split_ifs; exact le_rfl; exact le_max_left _ _
  have hB := exponent_param_bound (s:=s) (m:=m) hθ.le hθ1 hθ'.le hθ1' hs' hsn' hm' hmn' hl hL
  have h1 : -Real.log (phi r θ s m d) = exponent θ s m (ell r d)*T :=
    (div_eq_iff (ne_of_gt hT)).1 (exponent_exact hr hr1 hθ hθ1 hd)
  have h2 : -Real.log (phi r θ' s' m' d) = exponent θ' s' m' (ell r d)*T :=
    (div_eq_iff (ne_of_gt hT)).1 (exponent_exact hr hr1 hθ' hθ1' hd)
  have he : |Real.log (phi r θ s m d)-Real.log (phi r θ' s' m' d)| ≤ T*B := by
    have heq : Real.log (phi r θ s m d)-Real.log (phi r θ' s' m' d) =
        -(exponent θ s m (ell r d)-exponent θ' s' m' (ell r d))*T := by linarith
    rw [heq,abs_mul,abs_neg,abs_of_pos hT]
    exact (mul_le_mul_of_nonneg_right hB hT.le).trans_eq (mul_comm _ _)
  have hh := abs_le.mp he
  have hp1 := phi_pos (θ:=θ) (s:=s) (m:=m) (d:=d) hr
  have hp2 := phi_pos (θ:=θ') (s:=s') (m:=m') (d:=d) hr
  change phi r θ s m d ≤ Real.exp (T*B)*phi r θ' s' m' d ∧
      phi r θ' s' m' d ≤ Real.exp (T*B)*phi r θ s m d
  constructor
  · have h := Real.exp_le_exp.mpr (show Real.log (phi r θ s m d) ≤ T*B+Real.log (phi r θ' s' m' d) by linarith [hh.2])
    rwa [Real.exp_log hp1,Real.exp_add,Real.exp_log hp2] at h
  · have h := Real.exp_le_exp.mpr (show Real.log (phi r θ' s' m' d) ≤ T*B+Real.log (phi r θ s m d) by linarith [hh.1])
    rwa [Real.exp_log hp2,Real.exp_add,Real.exp_log hp1] at h

theorem finite_capacity_rate_param {A : Finset ι} (hA : A.Nonempty)
    (dist : ι → ι → ℝ) {r θ θ' s s' m m' n L κ κ' : ℝ}
    (hr : 0 < r) (hr1 : r < 1) (hd : ∀ i j, 0 ≤ dist i j)
    (hθ : 0 < θ) (hθ1 : θ ≤ 1) (hθ' : 0 < θ') (hθ1' : θ' ≤ 1)
    (hs : 0 ≤ s) (hsn : s ≤ n) (hs' : 0 ≤ s') (hsn' : s' ≤ n)
    (hm : 0 ≤ m) (hmn : m ≤ n) (hm' : 0 ≤ m') (hmn' : m' ≤ n)
    (hL : ∀ i j, ell r (dist i j) ≤ L)
    (hκ : 0 < κ) (hκ' : 0 < κ')
    (hK : ∀ i j, κ ≤ phi r θ s m (dist i j))
    (hK' : ∀ i j, κ' ≤ phi r θ' s' m' (dist i j)) :
    let C := capacity (fun i j => phi r θ s m (dist i j)) A
    let C' := capacity (fun i j => phi r θ' s' m' (dist i j)) A
    |Real.log C-Real.log C'|/Real.log (1/r) ≤ |s-s'|+L*|m-m'|+2*n*|θ-θ'| := by
  dsimp only
  let K : ι → ι → ℝ := fun i j => phi r θ s m (dist i j)
  let K' : ι → ι → ℝ := fun i j => phi r θ' s' m' (dist i j)
  let T := Real.log (1/r)
  let B := |s-s'|+L*|m-m'|+2*n*|θ-θ'|
  let c := Real.exp (T*B)
  have hT : 0 < T := Real.log_pos ((lt_div_iff₀ hr).2 (by linarith))
  have hc : 0 < c := Real.exp_pos _
  have h1 : ∀ i j, K i j ≤ c*K' i j := fun i j =>
    (phi_param_compare hr hr1 (hd i j) hθ hθ1 hθ' hθ1' hs hsn hs' hsn' hm hmn hm' hmn' (hL i j)).1
  have h2 : ∀ i j, K' i j ≤ c*K i j := fun i j =>
    (phi_param_compare hr hr1 (hd i j) hθ hθ1 hθ' hθ1' hs hsn hs' hsn' hm hmn hm' hmn' (hL i j)).2
  have hc1 := capacity_compare K K' hA c κ κ' hc hκ hκ' hK hK' h1
  have hc2 := capacity_compare K' K hA c κ' κ hc hκ' hκ hK' hK h2
  have hC := capacity_pos K hA κ hκ hK
  have hC' := capacity_pos K' hA κ' hκ' hK'
  have h3 := Real.strictMonoOn_log.monotoneOn hC' (mul_pos hc hC) hc1
  have h4 := Real.strictMonoOn_log.monotoneOn hC (mul_pos hc hC') hc2
  rw [Real.log_mul hc.ne' hC.ne'] at h3
  rw [Real.log_mul hc.ne' hC'.ne'] at h4
  have he : Real.log c=T*B := Real.log_exp _
  rw [he] at h3 h4
  change |Real.log (capacity K A)-Real.log (capacity K' A)|/T ≤ B
  apply (div_le_iff₀ hT).2
  apply abs_le.mpr
  constructor <;> linarith

end
end FalconerCapacity

#print axioms FalconerCapacity.dirac_prob
#print axioms FalconerCapacity.dirac_energy
#print axioms FalconerCapacity.energy_lower
#print axioms FalconerCapacity.energies_nonempty
#print axioms FalconerCapacity.energies_bddBelow
#print axioms FalconerCapacity.minEnergy_lower
#print axioms FalconerCapacity.minEnergy_le
#print axioms FalconerCapacity.capacity_pos
#print axioms FalconerCapacity.capacity_ge_one
#print axioms FalconerCapacity.energy_scale
#print axioms FalconerCapacity.split_energy
#print axioms FalconerCapacity.subprob_energy
#print axioms FalconerCapacity.two_partition_bound
#print axioms FalconerCapacity.capacity_union
#print axioms FalconerCapacity.singleton_prob_dirac
#print axioms FalconerCapacity.singleton_capacity
#print axioms FalconerCapacity.capacity_add_finitely_many
#print axioms FalconerCapacity.capacity_mono
#print axioms FalconerCapacity.energy_compare
#print axioms FalconerCapacity.minEnergy_compare
#print axioms FalconerCapacity.capacity_compare
#print axioms FalconerCapacity.phi_pos
#print axioms FalconerCapacity.exponent_exact
#print axioms FalconerCapacity.exponent_s_slope
#print axioms FalconerCapacity.min_abs
#print axioms FalconerCapacity.max_abs
#print axioms FalconerCapacity.exponent_param_bound
#print axioms FalconerCapacity.rate_root_exists_unique
#print axioms FalconerCapacity.rate_root_stability
#print axioms FalconerCapacity.phi_param_compare
#print axioms FalconerCapacity.finite_capacity_rate_param
