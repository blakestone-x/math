import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic

namespace AnchoredProjection
open Finset
noncomputable section

-- d i is actual positive distance between consecutive grid times.
def slope (d h : ℕ→ℝ) (i : ℕ) := (h (i+1)-h i)/d i
def gridEnergy (n : ℕ) (d h : ℕ→ℝ) := ∑ i∈range n,d i*slope d h i^2
def feasible (n : ℕ) (w h : ℕ→ℝ) : Prop :=
  h 0=0 ∧ ∀ i, i<n → w (i+1)≤h (i+1)

def multiplier (n : ℕ) (d h : ℕ→ℝ) (i : ℕ) :=
  if i+1=n then slope d h i else slope d h i-slope d h (i+1)

theorem discrete_parts (n : ℕ) (u v : ℕ→ℝ) (h0 : v 0=0) :
    (∑ i∈range n,u i*(v (i+1)-v i)) =
      ∑ i∈range n,(if i+1=n then u i else u i-u (i+1))*v (i+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,ih,Finset.sum_range_succ]
    simp only [ite_true]
    cases n with
    | zero => simp [h0]
    | succ n =>
      rw [Finset.sum_range_succ,Finset.sum_range_succ]
      have hsum : (∑ i∈range n,(if i+1=n+1 then u i else u i-u (i+1))*v (i+1)) =
        ∑ i∈range n,(if i+1=n+1+1 then u i else u i-u (i+1))*v (i+1) := by
        apply Finset.sum_congr rfl
        intro i hi
        have hil : i<n := mem_range.mp hi
        rw [if_neg (by omega : i+1≠n+1),if_neg (by omega : i+1≠n+1+1)]
      rw [hsum]
      simp only [ite_true]
      rw [if_neg (by omega : n+1≠n+1+1)]
      ring

