import Mathlib.Tactic
namespace MonotoneExtension
variable {H I : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [Fintype I]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
noncomputable def bary (l : I→ℝ) (x : I→H) : H := ∑ i,l i • x i
theorem norm_bary (L : ℝ) (l : I→ℝ) (b : I→H)
    (hl : ∀ i,0≤l i) (hs : ∑ i,l i=1) (hb : ∀ i,‖b i‖≤L) :
    ‖bary l b‖≤L := by
  unfold bary
  calc
    _ ≤ ∑ i,‖l i • b i‖ := norm_sum_le _ _
    _ ≤ ∑ i,l i*L := by
      apply Finset.sum_le_sum
      intro i _
      rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (hl i)]
      exact mul_le_mul_of_nonneg_left (hb i) (hl i)
    _ = L := by rw [← Finset.sum_mul,hs,one_mul]
theorem inner_bary_bary (l : I→ℝ) (b u : I→H) :
    ⟪bary l b,bary l u⟫=∑ i,∑ j,l i*l j*⟪b i,u j⟫ := by
  unfold bary
  rw [sum_inner]
  apply Finset.sum_congr rfl
  intro i _
  rw [inner_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [real_inner_smul_left,real_inner_smul_right]
  ring
theorem weighted_diag_sum_left (l : I→ℝ) (d : I→ℝ) (hs : ∑ i,l i=1) :
    (∑ i,∑ j,l i*l j*d i)=∑ i,l i*d i := by
  apply Finset.sum_congr rfl
  intro i _
  simp_rw [show ∀ j, l i*l j*d i=(l i*d i)*l j by intro j; ring]
  rw [← Finset.mul_sum,hs,mul_one]
theorem weighted_diag_sum_right (l : I→ℝ) (d : I→ℝ) (hs : ∑ i,l i=1) :
    (∑ i,∑ j,l i*l j*d j)=∑ i,l i*d i := by
  rw [Finset.sum_comm]
  simp_rw [show ∀ i j, l j*l i*d i=l i*l j*d i by intro i j; ring]
  exact weighted_diag_sum_left l d hs
theorem weighted_cross_swap (l : I→ℝ) (b u : I→H) :
    (∑ i,∑ j,l i*l j*⟪b j,u i⟫)=∑ i,∑ j,l i*l j*⟪b i,u j⟫ := by
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring
theorem covariance_identity (l : I→ℝ) (b u : I→H) (hs : ∑ i,l i=1) :
    (∑ i,∑ j,l i*l j*⟪b i-b j,u i-u j⟫)=
      2*((∑ i,l i*⟪b i,u i⟫)-⟪bary l b,bary l u⟫) := by
  have he : ∀ i j, l i*l j*⟪b i-b j,u i-u j⟫ =
      l i*l j*⟪b i,u i⟫-l i*l j*⟪b i,u j⟫-l i*l j*⟪b j,u i⟫+l i*l j*⟪b j,u j⟫ := by
    intro i j
    simp only [inner_sub_left,inner_sub_right]
    ring
  simp_rw [he,Finset.sum_add_distrib,Finset.sum_sub_distrib]
  rw [weighted_diag_sum_left l (fun i => ⟪b i,u i⟫) hs,
      weighted_diag_sum_right l (fun i => ⟪b i,u i⟫) hs,
      weighted_cross_swap,← inner_bary_bary]
  ring
theorem weighted_antimonotone (l : I→ℝ) (b u : I→H)
    (hl : ∀ i,0≤l i) (hs : ∑ i,l i=1)
    (hm : ∀ i j,⟪b i-b j,u i-u j⟫≤0) :
    (∑ i,l i*⟪b i,u i⟫)≤⟪bary l b,bary l u⟫ := by
  have h : (∑ i,∑ j,l i*l j*⟪b i-b j,u i-u j⟫)≤0 := by
    apply Finset.sum_nonpos
    intro i _
    apply Finset.sum_nonpos
    intro j _
    exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg (hl i) (hl j)) (hm i j)
  rw [covariance_identity l b u hs] at h
  linarith
