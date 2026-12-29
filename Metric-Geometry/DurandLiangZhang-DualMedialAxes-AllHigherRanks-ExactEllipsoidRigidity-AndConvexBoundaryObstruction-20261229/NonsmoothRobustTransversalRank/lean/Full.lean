import Mathlib.Tactic
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
namespace RobustContact
noncomputable section
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
abbrev Cov := X →L[ℝ] ℝ

def evalSet (F : Set (Cov (X := X))) (h : X) : Set ℝ := (fun f => f h) '' F
def lower (F : Set (Cov (X := X))) (h : X) : ℝ := sInf (evalSet F h)
def upper (F : Set (Cov (X := X))) (h : X) : ℝ := sSup (evalSet F h)
def boundedBy (F : Set (Cov (X := X))) (C : ℝ) : Prop := ∀ f ∈ F, ‖f‖ ≤ C

theorem eval_abs_bound {F : Set (Cov (X := X))} {C : ℝ}
    (hb : boundedBy F C) {f : Cov (X := X)} (hf : f ∈ F) (h : X) :
    |f h| ≤ C*‖h‖ := by
  rw [← Real.norm_eq_abs]
  exact (f.le_opNorm h).trans (mul_le_mul_of_nonneg_right (hb f hf) (norm_nonneg h))

theorem eval_bdd {F : Set (Cov (X := X))} {C : ℝ}
    (hb : boundedBy F C) (h : X) : BddBelow (evalSet F h) ∧ BddAbove (evalSet F h) := by
  constructor
  · refine ⟨-(C*‖h‖),?_⟩
    rintro y ⟨f,hf,rfl⟩
    exact (abs_le.mp (eval_abs_bound hb hf h)).1
  · refine ⟨C*‖h‖,?_⟩
    rintro y ⟨f,hf,rfl⟩
    exact (abs_le.mp (eval_abs_bound hb hf h)).2

theorem lower_le_eval {F : Set (Cov (X := X))} {C : ℝ}
    (hb : boundedBy F C) {f : Cov (X := X)} (hf : f ∈ F) (h : X) :
    lower F h ≤ f h := csInf_le (eval_bdd hb h).1 ⟨f,hf,rfl⟩

theorem eval_le_upper {F : Set (Cov (X := X))} {C : ℝ}
    (hb : boundedBy F C) {f : Cov (X := X)} (hf : f ∈ F) (h : X) :
    f h ≤ upper F h := le_csSup (eval_bdd hb h).2 ⟨f,hf,rfl⟩

theorem lower_dir {F : Set (Cov (X := X))} {C : ℝ}
    (hb : boundedBy F C) (hne : F.Nonempty) (h k : X) :
    lower F k - C*‖h-k‖ ≤ lower F h := by
  apply le_csInf (hne.image fun f => f h)
  rintro y ⟨f,hf,rfl⟩
  have h0 := lower_le_eval hb hf k
  have h1 := (abs_le.mp (eval_abs_bound hb hf (h-k))).1
  rw [map_sub] at h1
  linarith

theorem upper_dir {F : Set (Cov (X := X))} {C : ℝ}
    (hb : boundedBy F C) (hne : F.Nonempty) (h k : X) :
    upper F h ≤ upper F k + C*‖h-k‖ := by
  apply csSup_le (hne.image fun f => f h)
  rintro y ⟨f,hf,rfl⟩
  have h0 := eval_le_upper hb hf k
  have h1 := (abs_le.mp (eval_abs_bound hb hf (h-k))).2
  rw [map_sub] at h1
  linarith

theorem lower_lipschitz {F : Set (Cov (X := X))} {C : ℝ}
    (hb : boundedBy F C) (hne : F.Nonempty) (h k : X) :
    |lower F h - lower F k| ≤ C*‖h-k‖ := by
  have hl := lower_dir hb hne h k
  have hr := lower_dir hb hne k h
  rw [norm_sub_rev k h] at hr
  exact abs_le.mpr ⟨by linarith,by linarith⟩
