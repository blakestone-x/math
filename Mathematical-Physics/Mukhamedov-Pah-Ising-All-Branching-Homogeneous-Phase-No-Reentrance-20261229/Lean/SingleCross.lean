import Hyperbolic
import Mathlib.Analysis.Calculus.Deriv.Add
namespace Ising
open Real Finset Set
open scoped BigOperators

variable {I:Type*}

def Separated (s:Finset I) (r d:I → ℝ) (c:ℝ):Prop :=
  0 < c ∧ (∀ i∈s,0 < r i) ∧ (∀ i∈s,0 < d i → r i ≤ c) ∧
    (∀ i∈s,d i < 0 → c < r i) ∧ ∃ i∈s,d i < 0

theorem separation_exists (s:Finset I) (r d:I → ℝ)
    (hr:∀ i∈s,0 < r i) (hneg:∃ i∈s,d i < 0)
    (hsep:∀ i∈s,∀ j∈s,0 < d i → d j < 0 → r i < r j):
    ∃ c:ℝ,Separated s r d c := by
  classical
  let P:=s.filter (fun i=>0 < d i)
  let N:=s.filter (fun i=>d i < 0)
  by_cases hp:P.Nonempty
  · obtain ⟨i,hi,hmax⟩:=Finset.exists_max_image P r hp
    have hi':i∈s ∧ 0 < d i:=mem_filter.mp hi
    refine ⟨r i,hr i hi'.1,hr,?_,?_,hneg⟩
    · intro j hj hd
      exact hmax j (mem_filter.mpr ⟨hj,hd⟩)
    · intro j hj hd
      exact hsep i hi'.1 j hj hi'.2 hd
  · have hn:N.Nonempty:=by
      obtain ⟨i,hi,hd⟩:=hneg
      exact ⟨i,mem_filter.mpr ⟨hi,hd⟩⟩
    obtain ⟨i,hi,hmin⟩:=Finset.exists_min_image N r hn
    have hi':i∈s ∧ d i < 0:=mem_filter.mp hi
    have hi0:=hr i hi'.1
    refine ⟨r i/2,by positivity,hr,?_,?_,hneg⟩
    · intro j hj hd
      exact False.elim (hp ⟨j,mem_filter.mpr ⟨hj,hd⟩⟩)
    · intro j hj hd
      have h:=hmin j (mem_filter.mpr ⟨hj,hd⟩)
      linarith

theorem weighted_comparison (s:Finset I) (r d:I → ℝ) (c:ℝ) (h:Separated s r d c)
    (w:ℝ → ℝ) (hw:StrictMonoOn w (Ioi 0)):
    (∑ i∈s,d i*w (r i)) < w c*(∑ i∈s,d i) := by
  obtain ⟨hc,hr,hpos,hneg,hex⟩:=h
  rw [Finset.mul_sum]
  apply Finset.sum_lt_sum
  · intro i hi
    by_cases hdi:0 < d i
    · have hh:=hw.monotoneOn (hr i hi) hc (hpos i hi hdi)
      calc
        d i*w (r i) ≤ d i*w c := mul_le_mul_of_nonneg_left hh hdi.le
        _=w c*d i := mul_comm _ _
    · by_cases hn:d i < 0
      · have hh:=hw hc (hr i hi) (hneg i hi hn)
        have he:=mul_le_mul_of_nonpos_left hh.le hn.le
        simpa [mul_comm] using he
      · have hz:d i=0:=by linarith
        simp [hz]
  · obtain ⟨i,hi,hn⟩:=hex
    refine ⟨i,hi,?_⟩
    have hh:=hw hc (hr i hi) (hneg i hi hn)
    have he:=mul_lt_mul_of_neg_left hh hn
    simpa [mul_comm] using he

noncomputable def D (s:Finset I) (r d:I → ℝ) (t:ℝ):ℝ:=∑ i∈s,d i*sinh (r i*t)
noncomputable def firstMoment (s:Finset I) (r d:I → ℝ):ℝ:=∑ i∈s,r i*d i
noncomputable def thirdMoment (s:Finset I) (r d:I → ℝ):ℝ:=∑ i∈s,(r i)^3*d i

