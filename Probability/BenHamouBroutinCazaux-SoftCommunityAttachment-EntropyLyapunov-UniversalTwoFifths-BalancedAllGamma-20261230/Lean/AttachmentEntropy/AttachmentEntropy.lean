import Mathlib.Tactic
open scoped BigOperators
namespace AttachmentEntropy
noncomputable section
def psi (z:ℝ) : ℝ := z-1-Real.log z
def psiPrime (z:ℝ) : ℝ := (z-1)/z
theorem psi_one : psi 1=0 := by simp [psi]
theorem psi_nonneg {z:ℝ} (hz:0<z) : 0≤psi z := by
  unfold psi
  linarith [Real.log_le_sub_one_of_pos hz]
theorem psi_strict {z:ℝ} (hz:0<z) (hne:z≠1) : 0<psi z := by
  unfold psi
  linarith [Real.log_lt_sub_one_of_pos hz hne]
theorem psi_deriv {z:ℝ} (hz:0<z) : HasDerivAt psi (psiPrime z) z := by
  have h:=((hasDerivAt_id z).sub (hasDerivAt_const z (1:ℝ))).sub (Real.hasDerivAt_log hz.ne')
  convert h using 1
  unfold psiPrime
  field_simp
  ring
theorem psi_tangent {z x:ℝ} (hz:0<z) (hx:0<x) :
    psiPrime z*(x-z)≤psi x-psi z := by
  have h:=Real.log_le_sub_one_of_pos (div_pos hx hz)
  rw [Real.log_div hx.ne' hz.ne'] at h
  unfold psiPrime psi
  have he:(z-1)/z*(x-z)=x-z-x/z+1 := by field_simp; ring
  rw [he]
  linarith
theorem psi_identity {z:ℝ} (hz:0<z) : z*psiPrime z=z-1 := by
  unfold psiPrime
  field_simp
section Affinity
variable {I B:Type*} [Fintype I] [Fintype B]
variable (p:B→ℝ) (Q:B→I→ℝ)
def denom (M:I→ℝ) (b:B) : ℝ := ∑i,Q b i*M i
def potential (M:I→ℝ) : ℝ := ∑b,p b*Real.log (denom Q M b)
def clock (M:I→ℝ) (i:I) : ℝ := ∑b,p b*Q b i/denom Q M b
theorem clock_dot (M H:I→ℝ) :
    ∑i,clock p Q M i*H i=∑b,p b*denom Q H b/denom Q M b := by
  unfold clock denom
  simp only [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro b hb
  rw [Finset.mul_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i hi
  ring
theorem clock_normalized (M:I→ℝ) (h:∀b,0<denom Q M b) (hp:∑b,p b=1) :
    ∑i,clock p Q M i*M i=1 := by
  rw [clock_dot,←hp]
  apply Finset.sum_congr rfl
  intro b hb
  rw [mul_div_cancel_right₀ _ (h b).ne']
omit [Fintype B] in
theorem denom_sub (M N:I→ℝ) (b:B) :
    denom Q (fun i=>M i-N i) b=denom Q M b-denom Q N b := by
  unfold denom
  simp only [mul_sub,Finset.sum_sub_distrib]
theorem gradient_dissipation (M N:I→ℝ)
    (hM:∀b,0<denom Q M b) (hN:∀b,0<denom Q N b) :
    (∑i,(clock p Q M i-clock p Q N i)*(M i-N i))=
      -∑b,p b*(denom Q M b-denom Q N b)^2/(denom Q M b*denom Q N b) := by
  simp only [sub_mul,Finset.sum_sub_distrib]
  change (∑i,clock p Q M i*(fun i=>M i-N i) i)-(∑i,clock p Q N i*(fun i=>M i-N i) i)=_
  rw [clock_dot,clock_dot,←Finset.sum_sub_distrib,←Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro b hb
  rw [denom_sub]
  field_simp [(hM b).ne',(hN b).ne']
  ring
theorem gradient_antitone (M N:I→ℝ) (hp:∀b,0≤p b)
    (hM:∀b,0<denom Q M b) (hN:∀b,0<denom Q N b) :
    (∑i,(clock p Q M i-clock p Q N i)*(M i-N i))≤0 := by
  rw [gradient_dissipation p Q M N hM hN]
  have hh:0≤∑b,p b*(denom Q M b-denom Q N b)^2/(denom Q M b*denom Q N b) :=
    Finset.sum_nonneg (fun b _=>div_nonneg (mul_nonneg (hp b) (sq_nonneg _)) (mul_pos (hM b) (hN b)).le)
  linarith
theorem potential_line_deriv (M H:I→ℝ) (hM:∀b,0<denom Q M b) :
    HasDerivAt (fun t:ℝ=>potential p Q (fun i=>M i+t*H i)) (∑i,clock p Q M i*H i) 0 := by
  rw [clock_dot]
  have hd (b:B):HasDerivAt (fun t:ℝ=>denom Q M b+t*denom Q H b) (denom Q H b) 0 := by
    convert (hasDerivAt_const (0:ℝ) (denom Q M b)).add ((hasDerivAt_id (0:ℝ)).mul_const (denom Q H b)) using 1
    simp
  have ht (b:B): HasDerivAt (fun t:ℝ=>p b*Real.log (denom Q M b+t*denom Q H b))
      (p b*denom Q H b/denom Q M b) 0 := by
    have hh:=((Real.hasDerivAt_log (show denom Q M b+(0:ℝ)*denom Q H b≠0 by simpa using (hM b).ne')).comp (0:ℝ) (hd b)).const_mul (p b)
    convert hh using 1
    simp [div_eq_mul_inv]
    ring
  convert HasDerivAt.sum (u:=Finset.univ) (fun b _=>ht b) using 1
  ext t
  simp only [potential,Finset.sum_apply]
  apply Finset.sum_congr rfl
  intro b hb
  congr 2
  unfold denom
  simp only [mul_add,Finset.sum_add_distrib,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  ring
end Affinity
theorem ratio_drift {a aStar w u uPrev s sPrev:ℝ} (haStar:0<aStar) (hs:0<s)
    (hsPrev:0<sPrev) (hst:aStar*w*(sPrev-s)=s) :
    (a*w*(uPrev-u)-u)/s =
      a*(w+1/aStar)*(uPrev/sPrev-u/s)+(a/aStar-1)*(u/s) := by
  field_simp [haStar.ne',hs.ne',hsPrev.ne']
  linear_combination a*uPrev*hst
theorem coefficient_match {a aStar w δ s sPrev:ℝ} (haStar:0<aStar)
    (hst:aStar*w*(sPrev-s)=s) :
    aStar*δ*s*a*(w+1/aStar)=a*aStar*(δ*w*sPrev) := by
  field_simp [haStar.ne']
  linear_combination -a*δ*hst
theorem entropy_local {a aStar w δ u uPrev s sPrev:ℝ}
    (ha:0≤a) (haStar:0<aStar) (hw:0≤w) (hδ:0≤δ)
    (hu:0<u) (huPrev:0<uPrev) (hs:0<s) (hsPrev:0<sPrev)
    (hst:aStar*w*(sPrev-s)=s) :
    aStar*δ*s*psiPrime (u/s)*((a*w*(uPrev-u)-u)/s) ≤
      a*aStar*(δ*w*sPrev)*(psi (uPrev/sPrev)-psi (u/s))+(a-aStar)*δ*(u-s) := by
  rw [ratio_drift haStar hs hsPrev hst]
  have ht:=psi_tangent (div_pos hu hs) (div_pos huPrev hsPrev)
  have hc:0≤a*aStar*(δ*w*sPrev) := by positivity
  have h1:=mul_le_mul_of_nonneg_left ht hc
  have hx: aStar*δ*s*psiPrime (u/s)*(a*(w+1/aStar)*(uPrev/sPrev-u/s)+(a/aStar-1)*(u/s)) =
      a*aStar*(δ*w*sPrev)*(psiPrime (u/s)*(uPrev/sPrev-u/s))+(a-aStar)*δ*(u-s) := by
    calc _= (aStar*δ*s*a*(w+1/aStar))*(psiPrime (u/s)*(uPrev/sPrev-u/s))+
        (aStar*δ*s*(a/aStar-1))*((u/s)*psiPrime (u/s)) := by ring
      _=_ := by
        rw [coefficient_match haStar hst,psi_identity (div_pos hu hs)]
        field_simp
  rw [hx]
  linarith
theorem telescoping (c f:Nat→ℝ) (K:Nat) :
    (∑k∈Finset.range (K+1),c (k+1)*(f k-f (k+1)))=
      c 1*f 0-(∑k∈Finset.range K,(c (k+1)-c (k+2))*f (k+1))-c (K+1)*f (K+1) := by
  induction K with
  | zero=>simp; ring
  | succ K ih=>
    rw [Finset.sum_range_succ (fun k=>c (k+1)*(f k-f (k+1))) (K+1),
      Finset.sum_range_succ (fun k=>(c (k+1)-c (k+2))*f (k+1)) K,ih]
    ring
theorem telescope_nonpos (c f:Nat→ℝ) (K:Nat) (hf:∀k,0≤f k) (hf0:f 0=0)
    (hc:∀k,c (k+2)≤c (k+1)) (hcK:0≤c (K+1)) :
    (∑k∈Finset.range (K+1),c (k+1)*(f k-f (k+1)))≤0 := by
  rw [telescoping,hf0,mul_zero]
  have h1:0≤∑k∈Finset.range K,(c (k+1)-c (k+2))*f (k+1) :=
    Finset.sum_nonneg (fun k _=>mul_nonneg (sub_nonneg.mpr (hc k)) (hf _))
  have h2:0≤c (K+1)*f (K+1) := mul_nonneg hcK (hf _)
  linarith
theorem telescope_dissipation (c f:Nat→ℝ) (K j:Nat) (hj:j<K)
    (hf:∀k,0≤f k) (hf0:f 0=0) (hc:∀k,c (k+2)≤c (k+1)) (hcK:0≤c (K+1)) :
    (∑k∈Finset.range (K+1),c (k+1)*(f k-f (k+1)))≤-(c (j+1)-c (j+2))*f (j+1) := by
  rw [telescoping,hf0,mul_zero]
  have h1:=Finset.single_le_sum (f:=fun k=>(c (k+1)-c (k+2))*f (k+1))
    (fun k _=>mul_nonneg (sub_nonneg.mpr (hc k)) (hf _)) (Finset.mem_range.mpr hj)
  have h2:0≤c (K+1)*f (K+1) := mul_nonneg hcK (hf _)
  linarith
section FiniteRows
variable {I:Type*} [Fintype I]
variable (u s w δ:I→Nat→ℝ) (a aStar:I→ℝ)
def z (i:I) (k:Nat) : ℝ := u i k/s i k
def c (i:I) (k:Nat) : ℝ := δ i k*w i k*s i (k-1)
def rowDrift (i:I) (k:Nat) : ℝ :=
  aStar i*δ i (k+1)*s i (k+1)*psiPrime (z u s i (k+1))*
    ((a i*w i (k+1)*(u i k-u i (k+1))-u i (k+1))/s i (k+1))
def moment (base:I→ℝ) (K:Nat) (i:I) : ℝ := base i+∑k∈Finset.range (K+1),δ i (k+1)*u i (k+1)
def rowLoss (K:Nat) (i:I) : ℝ :=
  (∑k∈Finset.range K,(c s w δ i (k+1)-c s w δ i (k+2))*psi (z u s i (k+1)))+
    c s w δ i (K+1)*psi (z u s i (K+1))
omit [Fintype I] in
theorem row_drift_bound (i:I) (K:Nat)
    (ha:0≤a i) (haStar:0<aStar i) (hu:∀k,0<u i k) (hs:∀k,0<s i k)
    (hw:∀k,0≤w i k) (hδ:∀k,0≤δ i k)
    (hst:∀k,aStar i*w i (k+1)*(s i k-s i (k+1))=s i (k+1))
    (hanchor:u i 0=s i 0) (base:I→ℝ) :
    (∑k∈Finset.range (K+1),rowDrift u s w δ a aStar i k) ≤
      -(a i*aStar i)*rowLoss u s w δ K i+
      (a i-aStar i)*(moment u δ base K i-moment s δ base K i) := by
  have hlocal:∀k,rowDrift u s w δ a aStar i k≤
      a i*aStar i*c s w δ i (k+1)*(psi (z u s i k)-psi (z u s i (k+1)))+
      (a i-aStar i)*δ i (k+1)*(u i (k+1)-s i (k+1)) := by
    intro k
    unfold rowDrift c z
    simp only [Nat.add_sub_cancel]
    exact entropy_local ha haStar (hw _) (hδ _) (hu _) (hu _) (hs _) (hs _) (hst k)
  have hsum:=Finset.sum_le_sum (s:=Finset.range (K+1)) (fun k _=>hlocal k)
  rw [Finset.sum_add_distrib] at hsum
  have hfirst : (∑ k∈Finset.range (K+1),a i*aStar i*c s w δ i (k+1)*
      (psi (z u s i k)-psi (z u s i (k+1)))) =
      -(a i*aStar i)*rowLoss u s w δ K i := by
    have h : (∑k∈Finset.range (K+1),a i*aStar i*c s w δ i (k+1)*(psi (z u s i k)-psi (z u s i (k+1)))) =
      (a i*aStar i)*(∑k∈Finset.range (K+1),c s w δ i (k+1)*(psi (z u s i k)-psi (z u s i (k+1)))) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro k hk
      ring
    rw [h,telescoping]
    have hz:z u s i 0=1 := by unfold z; rw [hanchor,div_self (hs 0).ne']
    rw [hz,psi_one,mul_zero,zero_sub]
    unfold rowLoss
    ring
  have hsecond:(∑ k∈Finset.range (K+1),(a i-aStar i)*δ i (k+1)*(u i (k+1)-s i (k+1))) =
      (a i-aStar i)*(moment u δ base K i-moment s δ base K i) := by
    unfold moment
    rw [show base i+(∑ k∈Finset.range (K+1),δ i (k+1)*u i (k+1))-
        (base i+(∑k∈Finset.range (K+1),δ i (k+1)*s i (k+1))) =
        (∑ k∈Finset.range (K+1),δ i (k+1)*u i (k+1))-(∑k∈Finset.range (K+1),δ i (k+1)*s i (k+1)) by ring]
    rw [←Finset.sum_sub_distrib,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k hk
    ring
  rwa [hfirst,hsecond] at hsum
omit [Fintype I] in
theorem rowLoss_nonneg (K:Nat) (i:I)
    (hu:∀k,0<u i k) (hs:∀k,0<s i k)
    (hc:∀k,c s w δ i (k+2)≤c s w δ i (k+1)) (hcK:0≤c s w δ i (K+1)) :
    0≤rowLoss u s w δ K i := by
  unfold rowLoss
  have hpsi:∀k,0≤psi (z u s i k) := fun k=>psi_nonneg (div_pos (hu k) (hs k))
  exact add_nonneg (Finset.sum_nonneg (fun k _=>mul_nonneg (sub_nonneg.mpr (hc k)) (hpsi _)))
    (mul_nonneg hcK (hpsi _))
omit [Fintype I] in
theorem rowLoss_positive (K j:Nat) (i:I) (hj:j<K)
    (hu:∀k,0<u i k) (hs:∀k,0<s i k)
    (hc:∀k,c s w δ i (k+2)≤c s w δ i (k+1)) (hcK:0≤c s w δ i (K+1))
    (hstrict:c s w δ i (j+2)<c s w δ i (j+1)) (hne:u i (j+1)≠s i (j+1)) :
    0<rowLoss u s w δ K i := by
  have hpsi:∀k,0≤psi (z u s i k) := fun k=>psi_nonneg (div_pos (hu k) (hs k))
  have hpsi':0<psi (z u s i (j+1)) := by
    apply psi_strict (div_pos (hu _) (hs _))
    intro h
    apply hne
    exact (div_eq_iff (hs _).ne').mp h |>.trans (one_mul _)
  have hterm:0<(c s w δ i (j+1)-c s w δ i (j+2))*psi (z u s i (j+1)) := mul_pos (sub_pos.mpr hstrict) hpsi'
  have hsum:=Finset.single_le_sum (f:=fun k=>(c s w δ i (k+1)-c s w δ i (k+2))*psi (z u s i (k+1)))
    (fun k _=>mul_nonneg (sub_nonneg.mpr (hc k)) (hpsi _)) (Finset.mem_range.mpr hj)
  unfold rowLoss
  linarith [mul_nonneg hcK (hpsi (K+1))]
def entropy (K:Nat) : ℝ :=
  ∑i,∑k∈Finset.range (K+1),aStar i*δ i (k+1)*s i (k+1)*psi (z u s i (k+1))
theorem entropy_hasDeriv [DecidableEq I] (K:Nat) (U:I→Nat→ℝ→ℝ)
    (hU:∀i k,U i k 0=u i k)
    (hd:∀i k,HasDerivAt (U i (k+1)) (a i*w i (k+1)*(u i k-u i (k+1))-u i (k+1)) 0)
    (hu:∀i k,0<u i k) (hs:∀i k,0<s i k) :
    HasDerivAt (fun t:ℝ=>entropy (fun i k=>U i k t) s δ aStar K)
      (∑i,∑k∈Finset.range (K+1),rowDrift u s w δ a aStar i k) 0 := by
  have hsingle (i:I) (k:Nat) :
      HasDerivAt (fun t:ℝ=>aStar i*δ i (k+1)*s i (k+1)*psi (U i (k+1) t/s i (k+1)))
        (rowDrift u s w δ a aStar i k) 0 := by
    have hu':0<U i (k+1) 0/s i (k+1) := by rw [hU]; exact div_pos (hu _ _) (hs _ _)
    have h1:= (psi_deriv hu').comp 0 ((hd i k).div_const (s i (k+1)))
    have h2:=h1.const_mul (aStar i*δ i (k+1)*s i (k+1))
    convert h2 using 1
    unfold rowDrift z
    rw [hU]
    ring
  have hrow (i:I) := HasDerivAt.sum (u:=Finset.range (K+1)) (fun k _=>hsingle i k)
  convert HasDerivAt.sum (u:=Finset.univ) (fun i _=>hrow i) using 1
  ext t
  unfold entropy z
  simp only [Finset.sum_apply]
theorem finite_drift_dissipation {B:Type*} [Fintype B] (p:B→ℝ) (Q:B→I→ℝ) (base:I→ℝ) (K:Nat)
    (ha:∀i,0≤a i) (haStar:∀i,0<aStar i) (hu:∀i k,0<u i k) (hs:∀i k,0<s i k)
    (hw:∀i k,0≤w i k) (hδ:∀i k,0≤δ i k)
    (hst:∀i k,aStar i*w i (k+1)*(s i k-s i (k+1))=s i (k+1))
    (hanchor:∀i,u i 0=s i 0)
    (hp:∀b,0≤p b) (hM:∀b,0<denom Q (moment u δ base K) b) (hN:∀b,0<denom Q (moment s δ base K) b)
    (hclock:∀i,a i=clock p Q (moment u δ base K) i)
    (hclockStar:∀i,aStar i=clock p Q (moment s δ base K) i) :
    (∑i,∑k∈Finset.range (K+1),rowDrift u s w δ a aStar i k)≤
      -(∑i,a i*aStar i*rowLoss u s w δ K i) := by
  have hr:=Finset.sum_le_sum (s:=(Finset.univ:Finset I)) (fun i hi=>
    row_drift_bound u s w δ a aStar i K (ha i) (haStar i) (hu i) (hs i) (hw i) (hδ i) (hst i) (hanchor i) base)
  rw [Finset.sum_add_distrib] at hr
  have he:(∑i,(a i-aStar i)*(moment u δ base K i-moment s δ base K i))≤0 := by
    simpa only [hclock,hclockStar] using gradient_antitone p Q (moment u δ base K) (moment s δ base K) hp hM hN
  have hh:(∑i,-(a i*aStar i)*rowLoss u s w δ K i)=-(∑i,a i*aStar i*rowLoss u s w δ K i) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [hh] at hr
  linarith
theorem finite_loss_nonneg (K:Nat) (ha:∀i,0≤a i) (haStar:∀i,0<aStar i)
    (hu:∀i k,0<u i k) (hs:∀i k,0<s i k)
    (hc:∀i k,c s w δ i (k+2)≤c s w δ i (k+1)) (hcK:∀i,0≤c s w δ i (K+1)) :
    0≤∑i,a i*aStar i*rowLoss u s w δ K i :=
  Finset.sum_nonneg (fun i _=>mul_nonneg (mul_nonneg (ha i) (haStar i).le)
    (rowLoss_nonneg u s w δ K i (hu i) (hs i) (hc i) (hcK i)))
theorem finite_loss_strict (K j:Nat) (i:I) (hj:j<K) (ha:∀i,0≤a i) (haStar:∀i,0<aStar i)
    (hu:∀i k,0<u i k) (hs:∀i k,0<s i k)
    (hc:∀i k,c s w δ i (k+2)≤c s w δ i (k+1)) (hcK:∀i,0≤c s w δ i (K+1))
    (hi:0<a i) (hstrict:c s w δ i (j+2)<c s w δ i (j+1)) (hne:u i (j+1)≠s i (j+1)) :
    0<∑i,a i*aStar i*rowLoss u s w δ K i := by
  have ht:0<a i*aStar i*rowLoss u s w δ K i :=
    mul_pos (mul_pos hi (haStar i)) (rowLoss_positive u s w δ K j i hj (hu i) (hs i) (hc i) (hcK i) hstrict hne)
  have hh:=Finset.single_le_sum (f:=fun i=>a i*aStar i*rowLoss u s w δ K i)
    (fun i _=>mul_nonneg (mul_nonneg (ha i) (haStar i).le)
      (rowLoss_nonneg u s w δ K i (hu i) (hs i) (hc i) (hcK i))) (Finset.mem_univ i)
  exact ht.trans_le hh
omit [Fintype I] in
theorem c_strict_by_clock (i:I) (k:Nat) (haStar:0<aStar i)
    (_hw:0<w i (k+1)) (hwNext:0<w i (k+2)) (hs:0<s i (k+1))
    (hδ:0≤δ i (k+1)) (hδdec:δ i (k+2)<δ i (k+1))
    (hΔ:w i (k+2)-w i (k+1)=δ i (k+1)) (hclock:δ i (k+1)≤1/aStar i)
    (hst:aStar i*w i (k+1)*(s i k-s i (k+1))=s i (k+1)) :
    c s w δ i (k+2)<c s w δ i (k+1) := by
  unfold c
  simp only [Nat.add_sub_cancel]
  have hrel:w i (k+1)*s i k=(w i (k+1)+1/aStar i)*s i (k+1) := by
    field_simp [haStar.ne']
    linear_combination hst
  have hle:w i (k+2)≤w i (k+1)+1/aStar i := by linarith
  calc δ i (k+2)*w i (k+2)*s i (k+1)<δ i (k+1)*w i (k+2)*s i (k+1) :=
      mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right hδdec hwNext) hs
    _≤δ i (k+1)*(w i (k+1)+1/aStar i)*s i (k+1) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hle hδ) hs.le
    _=δ i (k+1)*w i (k+1)*s i k := by rw [mul_assoc,mul_assoc,hrel]
omit [Fintype I] in
theorem c_strict_by_product (i:I) (k:Nat)
    (haStar:0<aStar i) (hw:0<w i (k+1)) (hs:0<s i (k+1))
    (hδ:0<δ i (k+1)) (hp:δ i (k+2)*w i (k+2)≤δ i (k+1)*w i (k+1))
    (hst:aStar i*w i (k+1)*(s i k-s i (k+1))=s i (k+1)) :
    c s w δ i (k+2)<c s w δ i (k+1) := by
  unfold c
  simp only [Nat.add_sub_cancel]
  have hsmall:s i (k+1)<s i k := by
    have hpos:0<aStar i*w i (k+1) := mul_pos haStar hw
    by_contra! hn
    have hh:=mul_nonpos_of_nonneg_of_nonpos hpos.le (sub_nonpos.mpr hn)
    linarith
  exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right hp hs.le)
    (mul_lt_mul_of_pos_left hsmall (mul_pos hδ hw))
end FiniteRows
section Balanced
variable {I B:Type*} [Fintype I] [Fintype B]
variable (p:B→ℝ) (Q:B→I→ℝ)
theorem balanced_clock (m:I→ℝ) {κ:ℝ} (_hκ:0<κ) (_hden:∀b,0<denom Q m b)
    (hbalance:∀i,clock p Q m i=1) (i:I) :
    clock p Q (fun j=>κ*m j) i=1/κ := by
  have hd (b:B):denom Q (fun j=>κ*m j) b=κ*denom Q m b := by
    unfold denom
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    ring
  unfold clock
  simp_rw [hd]
  have h:(∑b,p b*Q b i/(κ*denom Q m b))=(∑b,p b*Q b i/denom Q m b)/κ := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro b hb
    ring
  rw [h]
  change clock p Q m i/κ=1/κ
  rw [hbalance]
theorem doubly_stochastic_clock {J:Type*} [Fintype J] (Q:J→J→ℝ)
    (hJ:0<Fintype.card J) (hrow:∀b,∑j,Q b j=1) (hcol:∀i,∑b,Q b i=1)
    (κ:ℝ) (hκ:0<κ) (i:J) :
    clock (fun _ :J=>1/(Fintype.card J:ℝ)) Q (fun _ :J=>κ/(Fintype.card J:ℝ)) i=1/κ := by
  have hcard:(Fintype.card J:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hJ)
  have hd (b:J):denom Q (fun _ :J=>κ/(Fintype.card J:ℝ)) b=κ/(Fintype.card J:ℝ) := by
    unfold denom
    rw [←Finset.sum_mul,hrow,one_mul]
  unfold clock
  simp_rw [hd]
  have hh:(∑b,(1/(Fintype.card J:ℝ))*Q b i/(κ/(Fintype.card J:ℝ)))=(∑b,Q b i)/κ := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro b hb
    field_simp [hcard,hκ.ne']
  rw [hh,hcol]
end Balanced
section ScalarThreshold
theorem chord_integer {t:ℝ} (ht:0≤t) (ht1:t≤1) : (1+t/2)^5≤(1+t)^3 := by
  have h2:t^2≤t := by nlinarith
  have h3:t^3≤t^2 := by nlinarith [mul_nonneg (sq_nonneg t) (sub_nonneg.mpr ht1)]
  have h4:t^4≤t^3 := by nlinarith [mul_nonneg (pow_nonneg ht 3) (sub_nonneg.mpr ht1)]
  have h5:t^5≤t^4 := by nlinarith [mul_nonneg (pow_nonneg ht 4) (sub_nonneg.mpr ht1)]
  nlinarith
theorem chord_three_fifths {t:ℝ} (ht:0≤t) (ht1:t≤1) :
    1+t/2≤(1+t)^(3/5:ℝ) := by
  have hh:((1+t)^(3/5:ℝ))^5=(1+t)^3 := by
    rw [←Real.rpow_natCast _ 5,←Real.rpow_mul (by positivity)]
    norm_num
  by_contra! h
  have hp:=pow_lt_pow_left₀ h (Real.rpow_nonneg (by positivity) _) (by decide :5≠0)
  rw [hh] at hp
  exact not_lt_of_ge (chord_integer ht ht1) hp
theorem scalar_slope_factor {x γ:ℝ} (hx:1≤x) (hγ:γ≤2/5) :
    (2*x+1)*(x+1)^(γ-1)≤2*x^γ := by
  have hx0:0<x := by linarith
  have hxp:0<x+1 := by linarith
  have ht:0≤1/x := by positivity
  have ht1:1/x≤1 := (div_le_iff₀ hx0).mpr (by linarith)
  have hh:1+(1/x)/2≤((1+1/x)^(1-γ)) :=
    (chord_three_fifths ht ht1).trans (Real.rpow_le_rpow_of_exponent_le (by linarith) (by linarith))
  have hdiv:1+1/x=(x+1)/x := by field_simp
  rw [hdiv] at hh
  have h1:2*x+1≤(2*x)*((x+1)/x)^(1-γ) := by
    have h:=mul_le_mul_of_nonneg_left hh (show 0≤2*x by positivity)
    have he:2*x*(1+1/x/2)=2*x+1 := by field_simp
    rwa [he] at h
  have h2:=mul_le_mul_of_nonneg_right h1 (Real.rpow_nonneg hxp.le (γ-1))
  have he:((x+1)/x)^(1-γ)*(x+1)^(γ-1)=x^(γ-1) := by
    rw [Real.div_rpow hxp.le hx0.le]
    rw [show 1-γ= -(γ-1) by ring,Real.rpow_neg hxp.le,Real.rpow_neg hx0.le]
    field_simp [Real.rpow_pos_of_pos hxp (γ-1) |>.ne',Real.rpow_pos_of_pos hx0 (γ-1) |>.ne']
  have he2:(2*x*(((x+1)/x)^(1-γ)))*(x+1)^(γ-1)=2*x^γ := by
    rw [mul_assoc,he,mul_assoc]
    have hxpow:x*x^(γ-1)=x^γ := by
      calc x*x^(γ-1)=x^(1:ℝ)*x^(γ-1) := by rw [Real.rpow_one]
        _=x^(1+(γ-1)) := (Real.rpow_add hx0 _ _).symm
        _=x^γ := by ring_nf
    rw [hxpow]
  rwa [he2] at h2
theorem rpow_deriv_pos {x γ:ℝ} (hx:0<x) :
    HasDerivAt (fun t:ℝ=>t^γ) (γ*x^(γ-1)) x := by
  have hlog:HasDerivAt (fun t:ℝ=>Real.log t*γ) (x⁻¹*γ) x :=
    (Real.hasDerivAt_log hx.ne').mul_const γ
  have he:HasDerivAt (fun t:ℝ=>Real.exp (Real.log t*γ)) (Real.exp (Real.log x*γ)*(x⁻¹*γ)) x :=
    by simpa only [Function.comp_def] using ((Real.hasDerivAt_exp (Real.log x*γ)).comp x hlog)
  have h:=he.congr_of_eventuallyEq (f₁:=fun t:ℝ=>t^γ) (by
    filter_upwards [eventually_gt_nhds hx] with t ht
    exact Real.rpow_def_of_pos ht γ)
  rw [←Real.rpow_def_of_pos hx] at h
  rw [Real.rpow_sub hx γ 1,Real.rpow_one]
  convert h using 1
  ring
def scalarProduct (γ x:ℝ) : ℝ := x^γ*((x+1)^γ-x^γ)
theorem scalar_product_deriv {γ x:ℝ} (hx:0<x) :
    HasDerivAt (scalarProduct γ)
      (γ*x^(γ-1)*((2*x+1)*(x+1)^(γ-1)-2*x^γ)) x := by
  have h1:=rpow_deriv_pos (γ:=γ) hx
  have hlin:HasDerivAt (fun t:ℝ=>t+1) 1 x := by simpa using (hasDerivAt_id x).add_const (1:ℝ)
  have h2:= (rpow_deriv_pos (γ:=γ) (by linarith :0<x+1)).comp x hlin
  have h3:=h1.mul (h2.sub h1)
  convert h3 using 1
  simp only [Function.comp_def,Pi.sub_apply,mul_one]
  have he:x*x^(γ-1)=x^γ := by
    calc x*x^(γ-1)=x^(1:ℝ)*x^(γ-1) := by rw [Real.rpow_one]
      _=x^(1+(γ-1)) := (Real.rpow_add hx _ _).symm
      _=x^γ := by ring_nf
  have he2:(x+1)*(x+1)^(γ-1)=(x+1)^γ := by
    calc (x+1)*(x+1)^(γ-1)=(x+1)^(1:ℝ)*(x+1)^(γ-1) := by rw [Real.rpow_one]
      _=(x+1)^(1+(γ-1)) := (Real.rpow_add (by linarith) _ _).symm
      _=(x+1)^γ := by ring_nf
  rw [←he2,←he]
  ring
theorem scalar_product_antitone {γ:ℝ} (hγ:0≤γ) (hγ2:γ≤2/5) :
    AntitoneOn (scalarProduct γ) (Set.Ici 1) := by
  apply antitoneOn_of_deriv_nonpos (convex_Ici _)
  · intro x hx
    exact (scalar_product_deriv (by have hh:=hx; change 1≤x at hh; linarith)).continuousAt.continuousWithinAt
  · intro x hx
    have hh:1≤x := interior_subset hx
    exact (scalar_product_deriv (by linarith)).differentiableAt.differentiableWithinAt
  · intro x hx
    have hh:1≤x := interior_subset hx
    rw [(scalar_product_deriv (by linarith :0<x)).deriv]
    exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hγ (Real.rpow_nonneg (by linarith) _))
      (sub_nonpos.mpr (scalar_slope_factor hh hγ2))
theorem discrete_product_threshold {γ:ℝ} (hγ:0≤γ) (hγ2:γ≤2/5) (k:Nat) (hk:1≤k) :
    (k+1:ℝ)^γ*((k+2:ℝ)^γ-(k+1:ℝ)^γ)≤(k:ℝ)^γ*((k+1:ℝ)^γ-(k:ℝ)^γ) := by
  have h0:(k:ℝ)∈Set.Ici (1:ℝ) := by change (1:ℝ)≤k; exact_mod_cast hk
  have h1:(k+1:ℝ)∈Set.Ici (1:ℝ) := by change (1:ℝ)≤k+1; exact_mod_cast (show 1≤k+1 by omega)
  simpa [scalarProduct,show (k:ℝ)+1+1=(k:ℝ)+2 by ring] using
    scalar_product_antitone hγ hγ2 h0 h1 (by linarith : (k:ℝ)≤k+1)
def powerWeight (γ:ℝ) (_i:Unit) (k:Nat) : ℝ := (k:ℝ)^γ
def powerDelta (γ:ℝ) (_i:Unit) (k:Nat) : ℝ := (k+1:ℝ)^γ-(k:ℝ)^γ
theorem power_threshold_c {γ aStar:ℝ} (hγ:0<γ) (hγ2:γ≤2/5) (ha:0<aStar)
    (s:Nat→ℝ) (hs:∀k,0<s k) (hst:∀k:Nat,aStar*(k+1:ℝ)^γ*(s k-s (k+1))=s (k+1)) :
    ∀k,c (fun _=>s) (powerWeight γ) (powerDelta γ) () (k+2) <
      c (fun _=>s) (powerWeight γ) (powerDelta γ) () (k+1) := by
  intro k
  apply c_strict_by_product (aStar:=fun _ :Unit=>aStar) (i:=()) (k:=k)
  · exact ha
  · exact Real.rpow_pos_of_pos (by positivity) _
  · exact hs _
  · unfold powerDelta
    apply sub_pos.mpr
    exact Real.rpow_lt_rpow (by positivity) (by linarith) hγ
  · unfold powerDelta powerWeight
    have h:=discrete_product_threshold hγ.le hγ2 (k+1) (by omega)
    push_cast at h
    simpa [mul_comm,show (k:ℝ)+1+1=(k:ℝ)+2 by ring,
      show (k:ℝ)+1+2=(k:ℝ)+3 by ring,show (k:ℝ)+2+1=(k:ℝ)+3 by ring] using h
  · simpa [powerWeight] using hst k
theorem power_delta_decreasing {γ:ℝ} (hγ:0<γ) (hγ1:γ<1) {x:ℝ} (hx:0<x) :
    (x+2)^γ-(x+1)^γ < (x+1)^γ-x^γ := by
  have hcont (a b:ℝ) : ContinuousOn (fun t:ℝ=>t^γ) (Set.Icc a b) :=
    fun t _=>(Real.continuousAt_rpow_const t γ (Or.inr hγ.le)).continuousWithinAt
  obtain ⟨c,hc,hc'⟩:=exists_hasDerivAt_eq_slope (fun t:ℝ=>t^γ) (fun t=>γ*t^(γ-1))
    (show x<x+1 by linarith) (hcont x (x+1)) (fun t ht=>rpow_deriv_pos (lt_trans hx ht.1))
  obtain ⟨d,hd,hd'⟩:=exists_hasDerivAt_eq_slope (fun t:ℝ=>t^γ) (fun t=>γ*t^(γ-1))
    (show x+1<x+2 by linarith) (hcont (x+1) (x+2)) (fun t ht=>rpow_deriv_pos (by linarith [ht.1]))
  have hcd:c<d := hc.2.trans hd.1
  have h:=mul_lt_mul_of_pos_left (Real.rpow_lt_rpow_of_neg (lt_trans hx hc.1) hcd (by linarith :γ-1<0)) hγ
  have h1:x+1-x=1 := by ring
  have h2:x+2-(x+1)=1 := by ring
  rw [hc',hd',h1,h2,div_one,div_one] at h
  exact h
theorem powerDelta_le_first {γ:ℝ} (hγ:0<γ) (hγ1:γ<1) (k:Nat) :
    powerDelta γ () (k+1)≤(2:ℝ)^γ-1 := by
  induction k with
  | zero=>norm_num [powerDelta]
  | succ k ih=>
    have h:=power_delta_decreasing (x:=(k:ℝ)+1) hγ hγ1 (by positivity)
    have hlt:powerDelta γ () (k+1+1)<powerDelta γ () (k+1) := by
      unfold powerDelta
      push_cast
      simpa [show (k:ℝ)+1+1+1=(k:ℝ)+3 by ring,show (k:ℝ)+1+2=(k:ℝ)+3 by ring] using h
    exact hlt.le.trans ih
theorem power_clock_criterion {γ aStar:ℝ} (hγ:0<γ) (hγ1:γ<1) (ha:0<aStar)
    (hclock:(2:ℝ)^γ-1≤1/aStar)
    (s:Nat→ℝ) (hs:∀k,0<s k) (hst:∀k:Nat,aStar*(k+1:ℝ)^γ*(s k-s (k+1))=s (k+1)) :
    ∀k,c (fun _=>s) (powerWeight γ) (powerDelta γ) () (k+2) <
      c (fun _=>s) (powerWeight γ) (powerDelta γ) () (k+1) := by
  intro k
  apply c_strict_by_clock (aStar:=fun _ :Unit=>aStar) (i:=()) (k:=k)
  · exact ha
  · exact Real.rpow_pos_of_pos (by positivity) _
  · exact Real.rpow_pos_of_pos (by positivity) _
  · exact hs _
  · unfold powerDelta
    exact sub_nonneg.mpr (Real.rpow_le_rpow (by positivity) (by linarith) hγ.le)
  · unfold powerDelta
    push_cast
    simpa [show (k:ℝ)+2+1=(k:ℝ)+3 by ring,show (k:ℝ)+1+1=(k:ℝ)+2 by ring,
      show (k:ℝ)+1+2=(k:ℝ)+3 by ring] using power_delta_decreasing (x:=(k:ℝ)+1) hγ hγ1 (by positivity)
  · unfold powerWeight powerDelta
    push_cast
    ring_nf
  · exact (powerDelta_le_first hγ hγ1 k).trans hclock
  · simpa [powerWeight] using hst k
end ScalarThreshold
end
end AttachmentEntropy

#print axioms AttachmentEntropy.psi_one
#print axioms AttachmentEntropy.psi_nonneg
#print axioms AttachmentEntropy.psi_strict
#print axioms AttachmentEntropy.psi_deriv
#print axioms AttachmentEntropy.psi_tangent
#print axioms AttachmentEntropy.psi_identity
#print axioms AttachmentEntropy.clock_dot
#print axioms AttachmentEntropy.clock_normalized
#print axioms AttachmentEntropy.denom_sub
#print axioms AttachmentEntropy.gradient_dissipation
#print axioms AttachmentEntropy.gradient_antitone
#print axioms AttachmentEntropy.potential_line_deriv
#print axioms AttachmentEntropy.ratio_drift
#print axioms AttachmentEntropy.coefficient_match
#print axioms AttachmentEntropy.entropy_local
#print axioms AttachmentEntropy.telescoping
#print axioms AttachmentEntropy.telescope_nonpos
#print axioms AttachmentEntropy.telescope_dissipation
#print axioms AttachmentEntropy.row_drift_bound
#print axioms AttachmentEntropy.rowLoss_nonneg
#print axioms AttachmentEntropy.rowLoss_positive
#print axioms AttachmentEntropy.entropy_hasDeriv
#print axioms AttachmentEntropy.finite_drift_dissipation
#print axioms AttachmentEntropy.finite_loss_nonneg
#print axioms AttachmentEntropy.finite_loss_strict
#print axioms AttachmentEntropy.c_strict_by_clock
#print axioms AttachmentEntropy.c_strict_by_product
#print axioms AttachmentEntropy.balanced_clock
#print axioms AttachmentEntropy.doubly_stochastic_clock
#print axioms AttachmentEntropy.chord_integer
#print axioms AttachmentEntropy.chord_three_fifths
#print axioms AttachmentEntropy.scalar_slope_factor
#print axioms AttachmentEntropy.rpow_deriv_pos
#print axioms AttachmentEntropy.scalar_product_deriv
#print axioms AttachmentEntropy.scalar_product_antitone
#print axioms AttachmentEntropy.discrete_product_threshold
#print axioms AttachmentEntropy.power_threshold_c
#print axioms AttachmentEntropy.power_delta_decreasing
#print axioms AttachmentEntropy.powerDelta_le_first
#print axioms AttachmentEntropy.power_clock_criterion