theorem upper_lipschitz {F : Set (Cov (X := X))} {C : ℝ}
    (hb : boundedBy F C) (hne : F.Nonempty) (h k : X) :
    |upper F h - upper F k| ≤ C*‖h-k‖ := by
  have hl := upper_dir hb hne h k
  have hr := upper_dir hb hne k h
  rw [norm_sub_rev k h] at hr
  exact abs_le.mpr ⟨by linarith,by linarith⟩

def nearFrom (F G : Set (Cov (X := X))) (η : ℝ) : Prop :=
  ∀ f ∈ G, ∃ g ∈ F, ‖f-g‖ ≤ η

theorem eval_near {f g : Cov (X := X)} {η : ℝ} (hfg : ‖f-g‖ ≤ η) (h : X) :
    |f h-g h| ≤ η*‖h‖ := by
  rw [← ContinuousLinearMap.sub_apply,← Real.norm_eq_abs]
  exact ((f-g).le_opNorm h).trans (mul_le_mul_of_nonneg_right hfg (norm_nonneg h))

theorem near_lower {F G : Set (Cov (X := X))} {C η : ℝ}
    (hb : boundedBy F C) (hne : G.Nonempty) (hn : nearFrom F G η) (h : X) :
    lower F h - η*‖h‖ ≤ lower G h := by
  apply le_csInf (hne.image fun f => f h)
  rintro y ⟨f,hf,rfl⟩
  obtain ⟨g,hg,hfg⟩ := hn f hf
  have h0 := lower_le_eval hb hg h
  have h1 := (abs_le.mp (eval_near hfg h)).1
  linarith

theorem near_upper {F G : Set (Cov (X := X))} {C η : ℝ}
    (hb : boundedBy F C) (hne : G.Nonempty) (hn : nearFrom F G η) (h : X) :
    upper G h ≤ upper F h + η*‖h‖ := by
  apply csSup_le (hne.image fun f => f h)
  rintro y ⟨f,hf,rfl⟩
  obtain ⟨g,hg,hfg⟩ := hn f hf
  have h0 := eval_le_upper hb hg h
  have h1 := (abs_le.mp (eval_near hfg h)).2
  linarith

def separated {ι : Type*} (F : ι → Set (Cov (X := X))) (h : X) : Prop :=
  ∃ i j, upper (F j) h < lower (F i) h

theorem common_covector_no_sep {ι : Type*} (F : ι → Set (Cov (X := X))) (C : ℝ)
    (hb : ∀ i, boundedBy (F i) C) (f : Cov (X := X))
    (hf : ∀ i, f ∈ F i) (h : X) : ¬ separated F h := by
  rintro ⟨i,j,hij⟩
  exact (not_lt_of_ge ((lower_le_eval (hb i) (hf i) h).trans (eval_le_upper (hb j) (hf j) h))) hij

theorem interval_transversal_iff {ι : Type*} [Fintype ι] [Nonempty ι]
    (F : ι → Set (Cov (X := X))) (h : X) :
    ¬ separated F h ↔ ∃ t : ℝ, ∀ i, lower (F i) h ≤ t ∧ t ≤ upper (F i) h := by
  classical
  constructor
  · intro hn
    obtain ⟨i,hi,hm⟩ := Finset.exists_max_image (Finset.univ : Finset ι)
      (fun i => lower (F i) h) Finset.univ_nonempty
    refine ⟨lower (F i) h,?_⟩
    intro j
    exact ⟨hm j (Finset.mem_univ j), le_of_not_gt fun hlt => hn ⟨i,j,hlt⟩⟩
  · rintro ⟨t,ht⟩ ⟨i,j,hij⟩
    exact (not_lt_of_ge ((ht i).1.trans (ht j).2)) hij

