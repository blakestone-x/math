import Oblique.MatrixCore
open scoped BigOperators Matrix
open Matrix
namespace Oblique
variable {ι κ : Type*} [Fintype ι] [Fintype κ]

def margin (V : Matrix ι κ ℝ) (z : ι→ℝ) : κ→ℝ := Vᵀ *ᵥ z
def feasible (P : Matrix ι ι ℝ) (V : Matrix ι κ ℝ) (z : ι→ℝ) : Prop :=
  P*ᵥz=z ∧ ∀i,1 ≤ margin V z i
def VI (P C : Matrix ι ι ℝ) (V : Matrix ι κ ℝ) (z : ι→ℝ) : Prop :=
  feasible P V z ∧ ∀y,feasible P V y → (C*ᵥz)⬝ᵥ(y-z) ≥ 0
def KKT (P C : Matrix ι ι ℝ) (V : Matrix ι κ ℝ) (z : ι→ℝ) (l : κ→ℝ) : Prop :=
  feasible P V z ∧ (∀i,0 ≤ l i) ∧ V*ᵥl=C*ᵥz ∧ ∀i,l i*(margin V z i-1)=0

omit [Fintype κ] in
theorem margin_sub (V : Matrix ι κ ℝ) (x y : ι→ℝ) :
    margin V (x-y)=margin V x-margin V y := by simp [margin,mulVec_sub]
theorem margin_dot (V : Matrix ι κ ℝ) (z : ι→ℝ) (l : κ→ℝ) :
    l⬝ᵥmargin V z=(V*ᵥl)⬝ᵥz := by rw [margin,adjoint_dot,transpose_transpose]
theorem kkt_implies_vi {P C : Matrix ι ι ℝ} {V : Matrix ι κ ℝ} {z : ι→ℝ} {l : κ→ℝ}
    (h : KKT P C V z l) : VI P C V z := by
  obtain ⟨hz,hl,hbalance,hcomp⟩ := h
  refine ⟨hz,?_⟩
  intro y hy
  rw [←hbalance,←margin_dot,margin_sub]
  unfold dotProduct
  apply Finset.sum_nonneg
  intro i _
  change 0 ≤ l i*(margin V y i-margin V z i)
  have h1 : 0 ≤ l i*(margin V y i-1) := mul_nonneg (hl i) (sub_nonneg.mpr (hy.2 i))
  nlinarith [hcomp i]

omit [Fintype κ] in
theorem vi_unique {P C : Matrix ι ι ℝ} {V : Matrix ι κ ℝ} {x y : ι→ℝ}
    {μ : ℝ} (hμ : 0<μ)
    (hcoer : ∀v : ι→ℝ,P*ᵥv=v → μ*normSq v ≤ quad C v)
    (hx : VI P C V x) (hy : VI P C V y) : x=y := by
  have hPx := hx.1.1
  have hPy := hy.1.1
  have hP : P*ᵥ(y-x)=y-x := by rw [mulVec_sub,hPy,hPx]
  have h1 := hx.2 y hy.1
  have h2 := hy.2 x hx.1
  have hquad : quad C (y-x) ≤ 0 := by
    unfold quad
    rw [dotProduct_comm,mulVec_sub,sub_dotProduct]
    rw [show x-y=-(y-x) by abel, dotProduct_neg] at h2
    linarith
  have hh := (hcoer _ hP).trans hquad
  have hn := normSq_nonneg (y-x)
  have hzero : normSq (y-x)=0 := by
    by_contra hz
    have H := mul_pos hμ (lt_of_le_of_ne hn (Ne.symm hz))
    linarith
  exact (sub_eq_zero.mp ((normSq_eq_zero _).1 hzero)).symm

theorem kkt_multiplier_mass {P C : Matrix ι ι ℝ} {V : Matrix ι κ ℝ} {z : ι→ℝ} {l : κ→ℝ}
    (h : KKT P C V z l) : (∑ i,l i)=quad C z := by
  obtain ⟨_,_,hbal,hcomp⟩ := h
  calc
    _ = l⬝ᵥmargin V z := by
      unfold dotProduct
      apply Finset.sum_congr rfl
      intro i _
      nlinarith [hcomp i]
    _ = quad C z := by rw [margin_dot,hbal,quad,dotProduct_comm]

