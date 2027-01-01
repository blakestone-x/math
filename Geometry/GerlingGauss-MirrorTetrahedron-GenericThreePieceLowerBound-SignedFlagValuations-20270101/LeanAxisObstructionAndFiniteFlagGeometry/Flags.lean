import Core
import Mathlib.Analysis.SpecialFunctions.Sqrt
open BigOperators
namespace Gerling
noncomputable section
def pointMass {X : Type*} [DecidableEq X] (x y : X) : ℤ := if x=y then 1 else 0
def signedAtom (s t : ℝ) : ℤ := pointMass s t-pointMass (-s) t
theorem pointMass_bounds {X : Type*} [DecidableEq X] (x y : X) : 0≤pointMass x y ∧ pointMass x y≤1 := by
  unfold pointMass; split <;> norm_num
theorem signedAtom_bounds (s t : ℝ) : -1≤signedAtom s t ∧ signedAtom s t≤1 := by
  unfold signedAtom
  have h₁:=pointMass_bounds s t; have h₂:=pointMass_bounds (-s) t
  omega
theorem signedAtom_injective (s t : ℝ) (h : ∀ x,signedAtom s x=signedAtom t x) : s=t := by
  by_contra hne
  by_cases hs : s=0
  · have ht : t≠0 := by intro he; exact hne (hs.trans he.symm)
    have hh := h t
    have hnt : -t≠t := by intro H; apply ht; linarith
    simp [signedAtom,pointMass,hs,Ne.symm ht,hnt] at hh
  · have hns : -s≠s := by intro H; apply hs; linarith
    have hh := h s
    by_cases he : -t=s <;> simp [signedAtom,pointMass,hns,Ne.symm hne,he] at hh
def areaFlag (A : Faces→ℝ) (n : Faces→V) (v : V) (x : ℝ) : ℝ :=
    ∑ i,A i*(signedAtom (dot v (n i)) x:ℝ)
theorem areaFlag_separates_projection (A : Faces→ℝ) (n : Faces→V) (v w : V)
    (hA : areaIndependent A) (he : ∀ x,areaFlag A n v x=areaFlag A n w x) :
    ∀ i,dot v (n i)=dot w (n i) := by
  intro i
  apply signedAtom_injective
  intro x
  let c : Faces→ℤ := fun j=>signedAtom (dot v (n j)) x-signedAtom (dot w (n j)) x
  have hc : ∀ j,-2≤c j ∧ c j≤2 := by
    intro j
    have h₁:=signedAtom_bounds (dot v (n j)) x
    have h₂:=signedAtom_bounds (dot w (n j)) x
    dsimp [c]; omega
  have hz : ∑ j,(c j:ℝ)*A j=0 := by
    simp only [c,Int.cast_sub,sub_mul,Finset.sum_sub_distrib]
    have hh := he x
    unfold areaFlag at hh
    simpa only [mul_comm (A _)] using sub_eq_zero.mpr hh
  by_contra h
  exact hA c hc ⟨i,sub_ne_zero.mpr h⟩ hz
theorem same_normal_projections_axis_equal (n : Faces→V) (v w : V)
    (hspan : ∃ i j k,triple (n i) (n j) (n k)≠0)
    (he : ∀ i,dot v (n i)=dot w (n i)) : v=w := by
  let z := v-w
  have hz : ∀ i,dot z (n i)=0 := by
    intro i
    dsimp [z,dot]
    have h := he i
    unfold dot at h
    linarith
  have hzz : dot z z=0 := by
    obtain ⟨i,j,k,hT⟩:=hspan
    have hC := congrArg (dot z) (cramer_identity (n i) (n j) (n k) z)
    rw [dot_smul_right,dot_add_right,dot_add_right,dot_smul_right,dot_smul_right,dot_smul_right,hz,hz,hz] at hC
    simp only [mul_zero,add_zero] at hC
    exact (mul_eq_zero.mp hC).resolve_left hT
  have h0 : z=0 := by
    unfold dot at hzz
    have h0 : z 0=0 := by nlinarith [sq_nonneg (z 0),sq_nonneg (z 1),sq_nonneg (z 2)]
    have h1 : z 1=0 := by nlinarith [sq_nonneg (z 0),sq_nonneg (z 1),sq_nonneg (z 2)]
    have h2 : z 2=0 := by nlinarith [sq_nonneg (z 0),sq_nonneg (z 1),sq_nonneg (z 2)]
    funext x; fin_cases x <;> assumption
  exact sub_eq_zero.mp h0
def edgeI : Fin 6→Faces := ![2,0,1,1,0,0]
def edgeJ : Fin 6→Faces := ![3,1,3,2,3,2]
theorem edge_pair_complete : ∀ i j : Faces,i≠j → ∃ e : Fin 6,(edgeI e=i ∧ edgeJ e=j) ∨ (edgeI e=j ∧ edgeJ e=i) := by decide
def lengthIndependent (L : Fin 6→ℝ) : Prop :=
    ∀ c : Fin 6→ℤ,(∀ i,-1≤c i ∧ c i≤1) → (∃ i,c i≠0) → (∑ i,(c i:ℝ)*L i)≠0
def signInt (r : ℝ) : ℤ := if 0<r then 1 else if r<0 then -1 else 0
theorem signInt_eq_zero_iff (r : ℝ) : signInt r=0 ↔ r=0 := by
  unfold signInt
  split <;> rename_i h
  · simp; exact ne_of_gt h
  · split <;> rename_i h'
    · simp; exact ne_of_lt h'
    · have : r=0 := by linarith
      simp [this]
