import UniformSmallBudget
import Mathlib.NumberTheory.Chebyshev
open scoped BigOperators Filter
open Finset Filter
namespace Erdos783
noncomputable section
theorem coprime_card_primeCounting (A:Finset ℕ) (x:ℝ)
    (h:∀ a∈A,∀ b∈A,a≠b→a.Coprime b)
    (hp:∀ a∈A,2≤a ∧ (a:ℝ)≤x) :
    A.card≤Nat.primeCounting ⌊x⌋₊ := by
  unfold Nat.primeCounting Nat.primeCounting'
  rw [Nat.count_eq_card_filter_range]
  apply card_le_card_of_injOn Nat.minFac
  · intro a ha
    have ha2 := (hp a ha).1
    have haX := (hp a ha).2
    have hx0:0≤x := (show 0≤(a:ℝ) by positivity).trans haX
    have hfloor := (Nat.le_floor_iff hx0).2 haX
    have hle := Nat.minFac_le (by omega : 0<a)
    exact mem_filter.2 ⟨mem_range.2 (by omega),Nat.minFac_prime (by omega)⟩
  · intro a ha b hb H
    by_contra! Hne
    have hc := h a ha b hb Hne
    have hd : a.minFac ∣ Nat.gcd a b := Nat.dvd_gcd (Nat.minFac_dvd a) (H ▸ Nat.minFac_dvd b)
    rw [hc] at hd
    have hprime := Nat.minFac_prime (by have := (hp a ha).1; omega : a≠1)
    exact hprime.ne_one (Nat.dvd_one.1 hd)
theorem rootPrimeCounting (N:ℕ) :
    (primesBelowRoot N).card = Nat.primeCounting ⌊Real.sqrt (N:ℝ)⌋₊ := by
  unfold primesBelowRoot Nat.primeCounting Nat.primeCounting'
  rw [Nat.count_eq_card_filter_range]
  congr 1
  ext a
  simp only [mem_filter,mem_range]
  have H : a*a≤N ↔ a≤⌊Real.sqrt (N:ℝ)⌋₊ := by
    rw [Nat.le_floor_iff (Real.sqrt_nonneg _)]
    rw [Real.le_sqrt (by positivity) (by positivity)]
    rw [pow_two]
    exact_mod_cast (show a*a≤N ↔ a*a≤N by rfl)
  constructor
  · rintro ⟨_,hp,h⟩
    exact ⟨by have := H.1 h; omega,hp⟩
  · rintro ⟨ha,hp⟩
    have h := H.2 (by omega : a≤⌊Real.sqrt (N:ℝ)⌋₊)
    have h2 := hp.two_le
    exact ⟨by nlinarith,hp,h⟩
theorem mass_le_card_mul (A:Finset ℕ) (w:ℝ)
    (h:∀ a∈A,(a:ℝ)⁻¹≤w) :
    mass A≤(A.card:ℝ)*w := by
  unfold mass
  rw [← nsmul_eq_mul,← sum_const]
  exact sum_le_sum h
theorem countBoundReal (A:Finset ℕ) (x K:ℝ)
    (h:∀ a∈A,∀ b∈A,a≠b→a.Coprime b)
    (hp:∀ a∈A,2≤a ∧ (a:ℝ)≤x)
    (hc:(Nat.primeCounting ⌊x⌋₊:ℝ)≤K*x/Real.log x) :
    (A.card:ℝ)≤K*x/Real.log x :=
  (show (A.card:ℝ)≤Nat.primeCounting ⌊x⌋₊ by exact_mod_cast coprime_card_primeCounting A x h hp).trans hc