theorem D_zero (s:Finset I) (r d:I → ℝ):D s r d 0=0:=by simp [D]

theorem D_deriv (s:Finset I) (r d:I → ℝ) (t:ℝ):
    HasDerivAt (D s r d) (∑ i∈s,d i*r i*cosh (r i*t)) t := by
  have hterm (i:I) (hi:i∈s):HasDerivAt (fun x:ℝ=>d i*sinh (r i*x)) (d i*r i*cosh (r i*t)) t := by
    have he:HasDerivAt (fun x:ℝ=>r i*x) (r i) t:=by simpa using (hasDerivAt_id t).const_mul (r i)
    have hh:=((Real.hasDerivAt_sinh _).comp t he).const_mul (d i)
    convert hh using 1
    ring
  convert HasDerivAt.sum hterm using 1
  funext x; simp [D,Finset.sum_apply]

theorem D_deriv_zero (s:Finset I) (r d:I → ℝ):HasDerivAt (D s r d) (firstMoment s r d) 0 := by
  have h:=D_deriv s r d 0
  simpa [firstMoment,mul_comm] using h

theorem scaled_sep (s:Finset I) (r d v:I → ℝ) (c:ℝ) (h:Separated s r d c)
    (hv:∀ i∈s,0 < v i):
    Separated s r (fun i=>v i*d i) c := by
  obtain ⟨hc,hr,hp,hn,he⟩:=h
  refine ⟨hc,hr,?_,?_,?_⟩
  · intro i hi h
    exact hp i hi (pos_of_mul_pos_right h (hv i hi).le)
  · intro i hi h
    exact hn i hi (neg_of_mul_neg_right h (hv i hi).le)
  · obtain ⟨i,hi,hd⟩:=he
    exact ⟨i,hi,mul_neg_of_pos_of_neg (hv i hi) hd⟩

theorem D_vs_first (s:Finset I) (r d:I → ℝ) (c t:ℝ) (h:Separated s r d c) (ht:0 < t):
    D s r d t < (sinh (c*t)/c)*firstMoment s r d := by
  have h':=scaled_sep s r d r c h h.2.1
  have hh:=weighted_comparison s r (fun i=>r i*d i) c h' _ (scaled_sinh_div_strict t ht)
  have he:D s r d t=∑ i∈s,(r i*d i)*(sinh (r i*t)/r i) := by
    apply Finset.sum_congr rfl
    intro i hi
    have hri:0 < r i:=h.2.1 i hi
    field_simp
  rw [he]
  exact hh

theorem D_nonpositive_slope (s:Finset I) (r d:I → ℝ) (c t:ℝ)
    (h:Separated s r d c) (ht:0 < t) (hD:firstMoment s r d ≤ 0):D s r d t < 0 := by
  have hh:=D_vs_first s r d c t h ht
  exact hh.trans_le (mul_nonpos_of_nonneg_of_nonpos (div_nonneg (Real.sinh_nonneg_iff.mpr (mul_nonneg h.1.le ht.le)) h.1.le) hD)

theorem D_future_bound (s:Finset I) (r d:I → ℝ) (c t1 t2:ℝ)
    (h:Separated s r d c) (ht:0 < t1) (ht2:t1 < t2):
    D s r d t2 < (sinh (c*t2)/sinh (c*t1))*D s r d t1 := by
  have h':=scaled_sep s r d (fun i=>sinh (r i*t1)) c h (fun i hi=>Real.sinh_pos_iff.mpr (mul_pos (h.2.1 i hi) ht))
  have hh:=weighted_comparison s r (fun i=>sinh (r i*t1)*d i) c h' _ (sinh_ratio_strict t1 t2 ht ht2)
  have he:D s r d t2=∑ i∈s,(sinh (r i*t1)*d i)*(sinh (r i*t2)/sinh (r i*t1)) := by
    apply Finset.sum_congr rfl
    intro i hi
    have hn: sinh (r i*t1)≠0 := (Real.sinh_pos_iff.mpr (mul_pos (h.2.1 i hi) ht)).ne'
    field_simp [hn]
  have h1:D s r d t1=∑ i∈s,sinh (r i*t1)*d i:=by simp [D,mul_comm]
  rw [he,h1]; exact hh

