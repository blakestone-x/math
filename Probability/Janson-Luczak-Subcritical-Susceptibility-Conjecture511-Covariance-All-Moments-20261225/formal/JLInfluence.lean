import Mathlib.Analysis.MeanInequalities
import Mathlib.Analysis.Convex.Mul
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace JansonLuczak
noncomputable section
open scoped BigOperators

def coeff (p : ℝ) (j : ℕ) : ℝ := (1-p)*(-p)^j + p*(1-p)^j

def stepMoment (s : ℕ) (p m v : ℝ) : ℝ :=
  (1-p)*(m-p*v)^s + p*(m+(1-p)*v)^s

def term (s j : ℕ) (p m v : ℝ) : ℝ :=
  (s.choose j:ℝ)*m^(s-j)*v^j*coeff p j

theorem coeff_zero (p : ℝ) : coeff p 0=1 := by simp [coeff]

theorem coeff_one (p : ℝ) : coeff p 1=0 := by simp [coeff]; ring

theorem coeff_bound {p : ℝ} (hp : 0≤p) (hp1 : p≤1) {j : ℕ} (hj : 0<j) :
    |coeff p j| ≤ 2*p := by
  have hq : 0≤1-p := sub_nonneg.mpr hp1
  have hq1 : 1-p≤1 := by linarith
  have hpow : p^j≤p := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hj)
    rw [pow_succ]
    simpa only [one_mul] using mul_le_mul_of_nonneg_right (pow_le_one₀ hp hp1 (n:=k)) hp
  have hpow2 : (1-p)^j≤1 := pow_le_one₀ hq hq1
  unfold coeff
  calc
    _ ≤ |(1-p)*(-p)^j|+|p*(1-p)^j| := abs_add_le _ _
    _ = (1-p)*p^j+p*(1-p)^j := by rw [abs_mul,abs_pow,abs_neg,abs_of_nonneg hp,abs_of_nonneg hq,
      abs_mul,abs_of_nonneg hp,abs_pow,abs_of_nonneg hq]
    _ ≤ (1-p)*p+p*1 := add_le_add (mul_le_mul_of_nonneg_left hpow hq) (mul_le_mul_of_nonneg_left hpow2 hp)
    _ ≤ 2*p := by nlinarith [sq_nonneg p]

theorem step_expansion (s : ℕ) (p m v : ℝ) :
    stepMoment s p m v=∑ j ∈ Finset.range (s+1), term s j p m v := by
  unfold stepMoment term coeff
  rw [show m-p*v=(-p)*v+m by ring,show m+(1-p)*v=(1-p)*v+m by ring,
      add_pow,add_pow,Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j hj
  rw [mul_pow,mul_pow]
  ring

theorem step_expansion_no_linear (s : ℕ) (hs : 1≤s) (p m v : ℝ) :
    stepMoment s p m v=m^s+(∑ j ∈ Finset.range (s-1), term s (j+2) p m v) := by
  rw [step_expansion]
  have he : s+1=(s-1)+1+1 := by omega
  rw [he,Finset.sum_range_succ',Finset.sum_range_succ']
  simp only [term,coeff_zero,coeff_one,Nat.choose_zero_right,Nat.cast_one,Nat.sub_zero,pow_zero,
    mul_one,one_mul,zero_mul,mul_zero,add_zero,Nat.zero_add]
  rw [← add_comm]

theorem term_bound (s j : ℕ) (p m v : ℝ) (hp : 0≤p) (hp1 : p≤1) (hj : 0<j) :
    term s j p m v ≤ 2*p*(s.choose j:ℝ)*|m|^(s-j)*|v|^j := by
  have h := coeff_bound hp hp1 hj
  calc
    _ ≤ |term s j p m v| := le_abs_self _
    _ = (s.choose j:ℝ)*|m|^(s-j)*|v|^j*|coeff p j| := by
      unfold term
      rw [abs_mul,abs_mul,abs_mul,abs_pow,abs_pow,abs_of_nonneg (by positivity : 0≤(s.choose j:ℝ))]
    _ ≤ (s.choose j:ℝ)*|m|^(s-j)*|v|^j*(2*p) :=
      mul_le_mul_of_nonneg_left h (by positivity)
    _ = _ := by ring

theorem even_step_bound (s : ℕ) (hs : 1≤s) (p m v : ℝ) (hp : 0≤p) (hp1 : p≤1) :
    stepMoment s p m v≤m^s+2*p*(∑ j ∈ Finset.range (s-1),
      (s.choose (j+2):ℝ)*|m|^(s-(j+2))*|v|^(j+2)) := by
  rw [step_expansion_no_linear s hs,Finset.mul_sum]
  apply add_le_add_left
  apply Finset.sum_le_sum
  intro j hj
  have h := term_bound s (j+2) p m v hp hp1 (by omega)
  convert h using 1 <;> ring

def expect {Ω : Type*} (S : Finset Ω) (w X : Ω→ℝ) : ℝ :=
  ∑ i ∈ S, w i*X i

theorem expect_nonneg {Ω : Type*} (S : Finset Ω) (w X : Ω→ℝ)
    (hw : ∀ i∈S,0≤w i) (hX : ∀ i∈S,0≤X i) : 0≤expect S w X :=
  Finset.sum_nonneg (fun i hi => mul_nonneg (hw i hi) (hX i hi))

theorem expect_mono {Ω : Type*} (S : Finset Ω) (w X Y : Ω→ℝ)
    (hw : ∀ i∈S,0≤w i) (hX : ∀ i∈S,X i≤Y i) : expect S w X≤expect S w Y :=
  Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (hX i hi) (hw i hi))

