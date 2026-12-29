import Mathlib.Tactic
open scoped BigOperators
namespace EwensFactorialFormal
variable {ι : Type*} [Fintype ι]
def sizeTotal (size : ι→ℕ) (c : ι→ℕ) : ℕ := ∑ i, size i*c i
def groups (c : ι→ℕ) : ℕ := ∑ i,c i
noncomputable def counts (size : ι→ℕ) (n : ℕ) : Finset (ι→ℕ) := by
  classical
  exact (Finset.univ.image (fun f : ι→Fin (n+1) => fun i => (f i).val)).filter (fun c => sizeTotal size c=n)
theorem mem_counts (size : ι→ℕ) (n : ℕ) (c : ι→ℕ) (hs : ∀ i, 1≤size i) :
    c∈counts size n ↔ sizeTotal size c=n := by
  classical
  simp only [counts,Finset.mem_filter,Finset.mem_image,Finset.mem_univ,true_and]
  constructor
  · exact And.right
  · intro h
    have hb : ∀ i, c i<n+1 := by
      intro i
      have hh : size i*c i≤n := by
        rw [←h]
        exact Finset.single_le_sum (fun j _ => Nat.zero_le (size j*c j)) (Finset.mem_univ i)
      have := Nat.mul_le_mul_right (c i) (hs i)
      omega
    exact ⟨⟨fun i => ⟨c i,hb i⟩,rfl⟩,h⟩
theorem size_add (s c d : ι→ℕ) : sizeTotal s (c+d)=sizeTotal s c+sizeTotal s d := by
  simp [sizeTotal,Pi.add_apply,mul_add,Finset.sum_add_distrib]
theorem groups_add (c d : ι→ℕ) : groups (c+d)=groups c+groups d := by
  simp [groups,Pi.add_apply,Finset.sum_add_distrib]
def rising (θ α : ℝ) (k : ℕ) : ℝ := ∏ i∈Finset.range k, (θ+(i:ℝ)*α)
theorem rising_add (θ α : ℝ) (R K : ℕ) :
    rising θ α (R+K)=rising θ α R*rising (θ+(R:ℝ)*α) α K := by
  induction K with
  | zero => simp [rising]
  | succ K ih =>
    rw [Nat.add_succ]
    simp only [rising,Finset.prod_range_succ] at *
    rw [ih]
    push_cast
    ring
noncomputable def weight (θ α : ℝ) (w : ι→ℝ) (c : ι→ℕ) : ℝ :=
  rising θ α (groups c) * ∏ i, (w i)^(c i)/(c i).factorial
noncomputable def moment (c r : ι→ℕ) : ℝ := ∏ i, ((c i).descFactorial (r i):ℝ)
theorem moment_zero (c r : ι→ℕ) (h : ∃ i, c i<r i) : moment c r=0 := by
  classical
  obtain ⟨i,hi⟩ := h
  apply Finset.prod_eq_zero (Finset.mem_univ i)
  rw [(Nat.descFactorial_eq_zero_iff_lt).mpr hi,Nat.cast_zero]
theorem factorial_cancel (a : ℝ) (d r : ℕ) :
    (a^(d+r)/(d+r).factorial)*((d+r).descFactorial r:ℝ)=a^r*(a^d/d.factorial) := by
  have h : r≤d+r := by omega
  have hh := congrArg (fun k:ℕ => (k:ℝ)) (Nat.factorial_mul_descFactorial h)
  rw [show d+r-r=d by omega] at hh
  push_cast at hh
  rw [pow_add,←hh]
  have hd : (d.factorial:ℝ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero d)
  have hf : ((d+r).descFactorial r:ℝ)≠0 := by
    apply Nat.cast_ne_zero.mpr
    intro he
    have := (Nat.descFactorial_eq_zero_iff_lt).mp he
    omega
  field_simp
theorem weight_shift (θ α : ℝ) (w : ι→ℝ) (d r : ι→ℕ) :
    weight θ α w (d+r)*moment (d+r) r =
      (rising θ α (groups r)*∏ i,w i^(r i))*weight (θ+(groups r:ℝ)*α) α w d := by
  unfold weight moment
  rw [groups_add,add_comm (groups d),rising_add]
  rw [mul_assoc,← Finset.prod_mul_distrib]
  simp only [Pi.add_apply,factorial_cancel,Finset.prod_mul_distrib]
  ring
