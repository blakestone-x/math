import WF.Spectrum
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.Data.Fintype.Powerset
open scoped BigOperators
open Matrix Finset
namespace WF
noncomputable section
variable {ι Ω : Type*} [Fintype ι] [DecidableEq ι] [Fintype Ω]

def affineBlock (A : Matrix ι ι ℝ) (b : ι→ℝ) : Matrix (Option ι) (Option ι) ℝ
| none,none => 1
| none,some _ => 0
| some i,none => b i
| some i,some j => A i j

def mask {r : ℕ} (i : Index (Option ι) r) : Finset (Fin r) := univ.filter fun k=>(i k).isSome

omit [Fintype ι] [DecidableEq ι] in
theorem mask_mem {r : ℕ} (i : Index (Option ι) r) (k : Fin r) :
    k∈mask i↔(i k).isSome := by simp [mask]

theorem mask_card_le {r : ℕ} (J : Finset (Fin r)) : J.card≤r := by simpa using card_le_univ J

def maskCode {r : ℕ} (J : Finset (Fin r)) : ℕ :=
    (Fintype.equivFin (Finset (Fin r)) J).val

theorem maskCode_lt {r : ℕ} (J : Finset (Fin r)) : maskCode J<Fintype.card (Finset (Fin r)) :=
  (Fintype.equivFin _ J).isLt

theorem maskCode_injective {r : ℕ} : Function.Injective (maskCode (r:=r)) := by
  intro J K h
  exact (Fintype.equivFin _).injective (Fin.ext h)

def maskLabel {r : ℕ} (J : Finset (Fin r)) : ℕ :=
  (r-J.card)*Fintype.card (Finset (Fin r))+maskCode J

theorem maskLabel_card_lt {r : ℕ} {J K : Finset (Fin r)} (h : K.card<J.card) :
    maskLabel J<maskLabel K := by
  have hj := mask_card_le J
  have hk := mask_card_le K
  have hg : r-J.card+1≤r-K.card := by omega
  have hgap := Nat.mul_le_mul_right (Fintype.card (Finset (Fin r))) hg
  rw [Nat.add_mul,one_mul] at hgap
  unfold maskLabel
  have hcode := maskCode_lt J
  omega

theorem maskLabel_injective {r : ℕ} : Function.Injective (maskLabel (r:=r)) := by
  intro J K he
  have hc : J.card=K.card := by
    rcases lt_trichotomy J.card K.card with h|h|h
    · exact ((maskLabel_card_lt h).ne he.symm).elim
    · exact h
    · exact ((maskLabel_card_lt h).ne he).elim
  unfold maskLabel at he
  rw [hc] at he
  exact maskCode_injective (Nat.add_left_cancel he)

theorem maskLabel_antitone {r : ℕ} {J K : Finset (Fin r)} (h : J⊆K) :
    maskLabel K≤maskLabel J := by
  by_cases he : J=K
  · simp [he]
  · exact (maskLabel_card_lt (card_lt_card (ssubset_of_subset_of_ne h he))).le

def label {r : ℕ} (i : Index (Option ι) r) := maskLabel (mask i)

omit [Fintype ι] [DecidableEq ι] in
theorem tensor_affine_zero {r : ℕ} (A : Matrix ι ι ℝ) (b : ι→ℝ)
    (i j : Index (Option ι) r) (h : ¬mask j⊆mask i) :
    tensor r (affineBlock A b) i j=0 := by
  obtain ⟨k,hj,hi⟩ := not_subset.mp h
  rw [mask_mem] at hj hi
  have hnone : i k=none := by cases h : i k <;> simp_all
  obtain ⟨a,ha⟩ : ∃ a,j k=some a := by cases h : j k <;> simp_all
  unfold tensor
  exact prod_eq_zero (mem_univ k) (by rw [hnone,ha];rfl)

omit [Fintype ι] [DecidableEq ι] in
theorem tensor_affine_triangular {r : ℕ} (A : Matrix ι ι ℝ) (b : ι→ℝ) :
    (tensor r (affineBlock A b)).BlockTriangular (label (r:=r)) := by
  intro i j hij
  apply tensor_affine_zero
  intro h
  exact (not_lt_of_ge (maskLabel_antitone h)) hij

