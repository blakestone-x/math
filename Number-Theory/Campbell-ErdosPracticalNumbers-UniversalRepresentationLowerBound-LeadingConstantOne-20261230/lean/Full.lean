import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace CampbellSuffix
open Finset

def suffix (N : ℕ) (r W : ℕ → ℝ) (j : ℕ) : ℝ :=
  ∑ i ∈ range N, if j ≤ i then r i * W i else 0

def weights (u : ℕ → ℝ) (j : ℕ) : ℝ := u (j+1)-u j

theorem triangular_sum (N : ℕ) (r W u : ℕ→ℝ) :
    ∑ j ∈ range N, weights u j * suffix N r W j =
      ∑ i ∈ range N, (u (i+1)-u 0) * (r i*W i) := by
  unfold suffix
  simp_rw [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  simp_rw [mul_ite,mul_zero]
  rw [← sum_filter]
  have hfilter : (range N).filter (fun j => j ≤ i)=range (i+1) := by
    ext j
    have hi' := mem_range.mp hi
    simp only [mem_filter,mem_range]
    omega
  rw [hfilter,← sum_mul]
  unfold weights
  rw [sum_range_sub]

theorem dual_identity (N : ℕ) (r W u : ℕ→ℝ)
    (hu0 : u 0=0) (hu : ∀ i<N, u (i+1)*W i=1) :
    ∑ j ∈ range N, weights u j * suffix N r W j = ∑ i ∈ range N, r i := by
  rw [triangular_sum]
  apply sum_congr rfl
  intro i hi
  rw [hu0,sub_zero,mul_comm (r i),← mul_assoc,hu i (mem_range.mp hi),one_mul]

theorem dual_bound (N : ℕ) (r W u t : ℕ→ℝ) (E k : ℝ)
    (hu0 : u 0=0) (hu : ∀ i<N, u (i+1)*W i=1)
    (hweight : ∀ i<N, 0≤weights u i)
    (hsuffix : ∀ j<N, t j-E≤suffix N r W j)
    (hk : ∑ i∈range N, r i≤k) :
    ∑ j ∈ range N, weights u j * (t j-E)≤k := by
  calc
    _ ≤ ∑ j∈range N, weights u j * suffix N r W j :=
      sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left (hsuffix i (mem_range.mp hi)) (hweight i (mem_range.mp hi)))
    _ = ∑ i∈range N, r i := dual_identity N r W u hu0 hu
    _ ≤ k := hk

theorem summation_by_parts (N : ℕ) (u t : ℕ→ℝ) (hu : u 0=0) :
    ∑ j ∈ range (N+1), weights u j*t j =
      (∑ j ∈ range N, u (j+1)*(t j-t (j+1))) + u (N+1)*t N := by
  induction N with
  | zero => simp [weights,hu]
  | succ N ih =>
    rw [sum_range_succ,ih,sum_range_succ]
    unfold weights
    ring

theorem weighted_rhs_exact (N : ℕ) (u t : ℕ→ℝ) (E q : ℝ)
    (hu : u 0=0) (ht : ∀ j<N, t (j+1)=q*t j) :
    ∑ j ∈ range (N+1), weights u j*(t j-E) =
      (1-q)*(∑ j ∈ range N, t j*u (j+1)) + t N*u (N+1)-E*u (N+1) := by
  simp_rw [mul_sub]
  rw [sum_sub_distrib,summation_by_parts N u t hu,← sum_mul]
  have htel : ∑ j∈range (N+1), weights u j = u (N+1) := by
    unfold weights
    rw [sum_range_sub,hu,sub_zero]
  rw [htel,mul_sum]
  have hEq : (∑ j∈range N, u (j+1)*(t j-t (j+1))) =
      ∑ j∈range N,(1-q)*(t j*u (j+1)) := by
    apply sum_congr rfl
    intro j hj
    rw [ht j (mem_range.mp hj)]
    ring
  rw [hEq]
  ring

noncomputable def invPrefix (W : ℕ→ℝ) (j : ℕ) : ℝ :=
  match j with
  | 0 => 0
  | n+1 => (W n)⁻¹

