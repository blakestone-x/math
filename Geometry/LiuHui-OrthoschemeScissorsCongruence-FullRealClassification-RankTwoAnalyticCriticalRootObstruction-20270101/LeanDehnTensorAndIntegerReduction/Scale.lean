import Classify
import RankOne
noncomputable section
namespace Orthoscheme
theorem commensurable_integer_scale {a c d : ℝ}
    (ha : 0<a) (hc : 0<c) (hd : 0<d) (h : commensurable a c d) :
    ∃ (L M N : ℕ) (k : ℝ), 0<L ∧ 0<M ∧ 0<N ∧ 0<k ∧
      a=k*L ∧ c=k*M ∧ d=k*N := by
  obtain ⟨r,s,hr,hs⟩ := h
  obtain ⟨L,P,Q,hL,hP,hQ⟩ := rational_denominator_clear r s
  have hLr : (0:ℝ)<L := by exact_mod_cast hL
  have hp : (0:ℝ)<P := by
    by_contra! h
    have hh : (r:ℝ) ≤ 0 := by rw [hP]; exact div_nonpos_of_nonpos_of_nonneg h hLr.le
    have : c≤0 := hr ▸ mul_nonpos_of_nonpos_of_nonneg hh ha.le
    linarith
  have hq : (0:ℝ)<Q := by
    by_contra! h
    have hh : (s:ℝ) ≤ 0 := by rw [hQ]; exact div_nonpos_of_nonpos_of_nonneg h hLr.le
    have : d≤0 := hs ▸ mul_nonpos_of_nonpos_of_nonneg hh ha.le
    linarith
  have hp' : (0:ℤ)<P := by exact_mod_cast hp
  have hq' : (0:ℤ)<Q := by exact_mod_cast hq
  refine ⟨L,P.toNat,Q.toNat,a/L,hL,by omega,by omega,div_pos ha hLr,?_,?_,?_⟩
  · field_simp
  · rw [hr,hP]
    have hp'' : (P.toNat:ℝ)=(P:ℝ) := by exact_mod_cast Int.toNat_of_nonneg hp'.le
    rw [hp'']
    ring
  · rw [hs,hQ]
    have hq'' : (Q.toNat:ℝ)=(Q:ℝ) := by exact_mod_cast Int.toNat_of_nonneg hq'.le
    rw [hq'']
    ring
theorem scaled_dehn_integer_iff {a c d A C D k : ℝ} {L M N : ℕ}
    (hk : 0<k) (hL : 0<L) (ha : a=k*L) (hc : c=k*M) (hd : d=k*N) :
    dehnTensor a c d A C D=0 ↔ rationalPi ((L:ℝ)*A+(M:ℝ)*C+(N:ℝ)*D) := by
  have hLr : (0:ℝ)<L := by exact_mod_cast hL
  let r : ℚ := (M:ℚ)/L
  let s : ℚ := (N:ℚ)/L
  have hr : c=(r:ℝ)*a := by rw [ha,hc]; dsimp [r]; push_cast; field_simp
  have hs : d=(s:ℝ)*a := by rw [ha,hd]; dsimp [s]; push_cast; field_simp
  have hr' : (M:ℝ)=(r:ℝ)*L := by dsimp [r]; push_cast; field_simp
  have hs' : (N:ℝ)=(s:ℝ)*L := by dsimp [s]; push_cast; field_simp
  rw [commensurable_dehn_iff (by rw [ha]; exact mul_ne_zero hk.ne' hLr.ne') hr hs,
    ← integer_dehn_iff hL,commensurable_dehn_iff hLr.ne' hr' hs']
theorem rank_one_integer_reduction {a b c : ℝ} (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (h : commensurable a c (Real.sqrt (a^2+b^2+c^2)))
    (hz : dehnTensor a c (Real.sqrt (a^2+b^2+c^2))
      (Real.arctan (c/b)) (Real.arctan (a/b)) (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))=0) :
    ∃ L M N : ℕ, 0<L ∧ 0<M ∧ 0<N ∧ L^2+M^2<N^2 ∧
      let B := Real.sqrt ((N:ℝ)^2-(L:ℝ)^2-(M:ℝ)^2)
      rationalPi ((L:ℝ)*Real.arctan ((M:ℝ)/B) + (M:ℝ)*Real.arctan ((L:ℝ)/B) +
        (N:ℝ)*Real.arctan (B*N/((L:ℝ)*M))) := by
  let d := Real.sqrt (a^2+b^2+c^2)
  have hd0 : 0<d := Real.sqrt_pos.mpr (by positivity)
  have hd2 : d^2=a^2+b^2+c^2 := Real.sq_sqrt (by positivity)
  obtain ⟨L,M,N,k,hL,hM,hN,hk,hak,hck,hdk⟩ := commensurable_integer_scale ha hc hd0 h
  have hB : 0 < (N:ℝ)^2-(L:ℝ)^2-(M:ℝ)^2 := by
    have hE : k^2*((N:ℝ)^2-(L:ℝ)^2-(M:ℝ)^2)=b^2 := by
      rw [hak,hck,hdk] at hd2
      nlinarith
    exact pos_of_mul_pos_left (show 0 < ((N:ℝ)^2-(L:ℝ)^2-(M:ℝ)^2)*k^2 by rw [mul_comm,hE]; positivity) (sq_nonneg k)
  let B := Real.sqrt ((N:ℝ)^2-(L:ℝ)^2-(M:ℝ)^2)
  have hB0 : 0<B := Real.sqrt_pos.mpr hB
  have hB2 : B^2=(N:ℝ)^2-(L:ℝ)^2-(M:ℝ)^2 := Real.sq_sqrt hB.le
  have hbk : b=k*B := by
    rw [hak,hck,hdk] at hd2
    have he : b^2=(k*B)^2 := by rw [mul_pow,hB2]; nlinarith
    nlinarith [mul_pos hk hB0]
  have hLr : (0:ℝ)≠L := by exact_mod_cast hL.ne
  have hMr : (0:ℝ)≠M := by exact_mod_cast hM.ne
  have ha' : (M:ℝ)/B=c/b := by rw [hck,hbk]; field_simp
  have hc' : (L:ℝ)/B=a/b := by rw [hak,hbk]; field_simp
  have hd' : B*N/((L:ℝ)*M)=b*d/(a*c) := by rw [hak,hck,hdk,hbk]; field_simp
  refine ⟨L,M,N,hL,hM,hN,?_,?_⟩
  · have H : (L:ℝ)^2+(M:ℝ)^2<(N:ℝ)^2 := by linarith
    exact_mod_cast H
  · change rationalPi ((L:ℝ)*Real.arctan ((M:ℝ)/B) + (M:ℝ)*Real.arctan ((L:ℝ)/B) +
        (N:ℝ)*Real.arctan (B*N/((L:ℝ)*M)))
    rw [ha',hc',hd']
    exact (scaled_dehn_integer_iff hk hL hak hck hdk).mp hz
end Orthoscheme

#print axioms Orthoscheme.commensurable_integer_scale
#print axioms Orthoscheme.scaled_dehn_integer_iff
#print axioms Orthoscheme.rank_one_integer_reduction
