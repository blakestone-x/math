import Anchor.Perturb
import Mathlib.Algebra.Order.Round
open scoped BigOperators NNReal Topology
open Filter
namespace Anchoring
noncomputable section
open Classical
variable {D : Type*} [Fintype D]
theorem subsolution_le_fixed {G : (D→ℝ)→D→ℝ} {c : ℝ≥0} (hG : ContractingWith c G)
    (hm : ∀ x y, (∀ i,x i≤y i)→∀ i,G x i≤G y i)
    {v z : D→ℝ} (hv : ∀ i,v i≤G v i) (hz : G z=z) :
    ∀ i,v i≤z i := by
  have hiter : ∀ n : ℕ,∀ i,v i≤(G^[n] v) i := by
    intro n
    induction n with
    | zero => exact fun i=>le_rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact fun i => (hv i).trans (hm _ _ ih i)
  intro i
  have hlim := hG.tendsto_iterate_fixedPoint v
  rw [← hG.fixedPoint_unique hz] at hlim
  exact ge_of_tendsto ((continuous_apply i).continuousAt.tendsto.comp hlim) (Eventually.of_forall fun n=>hiter n i)
theorem fixed_le_supersolution {G : (D→ℝ)→D→ℝ} {c : ℝ≥0} (hG : ContractingWith c G)
    (hm : ∀ x y, (∀ i,x i≤y i)→∀ i,G x i≤G y i)
    {v z : D→ℝ} (hv : ∀ i,G v i≤v i) (hz : G z=z) :
    ∀ i,z i≤v i := by
  have hiter : ∀ n : ℕ,∀ i,(G^[n] v) i≤v i := by
    intro n
    induction n with
    | zero => exact fun i=>le_rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact fun i => (hm _ _ ih i).trans (hv i)
  intro i
  have hlim := hG.tendsto_iterate_fixedPoint v
  rw [← hG.fixedPoint_unique hz] at hlim
  exact le_of_tendsto ((continuous_apply i).continuousAt.tendsto.comp hlim) (Eventually.of_forall fun n=>hiter n i)
theorem upper_anchor_bound {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F)
    (hm : MonotoneBox B F) (hn : NonexpansiveBox B F) (n : ℕ)
    {alpha : ℝ} (ha : 0<alpha) (ha1 : alpha≤1)
    (hfix : F (F^[n] (upper B))=F^[n] (upper B))
    {z : D→ℝ} (hz : anchored B F alpha (upper B) z=z) :
    (∀ i,(F^[n] (upper B)) i≤z i) ∧
      dist z (F^[n] (upper B))≤2*B*n*alpha := by
  let v := F^[n] (upper B)
  let G := anchored B F alpha (upper B)
  have hv : InBox B v := iterate_box hF (upper_inBox B) n
  have hzB : InBox B z := by rw [← hz]; exact anchored_box hF ha.le ha1 (upper_inBox B) _
  have hG := anchored_contracting hn ha ha1 (upper B)
  have hmono : ∀ x y : D→ℝ,(∀ i,x i≤y i)→∀ i,G x i≤G y i :=
    fun x y h => anchored_mono hm alpha ha1 (upper B) h
  have hvsub : ∀ i,v i≤G v i := by
    intro i
    unfold G anchored
    rw [clip_eq hv,hfix]
    have hi := (hv i).2
    simp [upper]
    nlinarith [mul_nonneg ha.le (show 0≤(B:ℝ)-v i by linarith)]
  have hl := subsolution_le_fixed hG hmono hvsub hz
  refine ⟨hl,?_⟩
  have huz : ∀ j : ℕ,∀ i,z i≤(G^[j] (upper B)) i := by
    intro j
    induction j with
    | zero => exact fun i=>(hzB i).2
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      exact fun i => by rw [← hz]; exact hmono _ _ ih i
  have hs := shadow hF hn ha.le ha1 (upper_inBox B) (upper_inBox B) n
  apply (dist_pi_le_iff (by positivity)).2
  intro i
  have hsi := (dist_pi_le_iff (by positivity : 0≤2*(B:ℝ)*n*alpha)).1 hs i
  rw [Real.dist_eq] at hsi ⊢
  have h2 := (abs_le.mp hsi).2
  rw [abs_of_nonneg (sub_nonneg.mpr (hl i))]
  linarith [huz n i]