set_option maxHeartbeats 1500000 in
theorem input_from_chebyshev (C:ℝ) :
    ClassicalTailInput C := by
  obtain ⟨R,hR⟩ := eventually_atTop.1
    (Chebyshev.eventually_primeCounting_le (ε:=1) (by norm_num))
  let k := Real.log 4+1
  have hk:0<k := by dsimp [k]; have := Real.log_pos (by norm_num : (1:ℝ)<4); linarith
  let K0 := max (2*k) (2*k/C)
  have hK0:0<K0 := (show 0<2*k by positivity).trans_le (le_max_left _ _)
  refine ⟨K0,hK0,?_⟩
  intro ε hε
  let M := max 2 (max (1/ε) ((5*k/ε)^2))
  have hM2:2≤M := le_max_left _ _
  have hM1:1/ε≤M := (le_max_left _ _).trans (le_max_right _ _)
  have hM3:(5*k/ε)^2≤M := (le_max_right _ _).trans (le_max_right _ _)
  let N0 := max 2 ⌈max (Real.exp M) ((max R 1)^2)⌉₊
  refine ⟨N0,le_max_left _ _,?_⟩
  intro N hN
  let x := (N:ℝ)
  let l := Real.log x
  let q := Real.sqrt l
  let y := x/q
  have hx : 1<x := by change (1:ℝ)<(N:ℝ); exact_mod_cast (show 1<N by omega)
  have hx1 : Real.exp M≤x := by
    have he : max (Real.exp M) ((max R 1)^2)≤(⌈max (Real.exp M) ((max R 1)^2)⌉₊:ℝ) := Nat.le_ceil _
    exact (le_max_left _ _).trans (he.trans (by change (_:ℝ)≤(N:ℝ); exact_mod_cast (le_max_right _ _).trans hN))
  have hx2 : (max R 1)^2≤x := by
    have he : max (Real.exp M) ((max R 1)^2)≤(⌈max (Real.exp M) ((max R 1)^2)⌉₊:ℝ) := Nat.le_ceil _
    exact (le_max_right _ _).trans (he.trans (by change (_:ℝ)≤(N:ℝ); exact_mod_cast (le_max_right _ _).trans hN))
  have hlM : M≤l := by
    exact (Real.le_log_iff_exp_le (by linarith)).2 hx1
  have hl : 0<l := by linarith
  have hq : 0<q := Real.sqrt_pos.2 hl
  have hq2 : q^2=l := Real.sq_sqrt hl.le
  have hsx : 0<Real.sqrt x := Real.sqrt_pos.2 (by linarith)
  have hR' : R≤Real.sqrt x := by
    have H : max R 1≤Real.sqrt x := (Real.le_sqrt (by positivity) (by linarith)).2 hx2
    exact (le_max_left _ _).trans H
  have hqle : q≤Real.sqrt x := Real.sqrt_le_sqrt (Real.log_le_sub_one_of_pos (by linarith) |>.trans (by linarith))
  have hy : Real.sqrt x≤y := by
    apply (le_div_iff₀ hq).2
    have H := mul_le_mul_of_nonneg_left hqle hsx.le
    nlinarith [Real.sq_sqrt (show 0≤x by linarith)]
  have hsxle : Real.sqrt x≤x := (Real.sqrt_le_iff).2 ⟨by linarith,by nlinarith⟩
  have hLy : l/2≤Real.log y := by
    have hlog := Real.log_le_log hsx hy
    rw [Real.log_sqrt (by linarith : 0≤x)] at hlog
    linarith
  have hlogy : 0<Real.log y := by linarith
  have hcX : (Nat.primeCounting ⌊x⌋₊:ℝ)≤k*x/l := hR x (hR'.trans hsxle)
  have hcY : (Nat.primeCounting ⌊y⌋₊:ℝ)≤k*y/Real.log y := hR y (hR'.trans hy)
  have hcS : (Nat.primeCounting ⌊Real.sqrt x⌋₊:ℝ)≤k*Real.sqrt x/Real.log (Real.sqrt x) := hR _ hR'
  have hr : 0<logError N := inv_pos.2 hl
  have hr' : logError N≤ε := by
    change l⁻¹≤ε
    rw [inv_eq_one_div]
    apply (div_le_iff₀ hl).2
    have H := (div_le_iff₀ hε).1 (hM1.trans hlM)
    linarith
  refine ⟨hr,hr',?_⟩
  intro A ha
  have h := ha.2.1
  have hp := ha.1
  have hN' : 0<N := by omega
  have hAcount : (A.card:ℝ)≤k*x/l := countBoundReal A x k h
    (fun a ha' => ⟨(hp a ha').1,by change (a:ℝ)≤(N:ℝ); exact_mod_cast (hp a ha').2⟩) hcX
  have hB : mass (largeComposite A N)≤K0*logError N := by
    have HB := largeComposite_mass_bound A N h hp hN'
    rw [rootPrimeCounting] at HB
    have H := div_le_div_of_nonneg_right hcS hsx.le
    have he : k*Real.sqrt x/Real.log (Real.sqrt x)/Real.sqrt x = 2*k/l := by
      rw [Real.log_sqrt (by linarith : 0≤x)]
      change k*Real.sqrt x/(l/2)/Real.sqrt x = 2*k/l
      field_simp
    change _≤K0*l⁻¹
    have hk0 := le_max_left (2*k) (2*k/C)
    rw [he] at H
    have HF := div_le_div_of_nonneg_right hk0 hl.le
    linarith [show K0/l=K0*l⁻¹ by ring]
  refine ⟨hB,?_,?_⟩
  · intro a ha' hbound
    let T := A.filter (fun b=>N<a*b)
    let U := T.filter (fun (b:ℕ)=>(b:ℝ)≤y)
    let V := T.filter (fun (b:ℕ)=>y<(b:ℝ))
    have haA := (mem_filter.1 ha').1
    have ha0 : 0<(a:ℝ) := by exact_mod_cast (show 0<a by have := (hp a haA).1; omega)
    have habound : (a:ℝ)<2*l := by
      change (a:ℝ)<2/l⁻¹ at hbound
      rwa [div_inv_eq_mul] at hbound
    have hTlo : ∀ b∈T, (b:ℝ)⁻¹≤2*l/x := by
      intro b hb
      have hbx : x<(a:ℝ)*(b:ℝ) := by change (N:ℝ)<(a:ℝ)*(b:ℝ); exact_mod_cast (mem_filter.1 hb).2
      have hb0 : 0<(b:ℝ) := by exact_mod_cast (show 0<b by have := (hp b (mem_filter.1 hb).1).1; omega)
      rw [inv_eq_one_div]
      apply (div_le_div_iff₀ hb0 (by linarith : 0<x)).2
      nlinarith [mul_le_mul_of_nonneg_right habound.le hb0.le]
    have hVband : ∀ b∈V,(b:ℝ)⁻¹≤q/x := by
      intro b hb
      have hb' := (mem_filter.1 hb).2
      have hb0:0<(b:ℝ) := hsx.trans_le (hy.trans hb'.le)
      rw [inv_eq_one_div]
      apply (div_le_div_iff₀ hb0 (by linarith : 0<x)).2
      have H := (div_le_iff₀ hq).1 hb'.le
      linarith
    have hUsub : U⊆A := (filter_subset _ _).trans (filter_subset _ _)
    have hUcard : (U.card:ℝ)≤k*y/Real.log y := countBoundReal U y k
      (fun a ha b hb => h a (hUsub ha) b (hUsub hb))
      (fun a ha => ⟨(hp a (hUsub ha)).1,(mem_filter.1 ha).2⟩) hcY
    have hVsub : V⊆A := (filter_subset _ _).trans (filter_subset _ _)
    have hVcard : (V.card:ℝ)≤k*x/l := (by exact_mod_cast card_le_card hVsub : (V.card:ℝ)≤A.card).trans hAcount
    have hU1 := mass_le_card_mul U (2*l/x) (fun b hb=>hTlo b (mem_filter.1 hb).1)
    have hV1 := mass_le_card_mul V (q/x) hVband
    have hV2 : mass V≤k/q := by
      have H := mul_le_mul_of_nonneg_right hVcard (show 0≤q/x by positivity)
      have he : k*x/l*(q/x)=k/q := by
        field_simp
        nlinarith
      rw [he] at H
      linarith
    have hU2 : mass U≤4*k/q := by
      have H := mul_le_mul_of_nonneg_right hUcard (show 0≤2*l/x by positivity)
      have hquot : k*y/Real.log y≤k*y/(l/2) := div_le_div_of_nonneg_left
        (by positivity) (by positivity) hLy
      have H' := mul_le_mul_of_nonneg_right hquot (show 0≤2*l/x by positivity)
      have he : k*y/(l/2)*(2*l/x)=4*k/q := by dsimp [y]; field_simp; ring
      rw [he] at H'
      linarith
    have hsplit : mass T=mass U+mass V := by
      unfold mass U V
      rw [← sum_filter_add_sum_filter_not (s:=T) (p:=fun (b:ℕ)=>(b:ℝ)≤y)]
      simp [not_le]
    have hqε : 5*k/ε≤q := (Real.le_sqrt (by positivity) hl.le).2 (hM3.trans hlM)
    have hlast : 5*k/q≤ε := by
      apply (div_le_iff₀ hq).2
      linarith [(div_le_iff₀ hε).1 hqε]
    change mass T≤ε
    calc
      _ = mass U+mass V := hsplit
      _ ≤ 4*k/q+k/q := add_le_add hU2 hV2
      _ = 5*k/q := by ring
      _ ≤ _ := hlast
  · intro a ha' hbound
    let T := A.filter (fun b=>N<a*b)
    have haA := (mem_filter.1 ha').1
    have ha0:0<(a:ℝ) := by exact_mod_cast (show 0<a by have := (hp a haA).1; omega)
    have hTlo : ∀ b∈T, (b:ℝ)⁻¹≤(a:ℝ)/x := by
      intro b hb
      have hbx : x<(a:ℝ)*(b:ℝ) := by change (N:ℝ)<(a:ℝ)*(b:ℝ); exact_mod_cast (mem_filter.1 hb).2
      have hb0 : 0<(b:ℝ) := by exact_mod_cast (show 0<b by have := (hp b (mem_filter.1 hb).1).1; omega)
      rw [inv_eq_one_div]
      exact (div_le_div_iff₀ hb0 (by linarith : 0<x)).2 (by linarith)
    have hTcard : (T.card:ℝ)≤k*x/l :=
      (by exact_mod_cast card_le_card (filter_subset (fun b=>N<a*b) A) : (T.card:ℝ)≤A.card).trans hAcount
    have H := mass_le_card_mul T ((a:ℝ)/x) hTlo
    have H' := mul_le_mul_of_nonneg_right hTcard (show 0≤(a:ℝ)/x by positivity)
    have he : k*x/l*((a:ℝ)/x)=k*(a:ℝ)/l := by field_simp
    rw [he] at H'
    have H'' := mul_le_mul_of_nonneg_left hbound hk.le
    have H3 := div_le_div_of_nonneg_right H'' hl.le
    have H4 := div_le_div_of_nonneg_right (le_max_right (2*k) (2*k/C)) hl.le
    change mass T≤K0*l⁻¹
    rw [show K0*l⁻¹=K0/l by ring]
    exact H.trans (H'.trans (H3.trans (by
      rw [show k*(2/C)=2*k/C by ring]
      exact H4)))
theorem small_budget_theorem1 (C:ℝ) (hC0:0<C) (hC1:C≤Real.log 2) :
    ∃ K δ:ℝ, 0<K ∧ 0<δ ∧ ∃ N0:ℕ, ∀ N≥N0,
      ∀ A:Finset ℕ, Admissible A N C →
      let D := deficit A N C
      (mass (A \ primeTail A N)≤K*(Real.sqrt D+logError N) ∧
        0≤C-mass (primeTail A N) ∧ C-mass (primeTail A N)≤K*(Real.sqrt D+logError N)) ∨
      (D<δ ∧ ∃ a:ℕ, 2≤a ∧ (a:ℝ)⁻¹=C ∧ A={a}) := by
  have h1 : Real.log 2≤1 := by
    have h := Real.log_le_sub_one_of_pos (by norm_num : 0<(2:ℝ))
    norm_num at h ⊢
    exact h
  exact uniform_quantitative_small_budget C hC0 (hC1.trans h1) (input_from_chebyshev C)
theorem strict_small_budget_theorem1 (C:ℝ) (hC0:0<C) (hC1:C≤Real.log 2) :
    ∃ K:ℝ, 0<K ∧ ∃ N0:ℕ, ∀ N≥N0,
      ∀ A:Finset ℕ, Admissible A N C → mass A<C →
      let D := deficit A N C
      mass (A \ primeTail A N)≤K*(Real.sqrt D+logError N) ∧
        0≤C-mass (primeTail A N) ∧ C-mass (primeTail A N)≤K*(Real.sqrt D+logError N) := by
  obtain ⟨K,d,hK,hd,N0,H⟩ := small_budget_theorem1 C hC0 hC1
  refine ⟨K,hK,N0,?_⟩
  intro N hN A ha hstrict
  rcases H N hN A ha with H'|H'
  · exact H'
  · obtain ⟨_,a,_,heq,rfl⟩ := H'
    simp [mass,heq] at hstrict
end
end Erdos783

#print axioms Erdos783.coprime_card_primeCounting
#print axioms Erdos783.rootPrimeCounting
#print axioms Erdos783.mass_le_card_mul
#print axioms Erdos783.countBoundReal
#print axioms Erdos783.input_from_chebyshev
#print axioms Erdos783.small_budget_theorem1
#print axioms Erdos783.strict_small_budget_theorem1
