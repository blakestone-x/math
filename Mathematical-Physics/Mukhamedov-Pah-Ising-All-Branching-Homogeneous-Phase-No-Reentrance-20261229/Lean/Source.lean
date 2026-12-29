import Threshold
import RootExistence
namespace Ising
open Real Finset
noncomputable def wExt (k:ℕ) (a b:ℝ) (t:ℕ):ℝ:=if t≤k then weight k a b t else 0
def upper (k:ℕ):Finset ℕ:=(range (k+2)).filter (fun t=>k+1<2*t)
noncomputable def freq (k t:ℕ):ℝ:=M k t-1
noncomputable def coeff (k:ℕ) (a b:ℝ) (t:ℕ):ℝ:=wExt k a b t-wExt k a b (k+1-t)

theorem upper_facts (k t:ℕ) (ht:t∈upper k):0<t ∧ t≤k+1 ∧ 0<freq k t:=by
  have h:=mem_filter.mp ht
  have h1:=mem_range.mp h.1
  refine ⟨by omega,by omega,?_⟩
  have hh:((k+1:ℕ):ℝ)<((2*t:ℕ):ℝ):=by exact_mod_cast h.2
  push_cast at hh
  unfold freq M
  linarith

theorem top_mem (k:ℕ):k+1∈upper k:=by simp [upper]

theorem freq_strict (k:ℕ):StrictMono (freq k):=by
  intro t u h
  have h':(t:ℝ)<u:=by exact_mod_cast h
  unfold freq M
  linarith

theorem top_neg (k:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b):coeff k a b (k+1)<0:=by
  have hp:=weight_pos k 0 a b ha hb (Nat.zero_le k)
  simp [coeff,wExt,show ¬ k+1≤k by omega]
  exact hp

theorem internal_coeff (k t:ℕ) (a b:ℝ) (ht:0<t) (hk:t≤k):
    coeff k a b t=weight k a b t-weight k a b (k+1-t):=by
  simp [coeff,wExt,hk,show k+1-t≤k by omega]

theorem literal_separated (k:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b):
    ∃ c:ℝ,Separated (upper k) (freq k) (coeff k a b) c := by
  apply separation_exists
  · intro i hi; exact (upper_facts k i hi).2.2
  · exact ⟨k+1,top_mem k,top_neg k a b ha hb⟩
  · intro i hi j hj hpos hneg
    have hif:=upper_facts k i hi
    have hjf:=upper_facts k j hj
    have hik:i≤k:=by
      by_contra h
      have he:i=k+1:=by omega
      rw [he] at hpos
      linarith [top_neg k a b ha hb]
    apply freq_strict k
    by_contra h
    have hji:j ≤ i :=by omega
    have hjk:j ≤ k :=hji.trans hik
    have hne:j ≠ i :=by intro he; subst j; linarith
    rw [internal_coeff k i a b hif.1 hik] at hpos
    rw [internal_coeff k j a b hjf.1 hjk] at hneg
    have hp:=coefficient_single_crossing k j i a b ha hb hjf.1 (by omega) hik hjf.2.2 hpos
    linarith

noncomputable def signal (k:ℕ) (a b:ℝ):ℝ→ℝ:=D (upper k) (freq k) (coeff k a b)
noncomputable def initialSlope (k:ℕ) (a b:ℝ):ℝ:=firstMoment (upper k) (freq k) (coeff k a b)

theorem literal_phase (k:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b):
    (initialSlope k a b≤0 → ∀ u:ℝ,0 < u → signal k a b u<0) ∧
    (0 < initialSlope k a b → ∃! u:ℝ,0 < u ∧ signal k a b u=0) :=by
  obtain ⟨c,hc⟩:=literal_separated k a b ha hb
  constructor
  · intro h u hu
    exact D_nonpositive_slope _ _ _ c u hc hu h
  · intro h
    apply D_positive_root _ _ _ c hc (k+1) (top_mem k) _ (top_neg k a b ha hb) h
    intro j hj hn
    exact freq_strict k (by have hh: j ≤ k+1 :=(upper_facts k j hj).2.1; omega)

end Ising

#print axioms Ising.upper_facts
#print axioms Ising.top_mem
#print axioms Ising.freq_strict
#print axioms Ising.top_neg
#print axioms Ising.internal_coeff
#print axioms Ising.literal_separated
#print axioms Ising.literal_phase