theorem cone_margin {F G : Set (Cov (X := X))} (C α δ γ : ℝ)
    (hF : boundedBy F C) (hG : boundedBy G C) (hFn : F.Nonempty) (hGn : G.Nonempty)
    (q v : X) (hC : 0 ≤ C) (hγ : 0 ≤ γ)
    (hsmall : ‖q‖ ≤ α*‖v‖) (hαC : 2*C*α ≤ δ/2)
    (hγδ : γ*(1+α) ≤ δ/2)
    (hmargin : δ*‖v‖ ≤ lower F v - upper G v) :
    γ*‖q+v‖ ≤ lower F (q+v) - upper G (q+v) := by
  have h1 := lower_dir hF hFn (q+v) v
  have h2 := upper_dir hG hGn (q+v) v
  rw [add_sub_cancel_right] at h1 h2
  have hnorm := norm_add_le q v
  have hbc : 2*C*‖q‖ ≤ (δ/2)*‖v‖ := calc
    _ ≤ (2*C)*(α*‖v‖) := mul_le_mul_of_nonneg_left hsmall (by positivity)
    _ = (2*C*α)*‖v‖ := by ring
    _ ≤ (δ/2)*‖v‖ := mul_le_mul_of_nonneg_right hαC (norm_nonneg _)
  have hbound : ‖q+v‖ ≤ (1+α)*‖v‖ := by nlinarith
  have hlast : γ*‖q+v‖ ≤ (δ/2)*‖v‖ := calc
    _ ≤ γ*((1+α)*‖v‖) := mul_le_mul_of_nonneg_left hbound hγ
    _ = (γ*(1+α))*‖v‖ := by ring
    _ ≤ (δ/2)*‖v‖ := mul_le_mul_of_nonneg_right hγδ (norm_nonneg _)
  linarith

def supporting (N : X → ℝ) (z : X) (f : Cov (X := X)) : Prop :=
  (∀ y, f y ≤ N y) ∧ f z = N z

theorem endpoint_upper (N : X → ℝ) (z h : X) (f : Cov (X := X))
    (hf : supporting N (z+h) f) : N (z+h)-N z ≤ f h := by
  have h0 := hf.1 z
  have h1 := hf.2
  rw [map_add] at h1
  linarith

theorem endpoint_minus (N : X → ℝ) (z h : X) (f : Cov (X := X))
    (hf : supporting N (z-h) f) : N (z-h)-N z ≤ -f h := by
  have he : z + -h = z-h := by abel
  have hh := endpoint_upper N z (-h) f (by simpa [he] using hf)
  simpa [he] using hh

theorem exclude_displacement (N : X → ℝ) (z w h : X)
    (F G : Set (Cov (X := X))) (C η γ : ℝ)
    (hF : boundedBy F C) (hG : boundedBy G C)
    (f g : Cov (X := X)) (hf : supporting N (z-h) f) (hg : supporting N (w+h) g)
    (f0 g0 : Cov (X := X)) (hf0 : f0 ∈ F) (hg0 : g0 ∈ G)
    (hclosef : ‖f-f0‖ ≤ η) (hcloseg : ‖g-g0‖ ≤ η)
    (hnearest1 : N w ≤ N (z-h)) (hnearest2 : N z ≤ N (w+h))
    (hmargin : γ*‖h‖ ≤ lower F h-upper G h)
    (hη : 2*η < γ) (hne : h ≠ 0) : False := by
  have h1 := endpoint_minus N z h f hf
  have h2 := endpoint_upper N w h g hg
  have h3 := lower_le_eval hF hf0 h
  have h4 := eval_le_upper hG hg0 h
  have h5 := (abs_le.mp (eval_near hclosef h)).1
  have h6 := (abs_le.mp (eval_near hcloseg h)).2
  have hh : 0 < ‖h‖ := norm_pos_iff.mpr hne
  have hstrict := mul_lt_mul_of_pos_right hη hh
  linarith
theorem singleton_sep {ι : Type*} (f : ι → Cov (X := X)) (h : X) :
    separated (fun i => {f i}) h ↔ ∃ i j, f j h < f i h := by
  simp [separated,lower,upper,evalSet]

end

section SmoothRank
variable {Y ι : Type*} [AddCommGroup Y] [Module ℝ Y]

noncomputable def diffSpan (f : ι → Module.Dual ℝ Y) (i0 : ι) : Submodule ℝ (Module.Dual ℝ Y) :=
  Submodule.span ℝ (Set.range fun i => f i - f i0)