theorem weighted_monotone_bound (L : ℝ) (l : I→ℝ) (b y : I→H) (x : H)
    (hl : ∀ i,0≤l i) (hs : ∑ i,l i=1)
    (hb : ∀ i,‖b i‖≤L) (hm : ∀ i j,0≤⟪b i-b j,y i-y j⟫) :
    (∑ i,l i*⟪b i,x-y i⟫)≤L*‖bary l (fun i=>x-y i)‖ := by
  let u := fun i => x-y i
  have hanti : ∀ i j,⟪b i-b j,u i-u j⟫≤0 := by
    intro i j
    have he : u i-u j= -(y i-y j) := by unfold u; abel
    rw [he,inner_neg_right]
    exact neg_nonpos.mpr (hm i j)
  calc
    _ ≤ ⟪bary l b,bary l u⟫ := weighted_antimonotone l b u hl hs hanti
    _ ≤ ‖bary l b‖*‖bary l u‖ := real_inner_le_norm _ _
    _ ≤ _ := mul_le_mul_of_nonneg_right (norm_bary L l b hl hs hb) (norm_nonneg _)
theorem support_ball (v : H) (L : ℝ) (hL : 0≤L) (K : Submodule ℝ H) (hv : v∈K) :
    ∃ a∈K,‖a‖≤L ∧ ⟪a,v⟫=L*‖v‖ := by
  by_cases hz : v=0
  · subst v
    exact ⟨0,K.zero_mem,by simpa using hL,by simp⟩
  · refine ⟨(L/‖v‖) • v,K.smul_mem _ hv,?_,?_⟩
    · rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (by positivity)]
      rw [div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hz)]
    · rw [real_inner_smul_left,real_inner_self_eq_norm_sq]
      field_simp [norm_ne_zero_iff.mpr hz]
theorem weighted_margin_bound (K : Submodule ℝ H) (L : ℝ) (l : I→ℝ) (b y : I→H) (x : H)
    (hL : 0≤L) (hl : ∀ i,0≤l i) (hs : ∑ i,l i=1)
    (hb : ∀ i,‖b i‖≤L) (hm : ∀ i j,0≤⟪b i-b j,y i-y j⟫)
    (hK : ∀ i,x-y i∈K) :
    ∃ a∈K, ‖a‖≤L ∧ 0≤∑ i,l i*⟪a-b i,x-y i⟫ := by
  have h := weighted_monotone_bound L l b y x hl hs hb hm
  have hbar : bary l (fun i=>x-y i)∈K := by
    unfold bary
    exact K.sum_mem (fun i _ => K.smul_mem _ (hK i))
  obtain ⟨a,ha,hn,he⟩ := support_ball (bary l (fun i=>x-y i)) L hL K hbar
  refine ⟨a,ha,hn,?_⟩
  have hA : ⟪a,bary l (fun i=>x-y i)⟫=∑ i,l i*⟪a,x-y i⟫ := by
    unfold bary
    rw [inner_sum]
    simp_rw [real_inner_smul_right]
  simp_rw [inner_sub_left,mul_sub,Finset.sum_sub_distrib]
  rw [← hA,he]
  linarith