theorem count_shift_bij (size r : ι→ℕ) (n : ℕ) (hs : ∀ i,1≤size i)
    (hJ : sizeTotal size r≤n) (f : (ι→ℕ)→ℝ) :
    (∑ c ∈ (counts size n).filter (fun c => ∀ i,r i≤c i), f c) =
      ∑ d ∈ counts size (n-sizeTotal size r), f (d+r) := by
  classical
  apply Finset.sum_bij' (fun c _ => c-r) (fun d _ => d+r)
  · intro c hc
    rcases Finset.mem_filter.mp hc with ⟨hc,hr⟩
    have h := (mem_counts size n c hs).mp hc
    have hh : (c-r)+r=c := by funext i; simp [Pi.sub_apply,Pi.add_apply,Nat.sub_add_cancel (hr i)]
    apply (mem_counts _ _ _ hs).mpr
    have hh2 := size_add size (c-r) r
    rw [hh,h] at hh2
    omega
  · intro d hd
    have hh := (mem_counts _ _ _ hs).mp hd
    apply Finset.mem_filter.mpr
    constructor
    · apply (mem_counts _ _ _ hs).mpr
      rw [size_add,hh]
      omega
    · intro i
      simp [Pi.add_apply]
  · intro c hc
    funext i
    simp [Pi.add_apply,Pi.sub_apply,Nat.sub_add_cancel ((Finset.mem_filter.mp hc).2 i)]
  · intro d _
    funext i
    simp [Pi.add_apply,Pi.sub_apply]
  · intro c hc
    congr 1
    funext i
    simp [Pi.add_apply,Pi.sub_apply,Nat.sub_add_cancel ((Finset.mem_filter.mp hc).2 i)]
theorem moment_weight_sum (size r : ι→ℕ) (n : ℕ) (hs : ∀ i,1≤size i)
    (hJ : sizeTotal size r≤n) (θ α : ℝ) (w : ι→ℝ) :
    (∑ c ∈ counts size n, weight θ α w c*moment c r) =
      (rising θ α (groups r)*∏ i,w i^(r i))*
      ∑ d ∈ counts size (n-sizeTotal size r), weight (θ+(groups r:ℝ)*α) α w d := by
  classical
  have hfilter :
      (∑ c ∈ counts size n, weight θ α w c*moment c r) =
      ∑ c ∈ (counts size n).filter (fun c => ∀ i,r i≤c i), weight θ α w c*moment c r := by
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro c _
    by_cases h:∀ i,r i≤c i
    · simp [h]
    · rw [if_neg h]
      push Not at h
      rw [moment_zero c r (by simpa only [not_le] using h),mul_zero]
  rw [hfilter,count_shift_bij size r n hs hJ]
  simp only [weight_shift,Finset.mul_sum]
theorem moment_weight_zero (size r : ι→ℕ) (n : ℕ) (hs : ∀ i,1≤size i)
    (hJ : n<sizeTotal size r) (θ α : ℝ) (w : ι→ℝ) :
    (∑ c ∈ counts size n, weight θ α w c*moment c r)=0 := by
  classical
  apply Finset.sum_eq_zero
  intro c hc
  have hc' := (mem_counts size n c hs).mp hc
  have hnot : ∃ i,c i<r i := by
    by_contra hn
    push Not at hn
    have hh : sizeTotal size r≤sizeTotal size c := by
      unfold sizeTotal
      apply Finset.sum_le_sum
      intro i _
      exact Nat.mul_le_mul_left (size i) (hn i)
    omega
  rw [moment_zero c r hnot,mul_zero]
noncomputable def expectedMoment (size r : ι→ℕ) (n : ℕ) (θ α : ℝ) (w : ι→ℝ) :=
  (n.factorial:ℝ)/rising θ 1 n * ∑ c ∈ counts size n, weight θ α w c*moment c r
