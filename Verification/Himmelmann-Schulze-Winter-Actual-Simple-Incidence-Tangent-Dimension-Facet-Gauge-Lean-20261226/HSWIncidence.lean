import Mathlib
open Matrix Finset BigOperators
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace HSW
variable {V F : Type*} {d : ℕ}
abbrev Vec (d : ℕ) := Fin d → ℝ
def incident (inc : V → Fin d → F) (i : V) (f : F) : Prop := ∃ j, inc i j=f
def incidentMatrix (inc : V → Fin d → F) (a : F → Vec d) (i : V) :
    Matrix (Fin d) (Fin d) ℝ := fun j k => a (inc i j) k
def planeEq (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d) (b : F → ℝ) : Prop :=
    ∀ i f, incident inc i f → a f ⬝ᵥ p i=b f
def coplanar (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d) : Prop :=
    ∀ i j f, incident inc i f → incident inc j f → a f ⬝ᵥ (p i-p j)=0
def recoverOffset (a : F → Vec d) (p : V → Vec d) (anchor : F → V) : F → ℝ :=
    fun f => a f ⬝ᵥ p (anchor f)
lemma planeEq_recover (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (anchor : F → V) (ha : ∀ f, incident inc (anchor f) f) (h : coplanar inc a p) :
    planeEq inc a p (recoverOffset a p anchor) := by
  intro i f hi
  have hh := h i (anchor f) f hi (ha f)
  unfold recoverOffset
  rw [dotProduct_sub] at hh
  exact sub_eq_zero.mp hh
lemma planeEq_coplanar (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (b : F → ℝ) (h : planeEq inc a p b) : coplanar inc a p := by
  intro i j f hi hj
  rw [dotProduct_sub,h i f hi,h j f hj,sub_self]
lemma planeEq_unique_offset (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (anchor : F → V) (ha : ∀ f, incident inc (anchor f) f)
    (b : F → ℝ) (h : planeEq inc a p b) : b=recoverOffset a p anchor := by
  funext f
  exact (h (anchor f) f (ha f)).symm
theorem coplanar_iff_unique_planeEq (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (anchor : F → V) (ha : ∀ f, incident inc (anchor f) f) :
    coplanar inc a p ↔ ∃! b, planeEq inc a p b := by
  constructor
  · intro h
    exact ⟨recoverOffset a p anchor,planeEq_recover inc a p anchor ha h,fun b hb => planeEq_unique_offset inc a p anchor ha b hb⟩
  · rintro ⟨b,hb,_⟩
    exact planeEq_coplanar inc a p b hb
noncomputable def vertices (inc : V → Fin d → F) (a : F → Vec d) (b : F → ℝ) : V → Vec d :=
   fun i => ((incidentMatrix inc a i)⁻¹).mulVec (fun j => b (inc i j))
lemma vertices_planeEq (inc : V → Fin d → F) (a : F → Vec d) (b : F → ℝ)
    (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det) :
    planeEq inc a (vertices inc a b) b := by
  intro i f hf
  obtain ⟨j,rfl⟩ := hf
  have he : (incidentMatrix inc a i).mulVec (vertices inc a b i)=fun j => b (inc i j) := by
    rw [vertices,Matrix.mulVec_mulVec,Matrix.mul_nonsing_inv _ (hInv i),Matrix.one_mulVec]
  exact congrFun he j
lemma planeEq_vertices (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d) (b : F → ℝ)
    (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det) (h : planeEq inc a p b) :
    p=vertices inc a b := by
  funext i
  have he : (incidentMatrix inc a i).mulVec (p i)=fun j => b (inc i j) := by
    funext j
    exact h i (inc i j) ⟨j,rfl⟩
  have hh := congrArg (fun v => ((incidentMatrix inc a i)⁻¹).mulVec v) he
  dsimp only at hh
  rw [Matrix.mulVec_mulVec,Matrix.nonsing_inv_mul _ (hInv i),Matrix.one_mulVec] at hh
  exact hh
theorem planeEq_iff_vertices (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d) (b : F → ℝ)
    (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det) :
    planeEq inc a p b ↔ p=vertices inc a b := by
  constructor
  · exact planeEq_vertices inc a p b hInv
  · intro h; rw [h]; exact vertices_planeEq inc a b hInv
theorem coplanar_parameter_bijection (inc : V → Fin d → F) (a : F → Vec d)
    (anchor : F → V) (ha : ∀ f, incident inc (anchor f) f)
    (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det) :
    Function.Bijective (fun b : F → ℝ => (⟨vertices inc a b,planeEq_coplanar inc a _ _ (vertices_planeEq inc a b hInv)⟩ :
      {p : V → Vec d // coplanar inc a p})) := by
  constructor
  · intro b b' h
    have hp := congrArg Subtype.val h
    dsimp only at hp
    have he := planeEq_unique_offset inc a (vertices inc a b) anchor ha b (vertices_planeEq inc a b hInv)
    have he' := planeEq_unique_offset inc a (vertices inc a b') anchor ha b' (vertices_planeEq inc a b' hInv)
    rw [hp] at he
    exact he.trans he'.symm
  · intro f
    refine ⟨recoverOffset a f.val anchor,?_⟩
    apply Subtype.ext
    exact (planeEq_vertices inc a f.val _ hInv (planeEq_recover inc a f.val anchor ha f.property)).symm
def normalTangent (a da : F → Vec d) : Prop := ∀ f, a f ⬝ᵥ da f=0
def tangentIncidence (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (dp : V → Vec d) (da : F → Vec d) : Prop :=
  ∀ i j f, incident inc i f → incident inc j f →
    da f ⬝ᵥ (p i-p j)+a f ⬝ᵥ (dp i-dp j)=0
def tangentPlaneEq (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (dp : V → Vec d) (da : F → Vec d) (db : F → ℝ) : Prop :=
  ∀ i f, incident inc i f → da f ⬝ᵥ p i+a f ⬝ᵥ dp i=db f
def recoverOffsetDerivative (a : F → Vec d) (p : V → Vec d) (anchor : F → V)
    (dp : V → Vec d) (da : F → Vec d) : F → ℝ :=
    fun f => da f ⬝ᵥ p (anchor f)+a f ⬝ᵥ dp (anchor f)
lemma tangentPlaneEq_recover (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (anchor : F → V) (ha : ∀ f, incident inc (anchor f) f)
    (dp : V → Vec d) (da : F → Vec d) (h : tangentIncidence inc a p dp da) :
    tangentPlaneEq inc a p dp da (recoverOffsetDerivative a p anchor dp da) := by
  intro i f hi
  have hh := h i (anchor f) f hi (ha f)
  simp only [dotProduct_sub] at hh
  unfold recoverOffsetDerivative
  linarith
lemma tangentPlaneEq_incidence (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (dp : V → Vec d) (da : F → Vec d) (db : F → ℝ) (h : tangentPlaneEq inc a p dp da db) :
    tangentIncidence inc a p dp da := by
  intro i j f hi hj
  simp only [dotProduct_sub]
  linarith [h i f hi,h j f hj]
lemma tangentPlaneEq_unique_offset (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (anchor : F → V) (ha : ∀ f, incident inc (anchor f) f)
    (dp : V → Vec d) (da : F → Vec d) (db : F → ℝ) (h : tangentPlaneEq inc a p dp da db) :
    db=recoverOffsetDerivative a p anchor dp da := by
  funext f
  exact (h (anchor f) f (ha f)).symm
noncomputable def velocity (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (da : F → Vec d) (db : F → ℝ) : V → Vec d :=
  fun i => ((incidentMatrix inc a i)⁻¹).mulVec (fun j => db (inc i j)-da (inc i j) ⬝ᵥ p i)
lemma velocity_tangentPlaneEq (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (da : F → Vec d) (db : F → ℝ) (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det) :
    tangentPlaneEq inc a p (velocity inc a p da db) da db := by
  intro i f hf
  obtain ⟨j,rfl⟩ := hf
  have he : (incidentMatrix inc a i).mulVec (velocity inc a p da db i)=
      fun j => db (inc i j)-da (inc i j) ⬝ᵥ p i := by
    rw [velocity,Matrix.mulVec_mulVec,Matrix.mul_nonsing_inv _ (hInv i),Matrix.one_mulVec]
  have hh : a (inc i j) ⬝ᵥ velocity inc a p da db i=db (inc i j)-da (inc i j) ⬝ᵥ p i := congrFun he j
  linarith
lemma tangentPlaneEq_velocity (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (dp : V → Vec d) (da : F → Vec d) (db : F → ℝ)
    (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det) (h : tangentPlaneEq inc a p dp da db) :
    dp=velocity inc a p da db := by
  funext i
  have he : (incidentMatrix inc a i).mulVec (dp i)=
      fun j => db (inc i j)-da (inc i j) ⬝ᵥ p i := by
    funext j
    change a (inc i j) ⬝ᵥ dp i=_
    linarith [h i (inc i j) ⟨j,rfl⟩]
  have hh := congrArg (fun v => ((incidentMatrix inc a i)⁻¹).mulVec v) he
  dsimp only at hh
  rw [Matrix.mulVec_mulVec,Matrix.nonsing_inv_mul _ (hInv i),Matrix.one_mulVec] at hh
  exact hh
theorem tangent_parameter_bijection (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (anchor : F → V) (ha : ∀ f, incident inc (anchor f) f)
    (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det) :
    Function.Bijective (fun w : {w : (F → Vec d)×(F → ℝ) // normalTangent a w.1} =>
      (⟨(velocity inc a p w.val.1 w.val.2,w.val.1),
      tangentPlaneEq_incidence inc a p _ _ _ (velocity_tangentPlaneEq inc a p _ _ hInv),w.property⟩ :
      {z : (V → Vec d)×(F → Vec d) // tangentIncidence inc a p z.1 z.2 ∧ normalTangent a z.2})) := by
  constructor
  · intro w w' he
    have h := congrArg Subtype.val he
    have hdp := congrArg Prod.fst h
    have hda := congrArg Prod.snd h
    dsimp only at hdp hda
    have hb := tangentPlaneEq_unique_offset inc a p anchor ha _ _ _ (velocity_tangentPlaneEq inc a p w.val.1 w.val.2 hInv)
    have hb' := tangentPlaneEq_unique_offset inc a p anchor ha _ _ _ (velocity_tangentPlaneEq inc a p w'.val.1 w'.val.2 hInv)
    apply Subtype.ext
    apply Prod.ext
    · exact hda
    · rw [hdp,hda] at hb
      exact hb.trans hb'.symm
  · intro z
    refine ⟨⟨(z.val.2,recoverOffsetDerivative a p anchor z.val.1 z.val.2),z.property.2⟩,?_⟩
    apply Subtype.ext
    apply Prod.ext
    · exact (tangentPlaneEq_velocity inc a p _ _ _ hInv
        (tangentPlaneEq_recover inc a p anchor ha z.val.1 z.val.2 z.property.1)).symm
    · rfl
#print axioms coplanar_iff_unique_planeEq
#print axioms planeEq_iff_vertices
#print axioms coplanar_parameter_bijection
#print axioms tangent_parameter_bijection
end HSW

namespace HSW
open Matrix
variable {V F : Type*} {d : ℕ}
def skewAction (a da : Vec d) (z : Vec d) : Vec d :=
    (a ⬝ᵥ z) • da-(da ⬝ᵥ z) • a
lemma skewAction_add (a da z w : Vec d) :
    skewAction a da (z+w)=skewAction a da z+skewAction a da w := by
  unfold skewAction
  rw [dotProduct_add,dotProduct_add]
  simp [add_smul]
  abel
lemma skewAction_sub (a da z w : Vec d) :
    skewAction a da (z-w)=skewAction a da z-skewAction a da w := by
  unfold skewAction
  rw [dotProduct_sub,dotProduct_sub]
  simp [sub_smul]
  abel
lemma skewAction_pair (a da z w : Vec d) :
    (skewAction a da z) ⬝ᵥ w+z ⬝ᵥ (skewAction a da w)=0 := by
  unfold skewAction
  rw [sub_dotProduct,dotProduct_sub]
  simp only [smul_dotProduct,dotProduct_smul]
  rw [dotProduct_comm z da,dotProduct_comm z a]
  ring
lemma skewAction_normal (a da : Vec d) (ha : a ⬝ᵥ a=1) (hda : a ⬝ᵥ da=0) :
    skewAction a da a=da := by
  simp [skewAction,ha,show da ⬝ᵥ a=0 by rwa [dotProduct_comm]]
lemma skewAction_square (a da z : Vec d) : z ⬝ᵥ skewAction a da z=0 := by
  have h := skewAction_pair a da z z
  rw [dotProduct_comm (skewAction a da z) z] at h
  linarith
def removeVelocity (a da t : Vec d) (p : V → Vec d) (dp : V → Vec d) : V → Vec d :=
    fun i => dp i-skewAction a da (p i)-t
def removeNormalDerivative (a da : Vec d) (n dn : F → Vec d) : F → Vec d :=
    fun f => dn f-skewAction a da (n f)
lemma removeVelocity_difference (a da t : Vec d) (p dp : V → Vec d) (i j : V) :
    removeVelocity a da t p dp i-removeVelocity a da t p dp j =
      (dp i-dp j)-skewAction a da (p i-p j) := by
  simp only [removeVelocity,skewAction_sub]
  abel
theorem remove_preserves_incidence (inc : V → Fin d → F) (n : F → Vec d) (p dp : V → Vec d)
    (dn : F → Vec d) (a da t : Vec d)
    (h : tangentIncidence inc n p dp dn) :
    tangentIncidence inc n p (removeVelocity a da t p dp) (removeNormalDerivative a da n dn) := by
  intro i j f hi hj
  rw [removeNormalDerivative,removeVelocity_difference,sub_dotProduct,dotProduct_sub]
  have h1 := h i j f hi hj
  have h2 := skewAction_pair a da (n f) (p i-p j)
  simp only [dotProduct_sub,sub_dotProduct] at h1 h2 ⊢
  linarith
theorem remove_preserves_normal_tangent (n dn : F → Vec d) (a da : Vec d)
    (h : normalTangent n dn) :
    normalTangent n (removeNormalDerivative a da n dn) := by
  intro f
  rw [removeNormalDerivative,dotProduct_sub,h f,skewAction_square,sub_self]
def edgeDerivative (p dp : V → Vec d) (i j : V) : ℝ :=
    (p i-p j) ⬝ᵥ (dp i-dp j)
theorem remove_preserves_edgeDerivative (p dp : V → Vec d) (a da t : Vec d) (i j : V) :
    edgeDerivative p (removeVelocity a da t p dp) i j=edgeDerivative p dp i j := by
  unfold edgeDerivative
  rw [removeVelocity_difference,dotProduct_sub,skewAction_square,sub_zero]
def facetTranslation (a da : Vec d) (p dp : V → Vec d) (i0 : V) : Vec d :=
    (a ⬝ᵥ (dp i0-skewAction a da (p i0))) • a
theorem stationary_facet_gauge (inc : V → Fin d → F) (n : F → Vec d) (p dp : V → Vec d)
    (dn : F → Vec d) (f : F) (i0 : V)
    (hunit : n f ⬝ᵥ n f=1) (htan : normalTangent n dn)
    (hinc : tangentIncidence inc n p dp dn) (hi0 : incident inc i0 f) :
    let a := n f
    let da := dn f
    let t := facetTranslation a da p dp i0
    removeNormalDerivative a da n dn f=0 ∧
    (∀ i, incident inc i f → n f ⬝ᵥ removeVelocity a da t p dp i=0) ∧
    tangentIncidence inc n p (removeVelocity a da t p dp) (removeNormalDerivative a da n dn) ∧
    normalTangent n (removeNormalDerivative a da n dn) ∧
    ∀ i j, edgeDerivative p (removeVelocity a da t p dp) i j=edgeDerivative p dp i j := by
  dsimp only
  refine ⟨?_,?_,remove_preserves_incidence inc n p dp dn _ _ _ hinc,
      remove_preserves_normal_tangent n dn _ _ htan,remove_preserves_edgeDerivative p dp _ _ _⟩
  · simp [removeNormalDerivative,skewAction_normal (n f) (dn f) hunit (htan f)]
  · intro i hi
    have h := hinc i i0 f hi hi0
    have hs := skewAction_pair (n f) (dn f) (n f) (p i-p i0)
    rw [skewAction_normal (n f) (dn f) hunit (htan f),skewAction_sub,dotProduct_sub] at hs
    simp only [dotProduct_sub] at h hs
    unfold removeVelocity facetTranslation
    simp only [dotProduct_sub,dotProduct_smul,hunit,smul_eq_mul,mul_one]
    linarith
#print axioms skewAction_pair
#print axioms stationary_facet_gauge
end HSW

namespace HSW
open Matrix
variable {V F : Type*} {d : ℕ}
def planeTangents (a : F → Vec d) : Submodule ℝ ((F → Vec d)×(F → ℝ)) where
  carrier := {w | normalTangent a w.1}
  zero_mem' := by intro f; simp
  add_mem' := by
    intro w z hw hz
    intro f
    change a f ⬝ᵥ (w.1 f+z.1 f)=0
    rw [dotProduct_add,hw f,hz f,zero_add]
  smul_mem' := by
    intro c w hw
    intro f
    change a f ⬝ᵥ (c • w.1 f)=0
    rw [dotProduct_smul,hw f,smul_zero]
def incidenceTangents (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d) :
    Submodule ℝ ((V → Vec d)×(F → Vec d)) where
  carrier := {z | tangentIncidence inc a p z.1 z.2 ∧ normalTangent a z.2}
  zero_mem' := by
    constructor
    · intro i j f hi hj
      simp
    · intro f
      simp
  add_mem' := by
    intro w z hw hz
    constructor
    · intro i j f hi hj
      change (w.2 f+z.2 f) ⬝ᵥ (p i-p j)+a f ⬝ᵥ ((w.1 i+z.1 i)-(w.1 j+z.1 j))=0
      rw [add_sub_add_comm,add_dotProduct,dotProduct_add]
      linarith [hw.1 i j f hi hj,hz.1 i j f hi hj]
    · intro f
      change a f ⬝ᵥ (w.2 f+z.2 f)=0
      rw [dotProduct_add,hw.2 f,hz.2 f,zero_add]
  smul_mem' := by
    intro c w hw
    constructor
    · intro i j f hi hj
      change (c • w.2 f) ⬝ᵥ (p i-p j)+a f ⬝ᵥ (c • w.1 i-c • w.1 j)=0
      rw [← smul_sub,smul_dotProduct,dotProduct_smul,← smul_add,hw.1 i j f hi hj,smul_zero]
    · intro f
      change a f ⬝ᵥ (c • w.2 f)=0
      rw [dotProduct_smul,hw.2 f,smul_zero]
lemma velocity_add (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (da da' : F → Vec d) (db db' : F → ℝ) :
    velocity inc a p (da+da') (db+db')=velocity inc a p da db+velocity inc a p da' db' := by
  funext i
  unfold velocity
  rw [Pi.add_apply,← Matrix.mulVec_add]
  congr 1
  funext j
  simp [add_dotProduct]
  ring
lemma velocity_smul (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (c : ℝ) (da : F → Vec d) (db : F → ℝ) :
    velocity inc a p (c • da) (c • db)=c • velocity inc a p da db := by
  funext i
  unfold velocity
  rw [Pi.smul_apply,← Matrix.mulVec_smul]
  congr 1
  funext j
  simp [smul_dotProduct,smul_sub]
  ring
noncomputable def tangentLinearMap (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det) :
    planeTangents a →ₗ[ℝ] incidenceTangents inc a p where
  toFun w := ⟨(velocity inc a p w.val.1 w.val.2,w.val.1),
      tangentPlaneEq_incidence inc a p _ _ _ (velocity_tangentPlaneEq inc a p _ _ hInv),w.property⟩
  map_add' := by
    intro w z
    apply Subtype.ext
    apply Prod.ext
    · exact velocity_add inc a p w.val.1 z.val.1 w.val.2 z.val.2
    · rfl
  map_smul' := by
    intro c w
    apply Subtype.ext
    apply Prod.ext
    · exact velocity_smul inc a p c w.val.1 w.val.2
    · rfl
noncomputable def tangentLinearEquiv (inc : V → Fin d → F) (a : F → Vec d) (p : V → Vec d)
    (anchor : F → V) (ha : ∀ f, incident inc (anchor f) f)
    (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det) :
    planeTangents a ≃ₗ[ℝ] incidenceTangents inc a p :=
  LinearEquiv.ofBijective (tangentLinearMap inc a p hInv)
    (tangent_parameter_bijection inc a p anchor ha hInv)
def planeConstraint (a : F → Vec d) : ((F → Vec d)×(F → ℝ)) →ₗ[ℝ] (F → ℝ) where
  toFun w := fun f => a f ⬝ᵥ w.1 f
  map_add' := by intro w z; funext f; exact dotProduct_add _ _ _
  map_smul' := by
    intro c w
    funext f
    change a f ⬝ᵥ (c • w.1 f)=c • (a f ⬝ᵥ w.1 f)
    exact dotProduct_smul c (a f) (w.1 f)
lemma planeConstraint_ker (a : F → Vec d) : (planeConstraint a).ker=planeTangents a := by
  ext w
  rw [LinearMap.mem_ker]
  change (fun f => a f ⬝ᵥ w.1 f)=0 ↔ normalTangent a w.1
  rw [funext_iff]
  rfl
lemma planeConstraint_surjective (a : F → Vec d) (hunit : ∀ f, a f ⬝ᵥ a f=1) :
    Function.Surjective (planeConstraint a) := by
  intro g
  refine ⟨(fun f => g f • a f,0),?_⟩
  funext f
  change a f ⬝ᵥ (g f • a f)=g f
  rw [dotProduct_smul,hunit f,smul_eq_mul,mul_one]
theorem planeTangents_finrank [Fintype F] (a : F → Vec d) (hunit : ∀ f, a f ⬝ᵥ a f=1) :
    Module.finrank ℝ (planeTangents a)=d*Fintype.card F := by
  have hh := LinearMap.finrank_range_add_finrank_ker (planeConstraint a)
  rw [LinearMap.range_eq_top.mpr (planeConstraint_surjective a hunit),finrank_top,planeConstraint_ker] at hh
  simp [Module.finrank_prod,Module.finrank_pi_fintype,Module.finrank_pi,Nat.mul_comm] at hh
  omega
theorem incidenceTangents_finrank [Fintype V] [Fintype F] (inc : V → Fin d → F)
    (a : F → Vec d) (p : V → Vec d) (anchor : F → V)
    (ha : ∀ f, incident inc (anchor f) f) (hInv : ∀ i, IsUnit (incidentMatrix inc a i).det)
    (hunit : ∀ f, a f ⬝ᵥ a f=1) :
    Module.finrank ℝ (incidenceTangents inc a p)=d*Fintype.card F := by
  rw [← (tangentLinearEquiv inc a p anchor ha hInv).finrank_eq,planeTangents_finrank a hunit]
#print axioms tangentLinearEquiv
#print axioms incidenceTangents_finrank
end HSW