theorem kkt_multiplier_mass_pos {P C : Matrix ι ι ℝ} {V : Matrix ι κ ℝ} {z : ι→ℝ} {l : κ→ℝ}
    (h : KKT P C V z l) (hz : z ≠ 0) {μ : ℝ} (hμ : 0<μ)
    (hcoer : ∀v : ι→ℝ,P*ᵥv=v → μ*normSq v ≤ quad C v) :
    0<∑ i,l i := by
  rw [kkt_multiplier_mass h]
  have hn : 0<normSq z := lt_of_le_of_ne (normSq_nonneg _) (fun hzero => hz ((normSq_eq_zero _).1 hzero.symm))
  exact (mul_pos hμ hn).trans_le (hcoer z h.1.1)

-- A literal finite first-order stationarity identity for affine log coordinates.
theorem affine_balance {P C : Matrix ι ι ℝ} {V : Matrix ι κ ℝ} {z u : ι→ℝ}
    {l y : κ→ℝ} (hl : KKT P C V z l) (hy : KKT P C V z y) (s : ℝ) :
    (∑ i,(y i-l i)*(s-margin V u i))=0 := by
  have hmass : ∑ i,(y i-l i)=0 := by
    rw [Finset.sum_sub_distrib,kkt_multiplier_mass hy,kkt_multiplier_mass hl,sub_self]
  calc
    _ = (∑ i,(y i-l i))*s - ((y-l)⬝ᵥmargin V u) := by
      unfold dotProduct
      calc
        _ = ∑ i, ((y i-l i)*s-(y i-l i)*margin V u i) := by
          apply Finset.sum_congr rfl; intro i _; ring
        _ = _ := by rw [Finset.sum_sub_distrib,Finset.sum_mul]; rfl
    _ = 0 := by
      rw [hmass,margin_dot,mulVec_sub,hy.2.2.1,hl.2.2.1,sub_self,zero_mul,zero_dotProduct,sub_self]

-- Exact complementarity dissipation for the rescaled masses, (21)/(29).
theorem dissipation_identity (A : Matrix κ κ ℝ) (X l m : κ→ℝ)
    (hm : A*ᵥl=m) (hcomp : ∀i,l i*(m i-1)=0) :
    ((X-l)⬝ᵥ((fun _ => 1)-A*ᵥX)) =
      -quad A (X-l)-∑ i,X i*(m i-1) := by
  have h : (fun _ : κ => 1)-A*ᵥX = -(A*ᵥ(X-l))-(fun i => m i-1) := by
    rw [mulVec_sub,hm]
    funext i
    simp only [Pi.sub_apply,Pi.neg_apply]
    ring
  rw [h,dotProduct_sub,dotProduct_neg,quad]
  have h2 : (X-l)⬝ᵥ(fun i => m i-1)=∑ i,X i*(m i-1) := by
    unfold dotProduct
    apply Finset.sum_congr rfl
    intro i _
    change (X i-l i)*(m i-1)=X i*(m i-1)
    nlinarith [hcomp i]
  rw [h2]

theorem dissipation_nonnegative (A : Matrix κ κ ℝ) (X l m : κ→ℝ)
    (hm : A*ᵥl=m) (hcomp : ∀i,l i*(m i-1)=0)
    (hX : ∀i,0 ≤ X i) (hmargin : ∀i,1 ≤ m i) (hq : 0 ≤ quad A (X-l)) :
    ((X-l)⬝ᵥ((fun _ => 1)-A*ᵥX)) ≤ 0 := by
  rw [dissipation_identity A X l m hm hcomp]
  have hs : 0 ≤ ∑ i,X i*(m i-1) := Finset.sum_nonneg fun i _ => mul_nonneg (hX i) (sub_nonneg.mpr (hmargin i))
  linarith
end Oblique

#print axioms Oblique.margin_sub
#print axioms Oblique.margin_dot
#print axioms Oblique.kkt_implies_vi
#print axioms Oblique.vi_unique
#print axioms Oblique.kkt_multiplier_mass
#print axioms Oblique.kkt_multiplier_mass_pos
#print axioms Oblique.affine_balance
#print axioms Oblique.dissipation_identity
#print axioms Oblique.dissipation_nonnegative
