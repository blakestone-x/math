import Mathlib.Tactic
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace SuperExpansiveFormal
variable {X : Type*} [NormedAddCommGroup X]

theorem iterate_upper (T : X→X) (A : ℝ) (hA : 0≤A)
    (h : ∀ x,‖T x‖≤A*‖x‖) (n : ℕ) (x : X) :
    ‖(T^[n]) x‖≤A^n*‖x‖ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',pow_succ']
    exact (h _).trans (by simpa [mul_assoc] using mul_le_mul_of_nonneg_left ih hA)

theorem iterate_lower (T : X→X) (B : ℝ) (hB : 0≤B)
    (h : ∀ x,B*‖x‖≤‖T x‖) (n : ℕ) (x : X) :
    B^n*‖x‖≤‖(T^[n]) x‖ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',pow_succ']
    calc
      _ ≤ B*‖(T^[n]) x‖ := by simpa [mul_assoc] using mul_le_mul_of_nonneg_left ih hB
      _ ≤ _ := h _

theorem block_upper (T : X→X) (A a : ℝ) (hA : 0≤A) (ha : 0≤a)
    (h : ∀ x,‖T x‖≤A*‖x‖) (k : ℕ)
    (hk : ∀ x,‖(T^[k]) x‖≤a*‖x‖) (q r : ℕ) (x : X) :
    ‖(T^[q*k+r]) x‖≤a^q*A^r*‖x‖ := by
  rw [Function.iterate_add_apply, Nat.mul_comm q k, Function.iterate_mul]
  calc
    _ ≤ a^q*‖(T^[r]) x‖ := iterate_upper (T^[k]) a ha hk q _
    _ ≤ _ := by simpa [mul_assoc] using mul_le_mul_of_nonneg_left (iterate_upper T A hA h r x) (pow_nonneg ha _)

theorem lower_one_step (T : X→X) (A b : ℝ) (hA : 0<A)
    (h : ∀ x,‖T x‖≤A*‖x‖) (k : ℕ)
    (hk : ∀ x,b*‖x‖≤‖(T^[k+1]) x‖) :
    ∀ x,b/A^k*‖x‖≤‖T x‖ := by
  intro x
  have H := hk x
  rw [Function.iterate_succ_apply] at H
  have hh := H.trans (iterate_upper T A hA.le h k (T x))
  have hA' := pow_pos hA k
  rw [div_mul_eq_mul_div]
  exact (div_le_iff₀ hA').2 (by linarith)

theorem block_lower (T : X→X) (A b : ℝ) (hA : 0<A) (hb : 0<b)
    (h : ∀ x,‖T x‖≤A*‖x‖) (k : ℕ)
    (hk : ∀ x,b*‖x‖≤‖(T^[k+1]) x‖) (q r : ℕ) (x : X) :
    b^q*(b/A^k)^r*‖x‖≤‖(T^[q*(k+1)+r]) x‖ := by
  rw [Function.iterate_add_apply,Nat.mul_comm q (k+1),Function.iterate_mul]
  have h1 := lower_one_step T A b hA h k hk
  calc
    _ ≤ b^q*‖(T^[r]) x‖ := by
      simpa [mul_assoc] using mul_le_mul_of_nonneg_left (iterate_lower T (b/A^k) (by positivity) h1 r x) (pow_nonneg hb.le _)
    _ ≤ _ := iterate_lower (T^[k+1]) b hb.le hk q _

theorem exponential_upper (T : X→X) (A η : ℝ) (hA : 0≤A) (hη : 0<η)
    (h : ∀ x,‖T x‖≤A*‖x‖) (k : ℕ) (hk0 : 0<k)
    (hk : ∀ x,‖(T^[k]) x‖≤η^k*‖x‖) (n : ℕ) (x : X)
    (C : ℝ) (hC : ∀ r<k,A^r≤C*η^r) :
    ‖(T^[n]) x‖≤C*η^n*‖x‖ := by
  let q := n/k
  let r := n%k
  have hr : r<k := Nat.mod_lt _ hk0
  have he : q*k+r=n := by dsimp [q,r]; rw [Nat.mul_comm]; exact Nat.div_add_mod _ _
  have H := block_upper T A (η^k) hA (pow_nonneg hη.le _) h k hk q r x
  rw [he] at H
  refine H.trans ?_
  calc
    _ ≤ (η^k)^q*(C*η^r)*‖x‖ := by
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (hC r hr) (pow_nonneg (pow_nonneg hη.le _) _)) (norm_nonneg _)
    _ = _ := by rw [←pow_mul,mul_comm k q]; rw [←he,pow_add]; ring

theorem exponential_lower (T : X→X) (A θ : ℝ) (hA : 0<A) (hθ : 0<θ)
    (h : ∀ x,‖T x‖≤A*‖x‖) (k : ℕ)
    (hk : ∀ x,θ^(k+1)*‖x‖≤‖(T^[k+1]) x‖) (n : ℕ) (x : X)
    (c : ℝ) (hc : ∀ r<k+1,c*θ^r≤(θ^(k+1)/A^k)^r) :
    c*θ^n*‖x‖≤‖(T^[n]) x‖ := by
  let q := n/(k+1)
  let r := n%(k+1)
  have hr : r<k+1 := Nat.mod_lt _ (Nat.succ_pos _)
  have he : q*(k+1)+r=n := by dsimp [q,r]; rw [Nat.mul_comm]; exact Nat.div_add_mod _ _
  have H := block_lower T A (θ^(k+1)) hA (pow_pos hθ _) h k hk q r x
  rw [he] at H
  refine le_trans ?_ H
  calc
    _ = (θ^(k+1))^q*(c*θ^r)*‖x‖ := by rw [←pow_mul,mul_comm (k+1) q,←he,pow_add]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (hc r hr) (pow_nonneg (pow_nonneg hθ.le _) _)) (norm_nonneg _)

