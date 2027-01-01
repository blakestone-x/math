import BPS.HessSplit
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Topology.Order.Compact
open scoped BigOperators
open Set
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def obj (t : ℝ) (p : Directions ι) : ℝ := groupObjective t p.1 p.2.1 p.2.2
noncomputable def distObj (t : ℝ) (p : Directions ι) : ℝ := tensorDistance t p.1 p.2.1 p.2.2

omit [DecidableEq ι] in
theorem continuous_obj (t : ℝ) : Continuous (obj (ι:=ι) t) := by
  unfold obj groupObjective N H q
  fun_prop

theorem N_ge_one (x y z : ℝ) : 1≤N x y z := by
  unfold N
  have h1 := mul_le_mul (q_ge_one x) (q_ge_one y) (by norm_num : (0:ℝ)≤1) (q_pos x).le
  have h2 := mul_le_mul (show 1≤q x*q y by simpa using h1) (q_ge_one z) (by norm_num : (0:ℝ)≤1) (mul_nonneg (q_pos x).le (q_pos y).le)
  simpa using h2

theorem q_le_prod_N (x y z : ι→ℝ) (i : ι) :
    q (x i)≤(∏ j,N (x j) (y j) (z j)) ∧ q (y i)≤(∏ j,N (x j) (y j) (z j)) ∧
    q (z i)≤(∏ j,N (x j) (y j) (z j)) := by
  have H : 1≤(∏ j∈Finset.univ.erase i,N (x j) (y j) (z j)) :=
    Finset.one_le_prod (fun j _=>N_ge_one _ _ _)
  rw [←Finset.prod_erase_mul _ _ (Finset.mem_univ i)]
  have hN : N (x i) (y i) (z i)≤(∏ j∈Finset.univ.erase i,N (x j) (y j) (z j))*N (x i) (y i) (z i) := by
    simpa using mul_le_mul_of_nonneg_right H (N_pos _ _ _).le
  have h (a b c : ℝ) : q a≤N a b c := by
    unfold N
    have H1 := mul_le_mul_of_nonneg_left (q_ge_one b) (q_pos a).le
    have H2 := mul_le_mul_of_nonneg_left (q_ge_one c) (mul_nonneg (q_pos a).le (q_pos b).le)
    linarith
  refine ⟨(h _ _ _).trans hN,?_,?_⟩
  · have he : N (y i) (x i) (z i)=N (x i) (y i) (z i) := by unfold N; ring
    exact ((h _ _ _).trans_eq he).trans hN
  · have he : N (z i) (x i) (y i)=N (x i) (y i) (z i) := by unfold N; ring
    exact ((h _ _ _).trans_eq he).trans hN

noncomputable def distBound (t : ℝ) (ι : Type*) [Fintype ι] [DecidableEq ι] : ℝ :=
  (8:ℝ)^(Fintype.card ι)*(2*distObj t (0:Directions ι)+2*(∑c : ι→Cell,(tensorData t c)^2))+1

theorem sublevel_bound (t : ℝ) (p : Directions ι) (h : obj t p≤obj t (0:Directions ι)) :
    ∀i,|p.1 i|≤distBound t ι ∧ |p.2.1 i|≤distBound t ι ∧ |p.2.2 i|≤distBound t ι := by
  have hp := actual_distance_affine t p.1 p.2.1 p.2.2
  have h0 := actual_distance_affine t (0:ι→ℝ) 0 0
  have hp' : distObj t p≤distObj t (0:Directions ι) := by
    unfold obj distObj at *
    have hN : 0<(8:ℝ)^Fintype.card ι := by positivity
    by_contra! H
    have H' := mul_lt_mul_of_pos_left H hN
    change tensorDistance t p.1 p.2.1 p.2.2>tensorDistance t (0:ι→ℝ) 0 0 at H
    change groupObjective t p.1 p.2.1 p.2.2≤groupObjective t (0:ι→ℝ) 0 0 at h
    change (8:ℝ)^Fintype.card ι*tensorDistance t (0:ι→ℝ) 0 0 < (8:ℝ)^Fintype.card ι*tensorDistance t p.1 p.2.1 p.2.2 at H'
    nlinarith
  have h1 (c : ι→Cell) : (tensorFit p.1 p.2.1 p.2.2 c)^2≤
      2*(tensorFit p.1 p.2.1 p.2.2 c-tensorData t c)^2+2*(tensorData t c)^2 := by
    nlinarith [sq_nonneg (tensorFit p.1 p.2.1 p.2.2 c-2*tensorData t c)]
  have hsum := Finset.sum_le_sum (s:=Finset.univ) (fun c _=>h1 c)
  simp only [Finset.sum_add_distrib,←Finset.mul_sum,tensorFit_norm] at hsum
  change (∏j,N (p.1 j) (p.2.1 j) (p.2.2 j))/(8:ℝ)^Fintype.card ι≤
      2*distObj t p+2*(∑ c : ι→Cell,(tensorData t c)^2) at hsum
  have H := (div_le_iff₀ (by positivity : 0<(8:ℝ)^Fintype.card ι)).1 hsum
  have H2 := mul_le_mul_of_nonneg_right (show 2*distObj t p+2*(∑ c : ι→Cell,(tensorData t c)^2)≤
          2*distObj t (0:Directions ι)+2*(∑ c : ι→Cell,(tensorData t c)^2) from by linarith) (show 0≤(8:ℝ)^Fintype.card ι by positivity)
  have hb : (∏j,N (p.1 j) (p.2.1 j) (p.2.2 j))≤distBound t ι := by
    unfold distBound
    nlinarith
  intro i
  have he := q_le_prod_N p.1 p.2.1 p.2.2 i
  exact ⟨by linarith [twice_abs_le_q (p.1 i),he.1.trans hb,abs_nonneg (p.1 i)],
    by linarith [twice_abs_le_q (p.2.1 i),he.2.1.trans hb,abs_nonneg (p.2.1 i)],
    by linarith [twice_abs_le_q (p.2.2 i),he.2.2.trans hb,abs_nonneg (p.2.2 i)]⟩