def conormal (n m : V) : V := (Real.sqrt (1-(dot n m)^2))⁻¹ • (m-dot n m • n)
def edgeAtom (v n m : V) : ℝ×ℝ := (|dot v n|,|dot v (conormal n m)|)
def edgeCoeff (v : V) (n : Faces→V) (e : Fin 6) (x : ℝ×ℝ) : ℤ :=
    signInt (triple v (n (edgeI e)) (n (edgeJ e))) *
      (pointMass (edgeAtom v (n (edgeI e)) (n (edgeJ e))) x-
       pointMass (edgeAtom v (n (edgeJ e)) (n (edgeI e))) x)
def edgeFlag (L : Fin 6→ℝ) (v : V) (n : Faces→V) (x : ℝ×ℝ) : ℝ :=
    ∑ e,L e*(edgeCoeff v n e x:ℝ)
theorem edgeCoeff_bounds (v : V) (n : Faces→V) (e : Fin 6) (x : ℝ×ℝ) :
    -1≤edgeCoeff v n e x ∧ edgeCoeff v n e x≤1 := by
  unfold edgeCoeff signInt
  split
  · simp only [one_mul]
    have h₁:=pointMass_bounds (edgeAtom v (n (edgeI e)) (n (edgeJ e))) x
    have h₂:=pointMass_bounds (edgeAtom v (n (edgeJ e)) (n (edgeI e))) x
    omega
  · split
    · simp only [neg_one_mul]
      have h₁:=pointMass_bounds (edgeAtom v (n (edgeI e)) (n (edgeJ e))) x
      have h₂:=pointMass_bounds (edgeAtom v (n (edgeJ e)) (n (edgeI e))) x
      omega
    · simp
theorem edgeFlag_zero_axisAlternatives (L : Fin 6→ℝ) (v : V) (n : Faces→V)
    (hL : lengthIndependent L) (hz : ∀ x,edgeFlag L v n x=0) :
    axisAlternatives v n := by
  have hcoeff : ∀ e x,edgeCoeff v n e x=0 := by
    intro e x
    by_contra h
    apply hL (fun j=>edgeCoeff v n j x) (fun j=>edgeCoeff_bounds v n j x) ⟨e,h⟩
    simpa [edgeFlag,mul_comm] using hz x
  have he (e : Fin 6) : triple v (n (edgeI e)) (n (edgeJ e))=0 ∨
      |dot v (n (edgeI e))|=|dot v (n (edgeJ e))| := by
    by_cases h : triple v (n (edgeI e)) (n (edgeJ e))=0
    · exact Or.inl h
    · right
      have hh := hcoeff e (edgeAtom v (n (edgeI e)) (n (edgeJ e)))
      unfold edgeCoeff at hh
      have hd := (mul_eq_zero.mp hh).resolve_left ((signInt_eq_zero_iff _).not.mpr h)
      unfold pointMass at hd
      simp only [if_true] at hd
      split at hd
      · rename_i eq
        exact congrArg Prod.fst eq.symm
      · norm_num at hd
  intro i j hij
  have H : triple v (n i) (n j)=0 ∨ |dot v (n i)|=|dot v (n j)| := by
    obtain ⟨e,heq⟩:=edge_pair_complete i j hij
    rcases heq with ⟨hi,hj⟩|⟨hi,hj⟩
    · simpa [hi,hj] using he e
    · have hh:=he e
      rw [hi,hj,triple_swap₂₃,neg_eq_zero] at hh
      exact hh.imp id Eq.symm
  rcases H with h|h
  · exact Or.inl h
  · right
    by_cases h₁ : 0≤dot v (n i) <;> by_cases h₂ : 0≤dot v (n j)
    · rw [abs_of_nonneg h₁,abs_of_nonneg h₂] at h; exact Or.inr (by linarith)
    · rw [abs_of_nonneg h₁,abs_of_neg (lt_of_not_ge h₂)] at h; exact Or.inl (by linarith)
    · rw [abs_of_neg (lt_of_not_ge h₁),abs_of_nonneg h₂] at h; exact Or.inl (by linarith)
    · rw [abs_of_neg (lt_of_not_ge h₁),abs_of_neg (lt_of_not_ge h₂)] at h; exact Or.inr (by linarith)
end
end Gerling

#print axioms Gerling.pointMass
#print axioms Gerling.signedAtom
#print axioms Gerling.pointMass_bounds
#print axioms Gerling.signedAtom_bounds
#print axioms Gerling.signedAtom_injective
#print axioms Gerling.areaFlag
#print axioms Gerling.areaFlag_separates_projection
#print axioms Gerling.same_normal_projections_axis_equal
#print axioms Gerling.edgeI
#print axioms Gerling.edgeJ
#print axioms Gerling.edge_pair_complete
#print axioms Gerling.lengthIndependent
#print axioms Gerling.signInt
#print axioms Gerling.signInt_eq_zero_iff
#print axioms Gerling.conormal
#print axioms Gerling.edgeAtom
#print axioms Gerling.edgeCoeff
#print axioms Gerling.edgeFlag
#print axioms Gerling.edgeCoeff_bounds
#print axioms Gerling.edgeFlag_zero_axisAlternatives
