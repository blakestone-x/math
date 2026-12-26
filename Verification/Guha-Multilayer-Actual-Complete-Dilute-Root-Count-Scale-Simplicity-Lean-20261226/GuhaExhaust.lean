import GuhaDilute
import Mathlib.Topology.Sequences
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
open scoped BigOperators
open Filter Topology
namespace GuhaDilute
noncomputable section
set_option maxHeartbeats 4000000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
def bval (M : ℕ) (C q : ℝ) (i : Fin M) : ℝ :=
  C*q^(i.val+1)*(1-q)^(M-i.val-1)

def wt (b : ℝ) : ℝ := b/(1+b)
def weights (M : ℕ) (C q : ℝ) : Fin M→ℝ := fun i => wt (bval M C q i)

def Weighted (M : ℕ) (a : Fin M→ℝ) : Matrix (Fin M) (Fin M) ℝ :=
  fun i j => (1-a j)*(if i=j then 1 else 0)-a j*Nreal M i j
def Wdet (M : ℕ) (a : Fin M→ℝ) : ℝ := (Weighted M a).det

theorem bval_pos (M : ℕ) {C q : ℝ} (hC : 0<C) (hq : 0<q) (hq' : q<1) (i : Fin M) :
    0<bval M C q i := by
  unfold bval
  exact mul_pos (mul_pos hC (pow_pos hq _)) (pow_pos (sub_pos.mpr hq') _)

theorem wt_range {b : ℝ} (hb : 0≤b) : 0≤wt b ∧ wt b<1 := by
  unfold wt
  have h : 0<1+b := by linarith
  exact ⟨div_nonneg hb h.le,(div_lt_iff₀ h).mpr (by linarith)⟩

theorem weighted_identity (M : ℕ) {C q : ℝ} (hC : 0<C) (hq : 0<q) (hq' : q<1) :
    Wdet M (weights M C q) =
      (∏ j : Fin M,1/(1+bval M C q j))*Actual M C q := by
  unfold Wdet Actual
  rw [← Matrix.det_mul_row]
  congr 1
  ext i j
  have h := (bval_pos M hC hq hq' j)
  have hn : 1+bval M C q j≠0 := by linarith
  simp only [Weighted,weights,wt,Matrix.of_apply]
  unfold bval at hn ⊢
  field_simp
  ring

theorem weighted_continuous (M : ℕ) : Continuous (Wdet M) := by
  unfold Wdet
  apply Continuous.matrix_det
  apply continuous_matrix
  intro i j
  unfold Weighted
  fun_prop

theorem weighted_all_one (M : ℕ) : Wdet M (fun _ => 1)= (Prefix M M 1).det := by
  unfold Wdet
  congr 1
  ext i j
  simp [Weighted,Prefix,j.isLt]

theorem prefix_det_nonzero (M n : ℕ) (hn : n≤M) : (Prefix M n 1).det≠0 := by
  rw [prefix_det M n hn]
  unfold coeffProd
  simp

theorem prefix_ratio (M : ℕ) (j : Fin M) :
    (Prefix M (j.val+1) 1).det = (Prefix M j.val 1).det*(-1:ℝ)^j.val*(-1) := by
  rw [prefix_det M _ (by omega),prefix_det M _ (by omega),coeffProd_succ]
  change coeffProd j.val 1*(-1^(j.val+1):ℝ)*(-1:ℝ)^jChoose (j.val+1) = _
  rw [jChoose_succ,pow_add]
  simp
  unfold jChoose
  ring

theorem weighted_pivot (M : ℕ) (a : Fin M→ℝ) (j : Fin M)
    (hbefore : ∀ i<j,a i=1) (hafter : ∀ i>j,a i=0) :
    Wdet M a=(1-a j)*(Prefix M j.val 1).det+a j*(Prefix M (j.val+1) 1).det := by
  classical
  let A := Prefix M j.val 1
  let u : Fin M→ℝ := fun i => if i=j then 1 else 0
  let v : Fin M→ℝ := fun i => -(Nreal M i j)
  have h1 : Weighted M a=Matrix.updateCol A j ((1-a j) • u+a j • v) := by
    ext i s
    by_cases h : s=j
    · subst s
      simp [Weighted,Matrix.updateCol_self,u,v,Pi.add_apply,Pi.smul_apply,smul_eq_mul,sub_eq_add_neg]
    · rw [Matrix.updateCol_ne h]
      rcases lt_or_gt_of_ne h with hh|hh
      · simp [Weighted,hbefore _ hh,Prefix,A,hh]
      · simp [Weighted,hafter _ hh,Prefix,A,not_lt_of_ge hh.le]
  have h2 : Matrix.updateCol A j u=A := by
    ext i s
    by_cases h : s=j
    · subst s
      simp [u,A,Prefix]
    · rw [Matrix.updateCol_ne h]
  have h3 : Matrix.updateCol A j v=Prefix M (j.val+1) 1 := by
    ext i s
    by_cases h : s=j
    · subst s
      simp [v,Prefix]
    · rw [Matrix.updateCol_ne h]
      have hiff : s.val<j.val+1 ↔ s.val<j.val := by
        have hne : s.val≠j.val := fun he => h (Fin.ext he)
        omega
      simp [A,Prefix,hiff]
  unfold Wdet
  rw [h1,Matrix.det_updateCol_add,Matrix.det_updateCol_smul,Matrix.det_updateCol_smul,h2,h3]

/-- Every normalized degenerate limit satisfying the prefix separation
condition has exactly one mixed column, at an odd layer and weight 1/2. -/
theorem weighted_kernel_classification (M : ℕ) (a : Fin M→ℝ)
    (ha : ∀ i,0≤a i ∧ a i≤1) (hc : ∀ i j,i<j→a j*(1-a i)=0)
    (hz : Wdet M a=0) :
    ∃ j : Fin M,Even j.val ∧ a j=1/2 ∧ (∀ i<j,a i=1) ∧ ∀ i>j,a i=0 := by
  classical
  have hn : ∃ j,a j≠1 := by
    by_contra! hh
    have he : a=fun _ => 1 := funext hh
    rw [he,weighted_all_one] at hz
    exact prefix_det_nonzero M M le_rfl hz
  let T : Finset (Fin M) := Finset.univ.filter (fun j => a j≠1)
  have hT : T.Nonempty := by obtain ⟨j,hj⟩ := hn; exact ⟨j,by simp [T,hj]⟩
  let j := T.min' hT
  have hj : a j≠1 := (Finset.mem_filter.mp (Finset.min'_mem T hT)).2
  have hbefore : ∀ i<j,a i=1 := by
    intro i hi
    by_contra! h
    have hm : i∈T := by simp [T,h]
    exact (not_lt_of_ge (Finset.min'_le T _ hm)) hi
  have hafter : ∀ i>j,a i=0 := by
    intro i hi
    exact (mul_eq_zero.mp (hc j i hi)).resolve_right (sub_ne_zero.mpr hj.symm)
  rw [weighted_pivot M a j hbefore hafter,prefix_ratio] at hz
  have hp := prefix_det_nonzero M j.val (by omega)
  have he : (Prefix M j.val 1).det*((1-a j)-a j*(-1:ℝ)^j.val)=0 := by linarith
  have hh := (mul_eq_zero.mp he).resolve_left hp
  rcases Nat.even_or_odd j.val with h|h
  · rw [h.neg_one_pow] at hh
    exact ⟨j,h,by linarith,hbefore,hafter⟩
  · rw [h.neg_one_pow] at hh
    linarith

theorem bval_ratio (M : ℕ) {C q : ℝ} (hq' : q<1) {i j : Fin M} (hij : i<j) :
    bval M C q j=bval M C q i*(q/(1-q))^(j.val-i.val) := by
  have he1 : i.val+1+(j.val-i.val)=j.val+1 := by omega
  have he2 : M-j.val-1+(j.val-i.val)=M-i.val-1 := by
    have hM := j.isLt
    have hi := i.isLt
    omega
  unfold bval
  rw [← he1,pow_add,← he2,pow_add,div_pow]
  have hn : (1-q)≠0 := sub_ne_zero.mpr (Ne.symm hq'.ne)
  field_simp
  rw [pow_add]
  ring

theorem cross_weight (M : ℕ) {C q : ℝ} (hC : 0<C) (hq : 0<q) (hq' : q<1)
    {i j : Fin M} (hij : i<j) :
    weights M C q j*(1-weights M C q i) =
      (q/(1-q))^(j.val-i.val)*weights M C q i*(1-weights M C q j) := by
  have hbi := bval_pos M hC hq hq' i
  have hbj := bval_pos M hC hq hq' j
  have he := bval_ratio M (C:=C) hq' hij
  have hni : 1+bval M C q i≠0 := by linarith
  have hnj : 1+bval M C q j≠0 := by linarith
  unfold weights wt
  field_simp
  rw [he]
  ring

theorem wt_inverse {b : ℝ} (hb : 0≤b) : wt b/(1-wt b)=b := by
  have h : 1+b≠0 := by linarith
  unfold wt
  field_simp
  ring

theorem scale_pow_eq (M : ℕ) {C q : ℝ} (hC : 0<C) (hq' : q<1) (j : Fin M) :
    (q/scale j C)^(j.val+1)=bval M C q j/(1-q)^(M-j.val-1) := by
  have ht := scale_pos j hC
  have he := scale_inverse j hC
  rw [div_pow,div_eq_mul_inv,← one_div (scale j C ^ (j.val+1)),he]
  unfold bval
  have hn : 1-q≠0 := sub_ne_zero.mpr (Ne.symm hq'.ne)
  field_simp

/-- Every sequence of positive near-zero determinant roots has a subsequence
asymptotic to an odd scale. The compact normalization compactifies divergent
column scales on [0,1], without extended-real arithmetic. -/
theorem dilute_subsequence_scale (M : ℕ) (C q : ℕ→ℝ)
    (hC : ∀ n,0<C n) (hq : ∀ n,0<q n ∧ q n<1)
    (hz : ∀ n,Actual M (C n) (q n)=0) (hqt : Tendsto q atTop (𝓝 0)) :
    ∃ j : Fin M,Even j.val ∧ ∃ φ : ℕ→ℕ,StrictMono φ ∧
      Tendsto (fun n => q (φ n)/scale j (C (φ n))) atTop (𝓝 1) := by
  let w : ℕ→(Fin M→ℝ) := fun n => weights M (C n) (q n)
  let K : Set (Fin M→ℝ) := Set.pi Set.univ (fun _ => Set.Icc 0 1)
  have hK : IsCompact K := isCompact_univ_pi (fun _ => isCompact_Icc)
  have hw : ∀ n,w n∈K := by
    intro n i _
    have hh := wt_range (bval_pos M (hC n) (hq n).1 (hq n).2 i).le
    exact ⟨hh.1,hh.2.le⟩
  obtain ⟨a,ha,φ,hφ,ht⟩ := hK.tendsto_subseq hw
  have hφq := hqt.comp hφ.tendsto_atTop
  have hone : Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1) := tendsto_const_nhds
  have hwa : ∀ i : Fin M,Tendsto (fun n => w (φ n) i) atTop (𝓝 (a i)) :=
    fun i => (continuous_apply i).continuousAt.tendsto.comp ht
  have hzero : Wdet M a=0 := by
    have hT := (weighted_continuous M).continuousAt.tendsto.comp ht
    have he : (Wdet M ∘ w ∘ φ)=fun _ : ℕ => (0:ℝ) := by
      funext n
      change Wdet M (weights M (C (φ n)) (q (φ n)))=0
      rw [weighted_identity M (hC _) (hq _).1 (hq _).2,hz,mul_zero]
    rw [he] at hT
    exact tendsto_nhds_unique hT tendsto_const_nhds
  have hc : ∀ i j : Fin M,i<j→a j*(1-a i)=0 := by
    intro i j hij
    have hr : Tendsto (fun n => (q (φ n)/(1-q (φ n)))^(j.val-i.val)) atTop (𝓝 0) := by
      have hd : Tendsto (fun n => q (φ n)/(1-q (φ n))) atTop (𝓝 (0:ℝ)) := by
        simpa using hφq.div (hone.sub hφq) (by norm_num : (1:ℝ)-0≠0)
      simpa [zero_pow (Nat.sub_ne_zero_of_lt hij)] using hd.pow (j.val-i.val)
    have hT1 := (hwa j).mul (hone.sub (hwa i))
    have hT2 := (hr.mul (hwa i)).mul (hone.sub (hwa j))
    have he : (fun n => w (φ n) j*(1-w (φ n) i)) =
      fun n => (q (φ n)/(1-q (φ n)))^(j.val-i.val)*w (φ n) i*(1-w (φ n) j) := by
      funext n
      exact cross_weight M (hC _) (hq _).1 (hq _).2 hij
    rw [he] at hT1
    simpa using tendsto_nhds_unique hT1 hT2
  obtain ⟨j,hj,haj,_,_⟩ := weighted_kernel_classification M a
    (fun i => ha i (Set.mem_univ i)) hc hzero
  refine ⟨j,hj,φ,hφ,?_⟩
  have hbT : Tendsto (fun n => bval M (C (φ n)) (q (φ n)) j) atTop (𝓝 1) := by
    have ht' := (hwa j).div (hone.sub (hwa j)) (by rw [haj]; norm_num)
    have he : (fun n => w (φ n) j/(1-w (φ n) j)) =
        fun n => bval M (C (φ n)) (q (φ n)) j := by
      funext n
      exact wt_inverse (bval_pos M (hC _) (hq _).1 (hq _).2 j).le
    change Tendsto (fun n => w (φ n) j/(1-w (φ n) j)) atTop (𝓝 (a j/(1-a j))) at ht'
    rw [he,haj] at ht'
    norm_num at ht'
    exact ht'
  have hpow : Tendsto (fun n => (q (φ n)/scale j (C (φ n)))^(j.val+1)) atTop (𝓝 1) := by
    simp_rw [scale_pow_eq M (hC _) (hq _).2]
    have h := hbT.div ((hone.sub hφq).pow (M-j.val-1)) (by norm_num)
    simpa using h
  have hroot := Filter.Tendsto.rpow_const (p:=(j.val+1:ℝ)⁻¹) hpow (Or.inl one_ne_zero)
  have he : (fun n => ((q (φ n)/scale j (C (φ n)))^(j.val+1)) ^ ((j.val+1:ℝ)⁻¹)) =
    fun n => q (φ n)/scale j (C (φ n)) := by
    funext n
    simpa [Nat.cast_succ] using Real.pow_rpow_inv_natCast (div_nonneg (hq (φ n)).1.le (scale_pos j (hC (φ n))).le) (Nat.succ_ne_zero j.val)
  rw [he] at hroot
  simpa using hroot

theorem wt_tendsto_atTop : Tendsto wt atTop (𝓝 1) := by
  have ha : Tendsto (fun x : ℝ => 1+x) atTop atTop := tendsto_atTop_add_const_left _ _ tendsto_id
  have hb : Tendsto (fun x : ℝ => 1/(1+x)) atTop (𝓝 0) := by simpa [one_div] using ha.inv_tendsto_atTop
  have hc : Tendsto (fun x : ℝ => 1-1/(1+x)) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x:=(1:ℝ))).sub hb
  apply hc.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
  unfold wt
  have hn : 1+x≠0 := by linarith
  field_simp
  ring

theorem interior_sequence_impossible (M : ℕ) (C q : ℕ→ℝ) (ℓ : ℝ)
    (hC : ∀ n,0<C n) (hq : ∀ n,0<q n ∧ q n<1)
    (hz : ∀ n,Actual M (C n) (q n)=0)
    (hCt : Tendsto C atTop atTop) (hqt : Tendsto q atTop (𝓝 ℓ))
    (hℓ : 0<ℓ) (hℓ' : ℓ<1) : False := by
  have hone : Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1) := tendsto_const_nhds
  have hwt : Tendsto (fun n => weights M (C n) (q n)) atTop (𝓝 (fun _ => 1)) := by
    apply tendsto_pi_nhds.mpr
    intro j
    have hh := (hqt.pow (j.val+1)).mul ((hone.sub hqt).pow (M-j.val-1))
    have hp : 0<ℓ^(j.val+1)*(1-ℓ)^(M-j.val-1) := mul_pos (pow_pos hℓ _) (pow_pos (sub_pos.mpr hℓ') _)
    have hb := hCt.atTop_mul_pos hp hh
    have hb' : Tendsto (fun n => bval M (C n) (q n) j) atTop atTop := by
      simpa [bval,mul_assoc] using hb
    exact wt_tendsto_atTop.comp hb'
  have ht := (weighted_continuous M).continuousAt.tendsto.comp hwt
  have he : Wdet M ∘ (fun n => weights M (C n) (q n))=fun _ : ℕ => (0:ℝ) := by
    funext n
    change Wdet M (weights M (C n) (q n))=0
    rw [weighted_identity M (hC _) (hq _).1 (hq _).2,hz,mul_zero]
  rw [he] at ht
  have hzero := tendsto_nhds_unique ht tendsto_const_nhds
  rw [weighted_all_one] at hzero
  exact prefix_det_nonzero M M le_rfl hzero

theorem eventual_no_interior (M : ℕ) (a b : ℝ) (ha : 0<a) (hb : b<1) :
    ∀ᶠ C : ℝ in atTop,∀ q∈Set.Icc a b,Actual M C q≠0 := by
  by_contra hn
  have hf : ∃ᶠ C : ℝ in atTop,¬∀ q∈Set.Icc a b,Actual M C q≠0 := by simpa [Filter.Frequently] using hn
  rw [frequently_atTop] at hf
  have he : ∀ n : ℕ,∃ C : ℝ,(n+1:ℝ)≤C ∧ ∃ q∈Set.Icc a b,Actual M C q=0 := by
    intro n
    obtain ⟨C,hC,hn⟩ := hf (n+1)
    push Not at hn
    exact ⟨C,hC,hn⟩
  choose C hC q hq hz using he
  have hCt : Tendsto C atTop atTop := by
    apply tendsto_atTop_mono (f:=fun n : ℕ => (n:ℝ)) _ tendsto_natCast_atTop_atTop
    intro n
    linarith [hC n]
  obtain ⟨ℓ,hℓ,φ,hφ,ht⟩ := (isCompact_Icc (a:=a) (b:=b)).tendsto_subseq hq
  exact interior_sequence_impossible M (C ∘ φ) (q ∘ φ) ℓ
    (fun n => by change 0<C (φ n); linarith [hC (φ n),Nat.cast_nonneg (α:=ℝ) (φ n)])
    (fun n => ⟨ha.trans_le (hq _).1,(hq _).2.trans_lt hb⟩) (fun n => hz _)
    (hCt.comp hφ.tendsto_atTop) ht (ha.trans_le hℓ.1) (hℓ.2.trans_lt hb)

theorem eventual_dilute_coverage (M : ℕ) (ρ : ℝ) (hρ : ρ<1)
    (ε : Fin M→ℝ) (hε : ∀ j,0<ε j) :
    ∀ᶠ C : ℝ in atTop,∀ q : ℝ,0<q→q≤ρ→Actual M C q=0→
      ∃ j : Fin M,Even j.val ∧ |q/scale j C-1|<ε j := by
  by_contra hn
  have hf : ∃ᶠ C : ℝ in atTop,¬∀ q : ℝ,0<q→q≤ρ→Actual M C q=0→
      ∃ j : Fin M,Even j.val ∧ |q/scale j C-1|<ε j := by simpa [Filter.Frequently] using hn
  rw [frequently_atTop] at hf
  have he : ∀ n : ℕ,∃ C : ℝ,(n+1:ℝ)≤C ∧ ∃ q : ℝ,0<q ∧ q≤ρ ∧
      Actual M C q=0 ∧ ∀ j : Fin M,Even j.val→ε j≤|q/scale j C-1| := by
    intro n
    obtain ⟨C,hC,hn⟩ := hf (n+1)
    push Not at hn
    exact ⟨C,hC,hn⟩
  choose C hC q hq hqρ hz hbad using he
  have hCt : Tendsto C atTop atTop := by
    apply tendsto_atTop_mono (f:=fun n : ℕ => (n:ℝ)) _ tendsto_natCast_atTop_atTop
    intro n
    linarith [hC n]
  have hqt : Tendsto q atTop (𝓝 0) := by
    apply tendsto_order.mpr
    constructor
    · intro l hl
      exact Eventually.of_forall (fun n => hl.trans (hq n))
    · intro u hu
      have hh := hCt.eventually (eventual_no_interior M u ρ hu hρ)
      filter_upwards [hh] with n hn
      by_contra! hge
      exact hn (q n) ⟨hge,hqρ n⟩ (hz n)
  obtain ⟨j,hj,φ,hφ,ht⟩ := dilute_subsequence_scale M C q
    (fun n => by linarith [hC n,Nat.cast_nonneg (α:=ℝ) n])
    (fun n => ⟨hq n,(hqρ n).trans_lt hρ⟩) hz hqt
  have hconv : ∀ᶠ n : ℕ in atTop, |q (φ n)/scale j (C (φ n))-1|<ε j := by
    have hh := ht.eventually (Metric.ball_mem_nhds (1:ℝ) (hε j))
    simpa [Metric.mem_ball,Real.dist_eq] using hh
  obtain ⟨n,hn⟩ := hconv.exists
  exact (not_lt_of_ge (hbad (φ n) j hj)) hn

theorem oddIndex_surj {M : ℕ} (j : Fin M) (hj : Even j.val) :
    ∃ i : Fin ((M+1)/2),oddIndex M i=j := by
  obtain ⟨k,hk⟩ := hj
  have hM := j.isLt
  exact ⟨⟨k,by omega⟩,Fin.ext (by change 2*k=j.val; omega)⟩

def RootNeighborhood {M : ℕ} (j : Fin M) (ρ η C : ℝ) (q : ℝ) : Prop :=
  0<q ∧ q≤ρ ∧ Actual M C q=0 ∧ deriv (Actual M C) q≠0 ∧
  |q/scale j C-1|≤η ∧
  ∀ r : ℝ,Actual M C r=0 → |r/scale j C-1| ≤ η → r=q

theorem eventual_unique_neighborhood {M : ℕ} (j : Fin M) (hj : Even j.val)
    (ρ : ℝ) (hρ : 0<ρ) (tol : ℝ) (htol : 0<tol) :
    ∃ η,0<η ∧ η≤1/2 ∧ η<tol ∧ ∀ᶠ C : ℝ in atTop,∃ q,RootNeighborhood j ρ η C q := by
  obtain ⟨η₀,hη₀,hη1,ε₀,hε₀,hex⟩ := odd_local_unique_simple M j hj
  let η := min η₀ (min (1/2) (tol/2))
  have hη : 0<η := lt_min hη₀ (lt_min (by norm_num) (by linarith))
  have hηhalf : η≤1/2 := (min_le_right _ _).trans (min_le_left _ _)
  have hηtol : η<tol := ((min_le_right _ _ : η≤min (1/2) (tol/2)).trans (min_le_right _ _)).trans_lt (by linarith)
  have hηle : η≤η₀ := min_le_left _ _
  obtain ⟨δ,hδ,hsmall⟩ := odd_layer_scale_exists M j hj (1-η) (1+η)
    (by linarith) (by linarith) (by linarith)
  refine ⟨η,hη,hηhalf,hηtol,?_⟩
  have hst := scale_tendsto j
  have h1 : ∀ᶠ C : ℝ in atTop,scale j C<ε₀ := hst.eventually (Iio_mem_nhds hε₀)
  have h2 : ∀ᶠ C : ℝ in atTop,scale j C<δ := hst.eventually (Iio_mem_nhds hδ)
  have h3 : ∀ᶠ C : ℝ in atTop,scale j C<ρ/2 := hst.eventually (Iio_mem_nhds (by linarith))
  filter_upwards [h1,h2,h3,eventually_gt_atTop (0:ℝ)] with C hC1 hC2 hC3 hC
  let t := scale j C
  have ht : 0<t := scale_pos j hC
  have htC : 1/t^(j.val+1)=C := scale_inverse j hC
  obtain ⟨x₀,hx₀,hz₀,hpos₀,hlt₀,hs₀,huniq⟩ := hex t ht hC1
  obtain ⟨x,hx,hpos,hlt,hz⟩ := hsmall t ht hC2
  have hxlarge : x∈Set.Icc (1-η₀) (1+η₀) := ⟨by linarith [hx.1,hηle],by linarith [hx.2,hηle]⟩
  have he : x=x₀ := huniq x hxlarge hz
  have hxρ : x*t≤ρ := by
    have hx2 : x≤2 := by linarith [hx.2]
    exact (mul_le_mul_of_nonneg_right hx2 ht.le).trans (by change 2*t≤ρ; linarith)
  have hzC : Actual M C (x*t)=0 := htC ▸ hz
  have hdC : deriv (Actual M C) (x*t)≠0 := by rw [he,← htC]; exact hs₀
  refine ⟨x*t,hpos,hxρ,hzC,hdC,?_,?_⟩
  · change |x*t/t-1|≤η
    rw [mul_div_cancel_right₀ x ht.ne']
    exact abs_le.mpr ⟨by linarith [hx.1],by linarith [hx.2]⟩
  · intro r hr hrη
    let y := r/t
    have hyabs : |y-1|≤η := hrη
    have hy := abs_le.mp hyabs
    have hylarge : y∈Set.Icc (1-η₀) (1+η₀) := ⟨by linarith,by linarith⟩
    have hyr : y*t=r := div_mul_cancel₀ _ ht.ne'
    have hyz : Actual M (1/t^(j.val+1)) (y*t)=0 := by rw [htC,hyr]; exact hr
    have hey := huniq y hylarge hyz
    rw [← hyr,hey,he]

theorem neighborhoods_all (M : ℕ) (ρ : ℝ) (hρ : 0<ρ) (tol : ℝ) (htol : 0<tol) :
    ∃ η : Fin M→ℝ,(∀ j,0<η j ∧ η j≤1/2 ∧ η j<tol) ∧
      ∀ᶠ C : ℝ in atTop,∀ j : Fin M,Even j.val→∃ q,RootNeighborhood j ρ (η j) C q := by
  classical
  have he : ∀ j : Fin M,∃ η,0<η ∧ η≤1/2 ∧ η<tol ∧
      ∀ᶠ C : ℝ in atTop,Even j.val→∃ q,RootNeighborhood j ρ η C q := by
    intro j
    by_cases hj : Even j.val
    · obtain ⟨η,hη,hη',hη'',hh⟩ := eventual_unique_neighborhood j hj ρ hρ tol htol
      exact ⟨η,hη,hη',hη'',hh.mono (fun _ h _ => h)⟩
    · exact ⟨min (1/2) (tol/2),lt_min (by norm_num) (by linarith),min_le_left _ _,(min_le_right _ _).trans_lt (by linarith),by simp [hj]⟩
  choose η hη hη' hη'' hh using he
  exact ⟨η,fun j => ⟨hη j,hη' j,hη'' j⟩,Filter.eventually_all.mpr hh⟩

/-- Exact all-dilute-root count, simplicity and exhaustion on every fixed
proper upper cutoff rho, for all sufficiently large common C. -/
theorem exact_dilute_root_count_with_scale (M : ℕ) (ρ : ℝ) (hρ : 0<ρ) (hρ' : ρ<1)
    (tol : ℝ) (htol : 0<tol) :
    ∀ᶠ C : ℝ in atTop,∃ q : Fin ((M+1)/2)→ℝ,Function.Injective q ∧
      (∀ i,0<q i ∧ q i≤ρ ∧ Actual M C (q i)=0 ∧ deriv (Actual M C) (q i)≠0 ∧
        |q i/scale (oddIndex M i) C-1|<tol) ∧
      ∀ r : ℝ,(0<r ∧ r≤ρ ∧ Actual M C r=0) ↔ ∃ i,r=q i := by
  classical
  obtain ⟨η,hη,hroot⟩ := neighborhoods_all M ρ hρ tol htol
  have hcov := eventual_dilute_coverage M ρ hρ' η (fun j => (hη j).1)
  have hsep : ∀ᶠ C : ℝ in atTop,∀ i j : Fin ((M+1)/2),i<j→
      (3/2:ℝ)*scale (oddIndex M i) C<(1/2:ℝ)*scale (oddIndex M j) C := by
    apply Filter.eventually_all.mpr
    intro i
    apply Filter.eventually_all.mpr
    intro j
    by_cases h : i<j
    · exact (eventually_separated _ _ (oddIndex_strict M h)).mono (fun _ hh _ => hh)
    · simp [h]
  filter_upwards [hroot,hcov,hsep,eventually_gt_atTop (0:ℝ)] with C hr hc hs hC
  have hw : ∀ i : Fin ((M+1)/2),∃ q,RootNeighborhood (oddIndex M i) ρ (η (oddIndex M i)) C q :=
    fun i => hr (oddIndex M i) (oddIndex_even M i)
  choose q hq using hw
  simp only [RootNeighborhood] at hq
  have hbnd : ∀ i : Fin ((M+1)/2),
      (1/2:ℝ)*scale (oddIndex M i) C≤q i ∧ q i≤(3/2:ℝ)*scale (oddIndex M i) C := by
    intro i
    have h := (hq i).2.2.2.2.1
    have he := abs_le.mp h
    have hh := (hη (oddIndex M i)).2.1
    have ht := scale_pos (oddIndex M i) hC
    constructor
    · apply (le_div_iff₀ ht).mp
      linarith
    · apply (div_le_iff₀ ht).mp
      linarith
  refine ⟨q,(show StrictMono q from fun i j hij =>
    ((hbnd i).2.trans_lt (hs i j hij)).trans_le (hbnd j).1).injective,
    fun i => ⟨(hq i).1,(hq i).2.1,(hq i).2.2.1,(hq i).2.2.2.1,
      (hq i).2.2.2.2.1.trans_lt ((hη (oddIndex M i)).2.2)⟩,?_⟩
  intro r
  constructor
  · rintro ⟨hpos,hρr,hz⟩
    obtain ⟨j,hj,hclose⟩ := hc r hpos hρr hz
    obtain ⟨i,he⟩ := oddIndex_surj j hj
    rw [← he] at hclose
    exact ⟨i,(hq i).2.2.2.2.2 r hz hclose.le⟩
  · rintro ⟨i,rfl⟩
    exact ⟨(hq i).1,(hq i).2.1,(hq i).2.2.1⟩

theorem exact_dilute_root_count (M : ℕ) (ρ : ℝ) (hρ : 0<ρ) (hρ' : ρ<1) :
    ∀ᶠ C : ℝ in atTop,∃ q : Fin ((M+1)/2)→ℝ,Function.Injective q ∧
      (∀ i,0<q i ∧ q i≤ρ ∧ Actual M C (q i)=0 ∧ deriv (Actual M C) (q i)≠0) ∧
      ∀ r : ℝ,(0<r ∧ r≤ρ ∧ Actual M C r=0) ↔ ∃ i,r=q i := by
  filter_upwards [exact_dilute_root_count_with_scale M ρ hρ hρ' 1 one_pos] with C hC
  obtain ⟨q,hq,hq',he⟩ := hC
  exact ⟨q,hq,fun i => ⟨(hq' i).1,(hq' i).2.1,(hq' i).2.2.1,(hq' i).2.2.2.1⟩,he⟩

end
end GuhaDilute





#print axioms GuhaDilute.bval_pos
#print axioms GuhaDilute.wt_range
#print axioms GuhaDilute.weighted_identity
#print axioms GuhaDilute.weighted_continuous
#print axioms GuhaDilute.weighted_all_one
#print axioms GuhaDilute.prefix_det_nonzero
#print axioms GuhaDilute.prefix_ratio
#print axioms GuhaDilute.weighted_pivot
#print axioms GuhaDilute.weighted_kernel_classification
#print axioms GuhaDilute.bval_ratio
#print axioms GuhaDilute.cross_weight
#print axioms GuhaDilute.wt_inverse
#print axioms GuhaDilute.scale_pow_eq
#print axioms GuhaDilute.dilute_subsequence_scale
#print axioms GuhaDilute.wt_tendsto_atTop
#print axioms GuhaDilute.interior_sequence_impossible
#print axioms GuhaDilute.eventual_no_interior
#print axioms GuhaDilute.eventual_dilute_coverage
#print axioms GuhaDilute.oddIndex_surj
#print axioms GuhaDilute.eventual_unique_neighborhood
#print axioms GuhaDilute.neighborhoods_all
#print axioms GuhaDilute.exact_dilute_root_count_with_scale
#print axioms GuhaDilute.exact_dilute_root_count
