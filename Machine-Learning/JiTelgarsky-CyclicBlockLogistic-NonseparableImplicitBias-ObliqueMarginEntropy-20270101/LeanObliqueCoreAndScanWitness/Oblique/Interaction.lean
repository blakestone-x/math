import Oblique.KKT
open scoped BigOperators Matrix
open Matrix
namespace Oblique
variable {ι κ : Type*} [Fintype ι] [Fintype κ]
def frobSq (C : Matrix ι ι ℝ) : ℝ := ∑ i,∑ j,C i j^2
def interaction (V : Matrix ι κ ℝ) (W : Matrix ι ι ℝ) : Matrix κ κ ℝ := Vᵀ*W*V

theorem frobSq_nonneg (C : Matrix ι ι ℝ) : 0 ≤ frobSq C := by unfold frobSq; positivity

theorem matrix_norm_bound (C : Matrix ι ι ℝ) (x : ι→ℝ) :
    normSq (C*ᵥx) ≤ frobSq C*normSq x := by
  unfold normSq frobSq
  calc
    _  ≤  ∑ i,(∑ j,C i j^2)*(∑ j,x j^2) := by
      apply Finset.sum_le_sum; intro i _
      exact Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (C i) x
    _ = _ := by rw [Finset.sum_mul]

theorem interaction_quad (V : Matrix ι κ ℝ) (W : Matrix ι ι ℝ) (x : κ→ℝ) :
    quad (interaction V W) x=quad W (V*ᵥx) := by
  unfold interaction quad
  rw [←mulVec_mulVec,←mulVec_mulVec,adjoint_dot,transpose_transpose]

-- W is the inverse of C on the projected slow space; no ambient invertibility needed.
theorem inverse_interaction_coercive (P C W : Matrix ι ι ℝ) (V : Matrix ι κ ℝ)
    {μ : ℝ} (hμ : 0<μ)
    (hcoer : ∀z : ι→ℝ,P*ᵥz=z → μ*normSq z ≤ quad C z)
    (hV : ∀x : κ→ℝ,P*ᵥ(V*ᵥx)=V*ᵥx)
    (hW : ∀v : ι→ℝ,P*ᵥv=v → P*ᵥ(W*ᵥv)=W*ᵥv ∧ C*ᵥ(W*ᵥv)=v)
    (x : κ→ℝ) :
    μ/(1+frobSq C)*normSq (V*ᵥx) ≤ quad (interaction V W) x := by
  let v := V*ᵥx
  let z := W*ᵥv
  have hz := (hW v (hV x)).1
  have hC := (hW v (hV x)).2
  have hq : quad (interaction V W) x=quad C z := by
    rw [interaction_quad]
    unfold quad z
    rw [hC,dotProduct_comm]
  rw [hq]
  have hN := matrix_norm_bound C z
  rw [hC] at hN
  have hN' : normSq v ≤ (1+frobSq C)*normSq z := by nlinarith [normSq_nonneg z]
  have hPos : 0<1+frobSq C := by linarith [frobSq_nonneg C]
  have hb := mul_le_mul_of_nonneg_left hN' (show 0 ≤ μ/(1+frobSq C) from div_nonneg hμ.le hPos.le)
  have he : μ/(1+frobSq C)*((1+frobSq C)*normSq z)=μ*normSq z := by field_simp
  rw [he] at hb
  exact hb.trans (hcoer z hz)

theorem interaction_margin (V : Matrix ι κ ℝ) (C W : Matrix ι ι ℝ) (z : ι→ℝ) (l : κ→ℝ)
    (hbal : V*ᵥl=C*ᵥz) (hinv : W*ᵥ(C*ᵥz)=z) :
    interaction V W *ᵥ l=margin V z := by
  unfold interaction margin
  rw [←mulVec_mulVec,←mulVec_mulVec,hbal,hinv]

-- Exact dissipative lower bound of the finite interaction residual.
theorem interaction_dissipation (P C W : Matrix ι ι ℝ) (V : Matrix ι κ ℝ)
    {μ : ℝ} (hμ : 0<μ)
    (hcoer : ∀z : ι→ℝ,P*ᵥz=z → μ*normSq z ≤ quad C z)
    (hV : ∀x : κ→ℝ,P*ᵥ(V*ᵥx)=V*ᵥx)
    (hW : ∀v : ι→ℝ,P*ᵥv=v → P*ᵥ(W*ᵥv)=W*ᵥv ∧ C*ᵥ(W*ᵥv)=v)
    (z : ι→ℝ) (l X : κ→ℝ) (h : KKT P C V z l) (hinv : W*ᵥ(C*ᵥz)=z) :
    ((X-l)⬝ᵥ((fun _=>1)-interaction V W*ᵥX))  ≤ 
      -(μ/(1+frobSq C)*normSq (V*ᵥ(X-l)))-∑ i,X i*(margin V z i-1) := by
  rw [dissipation_identity _ X l (margin V z) (interaction_margin V C W z l h.2.2.1 hinv) h.2.2.2]
  have H := inverse_interaction_coercive P C W V hμ hcoer hV hW (X-l)
  linarith

end Oblique

#print axioms Oblique.frobSq_nonneg
#print axioms Oblique.matrix_norm_bound
#print axioms Oblique.interaction_quad
#print axioms Oblique.inverse_interaction_coercive
#print axioms Oblique.interaction_margin
#print axioms Oblique.interaction_dissipation
