import Exact

/-! A second lift for the seven labels modulo 171. Using q²(q+1)
instead of q³ gives even order, as required for odd degree. -/
namespace Cubic.Mixed
set_option maxHeartbeats 2400000

def p (i : I) : ℤ := [0,210,216,220,224,225,240].get i
def g (i : I) (q : ℤ) := 8382528000 * p i ^ 2 + q * p i + q ^ 2
def den (i j k : I) := (p i - p j) * (p i - p k)
def u (i j k : I) := 8382528000 / den i j k
def v (i j k : I) := -(p j + p k) * u i j k
def e (i j k : I) := (p j * p k) / den i j k
def r (i j k : I) (x y z : ℤ) := u i j k*x + v i j k*y + e i j k*z

def moments (i j k : I) (x y z : ℤ) : Prop :=
  p i^2*r i j k x y z + p j^2*r j k i x y z + p k^2*r k i j x y z = 8382528000*x ∧
  p i*r i j k x y z + p j*r j k i x y z + p k*r k i j x y z = 8382528000*y ∧
  r i j k x y z + r j k i x y z + r k i j x y z = z

instance (i j k : I) (x y z : ℤ) : Decidable (moments i j k x y z) := by
  unfold moments
  infer_instance

theorem matrix : ∀ i j k : I, i < j → j < k →
    moments i j k 1 0 0 ∧ moments i j k 0 1 0 ∧ moments i j k 0 0 1 := by
  decide +kernel

theorem bounds : ∀ i j k : I, |p i^2| ≤ 57600 ∧ |p i-1| ≤ 239 ∧
    |v i j k| ≤ 4100000000000 ∧ |e i j k| ≤ 57600 := by decide +kernel