theorem D_future_negative (s:Finset I) (r d:I → ℝ) (c t1 t2:ℝ)
    (h:Separated s r d c) (ht:0 < t1) (ht2:t1 < t2) (hD:D s r d t1 ≤ 0):
    D s r d t2 < 0 := by
  have hh:=D_future_bound s r d c t1 t2 h ht ht2
  exact hh.trans_le (mul_nonpos_of_nonneg_of_nonpos (div_nonneg (Real.sinh_nonneg_iff.mpr (mul_nonneg h.1.le (ht.trans ht2).le))
    (Real.sinh_pos_iff.mpr (mul_pos h.1 ht)).le) hD)

theorem D_unique_positive_zero (s:Finset I) (r d:I → ℝ) (c:ℝ)
    (h:Separated s r d c) (t1 t2:ℝ) (h1:0 < t1) (h2:0 < t2)
    (hz1:D s r d t1=0) (hz2:D s r d t2=0):t1=t2 := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hh|hh
  · have hneg:=D_future_negative s r d c t1 t2 h h1 hh hz1.le
    linarith
  · have hneg:=D_future_negative s r d c t2 t1 h h2 hh hz2.le
    linarith

theorem D_deriv_negative_at_root (s:Finset I) (r d:I → ℝ) (c t:ℝ)
    (h:Separated s r d c) (ht:0 < t) (hz:D s r d t=0):
    deriv (D s r d) t < 0 := by
  have h':=scaled_sep s r d (fun i=>sinh (r i*t)) c h (fun i hi=>Real.sinh_pos_iff.mpr (mul_pos (h.2.1 i hi) ht))
  have hh:=weighted_comparison s r (fun i=>sinh (r i*t)*d i) c h' _ (scaled_x_coth_strict t ht)
  rw [(D_deriv s r d t).deriv]
  have he:(∑ i∈s,d i*r i*cosh (r i*t))=∑ i∈s,(sinh (r i*t)*d i)*(r i*cosh (r i*t)/sinh (r i*t)) := by
    apply Finset.sum_congr rfl
    intro i hi
    have hn: sinh (r i*t)≠0 := (Real.sinh_pos_iff.mpr (mul_pos (h.2.1 i hi) ht)).ne'
    field_simp [hn]
  rw [he]
  have h1:(∑ i∈s,sinh (r i*t)*d i)=D s r d t:=by simp [D,mul_comm]
  rw [h1,hz,mul_zero] at hh
  exact hh

theorem thirdMoment_negative (s:Finset I) (r d:I → ℝ) (c:ℝ)
    (h:Separated s r d c) (hz:firstMoment s r d=0):thirdMoment s r d < 0 := by
  have h':=scaled_sep s r d r c h h.2.1
  have hw:StrictMonoOn (fun x:ℝ=>x^2) (Ioi 0):=by
    intro a ha b hb hab
    change a^2 < b^2
    nlinarith [mul_pos (sub_pos.mpr hab) (show 0 < b+a by linarith [show 0 < a from ha,show 0 < b from hb])]
  have hh:=weighted_comparison s r (fun i=>r i*d i) c h' _ hw
  have he:thirdMoment s r d=∑ i∈s,(r i*d i)*(r i)^2:=by
    apply Finset.sum_congr rfl
    intro i hi; ring
  rw [he]
  change (∑ i∈s,r i*d i*r i^2) < c^2*firstMoment s r d at hh
  rwa [hz,mul_zero] at hh
end Ising

#print axioms Ising.separation_exists
#print axioms Ising.weighted_comparison
#print axioms Ising.D_zero
#print axioms Ising.D_deriv
#print axioms Ising.D_deriv_zero
#print axioms Ising.scaled_sep
#print axioms Ising.D_vs_first
#print axioms Ising.D_nonpositive_slope
#print axioms Ising.D_future_bound
#print axioms Ising.D_future_negative
#print axioms Ising.D_unique_positive_zero
#print axioms Ising.D_deriv_negative_at_root
#print axioms Ising.thirdMoment_negative
