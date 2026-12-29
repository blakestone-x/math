import Mathlib.Tactic

namespace RadialHardyFormal
open Finset

/- Prefix Hardy self-improvement, in purely sequence form. -/
def prefixSum (a : ℕ→ℝ) (j : ℕ) := ∑ i∈range (j+1),a i

theorem prefix_step (a : ℕ→ℝ) (H : ℝ) (hH : 0<H)
    (h : ∀ j,prefixSum a j≤H*a j) (j : ℕ) :
    prefixSum a j≤(1-1/H)*prefixSum a (j+1) := by
  have he : prefixSum a (j+1)=prefixSum a j+a (j+1) := by unfold prefixSum; rw [sum_range_succ]
  have hb : prefixSum a (j+1)/H≤a (j+1) := (div_le_iff₀ hH).2 (by simpa [mul_comm] using h (j+1))
  linarith [show (1-1/H)*prefixSum a (j+1)=prefixSum a (j+1)-prefixSum a (j+1)/H by ring]

theorem prefix_geometric (a : ℕ→ℝ) (H : ℝ) (hH : 1<H)
    (h : ∀ j,prefixSum a j≤H*a j) (j r : ℕ) :
    ((1-1/H)⁻¹)^r*prefixSum a j≤prefixSum a (j+r) := by
  have hH0 : 0<H := by linarith
  have hq : 0<1-1/H := sub_pos.mpr ((div_lt_one hH0).2 hH)
  induction r with
  | zero => simp
  | succ r ih =>
    have hh := prefix_step a H hH0 h (j+r)
    have hh' : (1-1/H)⁻¹*prefixSum a (j+r)≤prefixSum a (j+r+1) := by
      rw [←div_eq_inv_mul]
      exact (div_le_iff₀ hq).2 (by linarith)
    rw [pow_succ']
    calc
      _ = (1-1/H)⁻¹*(((1-1/H)⁻¹)^r*prefixSum a j) := by ring
      _ ≤ _ := (mul_le_mul_of_nonneg_left ih (inv_nonneg.mpr hq.le)).trans hh'

theorem prefix_envelope (a : ℕ→ℝ) (H : ℝ) (hH : 1<H)
    (hpos : ∀ j,0≤a j) (h : ∀ j,prefixSum a j≤H*a j) (j r : ℕ) :
    ((1-1/H)⁻¹)^r*a j/H≤a (j+r) := by
  have ha : a j≤prefixSum a j := by
    unfold prefixSum
    exact single_le_sum (f:=a) (fun i _=>hpos i) (mem_range.mpr (Nat.lt_succ_self j))
  have hq : 0<1-1/H := sub_pos.mpr ((div_lt_one (by linarith : 0<H)).2 hH)
  apply (div_le_iff₀ (show 0<H by linarith)).2
  calc
    _ ≤ ((1-1/H)⁻¹)^r*prefixSum a j := mul_le_mul_of_nonneg_left ha (pow_nonneg (inv_nonneg.mpr hq.le) _)
    _ ≤ _ := prefix_geometric a H hH h j r
    _ ≤ _ := h (j+r) |>.trans_eq (mul_comm _ _)

theorem tail_geometric (a T : ℕ→ℝ) (H : ℝ) (hH : 1<H)
    (hT : ∀ j,T j=a j+T (j+1)) (hb : ∀ j,T j≤H*a j) (j r : ℕ) :
    T (j+r)≤(1-1/H)^r*T j := by
  have hH0 : 0<H := by linarith
  have hq : 0<1-1/H := sub_pos.mpr ((div_lt_one hH0).2 hH)
  have step (i : ℕ) : T (i+1)≤(1-1/H)*T i := by
    have hh := (div_le_iff₀ hH0).2 (show T i≤a i*H by simpa [mul_comm] using hb i)
    linarith [hT i,show (1-1/H)*T i=T i-T i/H by ring]
  induction r with
  | zero => simp
  | succ r ih =>
    rw [pow_succ']
    calc
      _ ≤ (1-1/H)*T (j+r) := step (j+r)
      _ ≤ (1-1/H)*((1-1/H)^r*T j) := mul_le_mul_of_nonneg_left ih hq.le
      _ = _ := by ring

theorem tail_envelope (a T : ℕ→ℝ) (H : ℝ) (hH : 1<H)
    (haT : ∀ j,a j≤T j)
    (hT : ∀ j,T j=a j+T (j+1)) (hb : ∀ j,T j≤H*a j) (j r : ℕ) :
    a (j+r)≤H*(1-1/H)^r*a j := by
  have hq : 0<1-1/H := sub_pos.mpr ((div_lt_one (by linarith : 0<H)).2 hH)
  calc
    _ ≤ T (j+r) := haT _
    _ ≤ (1-1/H)^r*T j := tail_geometric a T H hH hT hb j r
    _ ≤ (1-1/H)^r*(H*a j) := mul_le_mul_of_nonneg_left (hb j) (pow_nonneg hq.le _)
    _ = _ := by ring

theorem geometric_sum_bound (q : ℝ) (hq0 : 0≤q) (hq1 : q<1) (n : ℕ) :
    (∑ j∈range n,q^j)≤1/(1-q) := by
  have he : (∑ j∈range n,q^j)*(1-q)=1-q^n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [sum_range_succ,add_mul,ih,pow_succ]
      ring
  apply (le_div_iff₀ (sub_pos.mpr hq1)).2
  linarith [pow_nonneg hq0 n]

theorem prefix_converse (a : ℕ→ℝ) (C q : ℝ) (hq0 : 0≤q) (hq1 : q<1)
    (hC : 0≤C) (ha : ∀ j,0≤a j)
    (henv : ∀ i j, i≤j → a i≤C*q^(j-i)*a j) (j : ℕ) :
    prefixSum a j≤C*a j/(1-q) := by
  unfold prefixSum
  calc
    _ ≤ ∑ i∈range (j+1),C*a j*q^(j-i) := by
      apply sum_le_sum
      intro i hi
      have H := henv i j (by have := mem_range.mp hi; omega)
      linarith
    _ = C*a j*(∑ i∈range (j+1),q^(j-i)) := by rw [mul_sum]
    _ = C*a j*(∑ i∈range (j+1),q^i) := by
      congr 1
      rw [←sum_range_reflect (fun i=>q^i) (j+1)]
      apply sum_congr rfl
      intro i hi
      congr 1
    _ ≤ _ := by
      have hh := mul_le_mul_of_nonneg_left (geometric_sum_bound q hq0 hq1 (j+1)) (mul_nonneg hC (ha j))
      simpa [div_eq_mul_inv,mul_assoc] using hh

theorem tail_converse (a : ℕ→ℝ) (C q : ℝ) (hq0 : 0≤q) (hq1 : q<1)
    (hC : 0≤C) (ha : ∀ j,0≤a j)
    (henv : ∀ j r,a (j+r)≤C*q^r*a j) (j n : ℕ) :
    (∑ r∈range n,a (j+r))≤C*a j/(1-q) := by
  calc
    _ ≤ ∑ r∈range n,C*a j*q^r := by
      apply sum_le_sum
      intro r hr
      linarith [henv j r]
    _ = C*a j*(∑ r∈range n,q^r) := by rw [mul_sum]
    _ ≤ _ := by
      have hh := mul_le_mul_of_nonneg_left (geometric_sum_bound q hq0 hq1 n) (mul_nonneg hC (ha j))
      simpa [div_eq_mul_inv,mul_assoc] using hh

section Tree
variable {V : Type*} [DecidableEq V]

def children (E : Finset V) (p : V→V) (x : V) := E.filter (fun y=>p y=x)
def interior (E : Finset V) (p : V→V) := E.filter (fun y=>p y∈E)
def boundary (E : Finset V) (p : V→V) := E.filter (fun y=>p y∉E)

theorem child_group (E : Finset V) (p : V→V) (w F : V→ℝ) :
    (∑ y∈interior E p,w y*F (p y)) =
      ∑ x∈E,(∑ y∈children E p x,w y)*F x := by
  unfold interior children
  simp only [sum_filter, sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro y hy
  by_cases h : p y∈E
  · rw [if_pos h]
    rw [sum_eq_single (p y)]
    · simp
    · intro b hb hne
      simp [Ne.symm hne]
    · intro h'; exact False.elim (h' h)
  · rw [if_neg h]
    symm
    apply sum_eq_zero
    intro b hb
    have he : p y≠b := fun eq=>h (eq.symm ▸ hb)
    simp [he]

theorem child_total (E : Finset V) (p : V→V) (w : V→ℝ) :
    (∑ x∈E,∑ y∈children E p x,w y)=∑ y∈interior E p,w y := by
  have H := child_group E p w (fun _=>1)
  simpa using H.symm

theorem split_interior_boundary (E : Finset V) (p : V→V) (w : V→ℝ) :
    (∑ y∈interior E p,w y)+(∑ y∈boundary E p,w y)=∑ y∈E,w y := by
  unfold interior boundary
  exact sum_filter_add_sum_filter_not E (fun y=>p y∈E) w

theorem U_telescoping (E : Finset V) (p : V→V) (w F g : V→ℝ) (c : ℝ)
    (hrec : ∀ x∈E,F x=g x+c*F (p x)) :
    (∑ x∈E,w x*g x)=
       (∑ x∈E,(w x-c*(∑ y∈children E p x,w y))*F x)
        -c*(∑ x∈boundary E p,w x*F (p x)) := by
  have hs := split_interior_boundary E p (fun x=>w x*F (p x))
  rw [child_group E p w F] at hs
  have hrec' : ∀ x∈E,w x*g x=w x*F x-c*(w x*F (p x)) := by
    intro x hx
    nlinarith [congrArg (fun z : ℝ=>w x*z) (hrec x hx)]
  rw [sum_congr rfl hrec',sum_sub_distrib,←mul_sum,←hs]
  have he : ∀ x∈E,(w x-c*(∑ y∈children E p x,w y))*F x=
    w x*F x-c*((∑ y∈children E p x,w y)*F x) := by intro x hx; ring
  rw [sum_congr rfl he,sum_sub_distrib,←mul_sum]
  ring

theorem U_weak_finite (E : Finset V) (p : V→V) (w F g : V→ℝ) (c lam : ℝ)
    (hc : 0≤c) (hw : ∀ x,0≤w x)
    (hrec : ∀ x∈E,F x=g x+c*F (p x))
    (hchildren : ∀ x∈E,c*(∑ y∈children E p x,w y)≤w x)
    (hinside : ∀ x∈E,lam≤F x) (houtside : ∀ x∈boundary E p,F (p x)≤lam) :
    lam*(1-c)*(∑ x∈E,w x)≤∑ x∈E,w x*g x := by
  rw [U_telescoping E p w F g c hrec]
  have ha : (∑ x∈E,(w x-c*(∑ y∈children E p x,w y))*lam)≤
      (∑ x∈E,(w x-c*(∑ y∈children E p x,w y))*F x) := by
    apply sum_le_sum
    intro x hx
    exact mul_le_mul_of_nonneg_left (hinside x hx) (sub_nonneg.mpr (hchildren x hx))
  have hb : (∑ x∈boundary E p,w x*F (p x))≤∑ x∈boundary E p,w x*lam := by
    exact sum_le_sum fun x hx=>mul_le_mul_of_nonneg_left (houtside x hx) (hw x)
  have hs := split_interior_boundary E p w
  rw [←child_total E p w] at hs
  have he : (∑ x∈E,(w x-c*(∑ y∈children E p x,w y))*lam)-
      c*(∑ x∈boundary E p,w x*lam)=lam*(1-c)*(∑ x∈E,w x) := by
    simp only [sub_mul,sum_sub_distrib,←sum_mul,←mul_assoc]
    rw [←mul_sum]
    nlinarith [congrArg (fun z : ℝ=>c*lam*z) hs]
  rw [←he]
  exact sub_le_sub ha (mul_le_mul_of_nonneg_left hb hc)

end Tree
end RadialHardyFormal
#print axioms RadialHardyFormal.prefix_step
#print axioms RadialHardyFormal.prefix_geometric
#print axioms RadialHardyFormal.prefix_envelope
#print axioms RadialHardyFormal.tail_geometric
#print axioms RadialHardyFormal.tail_envelope
#print axioms RadialHardyFormal.child_group
#print axioms RadialHardyFormal.child_total
#print axioms RadialHardyFormal.split_interior_boundary
#print axioms RadialHardyFormal.U_telescoping
#print axioms RadialHardyFormal.U_weak_finite
#print axioms RadialHardyFormal.geometric_sum_bound
#print axioms RadialHardyFormal.prefix_converse
#print axioms RadialHardyFormal.tail_converse