theorem actual_factorial_moment (size r : ι→ℕ) (n : ℕ) (hs : ∀ i,1≤size i)
    (hJ : sizeTotal size r≤n) (θ α : ℝ) (w : ι→ℝ)
    (hnorm : (∑ d ∈ counts size (n-sizeTotal size r), weight (θ+(groups r:ℝ)*α) α w d) =
      rising (θ+(groups r:ℝ)*α) 1 (n-sizeTotal size r)/(n-sizeTotal size r).factorial) :
    expectedMoment size r n θ α w =
      (n.descFactorial (sizeTotal size r):ℝ)*rising θ α (groups r)*
      rising (θ+(groups r:ℝ)*α) 1 (n-sizeTotal size r)/rising θ 1 n*
      ∏ i,w i^(r i) := by
  unfold expectedMoment
  rw [moment_weight_sum size r n hs hJ θ α w,hnorm]
  have hh := congrArg (fun n:ℕ => (n:ℝ)) (Nat.factorial_mul_descFactorial hJ)
  push_cast at hh
  rw [←hh]
  have hf : ((n-sizeTotal size r).factorial:ℝ)≠0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  by_cases h:rising θ 1 n=0
  · simp [h]
  · field_simp
theorem expected_moment_impossible (size r : ι→ℕ) (n : ℕ) (hs : ∀ i,1≤size i)
    (hJ : n<sizeTotal size r) (θ α : ℝ) (w : ι→ℝ) :
    expectedMoment size r n θ α w=0 := by
  simp [expectedMoment,moment_weight_zero size r n hs hJ θ α w]
theorem exact_centering (n A h G z α : ℝ) (hn : 1<n) (hA : 0<A) (hh : 0<h)
    (hG : 0<G) (hz : 0<z) (hz1 : z<1)
    (hlog : h= -Real.log z) :
    let b := (Real.log n-(1+α)*Real.log (Real.log n)+
      Real.log (A*h^(1+α)/(G*(1-z))))/h
    n*A*h^(1+α)*z^b/(G*(Real.log n)^(1+α))=1-z := by
  dsimp
  have hln : 0<Real.log n := Real.log_pos hn
  have ht : 0<1-z := sub_pos.mpr hz1
  have hn0 : 0<n := by linarith
  have hp : 0<h^(1+α) := Real.rpow_pos_of_pos hh _
  have hq : 0<(Real.log n)^(1+α) := Real.rpow_pos_of_pos hln _
  have hzpow : ∀ x : ℝ, 0<z^x := fun x => Real.rpow_pos_of_pos hz x
  apply Real.log_injOn_pos (div_pos (mul_pos (mul_pos (mul_pos hn0 hA) hp) (hzpow _)) (mul_pos hG hq)) ht
  rw [Real.log_div (ne_of_gt (mul_pos (mul_pos (mul_pos hn0 hA) hp) (hzpow _))) (ne_of_gt (mul_pos hG hq))]
  rw [Real.log_mul (ne_of_gt (mul_pos (mul_pos hn0 hA) hp)) (ne_of_gt (hzpow _))]
  rw [Real.log_mul (ne_of_gt (mul_pos hn0 hA)) (ne_of_gt hp)]
  rw [Real.log_mul (ne_of_gt hn0) (ne_of_gt hA)]
  rw [Real.log_mul (ne_of_gt hG) (ne_of_gt hq)]
  rw [Real.log_rpow hh,Real.log_rpow hz,Real.log_rpow hln]
  rw [Real.log_div (ne_of_gt (mul_pos hA hp)) (ne_of_gt (mul_pos hG ht))]
  rw [Real.log_mul (ne_of_gt hA) (ne_of_gt hp),Real.log_mul (ne_of_gt hG) (ne_of_gt ht),Real.log_rpow hh]
  rw [show Real.log z= -h by linarith]
  field_simp
  ring
#print axioms mem_counts
#print axioms size_add
#print axioms groups_add
#print axioms rising_add
#print axioms moment_zero
#print axioms factorial_cancel
#print axioms weight_shift
#print axioms count_shift_bij
#print axioms moment_weight_sum
#print axioms moment_weight_zero
#print axioms actual_factorial_moment
#print axioms expected_moment_impossible
#print axioms exact_centering
end EwensFactorialFormal