def fullMean (r : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (b : Ω→ι→ℝ) :
    Matrix (Index (Option ι) r) (Index (Option ι) r) ℝ := tensorMean r w (fun o=>affineBlock (A o) (b o))

omit [Fintype ι] [DecidableEq ι] in
theorem fullMean_triangular (r : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (b : Ω→ι→ℝ) :
    (fullMean r w A b).BlockTriangular (label (r:=r)) := by
  intro i j hij
  unfold fullMean tensorMean
  rw [Matrix.sum_apply]
  apply Finset.sum_eq_zero
  intro o _
  simp [Matrix.smul_apply,tensor_affine_triangular (A o) (b o) hij]

def liftMask {r : ℕ} (J : Finset (Fin r)) (x : J→ι) : Index (Option ι) r :=
  fun k=>if h : k∈J then some (x ⟨k,h⟩) else none

omit [Fintype ι] [DecidableEq ι] in
theorem mask_lift {r : ℕ} (J : Finset (Fin r)) (x : J→ι) : mask (liftMask J x)=J := by
  ext k
  rw [mask_mem]
  unfold liftMask
  split <;> simp_all

abbrev Sector (J : Finset (Fin r)) (ι : Type*) := {i : Index (Option ι) r // mask i=J}

def restrictMask {r : ℕ} {J : Finset (Fin r)} (i : Sector J ι) : J→ι := fun k=>
  (i.val k.val).get (by rw [←mask_mem,i.property];exact k.property)

omit [Fintype ι] [DecidableEq ι] in
theorem restrict_lift {r : ℕ} (J : Finset (Fin r)) (x : J→ι) :
    restrictMask (⟨liftMask J x,mask_lift J x⟩ : Sector J ι)=x := by
  funext k
  simp [restrictMask,liftMask,k.property]

omit [Fintype ι] [DecidableEq ι] in
theorem lift_restrict {r : ℕ} (J : Finset (Fin r)) (i : Sector J ι) :
    liftMask J (restrictMask i)=i.val := by
  funext k
  by_cases hk : k∈J
  · simp only [liftMask,hk,dif_pos,restrictMask]
    exact Option.some_get _
  · have hnone : i.val k=none := by
      have hni : k∉mask i.val := by rw [i.property];exact hk
      rw [mask_mem] at hni
      cases h : i.val k <;> simp_all
    simp [liftMask,hk,hnone]

def sectorEquiv {r : ℕ} (J : Finset (Fin r)) : Sector J ι ≃ (J→ι) :=
  ⟨restrictMask,fun x=>⟨liftMask J x,mask_lift J x⟩,
    fun i=>Subtype.ext (lift_restrict J i),restrict_lift J⟩

omit [Fintype ι] [DecidableEq ι] in
theorem tensor_lift_entry {r : ℕ} (J : Finset (Fin r)) (A : Matrix ι ι ℝ) (b : ι→ℝ) (x y : J→ι) :
    tensor r (affineBlock A b) (liftMask J x) (liftMask J y)=∏ k : J,A (x k) (y k) := by
  unfold tensor
  rw [←Finset.prod_filter_of_ne (p:=fun k=>k∈J)]
  · rw [filter_mem_eq_inter,univ_inter,←Finset.prod_coe_sort]
    apply Finset.prod_congr rfl
    intro k _
    simp [liftMask,k.property,affineBlock]
  · intro k _ hn
    by_contra hk
    exact hn (by simp [liftMask,hk,affineBlock])

end
end WF

#print axioms WF.affineBlock
#print axioms WF.mask
#print axioms WF.mask_mem
#print axioms WF.mask_card_le
#print axioms WF.maskCode
#print axioms WF.maskCode_lt
#print axioms WF.maskCode_injective
#print axioms WF.maskLabel
#print axioms WF.maskLabel_card_lt
#print axioms WF.maskLabel_injective
#print axioms WF.maskLabel_antitone
#print axioms WF.label
#print axioms WF.tensor_affine_zero
#print axioms WF.tensor_affine_triangular
#print axioms WF.fullMean
#print axioms WF.fullMean_triangular
#print axioms WF.liftMask
#print axioms WF.mask_lift
#print axioms WF.Sector
#print axioms WF.restrictMask
#print axioms WF.restrict_lift
#print axioms WF.lift_restrict
#print axioms WF.sectorEquiv
#print axioms WF.tensor_lift_entry