theorem lower_anchor_bound {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F)
    (hm : MonotoneBox B F) (hn : NonexpansiveBox B F) (n : ℕ)
    {alpha : ℝ} (ha : 0<alpha) (ha1 : alpha≤1)
    (hfix : F (F^[n] (lower B))=F^[n] (lower B))
    {z : D→ℝ} (hz : anchored B F alpha (lower B) z=z) :
    (∀ i,z i≤(F^[n] (lower B)) i) ∧
      dist z (F^[n] (lower B))≤2*B*n*alpha := by
  let v := F^[n] (lower B)
  let G := anchored B F alpha (lower B)
  have hv : InBox B v := iterate_box hF (lower_inBox B) n
  have hzB : InBox B z := by rw [← hz]; exact anchored_box hF ha.le ha1 (lower_inBox B) _
  have hG := anchored_contracting hn ha ha1 (lower B)
  have hmono : ∀ x y : D→ℝ,(∀ i,x i≤y i)→∀ i,G x i≤G y i :=
    fun x y h => anchored_mono hm alpha ha1 (lower B) h
  have hvsup : ∀ i,G v i≤v i := by
    intro i
    unfold G anchored
    rw [clip_eq hv,hfix]
    have hi := (hv i).1
    simp [lower]
    nlinarith [mul_nonneg ha.le (show 0≤v i+(B:ℝ) by linarith)]
  have hl := fixed_le_supersolution hG hmono hvsup hz
  refine ⟨hl,?_⟩
  have huz : ∀ j : ℕ,∀ i,(G^[j] (lower B)) i≤z i := by
    intro j
    induction j with
    | zero => exact fun i=>(hzB i).1
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      exact fun i => by rw [← hz]; exact hmono _ _ ih i
  have hs := shadow hF hn ha.le ha1 (lower_inBox B) (lower_inBox B) n
  apply (dist_pi_le_iff (by positivity)).2
  intro i
  have hsi := (dist_pi_le_iff (by positivity : 0≤2*(B:ℝ)*n*alpha)).1 hs i
  rw [Real.dist_eq] at hsi ⊢
  have h2 := (abs_le.mp hsi).1
  rw [abs_of_nonpos (sub_nonpos.mpr (hl i))]
  linarith [huz n i]
def recover (Q : ℕ) (a : D→ℝ) (i : D) : ℝ := (round ((Q:ℝ)*a i):ℝ)/Q
theorem recover_exact {Q : ℕ} (hQ : 0<Q) {a v : D→ℝ} (hv : Grid Q v)
    (h : dist a v<1/(2*(Q:ℝ))) : recover Q a=v := by
  funext i
  obtain ⟨z,hz⟩ := hv i
  have hq : (0:ℝ)<Q := by exact_mod_cast hQ
  have hi := (dist_pi_le_iff dist_nonneg).1 (show dist a v≤dist a v from le_rfl) i
  have hd := hi.trans_lt h
  rw [Real.dist_eq,abs_lt] at hd
  have hround : round ((Q:ℝ)*a i)=z := by
    rw [round_eq_iff]
    constructor
    · have hh := (lt_div_iff₀ (show 0<2*(Q:ℝ) by positivity)).mp (show -(a i-v i)<1/(2*(Q:ℝ)) by linarith [hd.1])
      linarith
    · have hh := (lt_div_iff₀ (show 0<2*(Q:ℝ) by positivity)).mp hd.2
      linarith
  unfold recover
  rw [hround,← hz]
  field_simp
theorem approximate_recover {B Q n : ℕ} (hQ : 0<Q)
    {alpha : ℝ} {a z v : D→ℝ} (hv : Grid Q v)
    (hclose : dist z v≤2*B*n*alpha) (hsmall : 2*(B:ℝ)*n*alpha<1/(8*(Q:ℝ)))
    (ha : dist a z<1/(8*(Q:ℝ))) : recover Q a=v := by
  have hq : (0:ℝ)<Q := by exact_mod_cast hQ
  have htri := dist_triangle a z v
  have hb : 1/(8*(Q:ℝ))+1/(8*(Q:ℝ))<1/(2*(Q:ℝ)) := by
    field_simp; norm_num
  apply recover_exact hQ hv
  linarith
end
end Anchoring

#print axioms Anchoring.subsolution_le_fixed
#print axioms Anchoring.fixed_le_supersolution
#print axioms Anchoring.upper_anchor_bound
#print axioms Anchoring.lower_anchor_bound
#print axioms Anchoring.recover
#print axioms Anchoring.recover_exact
#print axioms Anchoring.approximate_recover