theorem mixed_diagonal_witness (n : ℕ) :
    ∃ x y : ℝ, x^2+y^2=1 ∧ (((1/2:ℝ)^n)*x)^2+(((2:ℝ)^n)*y)^2=1 := by
  let u : ℝ := (2:ℝ)^n
  have hu : 0<u := by dsimp [u]; positivity
  have hd : 0<u^2+1 := by positivity
  let x := Real.sqrt (u^2/(u^2+1))
  let y := Real.sqrt (1/(u^2+1))
  have hx : x^2=u^2/(u^2+1) := Real.sq_sqrt (by positivity)
  have hy : y^2=1/(u^2+1) := Real.sq_sqrt (by positivity)
  have hpow : (1/2:ℝ)^n=1/u := by rw [div_pow,one_pow]
  refine ⟨x,y,?_,?_⟩
  · rw [hx,hy]
    field_simp
  · rw [hpow,show (2:ℝ)^n=u by rfl,mul_pow,mul_pow,hx,hy]
    field_simp [hu.ne',hd.ne']; ring

theorem uniform_contraction (T : X→X) (A a : ℝ) (hA : 0≤A)
    (ha : 0≤a) (ha1 : a<1) (h : ∀ x,‖T x‖≤A*‖x‖)
    (k : ℕ) (hk0 : 0<k) (hk : ∀ x,‖(T^[k]) x‖≤a*‖x‖) :
    ∃ C η : ℝ, 1≤C ∧ 0<η ∧ η<1 ∧ ∀ n x,‖(T^[n]) x‖≤C*η^n*‖x‖ := by
  let a' := (a+1)/2
  have ha' : 0<a' := by dsimp [a']; linarith
  have ha1' : a'<1 := by dsimp [a']; linarith
  have hkR : 0<(k:ℝ) := by exact_mod_cast hk0
  let η := a' ^ (1/(k:ℝ))
  have hη : 0<η := Real.rpow_pos_of_pos ha' _
  have hη1 : η<1 := Real.rpow_lt_one ha'.le ha1' (by positivity)
  have hηk : η^k=a' := by
    dsimp [η]
    rw [←Real.rpow_mul_natCast ha'.le,div_mul_cancel₀ _ hkR.ne',Real.rpow_one]
  let f (r : ℕ) := A^r/η^r
  obtain ⟨j,hj,hmax⟩ := Finset.exists_max_image (Finset.range k) f ⟨0,Finset.mem_range.mpr hk0⟩
  let C := max 1 (f j)
  refine ⟨C,η,le_max_left _ _,hη,hη1,?_⟩
  intro n x
  refine exponential_upper T A η hA hη h k hk0 ?_ n x C ?_
  · intro y
    rw [hηk]
    exact (hk y).trans (mul_le_mul_of_nonneg_right (by dsimp [a']; linarith) (norm_nonneg _))
  · intro r hr
    exact (div_le_iff₀ (pow_pos hη r)).mp ((hmax r (Finset.mem_range.mpr hr)).trans (le_max_right _ _))

theorem uniform_expansion (T : X→X) (A b : ℝ) (hA : 0<A)
    (hb : 1<b) (h : ∀ x,‖T x‖≤A*‖x‖)
    (k : ℕ) (hk : ∀ x,b*‖x‖≤‖(T^[k+1]) x‖) :
    ∃ c θ : ℝ, 0<c ∧ 1<θ ∧ ∀ n x,c*θ^n*‖x‖≤‖(T^[n]) x‖ := by
  have hb0 : 0<b := by linarith
  have hkR : 0<((k+1:ℕ):ℝ) := by positivity
  let θ := b ^ (1/((k+1:ℕ):ℝ))
  have hθ : 0<θ := Real.rpow_pos_of_pos hb0 _
  have hθ1 : 1<θ := Real.one_lt_rpow hb (by positivity)
  have hθk : θ^(k+1)=b := by
    dsimp [θ]
    rw [←Real.rpow_mul_natCast hb0.le,div_mul_cancel₀ _ hkR.ne',Real.rpow_one]
  let f (r : ℕ) := (b/A^k)^r/θ^r
  obtain ⟨j,hj,hmin⟩ := Finset.exists_min_image (Finset.range (k+1)) f ⟨0,by simp⟩
  let c := f j
  have hc : 0<c := by dsimp [c,f]; positivity
  refine ⟨c,θ,hc,hθ1,?_⟩
  intro n x
  refine exponential_lower T A θ hA hθ h k ?_ n x c ?_
  · simpa [hθk] using hk
  · intro r hr
    rw [hθk]
    exact (le_div_iff₀ (pow_pos hθ r)).mp (hmin r (Finset.mem_range.mpr hr))

end SuperExpansiveFormal
#print axioms SuperExpansiveFormal.iterate_upper
#print axioms SuperExpansiveFormal.iterate_lower
#print axioms SuperExpansiveFormal.block_upper
#print axioms SuperExpansiveFormal.lower_one_step
#print axioms SuperExpansiveFormal.block_lower
#print axioms SuperExpansiveFormal.exponential_upper
#print axioms SuperExpansiveFormal.exponential_lower
#print axioms SuperExpansiveFormal.mixed_diagonal_witness
#print axioms SuperExpansiveFormal.uniform_contraction
#print axioms SuperExpansiveFormal.uniform_expansion