theorem expect_add {Ω : Type*} (S : Finset Ω) (w X Y : Ω→ℝ) :
    expect S w (fun i => X i+Y i)=expect S w X+expect S w Y := by
  simp [expect,mul_add,Finset.sum_add_distrib]

theorem expect_smul {Ω : Type*} (S : Finset Ω) (w X : Ω→ℝ) (c : ℝ) :
    expect S w (fun i => c*X i)=c*expect S w X := by
  unfold expect
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem expect_sum {Ω ι : Type*} (S : Finset Ω) (T : Finset ι) (w : Ω→ℝ) (X : ι→Ω→ℝ) :
    expect S w (fun i => ∑ j ∈ T,X j i)=∑ j ∈ T, expect S w (X j) := by
  unfold expect
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]

/-- Exact finite weighted Hölder bound for mixed integer powers, including
the j=s endpoint where the zero exponent is one. -/
theorem mixed_holder {Ω : Type*} (S : Finset Ω) (w m v : Ω→ℝ)
    (hw : ∀ i∈S,0≤w i) {s j : ℕ} (hj : 0<j) (hjs : j≤s) :
    expect S w (fun i => |m i|^(s-j)*|v i|^j) ≤
      (expect S w (fun i => |m i|^s))^(1-(j:ℝ)/(s:ℝ)) *
      (expect S w (fun i => |v i|^s))^((j:ℝ)/(s:ℝ)) := by
  have hs : 0<s := by omega
  have hsR : 0<(s:ℝ) := by exact_mod_cast hs
  have hjR : 0<(j:ℝ) := by exact_mod_cast hj
  by_cases hEq : j=s
  · subst j
    simp [hsR.ne',Real.rpow_zero,Real.rpow_one]
  · have hlt : j<s := by omega
    let a : ℝ := (s-j:ℕ)/(s:ℝ)
    let b : ℝ := (j:ℝ)/(s:ℝ)
    have hsr : (s-j:ℕ)≠0 := by omega
    have hsJ : 0<((s-j:ℕ):ℝ) := by exact_mod_cast (show 0<s-j by omega)
    have ha0 : 0<a := div_pos hsJ hsR
    have hb0 : 0<b := div_pos hjR hsR
    have hab : a+b=1 := by
      unfold a b
      rw [Nat.cast_sub hjs]
      field_simp <;> ring
    have ha1 : a<1 := by linarith
    have hconj : (a⁻¹).HolderConjugate (b⁻¹) := by
      rw [Real.holderConjugate_iff]
      constructor
      · rw [← one_div]
        apply (lt_div_iff₀ ha0).2
        simpa using ha1
      · simpa using hab
    let f : Ω→ℝ := fun i => (w i)^a*|m i|^(s-j)
    let g : Ω→ℝ := fun i => (w i)^b*|v i|^j
    have hf : ∀ i∈S,0≤f i := fun i hi => mul_nonneg (Real.rpow_nonneg (hw i hi) _) (by positivity)
    have hg : ∀ i∈S,0≤g i := fun i hi => mul_nonneg (Real.rpow_nonneg (hw i hi) _) (by positivity)
    have hh := Real.inner_le_Lp_mul_Lq_of_nonneg S hconj hf hg
    have hfg : (∑ i ∈ S,f i*g i)=expect S w (fun i => |m i|^(s-j)*|v i|^j) := by
      apply Finset.sum_congr rfl
      intro i hi
      unfold f g
      have he : (w i)^a*(w i)^b=w i := by rw [← Real.rpow_add_of_nonneg (hw i hi) ha0.le hb0.le,hab,Real.rpow_one]
      calc
        _ = ((w i)^a*(w i)^b)*(|m i|^(s-j)*|v i|^j) := by ring
        _ = _ := by rw [he]
    have hfPow : (∑ i ∈ S, (f i)^(a⁻¹))=expect S w (fun i => |m i|^s) := by
      apply Finset.sum_congr rfl
      intro i hi
      unfold f
      rw [Real.mul_rpow (Real.rpow_nonneg (hw i hi) _) (by positivity),
        ← Real.rpow_mul (hw i hi),mul_inv_cancel₀ ha0.ne',Real.rpow_one,
        ← Real.rpow_natCast_mul (abs_nonneg _) (s-j)]
      have he : ((s-j:ℕ):ℝ)*a⁻¹=(s:ℝ) := by
        unfold a
        have hne : (s:ℝ)-(j:ℝ)≠0 := by rw [← Nat.cast_sub hjs]; exact hsJ.ne'
        field_simp [hsJ.ne',hne]
      rw [he,Real.rpow_natCast]
    have hgPow : (∑ i ∈ S, (g i)^(b⁻¹))=expect S w (fun i => |v i|^s) := by
      apply Finset.sum_congr rfl
      intro i hi
      unfold g
      rw [Real.mul_rpow (Real.rpow_nonneg (hw i hi) _) (by positivity),
        ← Real.rpow_mul (hw i hi),mul_inv_cancel₀ hb0.ne',Real.rpow_one,
        ← Real.rpow_natCast_mul (abs_nonneg _) j]
      have he : (j:ℝ)*b⁻¹=(s:ℝ) := by
        unfold b
        field_simp [hjR.ne']
      rw [he,Real.rpow_natCast]
    rw [hfg,hfPow,hgPow,one_div,inv_inv,one_div,inv_inv] at hh
    have ha : a=1-(j:ℝ)/(s:ℝ) := by
      unfold a
      rw [Nat.cast_sub hjs]
      field_simp <;> ring
    rw [ha] at hh
    exact hh


def moment {Ω : Type*} (S : Finset Ω) (w X : Ω→ℝ) (s : ℕ) : ℝ :=
  expect S w (fun i => |X i|^s)

def exponent (s j : ℕ) : ℝ := 1-(j:ℝ)/(s:ℝ)

def powerSum (s : ℕ) (A : ℝ) : ℝ :=
  ∑ j ∈ Finset.range (s-1), A ^ (exponent s (j+2))

/-- Actual finite weighted Bernoulli-reveal step. The moment bound on the
predictable coefficient V and old moment A suffice. The expectation is
over histories; the two Bernoulli branches are explicitly summed. -/
theorem finite_even_step {Ω : Type*} (S : Finset Ω) (w M V : Ω→ℝ)
    (hw : ∀ i∈S,0≤w i) {s : ℕ} (hs : 2≤s) (heven : Even s)
    {p A C : ℝ} (hp : 0≤p) (hp1 : p≤1) (hA : moment S w M s≤A)
    (hC : moment S w V s≤C) (hC1 : 1≤C) :
    expect S w (fun i => stepMoment s p (M i) (V i)) ≤
      moment S w M s+ (2*C*2^s)*p*powerSum s A := by
  have hA0 : 0≤A := le_trans (expect_nonneg S w _ hw (fun i hi => by positivity)) hA
  have hC0 : 0≤C := by linarith
  have hstep := expect_mono S w _ _ hw
    (fun i hi => even_step_bound s (by omega) p (M i) (V i) hp hp1)
  have he : (fun i => (M i)^s)=(fun i => |M i|^s) := funext (fun i => (heven.pow_abs (M i)).symm)
  rw [expect_add,expect_smul,expect_sum,he] at hstep
  change _ ≤ moment S w M s+2*p*(∑ j ∈ Finset.range (s-1),
    expect S w (fun i => (s.choose (j+2):ℝ)*|M i|^(s-(j+2))*|V i|^(j+2))) at hstep
  have hsum : (∑ j ∈ Finset.range (s-1),
    expect S w (fun i => (s.choose (j+2):ℝ)*|M i|^(s-(j+2))*|V i|^(j+2))) ≤
    C*2^s*powerSum s A := by
    unfold powerSum
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro j hj
    have hj2 : j+2≤s := by have := Finset.mem_range.mp hj; omega
    have hj0 : 0<j+2 := by omega
    have hsR : 0<(s:ℝ) := by exact_mod_cast (show 0<s by omega)
    have hjR : 0≤((j+2:ℕ):ℝ) := by positivity
    have hjle : ((j+2:ℕ):ℝ)≤s := by exact_mod_cast hj2
    have hb0 : 0≤((j+2:ℕ):ℝ)/(s:ℝ) := div_nonneg hjR hsR.le
    have hb1 : ((j+2:ℕ):ℝ)/(s:ℝ)≤1 := by apply (div_le_iff₀ hsR).2; simpa using hjle
    have ha0 : 0≤exponent s (j+2) := sub_nonneg.mpr hb1
    have hm0 : 0≤moment S w M s := expect_nonneg S w _ hw (fun i hi => by positivity)
    have hv0 : 0≤moment S w V s := expect_nonneg S w _ hw (fun i hi => by positivity)
    have hh := mixed_holder S w M V hw hj0 hj2
    change _ ≤ (moment S w M s)^(exponent s (j+2)) *
      (moment S w V s)^(((j+2:ℕ):ℝ)/(s:ℝ)) at hh
    have hma := Real.rpow_le_rpow hm0 hA ha0
    have hvc := Real.rpow_le_rpow hv0 hC hb0
    have hvc' : C^(((j+2:ℕ):ℝ)/(s:ℝ))≤C := by
      simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hC1 hb1
    have hh' : expect S w (fun i => |M i|^(s-(j+2))*|V i|^(j+2))≤
      A^(exponent s (j+2))*C := hh.trans
        (mul_le_mul hma (hvc.trans hvc') (Real.rpow_nonneg hv0 _) (Real.rpow_nonneg hA0 _))
    have hchoose : (s.choose (j+2):ℝ)≤(2:ℝ)^s := by
      exact_mod_cast (Nat.choose_le_two_pow s (j+2) (show 0<s by omega)).le
    have hX : 0≤expect S w (fun i => |M i|^(s-(j+2))*|V i|^(j+2)) :=
      expect_nonneg S w _ hw (fun i hi => by positivity)
    calc
      _ = (s.choose (j+2):ℝ)*expect S w (fun i => |M i|^(s-(j+2))*|V i|^(j+2)) := by
        rw [← expect_smul]
        congr 1
        funext i
        ring
      _ ≤ (2:ℝ)^s*(A^(exponent s (j+2))*C) :=
        mul_le_mul hchoose hh' hX (by positivity)
      _ = _ := by ring
  have hh := mul_le_mul_of_nonneg_left hsum (by positivity : (0:ℝ)≤2*p)
  nlinarith

/-- Finite telescoping to any maximizing index, without assuming that the
maximum is attained at the final step. -/
theorem telescope_max {N : ℕ} (m : ℕ→ℝ) (h0 : m 0=0)
    {p C A : ℝ} (hp : 0≤p) (hC : 0≤C) (hA : 0≤A) (s : ℕ)
    (hstep : ∀ i<N, m (i+1)≤m i+C*p*powerSum s A)
    (hmax : ∃ i≤N, m i=A) :
    A≤C*((N:ℝ)*p)*powerSum s A := by
  have hpow : 0≤powerSum s A := Finset.sum_nonneg (fun i hi => Real.rpow_nonneg hA _)
  have hinc : 0≤C*p*powerSum s A := by positivity
  have hb : ∀ i≤N, m i≤(i:ℝ)*(C*p*powerSum s A) := by
    intro i
    induction i with
    | zero => simp [h0]
    | succ i ih =>
      intro hi
      have h1 := ih (by omega)
      have h2 := hstep i (by omega)
      rw [Nat.cast_succ]
      linarith
  obtain ⟨i,hi,hm⟩ := hmax
  have h := hb i hi
  rw [hm] at h
  have hiR : (i:ℝ)≤N := by exact_mod_cast hi
  have hT := mul_le_mul_of_nonneg_right hiR hinc
  linarith

theorem exponent_bounds {r j : ℕ} (hr : 0<r) (hj : j∈Finset.range (2*r-1)) :
    0≤exponent (2*r) (j+2) ∧ exponent (2*r) (j+2)≤1-1/(r:ℝ) := by
  have hj1 : j+2≤2*r := by have := Finset.mem_range.mp hj; omega
  have hrR : 0<(r:ℝ) := by exact_mod_cast hr
  have hR : 0<((2*r:ℕ):ℝ) := by positivity
  unfold exponent
  constructor
  · apply sub_nonneg.mpr
    apply (div_le_iff₀ hR).2
    simpa using (show ((j+2:ℕ):ℝ)≤(2*r:ℕ) by exact_mod_cast hj1)
  · have h : 1/(r:ℝ)≤((j+2:ℕ):ℝ)/((2*r:ℕ):ℝ) := by
      apply (div_le_div_iff₀ hrR hR).2
      push_cast
      nlinarith [mul_nonneg (show 0≤(j:ℝ) by positivity) hrR.le]
    linarith

theorem powerSum_small {r : ℕ} (hr : 0<r) {A : ℝ} (hA : 0≤A) (hA1 : A≤1) :
    powerSum (2*r) A ≤ ((2*r-1:ℕ):ℝ) := by
  unfold powerSum
  calc
    _ ≤ ∑ _ ∈ Finset.range (2*r-1), (1:ℝ) := by
      apply Finset.sum_le_sum
      intro j hj
      exact Real.rpow_le_one hA hA1 (exponent_bounds hr hj).1
    _ = _ := by simp

theorem powerSum_large {r : ℕ} (hr : 0<r) {A : ℝ} (hA : 1≤A) :
    powerSum (2*r) A ≤ ((2*r-1:ℕ):ℝ)*A^(1-1/(r:ℝ)) := by
  unfold powerSum
  calc
    _ ≤ ∑ _ ∈ Finset.range (2*r-1), A^(1-1/(r:ℝ)) := by
      apply Finset.sum_le_sum
      intro j hj
      exact Real.rpow_le_rpow_of_exponent_le hA (exponent_bounds hr hj).2
    _ = _ := by simp [nsmul_eq_mul]

/-- Scalar optimization in the JL argument with explicit constant.
B=C·Np, and D=2r−1 is the number of nonlinear terms. -/
theorem optimize {r : ℕ} (hr : 0<r) {A B : ℝ} (hA : 0≤A) (hB : 0≤B)
    (h : A≤B*powerSum (2*r) A) :
    A≤(B*((2*r-1:ℕ):ℝ))^r+B*((2*r-1:ℕ):ℝ) := by
  let D := ((2*r-1:ℕ):ℝ)
  have hD : 0≤D := by dsimp [D]; positivity
  have hBD : 0≤B*D := mul_nonneg hB hD
  by_cases hlarge : 1≤A
  · have hs := powerSum_large hr hlarge
    have h' := h.trans (mul_le_mul_of_nonneg_left hs hB)
    change A≤B*(D*A^(1-1/(r:ℝ))) at h'
    have hAp : 0<A := by linarith
    have hDpow : 0<A^(1-1/(r:ℝ)) := Real.rpow_pos_of_pos hAp _
    have hh : A/A^(1-1/(r:ℝ))≤B*D := by
      apply (div_le_iff₀ hDpow).2
      linarith
    have he : A/A^(1-1/(r:ℝ))=A^(1/(r:ℝ)) := by
      calc
        _ = A^(1:ℝ)/A^(1-1/(r:ℝ)) := by rw [Real.rpow_one]
        _ = _ := by rw [← Real.rpow_sub hAp]; congr 1 <;> ring
    rw [he] at hh
    have hpow := pow_le_pow_left₀ (Real.rpow_nonneg hA _) hh r
    have hr0 : (r:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hr)
    have hEq : (A^(1/(r:ℝ)))^r=A := by
      rw [← Real.rpow_natCast,← Real.rpow_mul hA]
      rw [div_mul_cancel₀ _ hr0,Real.rpow_one]
    rw [hEq] at hpow
    linarith
  · have hs := powerSum_small hr hA (le_of_not_ge hlarge)
    have h' := h.trans (mul_le_mul_of_nonneg_left hs hB)
    change A≤B*D at h'
    have hp : 0≤(B*D)^r := pow_nonneg hBD _
    linarith


/-- Explicit full finite Bernoulli history law with predictable increments;
the node weights are exactly products of successive Bernoulli probabilities. -/
structure Node where
  hist : List Bool
  weight : ℝ
  value : ℝ

def branch (p : ℝ) (V : List Bool→ℝ) (b : Bool) (q : Node) : Node :=
  ⟨b::q.hist, q.weight*(if b then p else 1-p),
    q.value+((if b then 1 else 0)-p)*V q.hist⟩

def law (p : ℝ) (V : ℕ→List Bool→ℝ) : ℕ→List Node
  | 0 => [⟨[],1,0⟩]
  | n+1 => (law p V n).map (branch p (V n) false) ++
    (law p V n).map (branch p (V n) true)

def weighted (xs : List Node) (g : Node→ℝ) : ℝ :=
  (xs.map (fun q => q.weight*g q)).sum

def nodeMoment (p : ℝ) (V : ℕ→List Bool→ℝ) (n s : ℕ) : ℝ :=
  weighted (law p V n) (fun q => |q.value|^s)

def predictableMoment (p : ℝ) (V : ℕ→List Bool→ℝ) (n s : ℕ) : ℝ :=
  weighted (law p V n) (fun q => |V n q.hist|^s)

theorem law_nonnegative {p : ℝ} (hp : 0≤p) (hp1 : p≤1)
    (V : ℕ→List Bool→ℝ) (n : ℕ) :
    ∀ q∈law p V n, 0≤q.weight := by
  induction n with
  | zero => intro q hq; simp [law] at hq; subst q; norm_num
  | succ n ih =>
    intro q hq
    rw [law,List.mem_append] at hq
    rcases hq with hq|hq
    · obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hq
      exact mul_nonneg (ih a ha) (sub_nonneg.mpr hp1)
    · obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hq
      exact mul_nonneg (ih a ha) hp

theorem list_expect (xs : List Node) (g : Node→ℝ) :
    expect (Finset.univ : Finset (Fin xs.length)) (fun i => (xs.get i).weight)
      (fun i => g (xs.get i)) = weighted xs g := by
  unfold expect weighted
  rw [← List.sum_ofFn]
  have h := congrArg (List.map (fun q : Node => q.weight*g q)) (List.ofFn_get xs)
  rw [List.map_ofFn] at h
  exact congrArg List.sum h

theorem branch_mass (p : ℝ) (V : List Bool→ℝ) (xs : List Node) :
    weighted (xs.map (branch p V false)++xs.map (branch p V true)) (fun _ => 1) =
    weighted xs (fun _ => 1) := by
  induction xs with
  | nil => simp [weighted]
  | cons a xs ih =>
    simp only [weighted,List.map_append,List.map_cons,List.sum_append,List.sum_cons,branch,Bool.false_eq_true,if_false,if_true,mul_one] at *
    linarith [show a.weight*(1-p)+a.weight*p=a.weight by ring]

theorem law_mass (p : ℝ) (V : ℕ→List Bool→ℝ) (n : ℕ) :
    weighted (law p V n) (fun _ => 1)=1 := by
  induction n with
  | zero => simp [law,weighted]
  | succ n ih => rw [law,branch_mass,ih]

theorem weighted_branch_step (p : ℝ) (V : List Bool→ℝ) (xs : List Node)
    (s : ℕ) (heven : Even s) :
    weighted (xs.map (branch p V false)++xs.map (branch p V true))
      (fun q => |q.value|^s) =
    weighted xs (fun q => stepMoment s p q.value (V q.hist)) := by
  induction xs with
  | nil => simp [weighted]
  | cons a xs ih =>
    simp only [weighted,List.map_append,List.map_cons,List.sum_append,List.sum_cons,branch,Bool.false_eq_true,
      if_false,if_true,heven.pow_abs] at *
    have h : a.weight*(1-p)*(a.value+(0-p)*V a.hist)^s+
      a.weight*p*(a.value+(1-p)*V a.hist)^s =
      a.weight*stepMoment s p a.value (V a.hist) := by
      unfold stepMoment
      rw [show a.value+(0-p)*V a.hist=a.value-p*V a.hist by ring]
      ring
    linarith

theorem node_step_exact (p : ℝ) (V : ℕ→List Bool→ℝ) (n s : ℕ) (heven : Even s) :
    nodeMoment p V (n+1) s =
      weighted (law p V n) (fun q => stepMoment s p q.value (V n q.hist)) := by
  rw [nodeMoment,law,weighted_branch_step p (V n) (law p V n) s heven]

theorem node_nonneg {p : ℝ} (hp : 0≤p) (hp1 : p≤1) (V : ℕ→List Bool→ℝ) (n s : ℕ) :
    0≤nodeMoment p V n s := by
  unfold nodeMoment weighted
  apply List.sum_nonneg
  intro a ha
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp ha
  exact mul_nonneg (law_nonnegative hp hp1 V n q hq) (by positivity)

theorem node_initial (p : ℝ) (V : ℕ→List Bool→ℝ) (s : ℕ) (hs : 0<s) :
    nodeMoment p V 0 s=0 := by simp [nodeMoment,weighted,law,zero_pow (Nat.ne_of_gt hs)]

theorem node_step_bound {p : ℝ} (hp : 0≤p) (hp1 : p≤1)
    (V : ℕ→List Bool→ℝ) (n s : ℕ) (hs : 2≤s) (heven : Even s)
    {A C : ℝ} (hA : nodeMoment p V n s≤A)
    (hC : predictableMoment p V n s≤C) (hC1 : 1≤C) :
    nodeMoment p V (n+1) s≤nodeMoment p V n s+(2*C*2^s)*p*powerSum s A := by
  let xs:=law p V n
  let S : Finset (Fin xs.length) := Finset.univ
  let w : Fin xs.length→ℝ := fun i => (xs.get i).weight
  let M : Fin xs.length→ℝ := fun i => (xs.get i).value
  let P : Fin xs.length→ℝ := fun i => V n (xs.get i).hist
  have hw : ∀ i∈S,0≤w i := fun i _ => law_nonnegative hp hp1 V n (xs.get i) (xs.get_mem i)
  have hM : moment S w M s=nodeMoment p V n s := by
    unfold moment S w M
    rw [list_expect xs (fun q => |q.value|^s)]
    rfl
  have hP : moment S w P s=predictableMoment p V n s := by
    unfold moment S w P
    rw [list_expect xs (fun q => |V n q.hist|^s)]
    rfl
  have h := finite_even_step S w M P hw hs heven hp hp1 (hM.trans_le hA) (hP.trans_le hC) hC1
  rw [hM] at h
  unfold S w M P at h
  rw [list_expect xs (fun q => stepMoment s p q.value (V n q.hist))] at h
  rw [node_step_exact p V n s heven]
  exact h

/-- Full finite independent-Bernoulli predictable martingale even-moment
estimate. Only the uniform predictable-coefficient moment is assumed;
the reveal law, centering, and all moment inequalities are explicit. -/
theorem bernoulli_martingale_all_moments {p : ℝ} (hp : 0≤p) (hp1 : p≤1)
    (V : ℕ→List Bool→ℝ) (N r : ℕ) (hr : 0<r) {C : ℝ} (hC1 : 1≤C)
    (hC : ∀ n<N, predictableMoment p V n (2*r)≤C) :
    let D := 2*C*2^(2*r)*((2*r-1:ℕ):ℝ)
    nodeMoment p V N (2*r)≤(D*((N:ℝ)*p))^r+D*((N:ℝ)*p) := by
  intro D
  let m : ℕ→ℝ := fun n => nodeMoment p V n (2*r)
  have hs : 2≤2*r := by omega
  have heven : Even (2*r) := ⟨r,by omega⟩
  obtain ⟨i,hi,hmax⟩ := Finset.exists_max_image (Finset.range (N+1)) m (by
    exact ⟨0,Finset.mem_range.mpr (by omega)⟩)
  let A := m i
  have hiN : i≤N := by have := Finset.mem_range.mp hi; omega
  have hA0 : 0≤A := node_nonneg hp hp1 V i (2*r)
  have h0 : m 0=0 := node_initial p V (2*r) (by omega)
  have hstep : ∀ n<N, m (n+1)≤m n+(2*C*2^(2*r))*p*powerSum (2*r) A := by
    intro n hn
    have hAn : m n≤A := hmax n (Finset.mem_range.mpr (by omega))
    exact node_step_bound hp hp1 V n (2*r) hs heven hAn (hC n hn) hC1
  have hT := telescope_max m h0 hp (show 0≤2*C*2^(2*r) by positivity) hA0 (2*r) hstep
    (show ∃ j≤N,m j=A from ⟨i,hiN,rfl⟩)
  have hO := optimize hr hA0 (show 0≤(2*C*2^(2*r))*((N:ℝ)*p) by positivity) hT
  have hN : m N≤A := hmax N (Finset.mem_range.mpr (by omega))
  apply hN.trans
  have he : D*((N:ℝ)*p)=(2*C*2^(2*r))*((N:ℝ)*p)*((2*r-1:ℕ):ℝ) := by unfold D; ring
  rw [he]
  exact hO


/-- Conditional expectation of a terminal observable after d additional
independent fair-or-biased Bernoulli reveals. Histories are reverse order. -/
def futureMean (p : ℝ) (F : List Bool→ℝ) : ℕ→List Bool→ℝ
  | 0, h => F h
  | d+1,h => (1-p)*futureMean p F d (false::h)+p*futureMean p F d (true::h)

def revealV (p : ℝ) (F : List Bool→ℝ) (N n : ℕ) (h : List Bool) : ℝ :=
  futureMean p F (N-(n+1)) (true::h)-futureMean p F (N-(n+1)) (false::h)

theorem reveal_branch_identity (p : ℝ) (F : List Bool→ℝ) (N n : ℕ) (hn : n<N)
    (q : Node) (b : Bool)
    (hq : q.value=futureMean p F (N-n) q.hist-futureMean p F N []) :
    (branch p (revealV p F N n) b q).value =
      futureMean p F (N-(n+1)) (b::q.hist)-futureMean p F N [] := by
  have hSub : N-n=(N-(n+1))+1 := by omega
  rw [hSub,futureMean] at hq
  unfold branch revealV
  rw [hq]
  cases b <;> simp <;> ring

theorem centered_nodes (p : ℝ) (F : List Bool→ℝ) (N n : ℕ) (hn : n≤N) :
    ∀ q∈law p (revealV p F N) n,
      q.value=futureMean p F (N-n) q.hist-futureMean p F N [] := by
  induction n with
  | zero =>
    intro q hq
    simp [law] at hq
    subst q
    simp
  | succ n ih =>
    intro q hq
    rw [law,List.mem_append] at hq
    rcases hq with hq|hq
    · obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hq
      exact reveal_branch_identity p F N n (by omega) a false (ih (by omega) a ha)
    · obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hq
      exact reveal_branch_identity p F N n (by omega) a true (ih (by omega) a ha)

theorem weighted_future_step (p : ℝ) (F : List Bool→ℝ) (V : List Bool→ℝ)
    (xs : List Node) (d : ℕ) :
    weighted (xs.map (branch p V false)++xs.map (branch p V true)) (fun q => futureMean p F d q.hist) =
    weighted xs (fun q => futureMean p F (d+1) q.hist) := by
  induction xs with
  | nil => simp [weighted]
  | cons a xs ih =>
    simp only [weighted,List.map_append,List.map_cons,List.sum_append,List.sum_cons,branch,Bool.false_eq_true,
      if_false,if_true,futureMean] at *
    have hh :
      a.weight*(1-p)*futureMean p F d (false::a.hist)+a.weight*p*futureMean p F d (true::a.hist) =
      a.weight*((1-p)*futureMean p F d (false::a.hist)+p*futureMean p F d (true::a.hist)) := by ring
    linarith

theorem mean_invariant (p : ℝ) (V : ℕ→List Bool→ℝ) (F : List Bool→ℝ)
    (N n : ℕ) (hn : n≤N) :
    weighted (law p V n) (fun q => futureMean p F (N-n) q.hist)=futureMean p F N [] := by
  induction n with
  | zero => simp [weighted,law]
  | succ n ih =>
    rw [law,weighted_future_step]
    rw [← show N-n=(N-(n+1))+1 by omega]
    exact ih (by omega)

theorem mean_terminal (p : ℝ) (V : ℕ→List Bool→ℝ) (F : List Bool→ℝ) (N : ℕ) :
    weighted (law p V N) (fun q => F q.hist)=futureMean p F N [] := by
  have h := mean_invariant p V F N N le_rfl
  simpa [futureMean] using h

theorem terminal_moment (p : ℝ) (F : List Bool→ℝ) (N s : ℕ) :
    nodeMoment p (revealV p F N) N s =
    weighted (law p (revealV p F N) N) (fun q => |F q.hist-futureMean p F N []|^s) := by
  unfold nodeMoment weighted
  congr 1
  apply List.map_congr_left
  intro q hq
  have h := centered_nodes p F N N le_rfl q hq
  rw [Nat.sub_self,futureMean] at h
  change q.weight*|q.value|^s = q.weight*|F q.hist-futureMean p F N []|^s
  rw [h]

/-- Centered terminal function on explicit independent Bernoulli product law.
The sole moment hypothesis is a uniform bound on predictable finite
conditional differences. -/
theorem terminal_function_all_moments {p : ℝ} (hp : 0≤p) (hp1 : p≤1)
    (F : List Bool→ℝ) (N r : ℕ) (hr : 0<r) {C : ℝ} (hC1 : 1≤C)
    (hC : ∀ n<N, predictableMoment p (revealV p F N) n (2*r)≤C) :
    let D := 2*C*2^(2*r)*((2*r-1:ℕ):ℝ)
    weighted (law p (revealV p F N) N)
      (fun q => |F q.hist-weighted (law p (revealV p F N) N) (fun a => F a.hist)|^(2*r)) ≤
      (D*((N:ℝ)*p))^r+D*((N:ℝ)*p) := by
  intro D
  rw [mean_terminal,← terminal_moment]
  exact bernoulli_martingale_all_moments hp hp1 (revealV p F N) N r hr hC1 hC

/-- Conditional future average of the absolute powered difference,
using the same future Bernoulli choices in the two terminal values. -/
def pairedAbsMean (p : ℝ) (F : List Bool→ℝ) (s : ℕ) : ℕ→List Bool→List Bool→ℝ
  | 0,h,k => |F h-F k|^s
  | d+1,h,k => (1-p)*pairedAbsMean p F s d (false::h) (false::k)+
    p*pairedAbsMean p F s d (true::h) (true::k)

theorem paired_conditional_jensen {p : ℝ} (hp : 0≤p) (hp1 : p≤1)
    (F : List Bool→ℝ) {s : ℕ} (heven : Even s) (d : ℕ) (h k : List Bool) :
    |futureMean p F d h-futureMean p F d k|^s ≤ pairedAbsMean p F s d h k := by
  induction d generalizing h k with
  | zero => rfl
  | succ d ih =>
    rw [futureMean,futureMean,pairedAbsMean]
    let a := futureMean p F d (false::h)-futureMean p F d (false::k)
    let b := futureMean p F d (true::h)-futureMean p F d (true::k)
    have he : (1-p)*futureMean p F d (false::h)+p*futureMean p F d (true::h)-
      ((1-p)*futureMean p F d (false::k)+p*futureMean p F d (true::k)) =
      (1-p)*a+p*b := by unfold a b; ring
    rw [he]
    have hc := heven.convexOn_pow (𝕜:=ℝ)
    have hq := hc.2 (Set.mem_univ a) (Set.mem_univ b) (sub_nonneg.mpr hp1) hp (show 1-p+p=1 by ring)
    simp only [smul_eq_mul] at hq
    rw [← heven.pow_abs ((1-p)*a+p*b),← heven.pow_abs a,← heven.pow_abs b] at hq
    exact hq.trans (add_le_add (mul_le_mul_of_nonneg_left (ih (false::h) (false::k)) (sub_nonneg.mpr hp1))
      (mul_le_mul_of_nonneg_left (ih (true::h) (true::k)) hp))

/-- The predictable conditional influence moment is bounded by the moment
of the raw paired terminal influence, averaged over already revealed
histories. This is the actual conditional Jensen used in the JL proof. -/
theorem predictable_le_raw_influence {p : ℝ} (hp : 0≤p) (hp1 : p≤1)
    (F : List Bool→ℝ) (N n : ℕ) {s : ℕ} (heven : Even s) :
    predictableMoment p (revealV p F N) n s ≤
    weighted (law p (revealV p F N) n)
      (fun q => pairedAbsMean p F s (N-(n+1)) (true::q.hist) (false::q.hist)) := by
  unfold predictableMoment weighted
  apply List.sum_le_sum
  intro q hq
  apply mul_le_mul_of_nonneg_left
  · exact paired_conditional_jensen hp hp1 F heven (N-(n+1)) (true::q.hist) (false::q.hist)
  · exact law_nonnegative hp hp1 (revealV p F N) n q hq

/-- Final finite observable bound under a uniform raw terminal influence
moment. No graph-specific assumption or CLT is needed. -/
theorem raw_influence_all_moments {p : ℝ} (hp : 0≤p) (hp1 : p≤1)
    (F : List Bool→ℝ) (N r : ℕ) (hr : 0<r) {C : ℝ} (hC1 : 1≤C)
    (hC : ∀ n<N, weighted (law p (revealV p F N) n)
      (fun q => pairedAbsMean p F (2*r) (N-(n+1)) (true::q.hist) (false::q.hist))≤C) :
    let D := 2*C*2^(2*r)*((2*r-1:ℕ):ℝ)
    weighted (law p (revealV p F N) N)
      (fun q => |F q.hist-weighted (law p (revealV p F N) N) (fun a => F a.hist)|^(2*r)) ≤
      (D*((N:ℝ)*p))^r+D*((N:ℝ)*p) := by
  apply terminal_function_all_moments hp hp1 F N r hr hC1
  intro n hn
  exact (predictable_le_raw_influence hp hp1 F N n (show Even (2*r) from ⟨r,by omega⟩)).trans (hC n hn)

/-- Elementary component-merge increase bound for any positive integer
power; the graph-component identification is external to this lemma. -/
theorem component_merge_nonnegative {a b : ℝ} (ha : 0≤a) (hb : 0≤b)
    {k : ℕ} (hk : 0<k) : a^k+b^k≤(a+b)^k := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hk)
  induction j with
  | zero => simp
  | succ j ih =>
    have h1 := mul_le_mul_of_nonneg_right (ih (by omega)) (add_nonneg ha hb)
    have h2 : a^(j+1+1)+b^(j+1+1)≤(a^(j+1)+b^(j+1))*(a+b) := by
      rw [pow_succ a (j+1),pow_succ b (j+1)]
      nlinarith [mul_nonneg (pow_nonneg ha (j+1)) hb,mul_nonneg (pow_nonneg hb (j+1)) ha]
    exact h2.trans (by rw [pow_succ]; exact h1)

theorem component_merge_abs_bound {a b : ℝ} (ha : 0≤a) (hb : 0≤b)
    {k : ℕ} (hk : 0<k) :
    |(a+b)^k-a^k-b^k|≤(a+b)^k := by
  have h := component_merge_nonnegative ha hb hk
  rw [abs_of_nonneg (by linarith : 0≤(a+b)^k-a^k-b^k)]
  linarith [pow_nonneg ha k,pow_nonneg hb k]

theorem power_sum_bound {a b : ℝ} (ha : 0≤a) (hb : 0≤b) {k : ℕ} (hk : 0<k) :
    (a+b)^k≤(2:ℝ)^(k-1)*(a^k+b^k) := by
  have hc := (convexOn_pow (𝕜:=ℝ) k).2 (show a∈Set.Ici 0 from ha) (show b∈Set.Ici 0 from hb)
    (show 0≤(1/2:ℝ) by norm_num) (show 0≤(1/2:ℝ) by norm_num) (show (1/2:ℝ)+1/2=1 by norm_num)
  simp only [smul_eq_mul] at hc
  have hh : (1/2:ℝ)*a+(1/2:ℝ)*b=(a+b)/2 := by ring
  rw [hh,div_pow] at hc
  have h2 : 0<(2:ℝ)^k := by positivity
  have h := (div_le_iff₀ h2).1 hc
  have hEq : (2:ℝ)^k=2*2^(k-1) := by
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hk)
    rw [Nat.succ_sub_one,pow_succ]
    ring
  rw [hEq] at h
  nlinarith

#print axioms component_merge_abs_bound
#print axioms power_sum_bound
#print axioms raw_influence_all_moments
#print axioms paired_conditional_jensen
#print axioms predictable_le_raw_influence
#print axioms terminal_function_all_moments
#print axioms centered_nodes
#print axioms mean_terminal
#print axioms law_mass
#print axioms node_step_exact
#print axioms bernoulli_martingale_all_moments
#print axioms finite_even_step
#print axioms telescope_max
#print axioms optimize
#print axioms step_expansion_no_linear
#print axioms even_step_bound
#print axioms mixed_holder
end
end JansonLuczak