def directional (f : ι → Module.Dual ℝ Y) (h : Y) : Prop :=
  ∃ i j, f j h < f i h

theorem coannihilator_iff (f : ι → Module.Dual ℝ Y) (i0 : ι) (h : Y) :
    h ∈ (diffSpan f i0).dualCoannihilator ↔ ∀ i, f i h = f i0 h := by
  rw [Submodule.mem_dualCoannihilator]
  constructor
  · intro hh i
    have hz := hh (f i-f i0) (Submodule.subset_span ⟨i,rfl⟩)
    rw [LinearMap.sub_apply] at hz
    linarith
  · intro hh g hg
    apply Submodule.span_induction (p := fun g _ => g h = 0) _ _ _ _ hg
    · rintro g ⟨i,rfl⟩
      simp [hh i]
    · simp
    · intro x y hx hy h1 h2
      simp [h1,h2]
    · intro a x hx h1
      simp [h1]

theorem directional_iff (f : ι → Module.Dual ℝ Y) (i0 : ι) (h : Y) :
    directional f h ↔ h ∉ (diffSpan f i0).dualCoannihilator := by
  rw [coannihilator_iff]
  constructor
  · rintro ⟨i,j,hij⟩ hh
    rw [hh i,hh j] at hij
    exact (lt_irrefl _) hij
  · intro hn
    by_contra hc
    apply hn
    intro i
    exact le_antisymm (le_of_not_gt fun hlt => hc ⟨i,i0,hlt⟩)
      (le_of_not_gt fun hlt => hc ⟨i0,i,hlt⟩)

theorem directional_subspace_iff (f : ι → Module.Dual ℝ Y) (i0 : ι) (V : Submodule ℝ Y) :
    (∀ h ∈ V, h ≠ 0 → directional f h) ↔ Disjoint V (diffSpan f i0).dualCoannihilator := by
  rw [Submodule.disjoint_def]
  constructor
  · intro hh h hV hQ
    by_contra hne
    exact (directional_iff f i0 h).mp (hh h hV hne) hQ
  · intro hh h hV hne
    exact (directional_iff f i0 h).mpr fun hQ => hne (hh h hV hQ)

variable [FiniteDimensional ℝ Y]
theorem rank_upper (f : ι → Module.Dual ℝ Y) (i0 : ι) (V : Submodule ℝ Y)
    (hV : ∀ h ∈ V, h ≠ 0 → directional f h) :
    Module.finrank ℝ V ≤ Module.finrank ℝ (diffSpan f i0) := by
  let Q := (diffSpan f i0).dualCoannihilator
  have hdis : Disjoint V Q := (directional_subspace_iff f i0 V).mp hV
  have hd := Submodule.finrank_sup_add_finrank_inf_eq V Q
  rw [hdis.eq_bot] at hd
  simp at hd
  have hs : Module.finrank ℝ (V ⊔ Q : Submodule ℝ Y) ≤ Module.finrank ℝ Y := Submodule.finrank_le _
  have hsum := Subspace.finrank_add_finrank_dualCoannihilator_eq (diffSpan f i0)
  change Module.finrank ℝ (diffSpan f i0) + Module.finrank ℝ Q = Module.finrank ℝ Y at hsum
  omega

theorem rank_attain (f : ι → Module.Dual ℝ Y) (i0 : ι) :
    ∃ V : Submodule ℝ Y, (∀ h ∈ V, h ≠ 0 → directional f h) ∧
      Module.finrank ℝ V = Module.finrank ℝ (diffSpan f i0) := by
  let Q := (diffSpan f i0).dualCoannihilator
  obtain ⟨V,hV⟩ := Submodule.exists_isCompl Q
  refine ⟨V,(directional_subspace_iff f i0 V).mpr hV.disjoint.symm,?_⟩
  have he := Submodule.finrank_add_eq_of_isCompl hV
  have hsum := Subspace.finrank_add_finrank_dualCoannihilator_eq (diffSpan f i0)
  change Module.finrank ℝ (diffSpan f i0) + Module.finrank ℝ Q = Module.finrank ℝ Y at hsum
  omega