noncomputable def margin (b y : I→H) (x a : H) : I→ℝ := fun i => ⟪a-b i,x-y i⟫
omit [Fintype I] in
theorem margin_mix (b y : I→H) (x a a' : H) (t s : ℝ) (hts : t+s=1) :
    margin b y x (t • a+s • a')=t • margin b y x a+s • margin b y x a' := by
  funext i
  unfold margin
  simp only [inner_sub_left,inner_add_left,real_inner_smul_left,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  linear_combination (⟪b i,x-y i⟫)*hts
def orthant (I : Type*) : Set (I→ℝ) := {z | ∀ i,0≤z i}
omit [Fintype I] in
theorem orthant_convex : Convex ℝ (orthant I) := by
  rw [convex_iff_add_mem]
  intro a ha b hb t s ht hs _ i
  exact add_nonneg (mul_nonneg ht (ha i)) (mul_nonneg hs (hb i))
omit [Fintype I] in
theorem orthant_closed : IsClosed (orthant I) := by
  have he : orthant I=⋂ i : I,{z : I→ℝ | 0≤z i} := by ext z; simp [orthant]
  rw [he]
  exact isClosed_iInter (fun i => isClosed_le continuous_const (continuous_apply i))
omit [Fintype I] in
theorem margin_continuous (K : Submodule ℝ H) (b y : I→H) (x : H) :
    Continuous (fun a : K => margin b y x (a:H)) := by
  apply continuous_pi
  intro i
  unfold margin
  exact (continuous_subtype_val.sub continuous_const).inner continuous_const
omit [Fintype I] in
theorem margin_ball_convex (K : Submodule ℝ H) (b y : I→H) (x : H) (L : ℝ) :
    Convex ℝ ((fun a : K => margin b y x (a:H)) '' Metric.closedBall 0 L) := by
  rw [convex_iff_add_mem]
  rintro z ⟨a,ha,rfl⟩ z' ⟨a',ha',rfl⟩ t s ht hs hts
  refine ⟨t • a+s • a', (convex_iff_add_mem.mp (convex_closedBall (0:K) L)) ha ha' ht hs hts,?_⟩
  change margin b y x (t • (a:H)+s • (a':H)) = _
  exact margin_mix b y x (a:H) (a':H) t s hts
variable [DecidableEq I]
theorem functional_coordinates (f : (I→ℝ) →L[ℝ] ℝ) (z : I→ℝ) :
    f z=∑ i,z i*f (Pi.single i (1:ℝ)) := by
  classical
  have he : (∑ i,z i • (Pi.single i (1:ℝ):I→ℝ))=z := by
    funext j
    rw [Finset.sum_apply]
    have hh : ∀ i,(z i • (Pi.single i (1:ℝ):I→ℝ)) j=(Pi.single i (z i):I→ℝ) j := by
      intro i
      simp only [Pi.smul_apply,Pi.single_apply,smul_eq_mul]
      split_ifs <;> simp
    simp_rw [hh]
    rw [Finset.sum_pi_single]
    simp
  calc
    f z = f (∑ i,z i • (Pi.single i (1:ℝ):I→ℝ)) := congrArg f he.symm
    _ = _ := by
      rw [map_sum]
      apply Finset.sum_congr rfl
      intro i _
      rw [ContinuousLinearMap.map_smul,smul_eq_mul]
omit [Fintype I] in
theorem separator_coeff_nonneg (f : (I→ℝ) →L[ℝ] ℝ) (v : ℝ)
    (h : ∀ z∈orthant I,v<f z) :
    ∀ i,0≤f (Pi.single i (1:ℝ)) := by
  classical
  intro i
  have hv : v<0 := by simpa using h 0 (fun _ => le_rfl)
  by_contra! hn
  let t := (v-1)/f (Pi.single i (1:ℝ))
  have ht : 0≤t := by
    dsimp [t]
    exact (div_pos_of_neg_of_neg (by linarith) hn).le
  have hmem : t • (Pi.single i (1:ℝ):I→ℝ) ∈ orthant I := by
    intro j
    simp only [Pi.smul_apply,Pi.single_apply,smul_eq_mul]
    split_ifs <;> positivity
  have hh := h _ hmem
  rw [ContinuousLinearMap.map_smul,smul_eq_mul] at hh
  dsimp [t] at hh
  rw [div_mul_cancel₀ _ (ne_of_lt hn)] at hh
  linarith
theorem separator_mass_pos (f : (I→ℝ) →L[ℝ] ℝ)
    (hn : ∀ i,0≤f (Pi.single i (1:ℝ))) (z : I→ℝ) (hz : f z<0) :
    0<∑ i,f (Pi.single i (1:ℝ)) := by
  classical
  by_contra! h
  have he : ∑ i,f (Pi.single i (1:ℝ))=0 := le_antisymm h (Finset.sum_nonneg (fun i _ => hn i))
  have h0 := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => hn i)).mp he
  rw [functional_coordinates f z] at hz
  have he' : ∑ i,z i*f (Pi.single i (1:ℝ))=0 := by
    apply Finset.sum_eq_zero
    intro i hi
    rw [h0 i hi,mul_zero]
  linarith
omit [DecidableEq I] in
theorem finite_feasible_subspace (K : Submodule ℝ H) [FiniteDimensional ℝ K]
    (b y : I→H) (x : H) (L : ℝ) (hL : 0≤L)
    (hb : ∀ i,‖b i‖≤L)
    (hm : ∀ i j,0≤⟪b i-b j,y i-y j⟫)
    (hK : ∀ i,x-y i∈K) :
    ∃ a∈K,‖a‖≤L ∧ ∀ i,0≤⟪a-b i,x-y i⟫ := by
  classical
  let S := (fun a : K => margin b y x (a:H)) '' Metric.closedBall 0 L
  have hsconv : Convex ℝ S := margin_ball_convex K b y x L
  letI : ProperSpace K := FiniteDimensional.proper ℝ K
  have hscomp : IsCompact S := (ProperSpace.isCompact_closedBall (0:K) L).image (margin_continuous K b y x)
  by_contra! hnone
  have hd : Disjoint S (orthant I) := by
    apply Set.disjoint_left.mpr
    intro z hz hzo
    obtain ⟨a,ha,rfl⟩ := hz
    have hn : ‖(a:H)‖≤L := by simpa [Metric.mem_closedBall,dist_zero_right,Submodule.coe_norm] using ha
    exact (hnone a a.property hn).elim (fun i hi => (not_lt_of_ge (hzo i)) hi)
  obtain ⟨f,u,v,hsep,huv,hsep'⟩ := geometric_hahn_banach_compact_closed hsconv hscomp
    (orthant_convex (I:=I)) (orthant_closed (I:=I)) hd
  have hv : v<0 := by simpa using hsep' 0 (fun _ => le_rfl)
  have hu : u<0 := huv.trans hv
  have h0mem : margin b y x 0∈S := by
    refine ⟨0,?_,rfl⟩
    simpa [Metric.mem_closedBall] using hL
  let l0 : I→ℝ := fun i => f (Pi.single i (1:ℝ))
  let mass := ∑ i,l0 i
  have hl0 : ∀ i,0≤l0 i := separator_coeff_nonneg f v hsep'
  have hmass : 0<mass := separator_mass_pos f hl0 (margin b y x 0) ((hsep _ h0mem).trans hu)
  let l : I→ℝ := fun i => l0 i/mass
  have hl : ∀ i,0≤l i := fun i => div_nonneg (hl0 i) hmass.le
  have hsum : ∑ i,l i=1 := by
    unfold l
    rw [← Finset.sum_div]
    exact div_self (ne_of_gt hmass)
  obtain ⟨a,ha,han,hmargin⟩ := weighted_margin_bound K L l b y x hL hl hsum hb hm hK
  have hmem : margin b y x a∈S := by
    refine ⟨⟨a,ha⟩,?_,rfl⟩
    simpa [Metric.mem_closedBall,dist_zero_right,Submodule.coe_norm] using han
  have hfa := (hsep _ hmem).trans hu
  rw [functional_coordinates f] at hfa
  have he : (∑ i,l i*⟪a-b i,x-y i⟫)*mass =∑ i,margin b y x a i*l0 i := by
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    unfold l margin
    field_simp [ne_of_gt hmass]
  rw [← he] at hfa
  exact (not_lt_of_ge (mul_nonneg hmargin hmass.le)) hfa
omit [DecidableEq I] in
theorem finite_feasible (b y : I→H) (x : H) (L : ℝ) (hL : 0≤L)
    (hb : ∀ i,‖b i‖≤L)
    (hm : ∀ i j,0≤⟪b i-b j,y i-y j⟫) :
    ∃ a : H, ‖a‖≤L ∧ ∀ i,0≤⟪a-b i,x-y i⟫ := by
  let K := Submodule.span ℝ (Set.range (fun i : I => x-y i))
  letI : FiniteDimensional ℝ K := FiniteDimensional.span_of_finite ℝ (Set.finite_range _)
  have hK : ∀ i,x-y i∈K := fun i => Submodule.subset_span ⟨i,rfl⟩
  obtain ⟨a,_,ha,h⟩ := finite_feasible_subspace K b y x L hL hb hm hK
  exact ⟨a,ha,h⟩
section Graphs
def GraphMonotone (Γ : Set (H×H)) : Prop :=
  ∀ p∈Γ,∀ q∈Γ,0≤⟪p.2-q.2,p.1-q.1⟫
def RangeBounded (L : ℝ) (Γ : Set (H×H)) : Prop := ∀ p∈Γ,‖p.2‖≤L
def Related (Γ : Set (H×H)) (x a : H) : Prop :=
  ∀ p∈Γ,0≤⟪a-p.2,x-p.1⟫
theorem graph_add_monotone (Γ : Set (H×H)) (x a : H) (hm : GraphMonotone Γ)
    (hr : Related Γ x a) : GraphMonotone (insert (x,a) Γ) := by
  intro p hp q hq
  rcases Set.mem_insert_iff.mp hp with rfl|hp <;> rcases Set.mem_insert_iff.mp hq with rfl|hq
  · simp
  · exact hr q hq
  · have he1 : p.2-a= -(a-p.2) := by abel
    have he2 : p.1-x= -(x-p.1) := by abel
    dsimp
    rw [he1,he2,inner_neg_left,inner_neg_right,neg_neg]
    exact hr p hp
  · exact hm p hp q hq
theorem full_feasible_compact_model {W : Type*} [TopologicalSpace W]
    (e : H≃W) (L : ℝ) (hL : 0≤L)
    (hcompact : IsCompact (e '' {a : H | ‖a‖≤L}))
    (heval : ∀ v : H,Continuous (fun z : W => ⟪e.symm z,v⟫))
    (Γ : Set (H×H)) (hb : RangeBounded L Γ) (hm : GraphMonotone Γ) (x : H) :
    ∃ a,‖a‖≤L ∧ Related Γ x a := by
  classical
  let S := e '' {a : H | ‖a‖≤L}
  let T : Γ→Set W := fun p => {z | 0≤⟪e.symm z-p.val.2,x-p.val.1⟫}
  have hclosed : ∀ p : Γ,IsClosed (T p) := by
    intro p
    unfold T
    apply isClosed_le continuous_const
    simp_rw [inner_sub_left]
    exact (heval _).sub continuous_const
  have hf : ∀ U : Finset Γ,(S ∩ ⋂ p∈U,T p).Nonempty := by
    intro U
    let b : {p // p∈U}→H := fun p => p.val.val.2
    let y : {p // p∈U}→H := fun p => p.val.val.1
    obtain ⟨a,ha,hor⟩ := finite_feasible b y x L hL
      (fun p => hb p.val.val p.val.property)
      (fun p q => hm p.val.val p.val.property q.val.val q.val.property)
    refine ⟨e a,⟨⟨a,ha,rfl⟩,?_⟩⟩
    rw [Set.mem_iInter₂]
    intro p hp
    change 0≤⟪e.symm (e a)-p.val.2,x-p.val.1⟫
    rw [e.symm_apply_apply]
    exact hor ⟨p,hp⟩
  obtain ⟨z,hzs,hzt⟩ := IsCompact.inter_iInter_nonempty hcompact T hclosed hf
  obtain ⟨a,ha,rfl⟩ := hzs
  refine ⟨a,ha,?_⟩
  intro p hp
  have hh := Set.mem_iInter.mp hzt ⟨p,hp⟩
  change 0≤⟪e.symm (e a)-p.2,x-p.1⟫ at hh
  rwa [e.symm_apply_apply] at hh
theorem maximal_bounded (Γ : Set (H×H)) (L : ℝ)
    (hb : RangeBounded L Γ) (hm : GraphMonotone Γ) :
    ∃ A, Γ⊆A ∧ Maximal (fun B : Set (H×H) => Γ⊆B ∧ RangeBounded L B ∧ GraphMonotone B) A := by
  classical
  let S : Set (Set (H×H)) := {A | Γ⊆A ∧ RangeBounded L A ∧ GraphMonotone A}
  have hΓ : Γ∈S := ⟨by rfl,hb,hm⟩
  have hbound : ∀ c⊆S, IsChain (fun x y : Set (H×H) => x⊆y) c → c.Nonempty →
      ∃ ub∈S,∀ s∈c,s⊆ub := by
    intro c hc hchain hne
    refine ⟨⋃₀ c,?_,fun s hs p hp => Set.mem_sUnion.mpr ⟨s,hs,hp⟩⟩
    obtain ⟨A,hA⟩ := hne
    have hAS := hc hA
    refine ⟨?_,?_,?_⟩
    · intro p hp
      exact Set.mem_sUnion.mpr ⟨A,hA,hAS.1 hp⟩
    · intro p hp
      obtain ⟨B,hB,hpB⟩ := Set.mem_sUnion.mp hp
      exact (hc hB).2.1 p hpB
    · intro p hp q hq
      obtain ⟨A,hA,hpA⟩ := Set.mem_sUnion.mp hp
      obtain ⟨B,hB,hqB⟩ := Set.mem_sUnion.mp hq
      rcases hchain.total hA hB with h|h
      · exact (hc hB).2.2 p (h hpA) q hqB
      · exact (hc hA).2.2 p hpA q (h hqB)
  exact zorn_subset_nonempty S hbound Γ hΓ
theorem maximal_full_domain (Γ A : Set (H×H)) (L : ℝ)
    (hmax : Maximal (fun B : Set (H×H) => Γ⊆B ∧ RangeBounded L B ∧ GraphMonotone B) A)
    (hext : ∀ x,∃ a,‖a‖≤L ∧ Related A x a) :
    ∀ x,∃ a,(x,a)∈A := by
  intro x
  obtain ⟨a,ha,hrel⟩ := hext x
  have hB : Γ⊆insert (x,a) A ∧ RangeBounded L (insert (x,a) A) ∧ GraphMonotone (insert (x,a) A) := by
    refine ⟨hmax.prop.1.trans (Set.subset_insert _ _),?_,graph_add_monotone A x a hmax.prop.2.2 hrel⟩
    intro p hp
    rcases Set.mem_insert_iff.mp hp with rfl|hp
    · exact ha
    · exact hmax.prop.2.1 p hp
  have he := hmax.eq_of_ge hB (Set.subset_insert _ _)
  exact ⟨a,he ▸ Set.mem_insert (x,a) A⟩
theorem related_norm_bound (A : Set (H×H)) (L : ℝ)
    (hb : RangeBounded L A) (hdom : ∀ x,∃ a,(x,a)∈A) (x a : H)
    (hrel : Related A x a) : ‖a‖≤L := by
  obtain ⟨b,hb'⟩ := hdom (x+a)
  have h := hrel (x+a,b) hb'
  change 0≤⟪a-b,x-(x+a)⟫ at h
  rw [show x-(x+a)= -a by abel,inner_neg_right,inner_sub_left,real_inner_self_eq_norm_sq] at h
  have hh := real_inner_le_norm b a
  have hL := hb (x+a,b) hb'
  by_contra! hbad
  have hL0 : 0≤L := (norm_nonneg b).trans hL
  have hpos : 0<‖a‖ := by linarith
  have hstrict := mul_pos (sub_pos.mpr hbad) hpos
  have hmul := mul_le_mul_of_nonneg_right hL hpos.le
  nlinarith
theorem maximal_unrestricted (Γ A : Set (H×H)) (L : ℝ)
    (hmax : Maximal (fun B : Set (H×H) => Γ⊆B ∧ RangeBounded L B ∧ GraphMonotone B) A)
    (hdom : ∀ x,∃ a,(x,a)∈A) :
    ∀ x a,Related A x a → (x,a)∈A := by
  intro x a hrel
  have ha := related_norm_bound A L hmax.prop.2.1 hdom x a hrel
  have hB : Γ⊆insert (x,a) A ∧ RangeBounded L (insert (x,a) A) ∧ GraphMonotone (insert (x,a) A) := by
    refine ⟨hmax.prop.1.trans (Set.subset_insert _ _),?_,graph_add_monotone A x a hmax.prop.2.2 hrel⟩
    intro p hp
    rcases Set.mem_insert_iff.mp hp with rfl|hp
    · exact ha
    · exact hmax.prop.2.1 p hp
  have he := hmax.eq_of_ge hB (Set.subset_insert _ _)
  exact he ▸ Set.mem_insert (x,a) A
theorem bounded_maximal_extension {W : Type*} [TopologicalSpace W]
    (e : H≃W) (L : ℝ) (hL : 0≤L)
    (hcompact : IsCompact (e '' {a : H | ‖a‖≤L}))
    (heval : ∀ v : H,Continuous (fun z : W => ⟪e.symm z,v⟫))
    (Γ : Set (H×H)) (hb : RangeBounded L Γ) (hm : GraphMonotone Γ) :
    ∃ A, Γ⊆A ∧ RangeBounded L A ∧ GraphMonotone A ∧
      (∀ x,∃ a,(x,a)∈A) ∧ (∀ x a,Related A x a → (x,a)∈A) := by
  obtain ⟨A,hsub,hmax⟩ := maximal_bounded Γ L hb hm
  have hdom := maximal_full_domain Γ A L hmax (fun x =>
    full_feasible_compact_model e L hL hcompact heval A hmax.prop.2.1 hmax.prop.2.2 x)
  exact ⟨A,hsub,hmax.prop.2.1,hmax.prop.2.2,hdom,maximal_unrestricted Γ A L hmax hdom⟩
theorem bounded_extension_proper [ProperSpace H] (L : ℝ) (hL : 0≤L)
    (Γ : Set (H×H)) (hb : RangeBounded L Γ) (hm : GraphMonotone Γ) :
    ∃ A, Γ⊆A ∧ RangeBounded L A ∧ GraphMonotone A ∧
      (∀ x,∃ a,(x,a)∈A) ∧ (∀ x a,Related A x a → (x,a)∈A) := by
  apply bounded_maximal_extension (Equiv.refl H) L hL _ _ Γ hb hm
  · simpa [Metric.closedBall,dist_zero_right] using ProperSpace.isCompact_closedBall (0:H) L
  · intro v
    exact continuous_id.inner continuous_const
end Graphs
end MonotoneExtension

#print axioms MonotoneExtension.norm_bary
#print axioms MonotoneExtension.inner_bary_bary
#print axioms MonotoneExtension.weighted_diag_sum_left
#print axioms MonotoneExtension.weighted_diag_sum_right
#print axioms MonotoneExtension.weighted_cross_swap
#print axioms MonotoneExtension.covariance_identity
#print axioms MonotoneExtension.weighted_antimonotone
#print axioms MonotoneExtension.weighted_monotone_bound
#print axioms MonotoneExtension.support_ball
#print axioms MonotoneExtension.weighted_margin_bound
#print axioms MonotoneExtension.margin_mix
#print axioms MonotoneExtension.orthant_convex
#print axioms MonotoneExtension.orthant_closed
#print axioms MonotoneExtension.margin_continuous
#print axioms MonotoneExtension.margin_ball_convex
#print axioms MonotoneExtension.functional_coordinates
#print axioms MonotoneExtension.separator_coeff_nonneg
#print axioms MonotoneExtension.separator_mass_pos
#print axioms MonotoneExtension.finite_feasible_subspace
#print axioms MonotoneExtension.finite_feasible
#print axioms MonotoneExtension.graph_add_monotone
#print axioms MonotoneExtension.full_feasible_compact_model
#print axioms MonotoneExtension.maximal_bounded
#print axioms MonotoneExtension.maximal_full_domain
#print axioms MonotoneExtension.related_norm_bound
#print axioms MonotoneExtension.maximal_unrestricted
#print axioms MonotoneExtension.bounded_maximal_extension
#print axioms MonotoneExtension.bounded_extension_proper
