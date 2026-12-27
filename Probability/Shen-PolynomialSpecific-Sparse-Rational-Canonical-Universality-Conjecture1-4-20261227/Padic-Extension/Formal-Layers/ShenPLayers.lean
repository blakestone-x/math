import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.Quotient.Pi
import Mathlib.Data.Int.Basic
import Mathlib.Algebra.Module.ZMod
import Mathlib.Tactic

noncomputable section
open Finset
open scoped BigOperators
namespace ShenPLayers

variable {G : Type*} [AddCommGroup G]
variable {n e : ℕ}

/-- Actual p-power subgroup p^j G, without a freeness assumption. -/
def pLayer (p : ℤ) (j : ℕ) : Submodule ℤ G :=
  LinearMap.range ((p^j) • (LinearMap.id : G→ₗ[ℤ]G))

theorem mem_pLayer (p : ℤ) (j : ℕ) (x : G) :
    x∈pLayer p j ↔ ∃ y : G,p^j • y=x := Iff.rfl

theorem pLayer_zero (p : ℤ) : pLayer (G:=G) p 0=⊤ := by
  ext x
  simp [mem_pLayer]

theorem pLayer_succ_le (p : ℤ) (j : ℕ) : pLayer (G:=G) p (j+1)≤pLayer p j := by
  intro x hx
  obtain ⟨y,rfl⟩ := (mem_pLayer p (j+1) x).1 hx
  exact (mem_pLayer p j _).2 ⟨p • y,by rw [smul_smul,pow_succ]⟩

theorem pLayer_endomorphism (p : ℤ) (j : ℕ) (T : G→ₗ[ℤ]G)
    (x : G) (hx : x∈pLayer p j) : T x∈pLayer p j := by
  obtain ⟨y,rfl⟩ := (mem_pLayer p j x).1 hx
  exact (mem_pLayer p j _).2 ⟨T y,(map_smul T _ _).symm⟩

theorem p_mul_layer (p : ℤ) (j : ℕ) (x : G)
    (hx : x∈pLayer p j) : p • x∈pLayer p (j+1) := by
  obtain ⟨y,rfl⟩ := (mem_pLayer p j x).1 hx
  exact (mem_pLayer p (j+1) _).2 ⟨y,by rw [smul_smul,pow_succ,mul_comm]⟩

theorem pLayer_annihilated (p : ℤ) (k : ℕ) (ha : ∀ x : G,p^k • x=0) :
    pLayer (G:=G) p k=⊥ := by
  ext x
  simp only [mem_pLayer,Submodule.mem_bot]
  constructor
  · rintro ⟨y,hy⟩; rw [←hy,ha]
  · intro hx; subst x; exact ⟨0,smul_zero _⟩

def layerQuot (p : ℤ) (j : ℕ) := G ⧸ pLayer (G:=G) p (j+1)

instance (p : ℤ) (j : ℕ) : AddCommGroup (layerQuot (G:=G) p j) :=
  inferInstanceAs (AddCommGroup (G ⧸ pLayer p (j+1)))

instance (p : ℤ) (j : ℕ) : Module ℤ (layerQuot (G:=G) p j) :=
  inferInstanceAs (Module ℤ (G ⧸ pLayer p (j+1)))

def piLayer (p : ℤ) (j : ℕ) : G→ₗ[ℤ]layerQuot (G:=G) p j :=
  (pLayer p (j+1)).mkQ

theorem piLayer_zero_iff (p : ℤ) (j : ℕ) (x : G) :
    piLayer p j x=0 ↔ x∈pLayer p (j+1) :=
  Submodule.Quotient.mk_eq_zero (pLayer p (j+1))

/-- Actual p^j G / p^(j+1)G as image in ambient quotient. -/
def grade (p : ℤ) (j : ℕ) : Submodule ℤ (layerQuot (G:=G) p j) :=
  (pLayer p j).map (piLayer p j)

theorem grade_p_killed (p : ℤ) (j : ℕ) (q : layerQuot (G:=G) p j)
    (hq : q∈grade p j) : p • q=0 := by
  obtain ⟨x,hx,rfl⟩ := Submodule.mem_map.mp hq
  rw [←map_smul]
  exact (piLayer_zero_iff p j _).2 (p_mul_layer p j x hx)