end SmoothRank
section LocalFamily
variable {X ι : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

theorem family_cone_exclusion (F : ι → Set (Cov (X := X))) (N : X → ℝ)
    (C α δ γ η r s : ℝ)
    (hb : ∀ i, boundedBy (F i) C) (hneF : ∀ i, (F i).Nonempty)
    (q v : X) (u w : ι → X)
    (hC : 0 ≤ C) (hγ : 0 ≤ γ) (hsmall : ‖q‖ ≤ α*‖v‖)
    (hαC : 2*C*α ≤ δ/2) (hγδ : γ*(1+α) ≤ δ/2)
    (hm : ∃ i j, δ*‖v‖ ≤ lower (F i) v - upper (F j) v)
    (hu : ∀ i, N (u i) = r) (hw : ∀ j, N (w j) = s)
    (hnearestu : ∀ i, s ≤ N (u i - (q+v)))
    (hnearestw : ∀ j, r ≤ N (w j + (q+v)))
    (hf : ∀ i, ∃ f f0, supporting N (u i-(q+v)) f ∧ f0 ∈ F i ∧ ‖f-f0‖ ≤ η)
    (hg : ∀ j, ∃ g g0, supporting N (w j+(q+v)) g ∧ g0 ∈ F j ∧ ‖g-g0‖ ≤ η)
    (hη : 2*η < γ) (hne : q+v ≠ 0) : False := by
  obtain ⟨i,j,hm⟩ := hm
  have hmargin := cone_margin C α δ γ (hb i) (hb j) (hneF i) (hneF j)
    q v hC hγ hsmall hαC hγδ hm
  obtain ⟨f,f0,hf0,hfmem,hfc⟩ := hf i
  obtain ⟨g,g0,hg0,hgmem,hgc⟩ := hg j
  exact exclude_displacement N (u i) (w j) (q+v) (F i) (F j) C η γ
    (hb i) (hb j) f g hf0 hg0 f0 g0 hfmem hgmem hfc hgc
    (by rw [hw]; exact hnearestu i) (by rw [hu]; exact hnearestw j) hmargin hη hne

theorem smooth_rank_upper [FiniteDimensional ℝ X] (f : ι → Cov (X := X)) (i0 : ι)
    (V : Submodule ℝ X) (hV : ∀ h ∈ V, h ≠ 0 → separated (fun i => {f i}) h) :
    Module.finrank ℝ V ≤ Module.finrank ℝ (diffSpan (fun i => (f i).toLinearMap) i0) :=
  rank_upper (fun i => (f i).toLinearMap) i0 V
    (fun h hh hn => (singleton_sep f h).mp (hV h hh hn))

theorem smooth_rank_attain [FiniteDimensional ℝ X] (f : ι → Cov (X := X)) (i0 : ι) :
    ∃ V : Submodule ℝ X, (∀ h ∈ V, h ≠ 0 → separated (fun i => {f i}) h) ∧
      Module.finrank ℝ V = Module.finrank ℝ (diffSpan (fun i => (f i).toLinearMap) i0) := by
  obtain ⟨V,hV,hd⟩ := rank_attain (fun i => (f i).toLinearMap) i0
  exact ⟨V,fun h hh hn => (singleton_sep f h).mpr (hV h hh hn),hd⟩

end LocalFamily
#print axioms eval_abs_bound
#print axioms eval_bdd
#print axioms lower_le_eval
#print axioms eval_le_upper
#print axioms lower_dir
#print axioms upper_dir
#print axioms lower_lipschitz
#print axioms upper_lipschitz
#print axioms eval_near
#print axioms near_lower
#print axioms near_upper
#print axioms common_covector_no_sep
#print axioms interval_transversal_iff
#print axioms cone_margin
#print axioms endpoint_upper
#print axioms endpoint_minus
#print axioms exclude_displacement
#print axioms singleton_sep
#print axioms coannihilator_iff
#print axioms directional_iff
#print axioms directional_subspace_iff
#print axioms rank_upper
#print axioms rank_attain
#print axioms family_cone_exclusion
#print axioms smooth_rank_upper
#print axioms smooth_rank_attain
end RobustContact