theorem parts_contact (n : ℕ) (d h f : ℕ→ℝ) (hf0 : f 0=0) (hh0 : h 0=0)
    (hd : ∀ i, i<n→0<d i) :
    (∑ i∈range n,d i*slope d h i*(slope d f i-slope d h i)) =
      ∑ i∈range n,multiplier n d h i*(f (i+1)-h (i+1)) := by
  have he (i : ℕ) (hi : i<n) :
    d i*slope d h i*(slope d f i-slope d h i)=
      slope d h i*((f (i+1)-h (i+1))-(f i-h i)) := by
    unfold slope
    field_simp [(hd i hi).ne']
    ring
  rw [Finset.sum_congr rfl (fun i hi=>he i (mem_range.mp hi)),
    discrete_parts n (slope d h) (fun i=>f i-h i) (by simp [hf0,hh0])]
  rfl

theorem energy_expand (n : ℕ) (d h f : ℕ→ℝ) :
    gridEnergy n d f=gridEnergy n d h+
      2*(∑ i∈range n,d i*slope d h i*(slope d f i-slope d h i))+
      (∑ i∈range n,d i*(slope d f i-slope d h i)^2) := by
  unfold gridEnergy
  rw [Finset.mul_sum,←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

-- Contact certificate is exactly the KKT condition of the free-terminal hull.
def contactCertificate (n : ℕ) (d w h : ℕ→ℝ) : Prop :=
  feasible n w h ∧
  (∀ i, i<n→0≤multiplier n d h i) ∧
  (∀ i, i<n→multiplier n d h i≠0→h (i+1)=w (i+1))

theorem projection_gap (n : ℕ) (d w h f : ℕ→ℝ)
    (hd : ∀ i,i<n→0<d i) (hc : contactCertificate n d w h)
    (hf : feasible n w f) :
    gridEnergy n d h+(∑ i∈range n,d i*(slope d f i-slope d h i)^2)≤gridEnergy n d f := by
  rw [energy_expand n d h f,parts_contact n d h f hf.1 hc.1.1 hd]
  have hn : 0≤∑ i∈range n,multiplier n d h i*(f (i+1)-h (i+1)) := by
    apply Finset.sum_nonneg
    intro i hi
    have hil := mem_range.mp hi
    by_cases hz : multiplier n d h i=0
    · simp [hz]
    · exact mul_nonneg (hc.2.1 i hil) (sub_nonneg.mpr (by rw [hc.2.2 i hil hz]; exact hf.2 i hil))
  linarith

theorem certificate_minimizes (n : ℕ) (d w h : ℕ→ℝ)
    (hd : ∀ i,i<n→0<d i) (hc : contactCertificate n d w h) :
    ∀ f, feasible n w f→gridEnergy n d h≤gridEnergy n d f := by
  intro f hf
  have hgap := projection_gap n d w h f hd hc hf
  have hn : 0≤∑ i∈range n,d i*(slope d f i-slope d h i)^2 :=
    Finset.sum_nonneg (fun i hi=>mul_nonneg (hd i (mem_range.mp hi)).le (sq_nonneg _))
  linarith

theorem certificate_unique (n : ℕ) (d w h f : ℕ→ℝ)
    (hd : ∀ i,i<n→0<d i) (hc : contactCertificate n d w h)
    (hf : feasible n w f) (he : gridEnergy n d f=gridEnergy n d h) :
    ∀ i≤n,f i=h i := by
  have hgap := projection_gap n d w h f hd hc hf
  rw [he] at hgap
  have hn (i : ℕ) (hi : i∈range n) : 0≤d i*(slope d f i-slope d h i)^2 :=
    mul_nonneg (hd i (mem_range.mp hi)).le (sq_nonneg _)
  have hs : (∑ i∈range n,d i*(slope d f i-slope d h i)^2)=0 :=
    le_antisymm (by linarith) (Finset.sum_nonneg hn)
  have hsl (i : ℕ) (hi : i<n) : slope d f i=slope d h i := by
    have hz := (Finset.sum_eq_zero_iff_of_nonneg hn).mp hs i (mem_range.mpr hi)
    have hz' := (mul_eq_zero.mp hz).resolve_left (hd i hi).ne'
    have hz'' := eq_zero_of_pow_eq_zero hz'
    linarith
  intro i
  induction i with
  | zero => intro _; rw [hf.1,hc.1.1]
  | succ i ih =>
    intro hi
    have hil : i<n := by omega
    have hprev := ih (by omega)
    have hstep := hsl i hil
    unfold slope at hstep
    have hp := (div_left_inj' (hd i hil).ne').mp hstep
    linarith

def spike (i : ℕ) (j : ℕ) : ℝ := if j=i+1 then 1 else 0

theorem spike_zero (i : ℕ) : spike i 0=0 := by simp [spike]

theorem slope_perturb (d h : ℕ→ℝ) (i j : ℕ) (e : ℝ) :
    slope d (fun t=>h t+e*spike i t) j-slope d h j=e*slope d (spike i) j := by
  unfold slope
  ring

theorem energy_perturb (n : ℕ) (d h : ℕ→ℝ) (i : ℕ) (hi : i<n)
    (hh0 : h 0=0) (hd : ∀ j,j<n→0<d j) (e : ℝ) :
    gridEnergy n d (fun t=>h t+e*spike i t) =
      gridEnergy n d h+2*e*multiplier n d h i+e^2*gridEnergy n d (spike i) := by
  have hzero : h 0+e*spike i 0=0 := by simp [hh0,spike_zero]
  rw [energy_expand n d h,parts_contact n d h (fun t=>h t+e*spike i t) hzero hh0 hd]
  have h1 : (∑ j∈range n,multiplier n d h j*(h (j+1)+e*spike i (j+1)-h (j+1))) =
      e*multiplier n d h i := by
    rw [Finset.sum_eq_single i]
    · simp [spike]; ring
    · intro j _ hji
      simp [spike,hji]
    · simp [hi]
  rw [h1]
  have h2 : (∑ j∈range n,d j*(slope d (fun t=>h t+e*spike i t) j-slope d h j)^2) =
      e^2*gridEnergy n d (spike i) := by
    unfold gridEnergy
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [slope_perturb]
    ring
  rw [h2]
  ring

theorem spike_feasible_up (n : ℕ) (w h : ℕ→ℝ) (i : ℕ) (e : ℝ)
    (hf : feasible n w h) (he : 0≤e) :
    feasible n w (fun t=>h t+e*spike i t) := by
  refine ⟨by simp [hf.1,spike_zero],?_⟩
  intro j hj
  have hn : 0≤spike i (j+1) := by unfold spike; split_ifs <;> norm_num
  linarith [mul_nonneg he hn,hf.2 j hj]

theorem spike_feasible_down (n : ℕ) (w h : ℕ→ℝ) (i : ℕ) (e : ℝ)
    (hf : feasible n w h) (_he : e≤0) (hes : w (i+1)≤h (i+1)+e) :
    feasible n w (fun t=>h t+e*spike i t) := by
  refine ⟨by simp [hf.1,spike_zero],?_⟩
  intro j hj
  by_cases hij:j=i
  · subst j
    simpa [spike] using hes
  · simpa [spike,hij] using hf.2 j hj

theorem gridEnergy_nonneg (n : ℕ) (d h : ℕ→ℝ) (hd : ∀ i,i<n→0<d i) :
    0≤gridEnergy n d h := Finset.sum_nonneg (fun i hi=>mul_nonneg (hd i (mem_range.mp hi)).le (sq_nonneg _))

theorem minimizer_certificate (n : ℕ) (d w h : ℕ→ℝ)
    (hd : ∀ i,i<n→0<d i) (hf : feasible n w h)
    (hm : ∀ f,feasible n w f→gridEnergy n d h≤gridEnergy n d f) :
    contactCertificate n d w h := by
  have hm0 (i : ℕ) (hi : i<n) : 0≤multiplier n d h i := by
    by_contra hn
    have hmneg : multiplier n d h i<0 := lt_of_not_ge hn
    let D := gridEnergy n d (spike i)
    have hD : 0≤D := gridEnergy_nonneg n d _ hd
    let e := -multiplier n d h i/(D+1)
    have he : 0<e := div_pos (by linarith) (by linarith)
    have hmul : e*(D+1)= -multiplier n d h i := by
      dsimp [e]
      field_simp
    have hquad := hm _ (spike_feasible_up n w h i e hf he.le)
    rw [energy_perturb n d h i hi hf.1 hd] at hquad
    change gridEnergy n d h ≤ gridEnergy n d h+2*e*multiplier n d h i+e^2*D at hquad
    nlinarith [mul_pos he he,congrArg (fun x:ℝ=>e*x) hmul]
  refine ⟨hf,hm0,?_⟩
  intro i hi hn
  by_contra hneq
  have hslack : 0<h (i+1)-w (i+1) := by
    have hh:=hf.2 i hi
    rcases lt_or_eq_of_le hh with hlt|heq
    · linarith
    · exact False.elim (hneq heq.symm)
  have hpos : 0<multiplier n d h i := lt_of_le_of_ne (hm0 i hi) (Ne.symm hn)
  let D := gridEnergy n d (spike i)
  have hD : 0≤D := gridEnergy_nonneg n d _ hd
  let r := min (h (i+1)-w (i+1)) (multiplier n d h i/(D+1))
  have hr : 0<r := lt_min hslack (div_pos hpos (by linarith))
  have hr1 : r≤h (i+1)-w (i+1) := min_le_left _ _
  have hr2 : r*(D+1)≤multiplier n d h i := (le_div_iff₀ (by linarith : 0<D+1)).mp (min_le_right _ _)
  have hquad := hm _ (spike_feasible_down n w h i (-r) hf (by linarith) (by linarith))
  rw [energy_perturb n d h i hi hf.1 hd] at hquad
  change gridEnergy n d h ≤ gridEnergy n d h+2*(-r)*multiplier n d h i+(-r)^2*D at hquad
  nlinarith [mul_le_mul_of_nonneg_left hr2 hr.le, mul_pos hr hr, mul_pos hr hpos]

theorem finite_projection_iff (n : ℕ) (d w h : ℕ→ℝ)
    (hd : ∀ i,i<n→0<d i) :
    contactCertificate n d w h ↔
      feasible n w h ∧ (∀ f,feasible n w f→gridEnergy n d h≤gridEnergy n d f) := by
  constructor
  · intro hc
    exact ⟨hc.1,certificate_minimizes n d w h hd hc⟩
  · rintro ⟨hf,hm⟩
    exact minimizer_certificate n d w h hd hf hm

theorem increment_bound (n : ℕ) (d h : ℕ→ℝ) (hd : ∀ i,i<n→0<d i)
    (i : ℕ) (hi : i<n) :
    |h (i+1)-h i| ≤ gridEnergy n d h+∑ j∈range n,d j := by
  have hterm : d i*slope d h i^2≤gridEnergy n d h :=
    Finset.single_le_sum (f:=fun j=>d j*slope d h j^2)
       (fun j hj=>mul_nonneg (hd j (mem_range.mp hj)).le (sq_nonneg _)) (mem_range.mpr hi)
  have hds : d i≤∑ j∈range n,d j :=
    Finset.single_le_sum (fun j hj=>(hd j (mem_range.mp hj)).le) (mem_range.mpr hi)
  have hdpos := hd i hi
  have hdelta : h (i+1)-h i=d i*slope d h i := by unfold slope; field_simp
  rw [hdelta,abs_mul,abs_of_pos hdpos]
  nlinarith [mul_nonneg hdpos.le (sq_nonneg (|slope d h i|-1)),
    sq_abs (slope d h i),gridEnergy_nonneg n d h hd]

theorem height_bound (n : ℕ) (d h : ℕ→ℝ) (hd : ∀ i,i<n→0<d i)
    (hh0 : h 0=0) (i : ℕ) (hi : i≤n) :
    |h i|≤(i:ℝ)*(gridEnergy n d h+∑ j∈range n,d j) := by
  induction i with
  | zero => simp [hh0]
  | succ i ih =>
    have hin : i<n := by omega
    have hp:=ih (by omega)
    have hdlt:=increment_bound n d h hd i hin
    have he : h (i+1)=h i+(h (i+1)-h i) := by ring
    rw [he,Nat.cast_succ]
    exact (abs_add_le _ _).trans (by linarith)

def extend (n : ℕ) (h : Fin (n+1)→ℝ) (i : ℕ) : ℝ :=
  if hi : i<n+1 then h ⟨i,hi⟩ else 0

theorem extend_eval (n : ℕ) (h:Fin (n+1)→ℝ) (i:Fin (n+1)) :
    extend n h i.val=h i := by simp [extend,i.isLt]

theorem extend_continuous (n i : ℕ) :
    Continuous (fun h:Fin (n+1)→ℝ=>extend n h i) := by
  by_cases hi:i<n+1
  · simp only [extend,hi,dif_pos]
    exact continuous_apply _
  · simp only [extend,hi]
    exact continuous_const

theorem energy_continuous (n : ℕ) (d : ℕ→ℝ) :
    Continuous (fun h:Fin (n+1)→ℝ=>gridEnergy n d (extend n h)) := by
  unfold gridEnergy
  apply continuous_finset_sum
  intro i hi
  unfold slope
  exact continuous_const.mul ((((extend_continuous n (i+1)).sub
      (extend_continuous n i)).div_const (d i)).pow 2)

theorem extend_agrees (n : ℕ) (h : ℕ→ℝ) (i : ℕ) (hi : i≤n) :
    extend n (fun j:Fin (n+1)=>h j.val) i=h i := by
  simp [extend,show i<n+1 by omega]

theorem extend_energy (n : ℕ) (d h : ℕ→ℝ) :
    gridEnergy n d (extend n (fun j:Fin (n+1)=>h j.val))=gridEnergy n d h := by
  unfold gridEnergy
  apply Finset.sum_congr rfl
  intro i hi
  have hlt:=mem_range.mp hi
  unfold slope
  rw [extend_agrees n h _ (by omega),extend_agrees n h _ (by omega)]

theorem extend_feasible (n : ℕ) (w h : ℕ→ℝ) (hf : feasible n w h) :
    feasible n w (extend n (fun j:Fin (n+1)=>h j.val)) := by
  refine ⟨?_,?_⟩
  · rw [extend_agrees n h 0 (by omega),hf.1]
  · intro i hi
    rw [extend_agrees n h (i+1) (by omega)]
    exact hf.2 i hi

theorem finite_min_exists (n : ℕ) (d w : ℕ→ℝ) (hd : ∀ i,i<n→0<d i) :
    ∃ h : ℕ→ℝ,contactCertificate n d w h := by
  let h0 : ℕ→ℝ := fun i=>if i=0 then 0 else w i
  have hf0 : feasible n w h0 := by
    refine ⟨by simp [h0],?_⟩
    intro i hi
    simp [h0]
  let E0 := gridEnergy n d h0
  let D := ∑ i∈range n,d i
  let B := (n:ℝ)*(E0+D)
  have hE0 : 0≤E0 := gridEnergy_nonneg n d _ hd
  have hD : 0≤D := Finset.sum_nonneg (fun i hi=>(hd i (mem_range.mp hi)).le)
  have hB : 0≤B := by dsimp [B]; positivity
  let K : Set (Fin (n+1)→ℝ) :=
    {v | feasible n w (extend n v) ∧ gridEnergy n d (extend n v)≤E0}
  have hKclosed : IsClosed K := by
    have hF : IsClosed {v:Fin (n+1)→ℝ | feasible n w (extend n v)} := by
      have hEq : IsClosed {v:Fin (n+1)→ℝ | extend n v 0=0} :=
        isClosed_eq (extend_continuous n 0) continuous_const
      have hOb : IsClosed {v:Fin (n+1)→ℝ | ∀ i, i<n→w (i+1)≤extend n v (i+1)} := by
        have hEqSet : {v:Fin (n+1)→ℝ | ∀ i, i<n→w (i+1)≤extend n v (i+1)} =
          ⋂ i:Fin n,{v:Fin (n+1)→ℝ | w (i.val+1)≤extend n v (i.val+1)} := by
          ext v
          simp only [Set.mem_setOf_eq,Set.mem_iInter]
          exact ⟨fun hh i=>hh i i.isLt,fun hh i hi=>hh ⟨i,hi⟩⟩
        rw [hEqSet]
        exact isClosed_iInter (fun i=>isClosed_le continuous_const (extend_continuous n (i.val+1)))
      exact hEq.inter hOb
    exact hF.inter (isClosed_le (energy_continuous n d) continuous_const)
  have hKsub : K ⊆ Set.pi Set.univ (fun _ : Fin (n+1)=>Set.Icc (-B) B) := by
    intro v hv
    have hf := hv.1
    have hE := hv.2
    intro i _
    have hi : i.val≤n := by have := i.isLt; omega
    have h := height_bound n d (extend n v) hd hf.1 i.val hi
    rw [extend_eval] at h
    have hic : (i.val:ℝ)≤n := by exact_mod_cast hi
    have hvB : |v i|≤B := by
      calc
        _ ≤ (i.val:ℝ)*(gridEnergy n d (extend n v)+D) := h
        _ ≤ (i.val:ℝ)*(E0+D) := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
        _ ≤ B := mul_le_mul_of_nonneg_right hic (by positivity)
    exact abs_le.mp hvB
  have hKcomp : IsCompact K := (isCompact_univ_pi (fun _ : Fin (n+1)=>isCompact_Icc)).of_isClosed_subset hKclosed hKsub
  have hKne : K.Nonempty := ⟨fun j=>h0 j.val,extend_feasible n w h0 hf0,by rw [extend_energy]⟩
  obtain ⟨v,hv,hmin⟩ := hKcomp.exists_isMinOn hKne (energy_continuous n d).continuousOn
  refine ⟨extend n v,minimizer_certificate n d w _ hd hv.1 ?_⟩
  intro f hf
  by_cases hEf : gridEnergy n d f≤E0
  · have hfK : (fun j:Fin (n+1)=>f j.val)∈K := ⟨extend_feasible n w f hf,by rw [extend_energy]; exact hEf⟩
    have hh:=hmin hfK
    change gridEnergy n d (extend n v)≤gridEnergy n d (extend n (fun j:Fin (n+1)=>f j.val)) at hh
    rwa [extend_energy] at hh
  · exact hv.2.trans (le_of_not_ge hEf)

theorem certificate_adjacent_slope (n : ℕ) (d w h : ℕ→ℝ)
    (hc : contactCertificate n d w h) (i : ℕ) (hi : i+1<n) :
    slope d h (i+1)≤slope d h i := by
  have hh:=hc.2.1 i (by omega)
  rw [multiplier,if_neg (by omega : i+1≠n)] at hh
  linarith

theorem certificate_descending (n : ℕ) (d w h : ℕ→ℝ)
    (hc : contactCertificate n d w h) (i j : ℕ) (hij : i≤j) (hj : j<n) :
    slope d h j≤slope d h i := by
  induction j with
  | zero =>
    have : i=0 := by omega
    subst i
    exact le_rfl
  | succ j ih =>
    by_cases hEq : i=j+1
    · rw [hEq]
    · exact (certificate_adjacent_slope n d w h hc j hj).trans (ih (by omega) (by omega))

theorem certificate_nonnegative_slope (n : ℕ) (d w h : ℕ→ℝ)
    (hc : contactCertificate n d w h) (i : ℕ) (hi : i<n) :
    0≤slope d h i := by
  have hlast : n-1<n := by omega
  have hh := hc.2.1 (n-1) hlast
  rw [multiplier,if_pos (by omega : n-1+1=n)] at hh
  exact hh.trans (certificate_descending n d w h hc i (n-1) (by omega) hlast)

theorem certificate_strict_drop_contact (n : ℕ) (d w h : ℕ→ℝ)
    (hc : contactCertificate n d w h) (i : ℕ) (hi : i+1<n)
    (hs : slope d h (i+1)<slope d h i) : h (i+1)=w (i+1) := by
  apply hc.2.2 i (by omega)
  rw [multiplier,if_neg (by omega : i+1≠n)]
  linarith

theorem certificate_positive_terminal_contact (n : ℕ) (d w h : ℕ→ℝ)
    (hc : contactCertificate n d w h) (hn : 0<n)
    (hs : 0<slope d h (n-1)) : h n=w n := by
  have h := hc.2.2 (n-1) (by omega) (by
    rw [multiplier,if_pos (by omega : n-1+1=n)]
    exact hs.ne')
  simpa [show n-1+1=n by omega] using h

-- A nonnegative decreasing-slope feasible grid path is a concave
-- nondecreasing polygonal majorant in the actual time coordinates.
def concaveMajorant (n : ℕ) (d w g : ℕ→ℝ) : Prop :=
  feasible n w g ∧ (∀ i,i<n→0≤slope d g i) ∧
    (∀ i,i+1<n→slope d g (i+1)≤slope d g i)

theorem certificate_majorant (n : ℕ) (d w h : ℕ→ℝ)
    (hc : contactCertificate n d w h) : concaveMajorant n d w h :=
  ⟨hc.1,certificate_nonnegative_slope n d w h hc,certificate_adjacent_slope n d w h hc⟩

theorem certificate_least_majorant (n : ℕ) (d w h g : ℕ→ℝ)
    (hd : ∀ i,i<n→0<d i)
    (hc : contactCertificate n d w h) (hg : concaveMajorant n d w g) :
    ∀ i≤n,h i≤g i := by
  have hwitness (i : ℕ) (hi : i≤n) (hpos : g i<h i) :
      ∃ j : ℕ, j < i ∧ g (j+1)<h (j+1) ∧ slope d g j<slope d h j := by
    induction i with
    | zero =>
      rw [hc.1.1,hg.1.1] at hpos
      linarith
    | succ i ih =>
      by_cases hp : g i<h i
      · obtain ⟨j,hj,h1,h2⟩:=ih (by omega) hp
        exact ⟨j,by omega,h1,h2⟩
      · refine ⟨i,by omega,hpos,?_⟩
        unfold slope
        apply (div_lt_div_iff_of_pos_right (hd i (by omega))).2
        linarith
  have hprop (j : ℕ) (hj : j<n)
      (hpos : g (j+1)<h (j+1)) (hs : slope d g j<slope d h j) : False := by
    have hprop' : ∀ k, j≤k→k<n→
        g (k+1)<h (k+1) ∧ slope d g k<slope d h k := by
      intro k hjk
      induction k, hjk using Nat.le_induction with
      | base => exact fun _=>⟨hpos,hs⟩
      | succ k hjk ih =>
        intro hk
        have hkl : k<n := by omega
        obtain ⟨hpk,hsk⟩:=ih hkl
        have hzero : multiplier n d h k=0 := by
          by_contra hh
          have hcontact:=hc.2.2 k hkl hh
          have hob:=hg.1.2 k hkl
          linarith
        rw [multiplier,if_neg (by omega : k+1≠n)] at hzero
        have hnext : slope d g (k+1)<slope d h (k+1) := by
          have hsdec:=hg.2.2 k hk
          linarith
        have hdiff : g (k+1+1)-g (k+1)<h (k+1+1)-h (k+1) := by
          unfold slope at hnext
          exact (div_lt_div_iff_of_pos_right (hd (k+1) hk)).1 hnext
        exact ⟨by linarith,hnext⟩
    have hk : n-1<n := by omega
    obtain ⟨hpl,hsl⟩:=hprop' (n-1) (by omega) hk
    have hlast : 0<slope d h (n-1) := (hg.2.1 (n-1) hk).trans_lt hsl
    have hterminal := certificate_positive_terminal_contact n d w h hc (by omega) hlast
    have hobs:=hg.1.2 (n-1) hk
    rw [show n-1+1=n by omega] at hpl hobs
    linarith
  intro i hi
  by_contra hbad
  have hpos : g i<h i := lt_of_not_ge hbad
  obtain ⟨j,hj,hp,hs⟩:=hwitness i hi hpos
  exact hprop j (by omega) hp hs

#print axioms discrete_parts
#print axioms parts_contact
#print axioms energy_expand
#print axioms projection_gap
#print axioms certificate_minimizes
#print axioms certificate_unique
#print axioms spike_zero
#print axioms slope_perturb
#print axioms energy_perturb
#print axioms spike_feasible_up
#print axioms spike_feasible_down
#print axioms gridEnergy_nonneg
#print axioms minimizer_certificate
#print axioms finite_projection_iff
#print axioms increment_bound
#print axioms height_bound
#print axioms extend_eval
#print axioms extend_continuous
#print axioms energy_continuous
#print axioms extend_agrees
#print axioms extend_energy
#print axioms extend_feasible
#print axioms finite_min_exists
#print axioms certificate_adjacent_slope
#print axioms certificate_descending
#print axioms certificate_nonnegative_slope
#print axioms certificate_strict_drop_contact
#print axioms certificate_positive_terminal_contact
#print axioms certificate_majorant
#print axioms certificate_least_majorant

end
end AnchoredProjection