def quotT (p : ℤ) (j : ℕ) (T : G→ₗ[ℤ]G) :
    layerQuot (G:=G) p j→ₗ[ℤ]layerQuot (G:=G) p j :=
  (pLayer p (j+1)).liftQ ((piLayer p j).comp T) (by
    intro x hx
    exact (piLayer_zero_iff p j _).2 (pLayer_endomorphism p (j+1) T x hx))

theorem quotT_natural (p : ℤ) (j : ℕ) (T : G→ₗ[ℤ]G) (x : G) :
    quotT p j T (piLayer p j x)=piLayer p j (T x) := rfl

theorem grade_T_invariant (p : ℤ) (j : ℕ) (T : G→ₗ[ℤ]G)
    (q : layerQuot (G:=G) p j) (hq : q∈grade p j) :
    quotT p j T q∈grade p j := by
  obtain ⟨x,hx,rfl⟩ := Submodule.mem_map.mp hq
  rw [quotT_natural]
  exact Submodule.mem_map.mpr ⟨T x,pLayer_endomorphism p j T x hx,rfl⟩

theorem grade_coeff_mod_p (p a b : ℤ) (j : ℕ) (q : layerQuot (G:=G) p j)
    (hq : q∈grade p j) (hab : p∣a-b) : a • q=b • q := by
  obtain ⟨c,hc⟩ := hab
  apply sub_eq_zero.mp
  rw [←sub_smul,hc,mul_comm,←smul_smul,grade_p_killed p j q hq,smul_zero]

def scaleToGrade (p : ℤ) (j : ℕ) : G→ₗ[ℤ] grade (G:=G) p j :=
  (((piLayer p j).comp (p^j • (LinearMap.id : G→ₗ[ℤ]G))).codRestrict (grade p j)
    (fun x=>Submodule.mem_map.mpr ⟨p^j • x,(mem_pLayer p j _).2 ⟨x,rfl⟩,rfl⟩))

/-- Exact canonical surjection from the first layer G/pG onto every p-layer. -/
def firstLayerToGrade (p : ℤ) (j : ℕ) : layerQuot (G:=G) p 0→ₗ[ℤ] grade (G:=G) p j :=
  (pLayer p (0+1)).liftQ (scaleToGrade p j) (by
    intro x hx
    obtain ⟨y,hy⟩ := (mem_pLayer p (0+1) x).1 hx
    rw [LinearMap.mem_ker]
    apply Subtype.ext
    change piLayer p j (p^j • x)=0
    rw [←hy,smul_smul]
    apply (piLayer_zero_iff p j _).2
    exact (mem_pLayer p (j+1) _).2 ⟨y,by simp [pow_succ]⟩)

theorem firstLayerToGrade_surjective (p : ℤ) (j : ℕ) :
    Function.Surjective (firstLayerToGrade (G:=G) p j) := by
  intro q
  obtain ⟨x,hx,hxq⟩ := Submodule.mem_map.mp q.property
  obtain ⟨y,hy⟩ := (mem_pLayer p j x).1 hx
  refine ⟨piLayer p 0 y,?_⟩
  apply Subtype.ext
  change piLayer p j (p^j • y)=q
  rw [hy,hxq]

def gradeT (p : ℤ) (j : ℕ) (T : G→ₗ[ℤ]G) : grade (G:=G) p j→ₗ[ℤ]grade (G:=G) p j :=
  ((quotT p j T).comp (grade p j).subtype).codRestrict (grade p j)
    (fun q=>grade_T_invariant p j T q q.property)

theorem firstLayerToGrade_intertwines (p : ℤ) (j : ℕ) (T : G→ₗ[ℤ]G)
    (q : layerQuot (G:=G) p 0) :
    firstLayerToGrade p j (quotT p 0 T q)=gradeT p j T (firstLayerToGrade p j q) := by
  obtain ⟨x,rfl⟩ := (Submodule.mkQ_surjective (pLayer (G:=G) p (0+1))) q
  apply Subtype.ext
  change piLayer p j (p^j • T x)=quotT p j T (piLayer p j (p^j • x))
  simp [quotT_natural,map_smul]

abbrev Slot (e n : ℕ) := Sum (Fin n) (Fin (e-1)×Fin n)

def residual (D : Fin n→Fin n→ℤ) (T : G→ₗ[ℤ]G) (x : Fin n→G) (i : Fin n) : G :=
  (∑ j,D i j • x j)-T (x i)