theorem synth (i j k : I) (h : i < j) (h' : j < k) (x y z : ℤ) :
    moments i j k x y z := by
  obtain ⟨ha,hb,hc⟩ := matrix i j k h h'
  unfold moments r at ha hb hc ⊢
  refine ⟨?_,?_,?_⟩
  · linear_combination x*ha.1 + y*hb.1 + z*hc.1
  · linear_combination x*ha.2.1 + y*hb.2.1 + z*hc.2.1
  · linear_combination x*ha.2.2 + y*hb.2.2 + z*hc.2.2

theorem weighted (i j k : I) (h : i < j) (h' : j < k) (q x y z : ℤ) :
    r i j k x y z * g i q + r j k i x y z * g j q + r k i j x y z * g k q =
      8382528000^2*x + q*8382528000*y + q^2*z := by
  obtain ⟨hx,hy,hz⟩ := synth i j k h h' x y z
  unfold g
  linear_combination 8382528000*hx + q*hy + q^2*hz

theorem digits (q t m : ℤ) (hq : 0 < q) (he : q = 8382528000*t+1) :
    ∃ x y z l : ℤ, |x| ≤ q ∧ |y| ≤ q ∧ |z| ≤ q ∧
      8382528000^2*x + q*8382528000*y + q^2*z = m + q^2*(q+1)*l := by
  let a := (1-8382528000*t)*m + 8382528000^2*((t^2*m)/q)
  let b := a + 8382528000*((-t*a)/q)
  have ha : 8382528000^2*((t^2*m)%q) + q*a = m := by
    unfold a
    linear_combination 8382528000^2 * Int.emod_add_mul_ediv (t^2*m) q +
      ((1-8382528000*t)*m) * he
  have hb : 8382528000*((-t*a)%q) + q*b = a := by
    unfold b
    linear_combination 8382528000 * Int.emod_add_mul_ediv (-t*a) q + a * he
  have hr (s d : ℤ) (hd : 0 < d) (hd' : d ≤ q+1) : |s%d| ≤ q := by
    rw [abs_of_nonneg (Int.emod_nonneg _ hd.ne')]
    have := Int.emod_lt_of_pos s hd
    omega
  refine ⟨_,_,_, -(b/(q+1)), hr (t^2*m) q hq (by omega), hr (-t*a) q hq (by omega),
    hr b (q+1) (by omega) le_rfl, ?_⟩
  linear_combination ha + q*hb + q^2*Int.emod_add_mul_ediv b (q+1)

-- Bound a linear form on the three quotients from its value on the raw vector.
theorem carry_bound (q u v w i j k : ℤ) (hq : 0 < q)
    (hi : |i| ≤ 57600) (hj : |j| ≤ 57600) (hk : |k| ≤ 57600)
    (hm : |i*u + j*v + k*w| ≤ 8382528001*q) :
    |i*(u/q) + j*(v/q) + k*(w/q)| ≤ 8400000000 := by
  have f (p m : ℤ) (h : |p| ≤ 57600) : |p*(m%q)| ≤ 57600*q := by
    rw [abs_mul]
    refine mul_le_mul h ?_ (abs_nonneg _) (by decide)
    rw [abs_of_nonneg (Int.emod_nonneg _ hq.ne')]
    exact (Int.emod_lt_of_pos _ hq).le
  apply le_of_mul_le_mul_right _ hq
  rw [← abs_of_pos hq, ← abs_mul, abs_of_pos hq]
  have E : (i*(u/q)+j*(v/q)+k*(w/q))*q =
      (i*u+j*v+k*w) - (i*(u%q)+j*(v%q)+k*(w%q)) := by
    linear_combination i*Int.emod_add_mul_ediv u q + j*Int.emod_add_mul_ediv v q +
      k*Int.emod_add_mul_ediv w q
  rw [E]
  refine (abs_sub _ _).trans ((add_le_add hm
    ((abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans
    (add_le_add (f i u hi) (f j v hj))) (f k w hk)))).trans ?_)
  linarith

def radius (t : ℤ) := 4191264000*t + 40000000000000000000000

theorem liftThree (i j k : I) (h : i < j) (h' : j < k)
    (q t m : ℤ) (hq : 0 < q) (he : q = 8382528000*t+1) :
    ∃ a b c l : ℤ, |a| ≤ radius t ∧ |b| ≤ radius t ∧ |c| ≤ radius t ∧
      a*g i q + b*g j q + c*g k q = m + q^2*(q+1)*l := by
  obtain ⟨x,y,z,l,hx,hy,hz,hd⟩ := digits q t
    (m + 4191264000*t*(g i q + g j q + g k q)) hq he
  let a := r i j k x y z
  let b := r j k i x y z
  let c := r k i j x y z
  let A := p i^2*(a/q) + p j^2*(b/q) + p k^2*(c/q)
  let B := (p i-1)*(a/q) + (p j-1)*(b/q) + (p k-1)*(c/q)
  obtain ⟨ex,ey,ez⟩ := synth i j k h h' x y z
  have ha : |A| ≤ 8400000000 := by
    apply carry_bound _ _ _ _ _ _ _ hq (bounds i i i).1 (bounds j j j).1 (bounds k k k).1
    unfold a b c
    rw [ex, abs_mul]
    exact mul_le_mul (by decide) hx (abs_nonneg _) (by decide)
  have hb : |B| ≤ 8400000000 := by
    have hp (d : I) : |p d-1| ≤ 57600 := (bounds d d d).2.1.trans (by decide)
    apply carry_bound _ _ _ _ _ _ _ hq (hp i) (hp j) (hp k)
    have E : (p i-1)*a + (p j-1)*b + (p k-1)*c = 8382528000*y-z := by
      unfold a b c
      linear_combination ey - ez
    rw [E]
    apply (abs_sub _ _).trans
    rw [abs_mul, abs_of_pos (by decide : (0 : ℤ) < 8382528000)]
    linarith
  have box (i j k : I) (s : ℤ) : |s%q + r i j k 0 A B - 4191264000*t| ≤ radius t := by
    obtain ⟨_,_,hv,he'⟩ := bounds i j k
    have H : |r i j k 0 A B| ≤ 40000000000000000000000 := by
      simp only [r, mul_zero, zero_add]
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul,abs_mul]
      exact (add_le_add (mul_le_mul hv ha (abs_nonneg _) (by decide))
        (mul_le_mul he' hb (abs_nonneg _) (by decide))).trans (by decide)
    have := Int.emod_nonneg s hq.ne'
    have := Int.emod_lt_of_pos s hq
    unfold radius
    rw [abs_le] at H ⊢
    omega
  refine ⟨_,_,_,l-(a/q+b/q+c/q),box i j k a,box j k i b,box k i j c,?_⟩
  have E : a*g i q + b*g j q + c*g k q = 8382528000^2*x+q*8382528000*y+q^2*z :=
    weighted i j k h h' q x y z
  have H := weighted i j k h h' q 0 A B
  have corr : r i j k 0 A B*g i q + r j k i 0 A B*g j q + r k i j 0 A B*g k q =
      q*((a/q)*g i q + (b/q)*g j q + (c/q)*g k q) - q^2*(q+1)*(a/q+b/q+c/q) := by
    rw [H]
    unfold A B g
    ring
  linear_combination E + hd + corr + g i q * Int.emod_add_mul_ediv a q +
    g j q * Int.emod_add_mul_ediv b q + g k q * Int.emod_add_mul_ediv c q

theorem mixedFamily (t : ℕ) :
    Good (171*((8382528000*t+1)^2*(8382528000*t+2)))
      (14*(8382528000*t+80000000000000000000001)) := by
  let q : ℤ := 8382528000*t+1
  have h := assemble 171 (by decide) labels171 oddSeed
    ((8382528000*t+1)^2*(8382528000*t+2)) (radius t) (fun i => g i q) (by
      intro i j k hij hjk m
      push_cast
      rw [show (8382528000:ℤ)*t+2 = q+1 by unfold q; ring]
      exact liftThree i j k hij hjk q t m (by unfold q; omega) rfl)
  rwa [show (2*radius (t : ℤ)+1).toNat = 8382528000*t+80000000000000000000001 by
    unfold radius; omega] at h

theorem all_degrees (D : ℕ) (hD : 3000000000000000000000000 ≤ D) :
    ∃ n : ℕ, 171*(D-1200000000000000000000000)^3 ≤ 2744*n ∧ Exact n D := by
  by_cases he : D%2 = 0
  · obtain ⟨n,h,hx⟩ := diameter_three D (by omega)
    rw [ite_eq_left he] at h
    exact ⟨n,(Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) 3)).trans h,hx⟩
  let t := (D - 1120000000000000000000015) / 117355392000
  let q := 8382528000*t+1
  have hq : 6 ≤ q := by unfold q t; omega
  have hu : D+1 ≤ 28*q := by unfold q t; omega
  have hl : D-1200000000000000000000000 ≤ 14*q := by unfold q t; omega
  have large : 171*q^3 ≤ 171*(q^2*(q+1)) := by
    rw [pow_succ]
    exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (by omega))
  refine ⟨171*(q^2*(q+1)),?_,?_⟩
  · calc
      _ ≤ 171*(14*q)^3 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hl _)
      _ = 2744*(171*q^3) := by ring
      _ ≤ _ := Nat.mul_le_mul_left 2744 large
  · have hn : (D+1)^2 < 171*(q^2*(q+1)) := by
      calc
        _ ≤ (28*q)^2 := Nat.pow_le_pow_left hu _
        _ = 784*q^2 := by ring
        _ < (171*q)*q^2 := Nat.mul_lt_mul_of_pos_right (by omega) (by positivity)
        _ = 171*q^3 := by ring
        _ ≤ _ := large
    have hp : 171*(q^2*(q+1)) % 2 = 0 ↔ D % 2 = 1 := by
      rw [Nat.mul_mod, Nat.mul_mod (q^2), show (q+1)%2 = 0 by unfold q; omega]
      have hh : D % 2 = 1 := by omega
      simp [hh]
    have h := mixedFamily t
    rw [show 8382528000*t+2 = q+1 by unfold q; omega] at h
    exact exact_of_good _ _ _ hn hp (by unfold t; omega) h

#print axioms mixedFamily
#print axioms all_degrees
end Cubic.Mixed