theorem invPrefix_weight_nonneg (W : ℕ→ℝ) (j : ℕ)
    (hW : ∀ i≤j, 0<W i) (hmono : ∀ i<j, W (i+1)≤W i) :
    0≤weights (invPrefix W) j := by
  cases j with
  | zero => simp [weights,invPrefix,le_of_lt (hW 0 (by omega))]
  | succ j =>
    simp only [weights,invPrefix,sub_nonneg]
    exact (inv_le_inv₀ (hW j (by omega)) (hW (j+1) (by omega))).mpr (hmono j (by omega))

theorem geometric_suffix_bound (N : ℕ) (r W t : ℕ→ℝ) (E k q : ℝ)
    (hW : ∀ i≤N, 0<W i) (hmono : ∀ i<N, W (i+1)≤W i)
    (ht : ∀ j<N, t (j+1)=q*t j)
    (hsuffix : ∀ j≤N, t j-E≤suffix (N+1) r W j)
    (hk : ∑ i∈range (N+1), r i≤k) :
    (1-q)*(∑ j∈range N,t j/W j)+t N/W N-E/W N≤k := by
  let u := invPrefix W
  have hu : ∀ i<N+1, u (i+1)*W i=1 := by
    intro i hi
    simp [u,invPrefix,ne_of_gt (hW i (by omega))]
  have hw : ∀ i<N+1, 0≤weights u i := by
    intro i hi
    exact invPrefix_weight_nonneg W i (fun j hj => hW j (by omega)) (fun j hj => hmono j (by omega))
  have hb := dual_bound (N+1) r W u t E k rfl hu hw (fun j hj => hsuffix j (by omega)) hk
  rw [weighted_rhs_exact N u t E q rfl ht] at hb
  simpa [u,invPrefix,div_eq_mul_inv] using hb

theorem suffix_majorant (N : ℕ) (r W D t : ℕ→ℝ) (E : ℝ)
    (hr : ∀ i<N, 0≤r i) (hD : ∀ i<N, D i≤W i)
    (hs : ∀ j<N, t j-E≤suffix N r D j) :
    ∀ j<N, t j-E≤suffix N r W j := by
  intro j hj
  apply (hs j hj).trans
  unfold suffix
  apply sum_le_sum
  intro i hi
  by_cases hji : j ≤ i
  · simp only [if_pos hji]
    exact mul_le_mul_of_nonneg_left (hD i (mem_range.mp hi)) (hr i (mem_range.mp hi))
  · simp [hji]

theorem geometric_suffix_majorant_bound (N : ℕ) (r W D t : ℕ→ℝ) (E k q : ℝ)
    (hW : ∀ i≤N, 0<W i) (hmono : ∀ i<N, W (i+1)≤W i)
    (ht : ∀ i<N, t (i+1)=q*t i)
    (hr : ∀ i≤N, 0≤r i) (hD : ∀ i≤N, D i≤W i)
    (hs : ∀ j≤N, t j-E≤suffix (N+1) r D j)
    (hk : ∑ i∈range (N+1), r i≤k) :
    (1-q)*(∑ j∈range N,t j/W j)+t N/W N-E/W N≤k := by
  apply geometric_suffix_bound N r W t E k q hW hmono ht _ hk
  intro j hj
  exact suffix_majorant (N+1) r W D t E (fun i hi => hr i (by omega))
    (fun i hi => hD i (by omega)) (fun i hi => hs i (by omega)) j (by omega)

