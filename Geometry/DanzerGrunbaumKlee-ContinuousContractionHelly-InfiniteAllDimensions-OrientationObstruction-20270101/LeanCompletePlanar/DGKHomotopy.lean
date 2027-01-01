import DGKMesh
namespace DGK
open Set Classical Metric unitInterval
open scoped BigOperators
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {X : Type*} [TopologicalSpace X]

def normalize (x : E) (hx : x≠0) : Sphere E :=
  ⟨‖x‖⁻¹ • x,mem_sphere_zero_iff_norm.mpr (norm_smul_inv_norm (𝕜:=ℝ) hx)⟩

def normalizeMap (f : C(X,E)) (hn : ∀ x,f x≠0) : C(X,Sphere E) :=
  ⟨fun x => normalize (f x) (hn x),((f.continuous.norm.inv₀ (fun x => norm_ne_zero_iff.mpr (hn x))).smul f.continuous).subtype_mk _⟩

theorem normalize_unit (u : Sphere E) (hu : (u:E)≠0) : normalize (u:E) hu=u := by
  apply Subtype.ext
  change ‖(u:E)‖⁻¹ • (u:E) = (u:E)
  rw [sphere_norm u,inv_one,one_smul]

theorem normalize_pos_smul (x:E) (hx:x≠0) (r:ℝ) (hr:0<r) (hn:r•x≠0) :
    normalize (r•x) hn=normalize x hx := by
  apply Subtype.ext
  change ‖r•x‖⁻¹ • (r•x)=‖x‖⁻¹ • x
  rw [norm_smul,Real.norm_of_nonneg hr.le,smul_smul]
  congr 1
  field_simp [hr.ne',norm_ne_zero_iff.mpr hx]

def normalizedHomotopy (H : C(unitInterval×X,E)) (hn : ∀ z,H z≠0) :
    ContinuousMap.Homotopy
      (normalizeMap (H.comp ⟨fun x => (0,x),continuous_const.prodMk continuous_id⟩) (fun x => hn (0,x)))
      (normalizeMap (H.comp ⟨fun x => (1,x),continuous_const.prodMk continuous_id⟩) (fun x => hn (1,x))) where
  toContinuousMap := normalizeMap H hn
  map_zero_left := fun _ => rfl
  map_one_left := fun _ => rfl

theorem close_nonzero_homotopy {f g : C(X,E)} (hf : ∀ x,f x≠0) (hg : ∀ x,g x≠0)
    (hclose : ∀ x,‖g x-f x‖<‖f x‖) :
    ContinuousMap.Homotopic (normalizeMap f hf) (normalizeMap g hg) := by
  let H : C(unitInterval×X,E) :=
    ⟨fun z => f z.2+(z.1:ℝ)•(g z.2-f z.2),by fun_prop⟩
  have hn : ∀ z,H z≠0 := by
    intro z h
    have h' : f z.2= -((z.1:ℝ)•(g z.2-f z.2)) := eq_neg_of_add_eq_zero_left h
    have Hnorm := congrArg norm h'
    rw [norm_neg,norm_smul,Real.norm_of_nonneg z.1.property.1] at Hnorm
    have hle := mul_le_mul_of_nonneg_right z.1.property.2 (norm_nonneg (g z.2-f z.2))
    linarith [hclose z.2]
  exact ⟨{ toContinuousMap := normalizeMap H hn
           map_zero_left := fun x => by apply Subtype.ext; simp [normalizeMap,normalize,H]
           map_one_left := fun x => by
             apply Subtype.ext
             have he : H (1,x)=g x := by change f x+(1:ℝ)•(g x-f x)=g x; simp
             change ‖H (1,x)‖⁻¹ • H (1,x)=‖g x‖⁻¹ • g x
             rw [he] }⟩

def sphereMap (S : E≃ₗᵢ[ℝ] E) : C(Sphere E,Sphere E) :=
  ⟨fun x => ⟨S (x:E),mem_sphere_zero_iff_norm.mpr (by rw [S.norm_map,sphere_norm])⟩,
    (S.continuous.comp continuous_subtype_val).subtype_mk _⟩

variable {ι : Type*} [Fintype ι]
def meshPoints (v : ι→Sphere E) : Option ι→E
  | none => 0
  | some i => (v i:E)

theorem mesh_contract_homotopy (v : ι→Sphere E) (S : E≃ₗᵢ[ℝ] E) {l ε : ℝ}
    (hl : 0<l) (hε : 2*ε<l) (hε' : ε<1)
    (hnet : ∀ u : Sphere E,∃ i,dist (u:E) (v i:E)<ε)
    (hC : Contract (meshPoints v) (fun i => l•S (meshPoints v i))) :
    ContinuousMap.Homotopic (ContinuousMap.id (Sphere E)) (sphereMap S) := by
  obtain ⟨p,hp,hp0,hp1,hmon⟩ := hC
  have hp_cont (i : Option ι) : Continuous (fun t : unitInterval => p i t) := (continuousOn_iff_continuous_restrict.mp (hp i))
  let F : C(unitInterval×Sphere E,E) :=
    ⟨fun z => interpolate (weight ε v z.2) (fun i => p (some i) z.1)-p none z.1,
      (continuous_finset_sum _ (fun i _ => ((weight_cont hnet i).comp continuous_snd).smul ((hp_cont (some i)).comp continuous_fst))).sub
        ((hp_cont none).comp continuous_fst)⟩
  have hF : ∀ z,F z≠0 := by
    intro z hz
    have hpair : ∀ i j,‖p (some i) z.1-p (some j) z.1‖≤dist (v i:E) (v j:E) := by
      intro i j
      have H := hmon (some i) (some j) (show (0:ℝ)∈Icc 0 1 by simp) z.1.property z.1.property.1
      simpa [hp0,meshPoints,dist_eq_norm] using H
    have hrad : ∀ i,l≤‖p (some i) z.1-p none z.1‖ := by
      intro i
      have H := hmon (some i) none z.1.property (show (1:ℝ)∈Icc 0 1 by simp) z.1.property.2
      simpa [hp1,meshPoints,norm_smul,Real.norm_of_nonneg hl.le,S.norm_map,sphere_norm] using H
    have H := mesh_bound hnet (fun i => p (some i) z.1) (p none z.1) hpair hrad hε z.2
    change l-2*ε≤‖F z‖ at H
    rw [hz,norm_zero] at H
    linarith
  let A : C(Sphere E,E) := ⟨Subtype.val,continuous_subtype_val⟩
  let B : C(Sphere E,E) := ⟨fun u => l•S (u:E),by fun_prop⟩
  let F0 := F.comp ⟨fun u => (0,u),continuous_const.prodMk continuous_id⟩
  let F1 := F.comp ⟨fun u => (1,u),continuous_const.prodMk continuous_id⟩
  have hA : ∀ u,A u≠0 := by intro u hz; have H := sphere_norm u; change (u:E)=0 at hz; rw [hz,norm_zero] at H; norm_num at H
  have hB : ∀ u,B u≠0 := by
    intro u hz
    have H : ‖B u‖=l := by simp [B,norm_smul,Real.norm_of_nonneg hl.le,S.norm_map]
    rw [hz,norm_zero] at H
    linarith
  have h0 : ∀ u,‖F0 u-A u‖<‖A u‖ := by
    intro u
    have H := mesh_approx hnet u
    have he : F0 u = interpolate (weight ε v u) (fun i => (v i:E)) := by simp [F0,F,hp0,meshPoints]
    rw [he]
    change ‖interpolate (weight ε v u) (fun i => (v i:E))-(u:E)‖<‖(u:E)‖
    rw [sphere_norm]
    exact H.trans_lt hε'
  have h1 : ∀ u,‖F1 u-B u‖<‖B u‖ := by
    intro u
    have H := mesh_approx hnet u
    have he : F1 u=l•S (interpolate (weight ε v u) (fun i => (v i:E))) := by
      change interpolate (weight ε v u) (fun i => p (some i) 1)-p none 1 = _
      simp only [hp1,meshPoints,map_zero,smul_zero,sub_zero,interpolate,map_sum,Finset.smul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      rw [map_smul,smul_comm]
    rw [he]
    change ‖l•S (interpolate (weight ε v u) (fun i => (v i:E)))-l•S (u:E)‖<‖l•S (u:E)‖
    rw [← smul_sub,← map_sub,norm_smul,S.norm_map,norm_smul,S.norm_map,sphere_norm,Real.norm_of_nonneg hl.le,mul_one]
    exact (mul_le_mul_of_nonneg_left H hl.le).trans_lt (by nlinarith)
  have H0 := close_nonzero_homotopy hA (fun u => hF (0,u)) h0
  have H1 := close_nonzero_homotopy hB (fun u => hF (1,u)) h1
  have Hmid : ContinuousMap.Homotopic (normalizeMap F0 (fun u => hF (0,u))) (normalizeMap F1 (fun u => hF (1,u))) :=
    ⟨normalizedHomotopy F hF⟩
  have heA : normalizeMap A hA=ContinuousMap.id (Sphere E) := by
    ext u : 1
    exact normalize_unit u (hA u)
  have heB : normalizeMap B hB=sphereMap S := by
    ext u : 1
    change normalize (l•S (u:E)) (hB u)=sphereMap S u
    rw [normalize_pos_smul _ (by have := hA u; exact fun h => this (S.injective (by simpa using h))) l hl]
    exact normalize_unit (sphereMap S u) _
  rw [← heA,← heB]
  exact H0.trans (Hmid.trans H1.symm)

end
end DGK

#print axioms DGK.normalize
#print axioms DGK.normalizeMap
#print axioms DGK.normalize_unit
#print axioms DGK.normalize_pos_smul
#print axioms DGK.normalizedHomotopy
#print axioms DGK.close_nonzero_homotopy
#print axioms DGK.sphereMap
#print axioms DGK.meshPoints
#print axioms DGK.mesh_contract_homotopy