theorem group_global_min_exists (t : ℝ) : ∃p : Directions ι,∀r : Directions ι,obj t p≤obj t r := by
  let K := distBound t ι
  let C : Set (ι→ℝ) := Set.Icc (fun _=> -K) (fun _=>K)
  let S : Set (Directions ι) := C×ˢ(C×ˢC)
  have hK : 0≤K := by
    have H := sublevel_bound t (0:Directions ι) (le_refl _)
    unfold K distBound distObj tensorDistance
    positivity
  have hc : IsCompact C := isCompact_Icc
  have hS : IsCompact S := hc.prod (hc.prod hc)
  have h0 : (0:Directions ι)∈S := by
    have H : (0:ι→ℝ)∈C := by
      change (fun _ : ι=> -K)≤(0:ι→ℝ) ∧ (0:ι→ℝ)≤fun _=>K
      exact ⟨fun i=>neg_nonpos.mpr hK,fun i=>hK⟩
    exact ⟨H,H,H⟩
  obtain ⟨p,hp,hmin⟩ := hS.exists_isMinOn ⟨0,h0⟩ (continuous_obj t).continuousOn
  refine ⟨p,fun r=>?_⟩
  by_cases hr : r∈S
  · exact hmin hr
  · have ht : obj t (0:Directions ι)<obj t r := by
      by_contra! H
      have H' := sublevel_bound t r H
      exact hr ⟨⟨fun i=>(abs_le.mp (H' i).1).1,fun i=>(abs_le.mp (H' i).1).2⟩,
        ⟨fun i=>(abs_le.mp (H' i).2.1).1,fun i=>(abs_le.mp (H' i).2.1).2⟩,
        ⟨fun i=>(abs_le.mp (H' i).2.2).1,fun i=>(abs_le.mp (H' i).2.2).2⟩⟩
    exact (hmin h0).trans ht.le

theorem local_min_is_group_critical (t : ℝ) (p : Directions ι) (h : IsLocalMin (obj t) p) :
    groupCritical t p.1 p.2.1 p.2.2 := by
  intro i
  have hX : IsLocalMin (fun u=>obj t (Function.update p.1 i u,p.2.1,p.2.2)) (p.1 i) := by
    have hc : Continuous (fun u=> (Function.update p.1 i u,p.2.1,p.2.2)) := by
      apply Continuous.prodMk
      · fun_prop
      · exact continuous_const
    have he : (Function.update p.1 i (p.1 i),p.2.1,p.2.2)=p := by simp
    have h' : IsLocalMin (obj t) (Function.update p.1 i (p.1 i),p.2.1,p.2.2) := by rw [he]; exact h
    exact h'.comp_continuous (g:=fun u : ℝ=>(Function.update p.1 i u,p.2.1,p.2.2)) (b:=p.1 i) hc.continuousAt
  have hY : IsLocalMin (fun u=>obj t (p.1,Function.update p.2.1 i u,p.2.2)) (p.2.1 i) := by
    have hc : Continuous (fun u=> (p.1,Function.update p.2.1 i u,p.2.2)) := by
      apply Continuous.prodMk continuous_const
      apply Continuous.prodMk
      · fun_prop
      · exact continuous_const
    have he : (p.1,Function.update p.2.1 i (p.2.1 i),p.2.2)=p := by simp
    have h' : IsLocalMin (obj t) (p.1,Function.update p.2.1 i (p.2.1 i),p.2.2) := by rw [he]; exact h
    exact h'.comp_continuous (g:=fun u : ℝ=>(p.1,Function.update p.2.1 i u,p.2.2)) (b:=p.2.1 i) hc.continuousAt
  have hZ : IsLocalMin (fun u=>obj t (p.1,p.2.1,Function.update p.2.2 i u)) (p.2.2 i) := by
    have hc : Continuous (fun u=> (p.1,p.2.1,Function.update p.2.2 i u)) := by
      apply Continuous.prodMk continuous_const
      apply Continuous.prodMk continuous_const
      fun_prop
    have he : (p.1,p.2.1,Function.update p.2.2 i (p.2.2 i))=p := by simp
    have h' : IsLocalMin (obj t) (p.1,p.2.1,Function.update p.2.2 i (p.2.2 i)) := by rw [he]; exact h
    exact h'.comp_continuous (g:=fun u : ℝ=>(p.1,p.2.1,Function.update p.2.2 i u)) (b:=p.2.2 i) hc.continuousAt
  exact ⟨hX.deriv_eq_zero,hY.deriv_eq_zero,hZ.deriv_eq_zero⟩

end BPS

#print axioms BPS.continuous_obj
#print axioms BPS.N_ge_one
#print axioms BPS.q_le_prod_N
#print axioms BPS.sublevel_bound
#print axioms BPS.group_global_min_exists
#print axioms BPS.local_min_is_group_critical