theorem entropy_envelope_mono (U a b : ℝ) (ha : 0<a) (hab : a≤b) (hb : b≤U) :
    a*(1+Real.log (U/a)) ≤ b*(1+Real.log (U/b)) := by
  have hb' : 0<b := ha.trans_le hab
  have hU : 0<U := hb'.trans_le hb
  have hlog := Real.log_le_sub_one_of_pos (div_pos hb' ha)
  have hmul := mul_le_mul_of_nonneg_left hlog ha.le
  have hh : a*(b/a-1)=b-a := by field_simp
  rw [hh] at hmul
  have hsplit : Real.log (U/a)=Real.log (U/b)+Real.log (b/a) := by
    rw [Real.log_div hU.ne' ha.ne',Real.log_div hU.ne' hb'.ne',Real.log_div hb'.ne' ha.ne']; ring
  have hnonneg : 0≤Real.log (U/b) := Real.log_nonneg ((le_div_iff₀ hb').mpr (by simpa using hb))
  have hmono := mul_nonneg (sub_nonneg.mpr hab) hnonneg
  rw [hsplit]
  nlinarith

theorem entropy_envelope_rounding (K M : ℕ) (R U : ℝ)
    (hK : 0<K) (hKM : K≤M) (hKR : (K:ℝ)≤R) (hMU : (M:ℝ)≤U) (hRU : R≤U) :
    (K:ℝ)*(1+Real.log ((M:ℝ)/K)) ≤ R*(1+Real.log (U/R)) := by
  have hK' : (0:ℝ)<K := by exact_mod_cast hK
  have hM' : (0:ℝ)<M := by exact_mod_cast hK.trans_le hKM
  have hh : (M:ℝ)/K≤U/K := div_le_div_of_nonneg_right hMU hK'.le
  have hl := Real.log_le_log (div_pos hM' hK') hh
  calc
    _ ≤ (K:ℝ)*(1+Real.log (U/K)) := mul_le_mul_of_nonneg_left (by linarith) hK'.le
    _ ≤ _ := entropy_envelope_mono U K R hK' hKR hRU

section Subsets
variable {A : Type*} [DecidableEq A]

def truncated (S : Finset A) (K : ℕ) : Finset (Finset A) :=
  S.powerset.filter (fun x => x.card ≤ K)

omit [DecidableEq A] in
theorem truncated_nonempty (S : Finset A) (K : ℕ) : (truncated S K).Nonempty := by
  refine ⟨∅,?_⟩
  simp [truncated]

omit [DecidableEq A] in
theorem truncated_weight_bound (S : Finset A) (K : ℕ) (z : ℝ)
    (hz : 0≤z) (hz1 : z≤1) :
    ((truncated S K).card:ℝ)*z^K ≤ (1+z)^S.card := by
  calc
    _ = ∑ _x∈truncated S K,z^K := by simp [nsmul_eq_mul]
    _ ≤ ∑ x∈truncated S K,z^x.card := by
      apply sum_le_sum
      intro x hx
      exact pow_le_pow_of_le_one hz hz1 (mem_filter.mp hx).2
    _ ≤ ∑ x∈S.powerset,z^x.card :=
      sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun x _ _ => pow_nonneg hz _)
    _ = (1+z)^S.card := by
      simpa [add_comm] using (sum_pow_mul_eq_add_pow z (1:ℝ) S)

omit [DecidableEq A] in
theorem log_truncated_bound (S : Finset A) (K : ℕ) (hK : 0<K) (hKM : K≤S.card) :
    Real.log (truncated S K).card ≤ (K:ℝ)*(1+Real.log ((S.card:ℝ)/K)) := by
  let M : ℝ := S.card
  let z : ℝ := (K:ℝ)/M
  let c : ℝ := (truncated S K).card
  have hK' : 0<(K:ℝ) := by exact_mod_cast hK
  have hM : 0<M := by dsimp [M]; exact_mod_cast hK.trans_le hKM
  have hc : 0<c := by
    dsimp [c]
    exact_mod_cast card_pos.mpr (truncated_nonempty S K)
  have hKM' : (K:ℝ)≤M := by dsimp [M]; exact_mod_cast hKM
  have hz : 0<z := div_pos hK' hM
  have hz1 : z≤1 := (div_le_one hM).mpr hKM'
  have hbound : c*z^K≤(1+z)^S.card := truncated_weight_bound S K z hz.le hz1
  have hlog := Real.log_le_log (mul_pos hc (pow_pos hz _)) hbound
  rw [Real.log_mul hc.ne' (pow_pos hz _).ne',Real.log_pow,Real.log_pow] at hlog
  have hl := Real.log_le_sub_one_of_pos (show 0<1+z by linarith)
  have hl' : Real.log (1+z)≤z := by linarith
  have hmul := mul_le_mul_of_nonneg_left hl' hM.le
  have hzM : M*z=(K:ℝ) := by dsimp [z]; field_simp
  rw [hzM] at hmul
  have hlogz : -Real.log z=Real.log (M/(K:ℝ)) := by
    dsimp [z]
    rw [Real.log_div hK'.ne' hM.ne',Real.log_div hM.ne' hK'.ne']
    ring
  change Real.log c≤(K:ℝ)*(1+Real.log (M/K))
  change Real.log c+(K:ℝ)*Real.log z≤ M*Real.log (1+z) at hlog
  rw [← hlogz]
  nlinarith

omit [DecidableEq A] in
theorem log_truncated_rounded_bound (S : Finset A) (K : ℕ) (R U : ℝ)
    (hK : 0<K) (hKM : K≤S.card) (hKR : (K:ℝ)≤R)
    (hMU : (S.card:ℝ)≤U) (hRU : R≤U) :
    Real.log (truncated S K).card ≤ R*(1+Real.log (U/R)) :=
  (log_truncated_bound S K hK hKM).trans
    (entropy_envelope_rounding K S.card R U hK hKM hKR hMU hRU)

end Subsets
theorem log_mesh_step (x η : ℝ) (hx : 0<x) (hη : 0≤η) :
    Real.log (x+η)-Real.log x≤η/x := by
  have hxp : 0<x+η := by linarith
  have h := Real.log_le_sub_one_of_pos (div_pos hxp hx)
  rw [Real.log_div hxp.ne' hx.ne'] at h
  have hh : (x+η)/x-1=η/x := by field_simp; ring
  rwa [hh] at h

theorem harmonic_mesh_log (N : ℕ) (η : ℝ) (hη : 0≤η) :
    Real.log ((4+(N:ℝ)*η)/4)≤η*∑ j∈range N, (4+(j:ℝ)*η)⁻¹ := by
  induction N with
  | zero => simp
  | succ N ih =>
    have hx : 0<4+(N:ℝ)*η := by positivity
    have hx' : 0<4+((N+1:ℕ):ℝ)*η := by positivity
    have hh := log_mesh_step (4+(N:ℝ)*η) η hx hη
    have he : 4+((N+1:ℕ):ℝ)*η=4+(N:ℝ)*η+η := by push_cast; ring
    rw [← he] at hh
    rw [Real.log_div hx.ne' (by norm_num : (4:ℝ)≠0)] at ih
    rw [Real.log_div hx'.ne' (by norm_num : (4:ℝ)≠0),sum_range_succ,mul_add]
    rw [div_eq_mul_inv] at hh
    linarith

noncomputable def meshB (L η : ℝ) (j : ℕ) : ℝ :=
  (L-(1+(j:ℝ)*η)-2*Real.log L)/(4+(j:ℝ)*η)

theorem meshB_log_lower (L η : ℝ) (N : ℕ) (hη : 0≤η)
    (hC : 0≤L-2*Real.log L+3) :
    (L-2*Real.log L+3)*Real.log ((4+(N:ℝ)*η)/4)-(N:ℝ)*η ≤
      η*∑ j∈range N,meshB L η j := by
  let C := L-2*Real.log L+3
  have hlog := harmonic_mesh_log N η hη
  have hh := mul_le_mul_of_nonneg_left hlog hC
  have he (j : ℕ) : meshB L η j=C*(4+(j:ℝ)*η)⁻¹-1 := by
    have hp : 0<4+(j:ℝ)*η := by positivity
    unfold meshB C
    rw [← div_eq_mul_inv]
    field_simp
    ring
  simp_rw [he]
  rw [sum_sub_distrib,← mul_sum]
  simp only [sum_const,card_range,nsmul_eq_mul,mul_one]
  change C*Real.log ((4+(N:ℝ)*η)/4)-(N:ℝ)*η≤_
  change C*Real.log ((4+(N:ℝ)*η)/4)≤C*(η*∑ j∈range N, (4+(j:ℝ)*η)⁻¹) at hh
  nlinarith

noncomputable def scaleT (X η : ℝ) (j : ℕ) : ℝ :=
  X*Real.exp (-(1+(j:ℝ)*η))

noncomputable def scaleW (X L η : ℝ) (j : ℕ) : ℝ :=
  scaleT X η j*(4+(j:ℝ)*η)/(L-(1+(j:ℝ)*η)-2*Real.log L)

theorem scaleT_ratio (X η : ℝ) (j : ℕ) :
    scaleT X η (j+1)=Real.exp (-η)*scaleT X η j := by
  unfold scaleT
  have he : -(1+((j+1:ℕ):ℝ)*η)=(-η)+(-(1+(j:ℝ)*η)) := by push_cast; ring
  rw [he,Real.exp_add]
  ring

theorem scaleW_positive (X L η : ℝ) (j : ℕ) (hX : 0<X)
    (hη : 0≤η) (hA : 0<L-(1+(j:ℝ)*η)-2*Real.log L) : 0<scaleW X L η j := by
  unfold scaleW scaleT
  positivity

theorem scaleB_eq (X L η : ℝ) (j : ℕ) (hX : 0<X) (hη : 0≤η)
    (hA : 0<L-(1+(j:ℝ)*η)-2*Real.log L) :
    scaleT X η j / scaleW X L η j=meshB L η j := by
  have hT : 0<scaleT X η j := by unfold scaleT; positivity
  have hp : 0<4+(j:ℝ)*η := by positivity
  unfold scaleW meshB
  field_simp

theorem scaleW_step_noninc (X L η : ℝ) (j : ℕ) (hX : 0<X) (hη : 0≤η)
    (hA : 4≤L-(1+((j+1:ℕ):ℝ)*η)-2*Real.log L) :
    scaleW X L η (j+1)≤scaleW X L η j := by
  let P : ℝ := 4+(j:ℝ)*η
  let Q : ℝ := L-(1+((j+1:ℕ):ℝ)*η)-2*Real.log L
  have hP : 4≤P := by
    dsimp [P]
    have hh : 0≤(j:ℝ)*η := by positivity
    linarith
  have hQ : 4≤Q := hA
  have hp : 0<P := by linarith
  have hq : 0<Q := by linarith
  have hq' : 0<Q+η := by linarith
  have hT : 0<scaleT X η j := by unfold scaleT; positivity
  have hp' : 4+((j+1:ℕ):ℝ)*η=P+η := by dsimp [P]; push_cast; ring
  have hq'' : L-(1+(j:ℝ)*η)-2*Real.log L=Q+η := by dsimp [Q]; push_cast; ring
  have h1 := Real.add_one_le_exp (η/P)
  have h2 := Real.add_one_le_exp (η/Q)
  have hm := mul_le_mul h1 h2 (by positivity : 0≤η/Q+1) (Real.exp_pos _).le
  have hsum : η/P+η/Q≤η := by
    have h4p : η/P≤η/4 := div_le_div_of_nonneg_left hη (by norm_num) hP
    have h4q : η/Q≤η/4 := div_le_div_of_nonneg_left hη (by norm_num) hQ
    linarith
  rw [← Real.exp_add] at hm
  have he := hm.trans (Real.exp_le_exp.mpr hsum)
  have he' : (η+P)*(η+Q) ≤ Real.exp η * P*Q := by
    have hpq := mul_le_mul_of_nonneg_right he (mul_nonneg hp.le hq.le)
    calc
      _ = (η/P+1)*(η/Q+1)*(P*Q) := by field_simp
      _ ≤ _ := by simpa only [mul_assoc] using hpq
  unfold scaleW
  rw [scaleT_ratio,hp',hq'']
  rw [div_le_div_iff₀ hq hq']
  rw [Real.exp_neg]
  have hExp := Real.exp_pos η
  apply (mul_le_mul_iff_of_pos_left hExp).mp
  calc
    Real.exp η * ((Real.exp η)⁻¹ * scaleT X η j * (P+η) * (Q+η)) =
        scaleT X η j * ((η+P)*(η+Q)) := by field_simp; ring
    _ ≤ scaleT X η j * (Real.exp η*P*Q) := mul_le_mul_of_nonneg_left he' hT.le
    _ = _ := by ring

theorem exact_source_mesh_lower (X L η : ℝ) (N : ℕ) (r D : ℕ→ℝ) (E k : ℝ)
    (hX : 0<X) (hη : 0<η) (hC : 0≤L-2*Real.log L+3)
    (hA : ∀ i≤N, 4≤L-(1+(i:ℝ)*η)-2*Real.log L)
    (hr : ∀ i≤N, 0≤r i) (hD : ∀ i≤N, D i≤scaleW X L η i)
    (hs : ∀ j≤N, scaleT X η j-E≤suffix (N+1) r D j)
    (hk : ∑ i∈range (N+1), r i≤k) :
    ((1-Real.exp (-η))/η)*
      ((L-2*Real.log L+3)*Real.log ((4+(N:ℝ)*η)/4)-(N:ℝ)*η) +
      meshB L η N-E/scaleW X L η N≤k := by
  have hW : ∀ i≤N, 0<scaleW X L η i := fun i hi =>
    scaleW_positive X L η i hX hη.le (by have ht := hA i hi; linarith)
  have hmono : ∀ i<N, scaleW X L η (i+1)≤scaleW X L η i := fun i hi =>
    scaleW_step_noninc X L η i hX hη.le (hA (i+1) (by omega))
  have hb := geometric_suffix_majorant_bound N r (scaleW X L η) D (scaleT X η) E k
    (Real.exp (-η)) hW hmono (fun j _ => scaleT_ratio X η j) hr hD hs hk
  have he (i : ℕ) (hi : i≤N) : scaleT X η i/scaleW X L η i=meshB L η i :=
    scaleB_eq X L η i hX hη.le (by have hh := hA i hi; linarith)
  have hsum : (∑ j∈range N,scaleT X η j/scaleW X L η j) = ∑ j∈range N, meshB L η j :=
    sum_congr rfl (fun i hi => he i (by have hh := mem_range.mp hi; omega))
  rw [hsum,he N le_rfl] at hb
  have hnonneg : 0≤(1-Real.exp (-η))/η := by
    apply div_nonneg _ hη.le
    rw [sub_nonneg,← Real.exp_zero]
    exact Real.exp_le_exp.mpr (by linarith)
  have hm := mul_le_mul_of_nonneg_left (meshB_log_lower L η N hη.le hC) hnonneg
  have hcancel : ((1-Real.exp (-η))/η)*(η*∑ j∈range N,meshB L η j)=
      (1-Real.exp (-η))*(∑ j∈range N,meshB L η j) := by field_simp
  rw [hcancel] at hm
  linarith

end CampbellSuffix

#print axioms CampbellSuffix.triangular_sum
#print axioms CampbellSuffix.dual_identity
#print axioms CampbellSuffix.dual_bound
#print axioms CampbellSuffix.summation_by_parts
#print axioms CampbellSuffix.weighted_rhs_exact
#print axioms CampbellSuffix.invPrefix_weight_nonneg
#print axioms CampbellSuffix.geometric_suffix_bound
#print axioms CampbellSuffix.suffix_majorant
#print axioms CampbellSuffix.geometric_suffix_majorant_bound
#print axioms CampbellSuffix.entropy_envelope_mono
#print axioms CampbellSuffix.entropy_envelope_rounding
#print axioms CampbellSuffix.truncated_nonempty
#print axioms CampbellSuffix.truncated_weight_bound
#print axioms CampbellSuffix.log_truncated_bound
#print axioms CampbellSuffix.log_truncated_rounded_bound
#print axioms CampbellSuffix.log_mesh_step
#print axioms CampbellSuffix.harmonic_mesh_log
#print axioms CampbellSuffix.meshB_log_lower
#print axioms CampbellSuffix.scaleT_ratio
#print axioms CampbellSuffix.scaleW_positive
#print axioms CampbellSuffix.scaleB_eq
#print axioms CampbellSuffix.scaleW_step_noninc
#print axioms CampbellSuffix.exact_source_mesh_lower