def slotValue (D : Fin n→Fin n→ℤ) (T : G→ₗ[ℤ]G) (x : Fin n→G) : Slot e n→G
  | Sum.inl i => x i
  | Sum.inr p => residual D T x p.2

def slotRestriction (D : Fin n→Fin n→ℤ) (T : G→ₗ[ℤ]G) (I : Finset (Slot e n)) :
    (Fin n→G)→ₗ[ℤ](I→G) where
  toFun x := fun t=>slotValue D T x t.val
  map_add' x y := by
    ext t
    obtain ⟨t,ht⟩ := t
    cases t with
    | inl i => rfl
    | inr p =>
      simp only [slotValue,residual,Pi.add_apply,smul_add,sum_add_distrib,map_add]
      abel
  map_smul' c x := by
    ext t
    obtain ⟨t,ht⟩ := t
    cases t with
    | inl i => rfl
    | inr p =>
      simp only [slotValue,residual,Pi.smul_apply,RingHom.id_apply,map_smul,smul_sub,smul_sum,smul_smul]
      congr 1
      apply sum_congr rfl
      intro i _
      rw [mul_comm]

theorem residual_in_layer (p : ℤ) (j : ℕ) (D : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (x : Fin n→G) (hx : ∀ i,x i∈pLayer p j) (i : Fin n) :
    residual D T x i∈pLayer p j := by
  unfold residual
  apply Submodule.sub_mem
  · exact Submodule.sum_mem _ (fun a _=>Submodule.smul_mem _ _ (hx a))
  · exact pLayer_endomorphism p j T _ (hx i)

theorem residual_quotient_natural (p : ℤ) (j : ℕ) (D : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (x : Fin n→G) (i : Fin n) :
    piLayer p j (residual D T x i) =
      residual D (quotT p j T) (fun a=>piLayer p j (x a)) i := by
  simp only [residual,map_sub,map_sum,map_smul,quotT_natural]

theorem slot_quotient_natural (p : ℤ) (j : ℕ) (D : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (x : Fin n→G) (t : Slot e n) :
    piLayer p j (slotValue D T x t)=slotValue D (quotT p j T) (fun a=>piLayer p j (x a)) t := by
  cases t with
  | inl i => rfl
  | inr q => exact residual_quotient_natural p j D T x q.2

theorem layer_slot_mod_p (p : ℤ) (j : ℕ) (D D' : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (x : Fin n→layerQuot (G:=G) p j)
    (hx : ∀ i,x i∈grade p j) (hD : ∀ i k,p∣D i k-D' i k) (t : Slot e n) :
    slotValue D (quotT p j T) x t=slotValue D' (quotT p j T) x t := by
  cases t with
  | inl i => rfl
  | inr q =>
    change (∑ a,D q.2 a • x a)-(quotT p j T) (x q.2) =
      (∑ a,D' q.2 a • x a)-(quotT p j T) (x q.2)
    congr 1
    apply sum_congr rfl
    intro a _
    exact grade_coeff_mod_p p _ _ j _ (hx a) (hD q.2 a)

/-- Per-layer information-set hypothesis is on the actual quotient p^jG /
p^(j+1)G, represented as the grade submodule inside the ambient quotient.
The same selected slot index set I applies to every layer. -/
def layerInformation (p : ℤ) (j : ℕ) (D : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (I : Finset (Slot e n)) : Prop :=
  ∀ x : Fin n→layerQuot (G:=G) p j,
    (∀ i,x i∈grade p j) →
    (∀ t∈I,slotValue D (quotT p j T) x t=0) → x=0

theorem layer_information_mod_p (p : ℤ) (j : ℕ) (D D' : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (I : Finset (Slot e n)) (hD : ∀ i k,p∣D i k-D' i k) :
    layerInformation p j D T I ↔ layerInformation p j D' T I := by
  constructor
  · intro h x hx ht
    apply h x hx
    intro t hm
    rw [layer_slot_mod_p p j D D' T x hx hD]
    exact ht t hm
  · intro h x hx ht
    apply h x hx
    intro t hm
    rw [←layer_slot_mod_p p j D D' T x hx hD]
    exact ht t hm

theorem p_layer_step (p : ℤ) (j : ℕ) (D : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (I : Finset (Slot e n)) (x : Fin n→G)
    (hx : ∀ i,x i∈pLayer p j) (hz : ∀ t∈I,slotValue D T x t=0)
    (hinfo : layerInformation p j D T I) :
    ∀ i,x i∈pLayer p (j+1) := by
  have hh : (fun i=>piLayer p j (x i))=0 := by
    apply hinfo
    · exact fun i=>Submodule.mem_map.mpr ⟨x i,hx i,rfl⟩
    · intro t ht
      rw [←slot_quotient_natural p j D T x t,hz t ht,map_zero]
  intro i
  exact (piLayer_zero_iff p j (x i)).1 (congrFun hh i)

theorem all_layers_information_zero (p : ℤ) (k : ℕ) (D : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (I : Finset (Slot e n))
    (ha : ∀ x : G,p^k • x=0) (hinfo : ∀ j<k,layerInformation p j D T I)
    (x : Fin n→G) (hz : ∀ t∈I,slotValue D T x t=0) : x=0 := by
  have hmem : ∀ j≤k,∀ i,x i∈pLayer p j := by
    intro j hj
    induction j with
    | zero => intro i; rw [pLayer_zero]; exact Submodule.mem_top
    | succ j ih =>
      exact p_layer_step p j D T I x (ih (by omega)) hz (hinfo j (by omega))
  have h := hmem k le_rfl
  rw [pLayer_annihilated p k ha] at h
  ext i
  exact (Submodule.mem_bot ℤ).mp (h i)

/-- Actual lifting of a common residue information set to the finite p-group
graph code, via all p-layers; no division by p or choice of lifts in a quotient. -/
theorem p_adic_information_injective (p : ℤ) (k : ℕ) (D : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (I : Finset (Slot e n))
    (ha : ∀ x : G,p^k • x=0) (hinfo : ∀ j<k,layerInformation p j D T I) :
    Function.Injective (slotRestriction D T I) := by
  apply LinearMap.ker_eq_bot.mp
  rw [LinearMap.ker_eq_bot']
  intro x hx
  apply all_layers_information_zero p k D T I ha hinfo x
  intro t ht
  exact congrFun hx ⟨t,ht⟩

-- Each actual quotient layer is naturally a ZMod p module (a vector
-- space when p is prime), and the first-layer surjection is linear.
def gradeModule (p : ℕ) (j : ℕ) : Module (ZMod p) (grade (G:=G) (p:ℤ) j) :=
  AddCommGroup.zmodModule (fun x=>by
    apply Subtype.ext
    change p • (x : layerQuot (G:=G) (p:ℤ) j)=0
    exact_mod_cast grade_p_killed (p:ℤ) j _ x.property)

def firstModule (p : ℕ) : Module (ZMod p) (layerQuot (G:=G) (p:ℤ) 0) :=
  AddCommGroup.zmodModule (fun q=>by
    obtain ⟨x,rfl⟩ := (Submodule.mkQ_surjective (pLayer (G:=G) (p:ℤ) (0+1))) q
    change p • piLayer (p:ℤ) 0 x=0
    have hh : (p:ℤ) • piLayer (p:ℤ) 0 x=0 := by
      rw [←map_smul]
      exact (piLayer_zero_iff (p:ℤ) 0 _).2 ((mem_pLayer (p:ℤ) 1 _).2 ⟨x,by simp⟩)
    exact_mod_cast hh)

theorem actual_ZMod_layer_surjection (p : ℕ) (j : ℕ)
    (T : G→ₗ[ℤ]G) :
    letI := firstModule (G:=G) p
    letI := gradeModule (G:=G) p j
    ∃ L : layerQuot (G:=G) (p:ℤ) 0→ₗ[ZMod p]grade (G:=G) (p:ℤ) j,
      Function.Surjective L ∧
      ∀ q,L (quotT (p:ℤ) 0 T q)=gradeT (p:ℤ) j T (L q) := by
  letI := firstModule (G:=G) p
  letI := gradeModule (G:=G) p j
  refine ⟨(firstLayerToGrade (G:=G) (p:ℤ) j).toAddMonoidHom.toZModLinearMap p,?_⟩
  exact ⟨firstLayerToGrade_surjective (p:ℤ) j,firstLayerToGrade_intertwines (p:ℤ) j T⟩

-- Coercion of the true graded quotient submodule commutes with every
-- selected position, including repeated residual slots.
theorem grade_slot_natural (p : ℤ) (j : ℕ) (D : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (x : Fin n→grade (G:=G) p j) (t : Slot e n) :
    (↑(slotValue D (gradeT p j T) x t) : layerQuot (G:=G) p j)=
      slotValue D (quotT p j T) (fun a=>(x a : layerQuot (G:=G) p j)) t := by
  cases t with
  | inl i => rfl
  | inr q =>
    change (grade p j).subtype (residual D (gradeT p j T) x q.2)=_
    simp only [residual,map_sub,map_sum,map_smul,slotValue]
    rfl

theorem layerInformation_iff_grade_injective (p : ℤ) (j : ℕ) (D : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (I : Finset (Slot e n)) :
    layerInformation p j D T I ↔ Function.Injective (slotRestriction D (gradeT p j T) I) := by
  constructor
  · intro h
    apply LinearMap.ker_eq_bot.mp
    rw [LinearMap.ker_eq_bot']
    intro x hx
    have hh : (fun i=>(x i : layerQuot (G:=G) p j))=0 := by
      apply h
      · exact fun i=>(x i).property
      · intro t ht
        rw [←grade_slot_natural p j D T x t]
        have he := congrFun hx ⟨t,ht⟩
        change slotValue D (gradeT p j T) x t=0 at he
        rw [he]
        rfl
    ext i
    exact congrFun hh i
  · intro h x hx ht
    let y : Fin n→grade (G:=G) p j := fun i=>⟨x i,hx i⟩
    have hy : slotRestriction D (gradeT p j T) I y=0 := by
      ext t
      change (↑(slotValue D (gradeT p j T) y t.val) : layerQuot (G:=G) p j)=0
      rw [grade_slot_natural p j D T y t.val]
      exact ht t.val t.property
    have hz : y=0 := h (hy.trans (map_zero _).symm)
    ext i
    exact congrArg Subtype.val (congrFun hz i)

-- Same reduced modal matrix D' determines every graded layer; the actual
-- unreduced D over a p^k-annihilated group then has injective restriction.
theorem common_residue_information_lifts (p : ℤ) (k : ℕ) (D D' : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (I : Finset (Slot e n))
    (ha : ∀ x : G,p^k • x=0) (hD : ∀ i j,p∣D i j-D' i j)
    (hinfo : ∀ j<k,Function.Injective (slotRestriction D' (gradeT p j T) I)) :
    Function.Injective (slotRestriction D T I) := by
  apply p_adic_information_injective p k D T I ha
  intro j hj
  exact (layer_information_mod_p p j D D' T I hD).2
    ((layerInformation_iff_grade_injective p j D' T I).2 (hinfo j hj))

-- Same theorem in the actual ZMod p linear structure of each graded
-- quotient (so for prime p these are the F_p information sets).
theorem common_ZMod_information_lifts (p : ℕ) (k : ℕ) (D D' : Fin n→Fin n→ℤ)
    (T : G→ₗ[ℤ]G) (I : Finset (Slot e n))
    (ha : ∀ x : G,(p:ℤ)^k • x=0) (hD : ∀ i j,(p:ℤ)∣D i j-D' i j)
    (hinfo : ∀ j<k,
      letI := gradeModule (G:=G) p j
      Function.Injective ((slotRestriction D' (gradeT (p:ℤ) j T) I).toAddMonoidHom.toZModLinearMap p)) :
    Function.Injective (slotRestriction D T I) := by
  apply common_residue_information_lifts (p:ℤ) k D D' T I ha hD
  intro j hj
  letI := gradeModule (G:=G) p j
  exact hinfo j hj

#print axioms mem_pLayer
#print axioms pLayer_zero
#print axioms pLayer_succ_le
#print axioms pLayer_endomorphism
#print axioms p_mul_layer
#print axioms pLayer_annihilated
#print axioms piLayer_zero_iff
#print axioms grade_p_killed
#print axioms quotT_natural
#print axioms grade_T_invariant
#print axioms grade_coeff_mod_p
#print axioms firstLayerToGrade_surjective
#print axioms firstLayerToGrade_intertwines
#print axioms residual_in_layer
#print axioms residual_quotient_natural
#print axioms slot_quotient_natural
#print axioms layer_slot_mod_p
#print axioms layer_information_mod_p
#print axioms p_layer_step
#print axioms all_layers_information_zero
#print axioms p_adic_information_injective
#print axioms actual_ZMod_layer_surjection
#print axioms grade_slot_natural
#print axioms layerInformation_iff_grade_injective
#print axioms common_residue_information_lifts
#print axioms common_ZMod_information_lifts

end ShenPLayers
