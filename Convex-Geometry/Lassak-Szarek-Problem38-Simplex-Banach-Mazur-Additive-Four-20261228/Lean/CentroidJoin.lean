import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic

namespace CentroidJoin
open Finset
open scoped BigOperators
noncomputable section

def dot {I : Type} [Fintype I] (g x : I → ℝ) : ℝ := ∑ i, g i * x i

def l1 {I : Type} [Fintype I] (g : I → ℝ) : ℝ := ∑ i, |g i|

def InCube {I : Type} (x : I → ℝ) : Prop := ∀ i, |x i|≤1

def Hull {I U : Type} [Fintype U] (v : U → I → ℝ) (x : I → ℝ) : Prop :=
  ∃ w : U → ℝ, (∀ u, 0≤w u) ∧ ∑ u, w u = 1 ∧
    ∀ i, ∑ u, w u * v u i = x i

def ScaledHull {I U : Type} [Fintype U] (v : U → I → ℝ) (lam : ℝ) (x : I → ℝ) : Prop :=
  ∃ w : U → ℝ, (∀ u, 0≤w u) ∧ ∑ u, w u = 1 ∧
    ∀ i, lam * ∑ u, w u * v u i = x i

structure Cert (I U : Type) [Fintype I] [Fintype U] where
  v : U → I → ℝ
  g : U → I → ℝ
  cube : ∀ u, InCube (v u)
  center : ∀ i, ∑ u, v u i = 0
  sum_grad : ∀ i, ∑ u, g u i = 0
  eval_self : ∀ u, 1/(Fintype.card U : ℝ) + dot (g u) (v u) = 1
  eval_other : ∀ u v', u≠v' → 1/(Fintype.card U : ℝ) + dot (g u) (v v') = 0
  reconstruct : ∀ x i, ∑ u, (1/(Fintype.card U : ℝ) + dot (g u) x) * v u i = x i

def bary {I U : Type} [Fintype I] [Fintype U] (S : Cert I U) (x : I → ℝ) (u : U) : ℝ :=
  1/(Fintype.card U : ℝ)+dot (S.g u) x

theorem dot_sum_zero {I U : Type} [Fintype I] [Fintype U]
    (g : U → I → ℝ) (hg : ∀ i, ∑ u, g u i=0) (x : I → ℝ) :
    ∑ u, dot (g u) x = 0 := by
  unfold dot
  rw [sum_comm]
  simp only [← sum_mul, hg, zero_mul, sum_const_zero]

theorem bary_sum {I U : Type} [Fintype I] [Fintype U] [Nonempty U]
    (S : Cert I U) (x : I → ℝ) : ∑ u, bary S x u = 1 := by
  have hU : (Fintype.card U : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  unfold bary
  rw [sum_add_distrib,dot_sum_zero S.g S.sum_grad]
  simp [hU]

theorem dot_abs_bound {I : Type} [Fintype I] (g x : I → ℝ) (hx : InCube x) :
    |dot g x| ≤ l1 g := by
  unfold dot l1
  calc
    |∑ i, g i*x i| ≤ ∑ i, |g i*x i| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, |g i| := sum_le_sum fun i _ => by
      rw [abs_mul]
      exact mul_le_of_le_one_right (abs_nonneg _) (hx i)

theorem cube_scaled_hull {I U : Type} [Fintype I] [Fintype U] [Nonempty U]
    (S : Cert I U) {lam : ℝ} (hl : 0<lam)
    (hg : ∀ u, l1 (S.g u) ≤ lam/(Fintype.card U : ℝ))
    (x : I → ℝ) (hx : InCube x) : ScaledHull S.v lam x := by
  let y : I → ℝ := fun i => x i/lam
  refine ⟨bary S y,?_,bary_sum S y,?_⟩
  · intro u
    have hd := dot_abs_bound (S.g u) x hx
    have hlo := (neg_le_of_abs_le (hd.trans (hg u)))
    have hdot : dot (S.g u) y = dot (S.g u) x / lam := by
      unfold dot y
      rw [sum_div]
      apply sum_congr rfl
      intro i _
      ring
    unfold bary
    rw [hdot]
    have hll : - (lam/(Fintype.card U : ℝ)) ≤ dot (S.g u) x :=
      neg_le_of_abs_le (hd.trans (hg u))
    have hll' := (le_div_iff₀ hl).mpr (show -(1/(Fintype.card U : ℝ))*lam ≤ dot (S.g u) x by
      convert hll using 1; ring)
    linarith
  · intro i
    change lam * (∑ u, (1/(Fintype.card U : ℝ)+dot (S.g u) y)*S.v u i) = x i
    rw [S.reconstruct]
    dsimp [y]
    field_simp

theorem hull_cube {I U : Type} [Fintype I] [Fintype U] (S : Cert I U)
    {x : I → ℝ} (hx : Hull S.v x) : InCube x := by
  obtain ⟨w,hw,hs,hrec⟩ := hx
  intro i
  rw [←hrec i]
  calc
    |∑ u, w u * S.v u i| ≤ ∑ u, |w u * S.v u i| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ u,w u := sum_le_sum fun u _ => by
      rw [abs_mul,abs_of_nonneg (hw u)]
      exact mul_le_of_le_one_right (hw u) (S.cube u i)
    _=1 := hs

variable {I J U W : Type} [Fintype I] [Fintype J] [Fintype U] [Fintype W]


def joinV (S : Cert I U) (T : Cert J W) :
    U ⊕ W → I ⊕ (J ⊕ Unit) → ℝ
  | Sum.inl u, Sum.inl i => S.v u i
  | Sum.inl _, Sum.inr (Sum.inl _) => 0
  | Sum.inl _, Sum.inr (Sum.inr _) => (Fintype.card W : ℝ)/Fintype.card U
  | Sum.inr _, Sum.inl _ => 0
  | Sum.inr w, Sum.inr (Sum.inl j) => T.v w j
  | Sum.inr _, Sum.inr (Sum.inr _) => -1

def joinG (S : Cert I U) (T : Cert J W) :
    U ⊕ W → I ⊕ (J ⊕ Unit) → ℝ
  | Sum.inl u, Sum.inl i => S.g u i
  | Sum.inl _, Sum.inr (Sum.inl _) => 0
  | Sum.inl _, Sum.inr (Sum.inr _) => 1/((Fintype.card U : ℝ)+Fintype.card W)
  | Sum.inr _, Sum.inl _ => 0
  | Sum.inr w, Sum.inr (Sum.inl j) => T.g w j
  | Sum.inr _, Sum.inr (Sum.inr _) => -(Fintype.card U : ℝ)/((Fintype.card W : ℝ)*((Fintype.card U : ℝ)+Fintype.card W))

theorem card_pos_real (X : Type) [Fintype X] [Nonempty X] : 0<(Fintype.card X : ℝ) := by
  exact_mod_cast Fintype.card_pos

theorem join_dot_left (S : Cert I U) (T : Cert J W) (u : U)
    (x : I ⊕ (J ⊕ Unit) → ℝ) :
    dot (joinG S T (Sum.inl u)) x =
      dot (S.g u) (fun i => x (Sum.inl i)) +
      x (Sum.inr (Sum.inr ()))/((Fintype.card U : ℝ)+Fintype.card W) := by
  simp [dot,joinG,Fintype.sum_sum_type,div_eq_mul_inv,mul_comm]

theorem join_dot_right (S : Cert I U) (T : Cert J W) (w : W)
    (x : I ⊕ (J ⊕ Unit) → ℝ) :
    dot (joinG S T (Sum.inr w)) x =
      dot (T.g w) (fun j => x (Sum.inr (Sum.inl j))) -
      (Fintype.card U : ℝ)*x (Sum.inr (Sum.inr ()))/((Fintype.card W : ℝ)*((Fintype.card U : ℝ)+Fintype.card W)) := by
  simp [dot,joinG,Fintype.sum_sum_type,sub_eq_add_neg,div_eq_mul_inv]
  ring

variable [Nonempty U] [Nonempty W]

omit [Nonempty U] [Nonempty W] in
theorem join_left_value (S : Cert I U) (T : Cert J W) (u : U)
    (x : I ⊕ (J ⊕ Unit) → ℝ) :
    1/(Fintype.card (U ⊕ W) : ℝ) + dot (joinG S T (Sum.inl u)) x =
      (x (Sum.inr (Sum.inr ()))+1)/((Fintype.card U : ℝ)+Fintype.card W) +
      dot (S.g u) (fun i => x (Sum.inl i)) := by
  rw [join_dot_left,Fintype.card_sum,Nat.cast_add]
  ring

omit [Nonempty U] [Nonempty W] in
theorem join_right_value (S : Cert I U) (T : Cert J W) (w : W)
    (x : I ⊕ (J ⊕ Unit) → ℝ) :
    1/(Fintype.card (U ⊕ W) : ℝ) + dot (joinG S T (Sum.inr w)) x =
      1/((Fintype.card U : ℝ)+Fintype.card W) -
      (Fintype.card U : ℝ)*x (Sum.inr (Sum.inr ()))/((Fintype.card W : ℝ)*((Fintype.card U : ℝ)+Fintype.card W)) +
      dot (T.g w) (fun j => x (Sum.inr (Sum.inl j))) := by
  rw [join_dot_right,Fintype.card_sum,Nat.cast_add]
  ring

theorem join_eval_left_left (S : Cert I U) (T : Cert J W) (u u' : U) :
    1/(Fintype.card (U ⊕ W) : ℝ) + dot (joinG S T (Sum.inl u)) (joinV S T (Sum.inl u')) =
      1/(Fintype.card U : ℝ) + dot (S.g u) (S.v u') := by
  rw [join_left_value]
  simp only [joinV]
  have hU := card_pos_real U
  have hW := card_pos_real W
  field_simp
  ring

omit [Nonempty U] [Nonempty W] in
theorem join_eval_left_right (S : Cert I U) (T : Cert J W) (u : U) (w : W) :
    1/(Fintype.card (U ⊕ W) : ℝ) + dot (joinG S T (Sum.inl u)) (joinV S T (Sum.inr w)) = 0 := by
  rw [join_left_value]
  simp [joinV,dot]

theorem join_eval_right_left (S : Cert I U) (T : Cert J W) (w : W) (u : U) :
    1/(Fintype.card (U ⊕ W) : ℝ) + dot (joinG S T (Sum.inr w)) (joinV S T (Sum.inl u)) = 0 := by
  rw [join_right_value]
  simp only [joinV,dot,mul_zero,sum_const_zero,add_zero]
  have hU := card_pos_real U
  have hW := card_pos_real W
  field_simp
  ring

theorem join_eval_right_right (S : Cert I U) (T : Cert J W) (w w' : W) :
    1/(Fintype.card (U ⊕ W) : ℝ) + dot (joinG S T (Sum.inr w)) (joinV S T (Sum.inr w')) =
      1/(Fintype.card W : ℝ) + dot (T.g w) (T.v w') := by
  rw [join_right_value]
  simp only [joinV]
  have hU := card_pos_real U
  have hW := card_pos_real W
  field_simp
  ring

omit [Nonempty U] [Nonempty W] in
theorem sum_join_left (S : Cert I U) (T : Cert J W) (x : I ⊕ (J ⊕ Unit) → ℝ) :
    ∑ u : U, (1/(Fintype.card (U ⊕ W) : ℝ) + dot (joinG S T (Sum.inl u)) x) =
      (Fintype.card U : ℝ)*(x (Sum.inr (Sum.inr ()))+1)/((Fintype.card U : ℝ)+Fintype.card W) := by
  simp only [join_left_value,sum_add_distrib,dot_sum_zero S.g S.sum_grad,add_zero,
    sum_const,card_univ,nsmul_eq_mul]
  ring

theorem sum_join_right (S : Cert I U) (T : Cert J W) (x : I ⊕ (J ⊕ Unit) → ℝ) :
    ∑ w : W, (1/(Fintype.card (U ⊕ W) : ℝ) + dot (joinG S T (Sum.inr w)) x) =
      ((Fintype.card W : ℝ) - (Fintype.card U : ℝ)*x (Sum.inr (Sum.inr ())))/
        ((Fintype.card U : ℝ)+Fintype.card W) := by
  simp only [join_right_value,sum_add_distrib,dot_sum_zero T.g T.sum_grad,add_zero,
    sum_const,card_univ,nsmul_eq_mul]
  have hU := card_pos_real U
  have hW := card_pos_real W
  field_simp

theorem reconstruct_shift {I U : Type} [Fintype I] [Fintype U] (S : Cert I U)
    (b : ℝ) (x : I → ℝ) (i : I) :
    ∑ u, (b+dot (S.g u) x)*S.v u i=x i := by
  have h := S.reconstruct x i
  simp only [add_mul,sum_add_distrib,← mul_sum,S.center,mul_zero,zero_add] at h ⊢
  exact h

def joinCert (S : Cert I U) (T : Cert J W)
    (hA : Fintype.card W ≤ Fintype.card U) : Cert (I ⊕ (J ⊕ Unit)) (U ⊕ W) where
  v := joinV S T
  g := joinG S T
  cube := by
    intro u i
    rcases u with u|w <;> rcases i with i | (j|z) <;> simp only [joinV]
    · exact S.cube u i
    · norm_num
    · have hU := card_pos_real U
      have hW := card_pos_real W
      rw [abs_of_nonneg (div_nonneg hW.le hU.le)]
      exact (div_le_one hU).mpr (by exact_mod_cast hA)
    · norm_num
    · exact T.cube w j
    · norm_num
  center := by
    intro i
    rcases i with i | (j|z) <;> simp [joinV,Fintype.sum_sum_type,S.center,T.center]
    have hU := card_pos_real U
    field_simp
    ring
  sum_grad := by
    intro i
    rcases i with i | (j|z) <;> simp [joinG,Fintype.sum_sum_type,S.sum_grad,T.sum_grad]
    have hU := card_pos_real U
    have hW := card_pos_real W
    field_simp
    ring
  eval_self := by
    intro u
    rcases u with u|w
    · rw [join_eval_left_left]; exact S.eval_self u
    · rw [join_eval_right_right]; exact T.eval_self w
  eval_other := by
    intro u v huv
    rcases u with u|w <;> rcases v with v|z
    · rw [join_eval_left_left]; exact S.eval_other u v (by simpa using huv)
    · exact join_eval_left_right S T u z
    · exact join_eval_right_left S T w v
    · rw [join_eval_right_right]; exact T.eval_other w z (by simpa using huv)
  reconstruct := by
    intro x i
    rcases i with i | (j|z)
    · simp only [Fintype.sum_sum_type,joinV,mul_zero,sum_const_zero,add_zero,join_left_value]
      exact reconstruct_shift S _ _ i
    · simp only [Fintype.sum_sum_type,joinV,mul_zero,sum_const_zero,zero_add,join_right_value]
      exact reconstruct_shift T _ _ j
    · cases z
      simp only [Fintype.sum_sum_type,joinV,← sum_mul,sum_join_left,sum_join_right]
      have hU := card_pos_real U
      have hW := card_pos_real W
      field_simp
      ring

theorem join_l1_left (S : Cert I U) (T : Cert J W) (u : U) :
    l1 (joinG S T (Sum.inl u)) = l1 (S.g u) +
      1/((Fintype.card U : ℝ)+Fintype.card W) := by
  have hU := card_pos_real U
  have hW := card_pos_real W
  simp [l1,joinG,Fintype.sum_sum_type]
  positivity

theorem join_l1_right (S : Cert I U) (T : Cert J W) (w : W) :
    l1 (joinG S T (Sum.inr w)) = l1 (T.g w) +
      (Fintype.card U : ℝ)/((Fintype.card W : ℝ)*((Fintype.card U : ℝ)+Fintype.card W)) := by
  have hU := card_pos_real U
  have hW := card_pos_real W
  simp only [l1,joinG,Fintype.sum_sum_type,abs_zero,sum_const_zero,zero_add,Fintype.sum_unique]
  rw [abs_div,abs_neg,abs_of_pos hU,abs_of_pos (show 0<(Fintype.card W : ℝ)*((Fintype.card U : ℝ)+Fintype.card W) by positivity)]

theorem join_gradient_bound (S : Cert I U) (T : Cert J W)
    (hA : Fintype.card W ≤ Fintype.card U) (la lb : ℝ)
    (hS : ∀ u, l1 (S.g u) ≤ la/Fintype.card U)
    (hT : ∀ w, l1 (T.g w) ≤ lb/Fintype.card W) :
    let A := (Fintype.card U : ℝ)
    let B := (Fintype.card W : ℝ)
    let lam := max ((A+B)/A*la+1) ((A+B)/B*lb+A/B)
    ∀ v, l1 ((joinCert S T hA).g v) ≤ lam/Fintype.card (U ⊕ W) := by
  dsimp only
  intro v
  have hU := card_pos_real U
  have hW := card_pos_real W
  have hm : 0<(Fintype.card U : ℝ)+Fintype.card W := by positivity
  rw [Fintype.card_sum,Nat.cast_add]
  rcases v with u|w
  · change l1 (joinG S T (Sum.inl u)) ≤ _
    rw [join_l1_left]
    calc
      _ ≤ la/(Fintype.card U : ℝ)+1/((Fintype.card U : ℝ)+Fintype.card W) := add_le_add_left (hS u) _
      _ = (((Fintype.card U : ℝ)+Fintype.card W)/Fintype.card U*la+1)/
          ((Fintype.card U : ℝ)+Fintype.card W) := by field_simp
      _ ≤ _ := div_le_div_of_nonneg_right (le_max_left _ _) hm.le
  · change l1 (joinG S T (Sum.inr w)) ≤ _
    rw [join_l1_right]
    calc
      _ ≤ lb/(Fintype.card W : ℝ)+(Fintype.card U : ℝ)/((Fintype.card W : ℝ)*((Fintype.card U : ℝ)+Fintype.card W)) :=
        add_le_add_left (hT w) _
      _ = (((Fintype.card U : ℝ)+Fintype.card W)/Fintype.card W*lb+(Fintype.card U : ℝ)/Fintype.card W)/
          ((Fintype.card U : ℝ)+Fintype.card W) := by field_simp
      _ ≤ _ := div_le_div_of_nonneg_right (le_max_right _ _) hm.le

theorem actual_join_cube_certificate (S : Cert I U) (T : Cert J W)
    (hA : Fintype.card W ≤ Fintype.card U) (la lb : ℝ) (hla : 0≤la)
    (hS : ∀ u, l1 (S.g u) ≤ la/Fintype.card U)
    (hT : ∀ w, l1 (T.g w) ≤ lb/Fintype.card W) :
    let A := (Fintype.card U : ℝ)
    let B := (Fintype.card W : ℝ)
    let lam := max ((A+B)/A*la+1) ((A+B)/B*lb+A/B)
    (∀ x, Hull (joinV S T) x → InCube x) ∧
    (∀ x, InCube x → ScaledHull (joinV S T) lam x) := by
  dsimp only
  let lam := max (((Fintype.card U : ℝ)+Fintype.card W)/Fintype.card U*la+1)
    (((Fintype.card U : ℝ)+Fintype.card W)/Fintype.card W*lb+(Fintype.card U : ℝ)/Fintype.card W)
  have hU := card_pos_real U
  have hW := card_pos_real W
  have hl : 0<lam := by
    apply lt_of_lt_of_le _ (le_max_left _ _)
    positivity
  exact ⟨fun x hx => hull_cube (joinCert S T hA) hx,
    fun x hx => cube_scaled_hull (joinCert S T hA) hl
      (join_gradient_bound S T hA la lb hS hT) x hx⟩

theorem bary_unique {I U : Type} [Fintype I] [Fintype U] (S : Cert I U)
    (x : I → ℝ) (w : U → ℝ) (hw : ∑ u,w u=1)
    (hrec : ∀ i, ∑ u,w u*S.v u i=x i) :
    ∀ v, bary S x v=w v := by
  classical
  intro v
  have hdot : dot (S.g v) x = ∑ u,w u*dot (S.g v) (S.v u) := by
    unfold dot
    calc
      _ = ∑ i, ∑ u,w u*(S.g v i*S.v u i) := by
        apply sum_congr rfl
        intro i _
        rw [← hrec i,mul_sum]
        apply sum_congr rfl
        intro u _
        ring
      _ = _ := by rw [sum_comm]; simp [mul_sum]
  unfold bary
  rw [hdot]
  calc
    _ = ∑ u,w u*(1/(Fintype.card U : ℝ)+dot (S.g v) (S.v u)) := by
      simp only [mul_add,sum_add_distrib,← sum_mul,hw,one_mul]
    _ = _ := by
      have he (u : U) : 1/(Fintype.card U : ℝ)+dot (S.g v) (S.v u) = if u=v then 1 else 0 := by
        split
        · rename_i h
          subst u
          exact S.eval_self v
        · rename_i h
          exact S.eval_other v u (Ne.symm h)
      simp only [he]
      simp

theorem affine_weights_unique {I U : Type} [Fintype I] [Fintype U] (S : Cert I U)
    (x : I → ℝ) (w w' : U → ℝ)
    (hw : ∑ u,w u=1) (hw' : ∑ u,w' u=1)
    (hrec : ∀ i, ∑ u,w u*S.v u i=x i)
    (hrec' : ∀ i, ∑ u,w' u*S.v u i=x i) : w=w' := by
  funext v
  exact (bary_unique S x w hw hrec v).symm.trans (bary_unique S x w' hw' hrec' v)

theorem exact_cube_factor {I U : Type} [Fintype I] [Fintype U] [Nonempty U]
    (S : Cert I U) {lam : ℝ} (h : 0<lam) :
    (∀ x, InCube x → ScaledHull S.v lam x) ↔
    (∀ u, l1 (S.g u) ≤ lam/(Fintype.card U : ℝ)) := by
  constructor
  · intro hall u
    let x : I → ℝ := fun i => if 0≤S.g u i then -1 else 1
    have hx : InCube x := by intro i; dsimp [x]; split <;> norm_num
    obtain ⟨w,hw,hs,hrec⟩ := hall x hx
    let y : I → ℝ := fun i => x i/lam
    have hy : ∀ i, ∑ v,w v*S.v v i=y i := by
      intro i
      apply (eq_div_iff h.ne').mpr
      rw [mul_comm]
      exact hrec i
    have hb := bary_unique S y w hs hy u
    have hdot : dot (S.g u) y = -l1 (S.g u)/lam := by
      unfold dot l1 y
      rw [← sum_neg_distrib,sum_div]
      apply sum_congr rfl
      intro i _
      dsimp [x]
      split
      · rename_i hi
        rw [abs_of_nonneg hi]
        ring
      · rename_i hi
        rw [abs_of_neg (lt_of_not_ge hi)]
        ring
    have hnon : 0≤bary S y u := hb ▸ hw u
    unfold bary at hnon
    rw [hdot] at hnon
    apply (le_div_iff₀ (card_pos_real U)).mpr
    have hq := (le_div_iff₀ h).mp (show -(1/(Fintype.card U : ℝ)) ≤ -(l1 (S.g u))/lam by linarith)
    have hU := card_pos_real U
    have hh : l1 (S.g u) ≤ lam/(Fintype.card U : ℝ) := by
      have hmul : -(1/(Fintype.card U : ℝ))*lam = -(lam/(Fintype.card U : ℝ)) := by ring
      rw [hmul] at hq
      linarith
    exact (le_div_iff₀ hU).mp hh
  · exact cube_scaled_hull S h

theorem join_dimension {I J U W : Type} [Fintype I] [Fintype J] [Fintype U] [Fintype W]
    (hU : Fintype.card U = Fintype.card I+1)
    (hW : Fintype.card W = Fintype.card J+1) :
    Fintype.card (U⊕W) = Fintype.card (I⊕(J⊕Unit))+1 := by
  simp [Fintype.card_sum,hU,hW]
  omega

def defectStep (A B da db : ℝ) :=
  max (1-B/A+(A+B)/A*da) ((A+B)/B*db)

theorem defect_formula (A B da db : ℝ) (hA : 0<A) (hB : 0<B) :
    max ((A+B)/A*(A-1+da)+1) ((A+B)/B*(B-1+db)+A/B) =
      A+B-1+defectStep A B da db := by
  unfold defectStep
  rw [add_max]
  congr 1 <;> field_simp <;> ring

theorem defect_step_zero (A B da : ℝ) (hA : 0<A) (hB : 0<B)
    (hBA : B≤A) (hd : 0≤da) :
    defectStep A B da 0 = 1-B/A+(A+B)/A*da := by
  unfold defectStep
  rw [mul_zero,max_eq_left]
  have hle := (div_le_one hA).mpr hBA
  have hn : 0≤(A+B)/A*da := by positivity
  linarith

theorem normalized_defect_step (A B da : ℝ) (hA : 0<A) (hB : 0<B)
    (hBA : B≤A) (hd : 0≤da) :
    defectStep A B da 0/(A+B) = da/A + 2/(A+B)-1/A := by
  rw [defect_step_zero A B da hA hB hBA hd]
  field_simp
  ring

theorem defect_nonneg (A B da : ℝ) (_hA : 0<A) (_hB : 0<B)
    (_hBA : B≤A) (_hd : 0≤da) : 0≤defectStep A B da 0 := by
  unfold defectStep
  rw [mul_zero]
  exact le_max_right _ _

theorem goldbach_grouping (M p q r : ℕ) (_hM : 20≤M) (hmod : M%4=0)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (hs : p+q+r=M/2-3) :
    (∃ a b c : ℕ, a.Prime ∧ b.Prime ∧ c.Prime ∧ a%2=1 ∧ b%2=1 ∧ c%2=1 ∧
      8≤2*(a+1) ∧ 8≤2*(b+1) ∧ 8≤2*(c+1) ∧
      M=2*(a+1)+2*(b+1)+2*(c+1)) ∨
    (∃ a : ℕ, a.Prime ∧ a%2=1 ∧ 8≤2*(a+1) ∧ M=12+2*(a+1)) := by
  have hpp := hp.two_le
  have hqq := hq.two_le
  have hrr := hr.two_le
  rcases hp.eq_two_or_odd with hp2|hpodd <;>
    rcases hq.eq_two_or_odd with hq2|hqodd <;>
    rcases hr.eq_two_or_odd with hr2|hrodd
  · omega
  · right; exact ⟨r,hr,hrodd,by omega,by omega⟩
  · right; exact ⟨q,hq,hqodd,by omega,by omega⟩
  · omega
  · right; exact ⟨p,hp,hpodd,by omega,by omega⟩
  · omega
  · omega
  · left; exact ⟨p,q,r,hp,hq,hr,hpodd,hqodd,hrodd,by omega,by omega,by omega,by omega⟩

def extra (A B d : ℝ) := 1-B/A+(A+B)/A*d

theorem extra_eq_defect (A B d : ℝ) (hA : 0<A) (hB : 0<B)
    (hBA : B≤A) (hd : 0≤d) : extra A B d = defectStep A B d 0 :=
  (defect_step_zero A B d hA hB hBA hd).symm

theorem extra_nonneg (A B d : ℝ) (hA : 0<A) (hB : 0<B)
    (hBA : B≤A) (hd : 0≤d) : 0≤extra A B d := by
  rw [extra_eq_defect A B d hA hB hBA hd]
  exact defect_nonneg A B d hA hB hBA hd

theorem extra_mono (A B d e : ℝ) (hA : 0<A) (hB : 0<B) (hde : d≤e) :
    extra A B d ≤ extra A B e := by
  unfold extra
  have h := mul_le_mul_of_nonneg_left hde (show 0≤(A+B)/A by positivity)
  linarith

theorem two_block_defect (a b : ℝ) : extra a b 0 = 1-b/a := by simp [extra]

theorem three_block_defect (a b c : ℝ) (ha : 0<a) (hb : 0<b) :
    extra (a+b) c (extra a b 0) = 2-(a+b+c)*b/(a*(a+b)) := by
  unfold extra
  field_simp
  ring

theorem three_block_upper (a b c : ℝ) (ha : 0<a) (hb : 8≤b) (hc : 0<c) :
    extra (a+b) c (extra a b 0) ≤ 2-8/(a+b+c) := by
  rw [three_block_defect a b c ha (by linarith)]
  let M := a+b+c
  have hM : 0<M := by dsimp [M]; linarith
  have hab : 0<a+b := by linarith
  have h1 : a*(a+b) ≤ M*M := by
    apply mul_le_mul <;> dsimp [M] <;> linarith
  have h2 : (8:ℝ)* (a*(a+b)) ≤ (M*b)*M := by
    calc
      _ ≤ 8*(M*M) := mul_le_mul_of_nonneg_left h1 (by norm_num)
      _ ≤ _ := by nlinarith [mul_le_mul_of_nonneg_right hb (show 0≤M*M by positivity)]
  have h3 : 8/M ≤ M*b/(a*(a+b)) := by
    apply (div_le_div_iff₀ hM (mul_pos ha hab)).mpr
    linarith
  dsimp [M] at h3
  linarith

theorem residual_one_upper (M d b : ℝ) (hM : 20≤M) (hb : 1≤b) (hb2 : b≤2)
    (hd : d≤2-8/M) : extra M b d ≤ 3-6/M := by
  have hMp : 0<M := by linarith
  have hb' : 0<b := by linarith
  calc
    _ ≤ extra M b (2-8/M) := extra_mono _ _ _ _ hMp hb' hd
    _ = 3 + (b-8)/M - 8*b/M^2 := by unfold extra; field_simp; ring
    _ ≤ _ := by
      have h1 : (b-8)/M ≤ -6/M := div_le_div_of_nonneg_right (by linarith) hMp.le
      have h2 : 0≤8*b/M^2 := by positivity
      rw [neg_div] at h1
      linarith

theorem residual_two_upper (M d : ℝ) (hM : 20≤M)
    (hd : d≤2-8/M) : extra (M+2) 1 (extra M 2 d)<4 := by
  have hMp : 0<M := by linarith
  have hM2 : 0<M+2 := by linarith
  have hfirst := residual_one_upper M d 2 hM (by norm_num) (by norm_num) hd
  calc
    _ ≤ extra (M+2) 1 (3-6/M) := extra_mono _ _ _ _ hM2 (by norm_num) hfirst
    _ = 4 + 2/(M+2)-6/M-6/(M*(M+2)) := by unfold extra; field_simp; ring
    _ < 4 := by
      have h1 : 2/(M+2) < 6/M := by
        apply (div_lt_div_iff₀ hM2 hMp).mpr
        linarith
      have h2 : 0≤6/(M*(M+2)) := by positivity
      linarith

theorem large_defect_residues (M d : ℝ) (hM : 20≤M) (hd : d≤2-8/M) :
    d<2 ∧ extra M 1 d<3 ∧ extra M 2 d<3 ∧
      extra (M+2) 1 (extra M 2 d)<4 := by
  have hMp : 0<M := by linarith
  have h8 : 0<8/M := by positivity
  have h6 : 0<6/M := by positivity
  have h1 := residual_one_upper M d 1 hM (by norm_num) (by norm_num) hd
  have h2 := residual_one_upper M d 2 hM (by norm_num) (by norm_num) hd
  exact ⟨by linarith,by linarith,by linarith,residual_two_upper M d hM hd⟩

theorem two_block_large_upper (a b : ℝ) (ha : 0<a) (hb : 0<b) (hM : 20≤a+b) :
    extra a b 0 ≤ 2-8/(a+b) := by
  rw [two_block_defect]
  have h1 : 0≤b/a := by positivity
  have hM' : 0<a+b := by positivity
  have h2 : 8/(a+b)≤1 := (div_le_one hM').mpr (by linarith)
  linarith

theorem small_defect_residues (M : ℝ) (hM : 4≤M) :
    (0:ℝ)<2 ∧ extra M 1 0<3 ∧ extra M 2 0<3 ∧ extra (M+2) 1 (extra M 2 0)<4 := by
  have hMp : 0<M := by linarith
  have hM2 : 0<M+2 := by linarith
  have h1 : 0≤1/M := by positivity
  have h2 : 0≤2/M := by positivity
  have h3 : extra M 2 0≤1 := by rw [two_block_defect]; linarith
  have h4 := extra_mono (M+2) 1 (extra M 2 0) 1 hM2 (by norm_num) h3
  have he : extra (M+2) 1 1=2 := by unfold extra; field_simp; ring
  rw [he] at h4
  refine ⟨by norm_num,?_,?_,by linarith⟩
  · rw [two_block_defect]; linarith
  · rw [two_block_defect]; linarith

theorem residue_arithmetic (m : ℕ) :
    let M := 4*(m/4)
    M%4=0 ∧ M≤m ∧ (m-M=0 ∨ m-M=1 ∨ m-M=2 ∨ m-M=3) ∧
    (M<20 → M=0 ∨ M=4 ∨ M=8 ∨ M=12 ∨ M=16) := by
  dsimp only
  omega

def Witness (m : ℕ) (d : ℝ) : Prop :=
  ∃ (X V : Type) (_ : Fintype X) (_ : Fintype V),
    Fintype.card X+1=m ∧ Fintype.card V=m ∧
    ∃ S : Cert X V, ∀ u, l1 (S.g u) ≤ ((m : ℝ)-1+d)/m

theorem witness_join {a b : ℕ} {da db : ℝ}
    (ha : 0<a) (hb : 0<b) (hba : b≤a) (hS : Witness a da) (hT : Witness b db) :
    Witness (a+b) (defectStep (a : ℝ) b da db) := by
  obtain ⟨X,V,fX,fV,hX,hV,S,hS⟩ := hS
  obtain ⟨Y,W,fY,fW,hY,hW,T,hT⟩ := hT
  letI := fX; letI := fV; letI := fY; letI := fW
  letI : Nonempty V := Fintype.card_pos_iff.mp (by rwa [hV])
  letI : Nonempty W := Fintype.card_pos_iff.mp (by rwa [hW])
  have hs : Fintype.card W ≤ Fintype.card V := by rwa [hV,hW]
  refine ⟨X⊕(Y⊕Unit),V⊕W,inferInstance,inferInstance,?_,?_,joinCert S T hs,?_⟩
  · simp only [Fintype.card_sum,Fintype.card_unit]
    omega
  · rw [Fintype.card_sum,hV,hW]
  · intro u
    have hg := join_gradient_bound S T hs ((a : ℝ)-1+da) ((b : ℝ)-1+db)
      (by simpa [hV] using hS) (by simpa [hW] using hT) u
    rw [Fintype.card_sum,hV,hW,Nat.cast_add] at hg
    rw [defect_formula (a : ℝ) b da db (by exact_mod_cast ha) (by exact_mod_cast hb)] at hg
    simpa only [Nat.cast_add] using hg

theorem witness_extra {a b : ℕ} {d : ℝ}
    (ha : 0<a) (hb : 0<b) (hba : b≤a) (hd : 0≤d)
    (hS : Witness a d) (hT : Witness b 0) :
    Witness (a+b) (extra (a : ℝ) b d) := by
  rw [extra_eq_defect _ _ _ (by exact_mod_cast ha) (by exact_mod_cast hb)
    (by exact_mod_cast hba) hd]
  exact witness_join ha hb hba hS hT

theorem witness_cube {m : ℕ} {d : ℝ} (hm : 2≤m) (hd : 0≤d)
    (h : Witness m d) :
    ∃ (X V : Type) (_ : Fintype X) (_ : Fintype V),
      Fintype.card X+1=m ∧ Fintype.card V=m ∧ ∃ S : Cert X V,
      (∀ x, Hull S.v x → InCube x) ∧
      (∀ x, InCube x → ScaledHull S.v ((m : ℝ)-1+d) x) := by
  obtain ⟨X,V,fX,fV,hX,hV,S,hg⟩ := h
  letI := fX; letI := fV
  letI : Nonempty V := Fintype.card_pos_iff.mp (by rw [hV]; omega)
  have hm' : (2:ℝ)≤m := by exact_mod_cast hm
  have hl : 0<(m : ℝ)-1+d := by linarith
  exact ⟨X,V,fX,fV,hX,hV,S,fun x hx => hull_cube S hx,
    fun x hx => cube_scaled_hull S hl (by simpa [hV] using hg) x hx⟩

theorem witness_residuals {M : ℕ} {d : ℝ} (hM : 4≤M) (hd : 0≤d)
    (h : Witness M d) (h1 : Witness 1 0) (h2 : Witness 2 0) :
    Witness (M+1) (extra (M : ℝ) 1 d) ∧
    Witness (M+2) (extra (M : ℝ) 2 d) ∧
    Witness (M+3) (extra ((M : ℝ)+2) 1 (extra (M : ℝ) 2 d)) := by
  have hM' : (4:ℝ)≤M := by exact_mod_cast hM
  have hA : Witness (M+1) (extra (M : ℝ) 1 d) :=
    by simpa using witness_extra (by omega : 0<M) (by decide : 0<1) (by omega : 1≤M) hd h h1
  have hB : Witness (M+2) (extra (M : ℝ) 2 d) :=
    by simpa using witness_extra (by omega : 0<M) (by decide : 0<2) (by omega : 2≤M) hd h h2
  have hC := witness_extra (a := M+2) (b := 1) (by omega) (by decide)
    (by omega) (extra_nonneg _ _ _ (by linarith) (by norm_num) (by linarith) hd) hB h1
  constructor
  · exact hA
  · exact ⟨hB,by simpa [Nat.cast_add,Nat.add_assoc] using hC⟩

theorem residual_witness_bound {m M : ℕ} {d : ℝ}
    (hM : 4≤M) (hm : M≤m) (hr : m≤M+3)
    (hd : 0≤d) (h : Witness M d) (h1 : Witness 1 0) (h2 : Witness 2 0)
    (hbd : d<2 ∧ extra (M : ℝ) 1 d<3 ∧ extra (M : ℝ) 2 d<3 ∧
      extra ((M : ℝ)+2) 1 (extra (M : ℝ) 2 d)<4) :
    ∃ e : ℝ, 0≤e ∧ e < (if m=M then 2 else if m=M+3 then 4 else 3) ∧ Witness m e := by
  have hM' : (4:ℝ)≤M := by exact_mod_cast hM
  obtain ⟨hA,hB,hC⟩ := witness_residuals hM hd h h1 h2
  have hcase : m=M ∨ m=M+1 ∨ m=M+2 ∨ m=M+3 := by omega
  rcases hcase with rfl|rfl|rfl|rfl
  · exact ⟨d,hd,by simpa using hbd.1,h⟩
  · refine ⟨extra (M : ℝ) 1 d,extra_nonneg _ _ _ (by linarith) (by norm_num) (by linarith) hd,?_,hA⟩
    have hn : M+1≠M := by omega
    have hn' : M+1≠M+3 := by omega
    simpa [hn,hn'] using hbd.2.1
  · refine ⟨extra (M : ℝ) 2 d,extra_nonneg _ _ _ (by linarith) (by norm_num) (by linarith) hd,?_,hB⟩
    have hn : M+2≠M := by omega
    have hn' : M+2≠M+3 := by omega
    simpa [hn,hn'] using hbd.2.2.1
  · refine ⟨extra ((M : ℝ)+2) 1 (extra (M : ℝ) 2 d),?_,?_,hC⟩
    · exact extra_nonneg _ _ _ (by linarith) (by norm_num) (by linarith)
        (extra_nonneg _ _ _ (by linarith) (by norm_num) (by linarith) hd)
    · have hn : M+3≠M := by omega
      simpa [hn] using hbd.2.2.2

def NormalizedHadamard {X V : Type} [Fintype X] [Fintype V]
    (H : V → Unit ⊕ X → ℝ) : Prop :=
  (∀ u, H u (Sum.inl ())=1) ∧
  (∀ u i, |H u i|=1) ∧
  (∀ u, ∑ i, H u i*H u i=(Fintype.card V : ℝ)) ∧
  (∀ u v, u≠v → ∑ i, H u i*H v i=0) ∧
  (∀ i, ∑ u,H u i*H u i=(Fintype.card V : ℝ)) ∧
  (∀ i j, i≠j → ∑ u,H u i*H u j=0)

def hadamardCert {X V : Type} [Fintype X] [Fintype V] [Nonempty V]
    (H : V → Unit ⊕ X → ℝ) (h : NormalizedHadamard H) : Cert X V where
  v := fun u i => H u (Sum.inr i)
  g := fun u i => H u (Sum.inr i)/Fintype.card V
  cube := fun u i => (h.2.1 u (Sum.inr i)).le
  center := by
    intro i
    have he := h.2.2.2.2.2 (Sum.inl ()) (Sum.inr i) (by simp)
    simpa [h.1] using he
  sum_grad := by
    intro i
    have he := h.2.2.2.2.2 (Sum.inl ()) (Sum.inr i) (by simp)
    have hh : ∑ u,H u (Sum.inr i)=0 := by simpa [h.1] using he
    rw [← sum_div,hh,zero_div]
  eval_self := by
    intro u
    have hV := card_pos_real V
    have he := h.2.2.1 u
    rw [Fintype.sum_sum_type] at he
    simp [h.1] at he
    have hdot : dot (fun i => H u (Sum.inr i)/Fintype.card V) (fun i => H u (Sum.inr i)) =
        (∑ i : X, H u (Sum.inr i)*H u (Sum.inr i))/Fintype.card V := by
      unfold dot
      rw [sum_div]
      apply sum_congr rfl
      intro i _
      ring
    rw [hdot]
    field_simp
    simpa only [pow_two] using he
  eval_other := by
    intro u v huv
    have hV := card_pos_real V
    have he := h.2.2.2.1 u v huv
    rw [Fintype.sum_sum_type] at he
    simp [h.1] at he
    have hdot : dot (fun i => H u (Sum.inr i)/Fintype.card V) (fun i => H v (Sum.inr i)) =
        (∑ i : X, H u (Sum.inr i)*H v (Sum.inr i))/Fintype.card V := by
      unfold dot
      rw [sum_div]
      apply sum_congr rfl
      intro i _
      ring
    rw [hdot]
    field_simp
    linarith
  reconstruct := by
    intro x i
    classical
    have hc : ∑ u,H u (Sum.inr i)=0 := by
      have he := h.2.2.2.2.2 (Sum.inl ()) (Sum.inr i) (by simp)
      simpa [h.1] using he
    have hV := card_pos_real V
    simp only [add_mul,sum_add_distrib,← mul_sum,hc,mul_zero,zero_add,dot]
    simp only [sum_mul]
    rw [sum_comm]
    calc
      _ = ∑ j : X, x j*((∑ u, H u (Sum.inr j)*H u (Sum.inr i))/Fintype.card V) := by
        apply sum_congr rfl
        intro j _
        rw [sum_div,mul_sum]
        apply sum_congr rfl
        intro u _
        ring
      _ = _ := by
        have he (j : X) : (∑ u,H u (Sum.inr j)*H u (Sum.inr i))/Fintype.card V =
            if j=i then 1 else 0 := by
          split
          · rename_i hh
            subst j
            rw [h.2.2.2.2.1,div_self hV.ne']
          · rename_i hh
            rw [h.2.2.2.2.2 _ _ (by simpa using hh),zero_div]
        simp only [he]
        simp

theorem normalized_hadamard_witness {X V : Type} [Fintype X] [Fintype V] [Nonempty V]
    (m : ℕ) (hX : Fintype.card X+1=m) (hV : Fintype.card V=m)
    (H : V → Unit ⊕ X → ℝ) (h : NormalizedHadamard H) :
    Witness m 0 := by
  refine ⟨X,V,inferInstance,inferInstance,hX,hV,hadamardCert H h,?_⟩
  intro u
  have hVp := card_pos_real V
  change (∑ i : X, |H u (Sum.inr i)/Fintype.card V|) ≤ _
  simp only [abs_div,h.2.1,abs_of_pos hVp,sum_const,card_univ,nsmul_eq_mul]
  rw [hV,← hX,Nat.cast_add,Nat.cast_one]
  ring_nf
  rfl

theorem two_large_witness {a b : ℕ} (ha : 8≤a) (hb : 8≤b) (hm : 20≤a+b)
    (hA : Witness a 0) (hB : Witness b 0) :
    ∃ d : ℝ, 0≤d ∧ d≤2-8/(↑(a+b) : ℝ) ∧ Witness (a+b) d := by
  have ha' : (8:ℝ)≤a := by exact_mod_cast ha
  have hb' : (8:ℝ)≤b := by exact_mod_cast hb
  have hm' : (20:ℝ)≤(a:ℝ)+b := by exact_mod_cast hm
  rw [Nat.cast_add]
  by_cases hba : b≤a
  · refine ⟨extra (a : ℝ) b 0,extra_nonneg _ _ _ (by linarith) (by linarith)
      (by exact_mod_cast hba) le_rfl,two_block_large_upper _ _ (by linarith)
      (by linarith) hm',witness_extra (by omega) (by omega) hba le_rfl hA hB⟩
  · have hab : a≤b := by omega
    have h := witness_extra (by omega : 0<b) (by omega : 0<a) hab le_rfl hB hA
    refine ⟨extra (b : ℝ) a 0,extra_nonneg _ _ _ (by linarith) (by linarith)
      (by exact_mod_cast hab) le_rfl,?_,by simpa [Nat.add_comm] using h⟩
    simpa [add_comm] using two_block_large_upper (b : ℝ) (a : ℝ) (by linarith) (by linarith) (by linarith)

theorem three_large_sorted {a b c : ℕ} (ha : 8≤a) (hb : 8≤b) (hc : 8≤c)
    (hab : b≤a) (hbc : c≤b)
    (hA : Witness a 0) (hB : Witness b 0) (hC : Witness c 0) :
    ∃ d : ℝ, 0≤d ∧ d≤2-8/(↑(a+b+c) : ℝ) ∧ Witness (a+b+c) d := by
  have ha' : (8:ℝ)≤a := by exact_mod_cast ha
  have hb' : (8:ℝ)≤b := by exact_mod_cast hb
  have hc' : (8:ℝ)≤c := by exact_mod_cast hc
  have hd := extra_nonneg (a : ℝ) b 0 (by linarith) (by linarith)
    (by exact_mod_cast hab) le_rfl
  have hAB := witness_extra (by omega : 0<a) (by omega : 0<b) hab le_rfl hA hB
  have hABC := witness_extra (by omega : 0<a+b) (by omega : 0<c) (by omega : c≤a+b) hd hAB hC
  refine ⟨extra ((a : ℝ)+b) c (extra (a : ℝ) b 0),?_,?_,by simpa [Nat.cast_add] using hABC⟩
  · exact extra_nonneg _ _ _ (by linarith) (by linarith) (by
      have hbc' : (c:ℝ)≤b := by exact_mod_cast hbc
      linarith) hd
  · rw [Nat.cast_add,Nat.cast_add]
    exact three_block_upper _ _ _ (by linarith) hb' (by linarith)

theorem three_large_witness {a b c : ℕ} (ha : 8≤a) (hb : 8≤b) (hc : 8≤c)
    (hA : Witness a 0) (hB : Witness b 0) (hC : Witness c 0) :
    ∃ d : ℝ, 0≤d ∧ d≤2-8/(↑(a+b+c) : ℝ) ∧ Witness (a+b+c) d := by
  by_cases hab : b≤a
  · by_cases hbc : c≤b
    · exact three_large_sorted ha hb hc hab hbc hA hB hC
    · by_cases hac : c≤a
      · simpa [Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using
          three_large_sorted ha hc hb hac (by omega : b≤c) hA hC hB
      · simpa [Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using
          three_large_sorted hc ha hb (by omega : a≤c) hab hC hA hB
  · by_cases hac : c≤a
    · simpa [Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using
        three_large_sorted hb ha hc (by omega : a≤b) hac hB hA hC
    · by_cases hbc : c≤b
      · simpa [Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using
          three_large_sorted hb hc ha hbc (by omega : a≤c) hB hC hA
      · simpa [Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using
          three_large_sorted hc hb ha (by omega : b≤c) (by omega : a≤b) hC hB hA

theorem large_multiple_four_witness (M : ℕ) (hm : 20≤M) (hmod : M%4=0)
    (hPrime : ∀ p : ℕ, p.Prime → p%2=1 → Witness (2*(p+1)) 0)
    (h12 : Witness 12 0)
    (hGoldbach : ∀ N : ℕ, 7≤N → N%2=1 →
      ∃ p q r : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ p+q+r=N) :
    ∃ d : ℝ, 0≤d ∧ d≤2-8/(M : ℝ) ∧ Witness M d := by
  obtain ⟨p,q,r,hp,hq,hr,hs⟩ := hGoldbach (M/2-3) (by omega) (by omega)
  rcases goldbach_grouping M p q r hm hmod hp hq hr hs with h|h
  · obtain ⟨a,b,c,ha,hb,hc,hao,hbo,hco,ha8,hb8,hc8,hM⟩ := h
    rw [hM]
    exact three_large_witness ha8 hb8 hc8 (hPrime a ha hao) (hPrime b hb hbo) (hPrime c hc hco)
  · obtain ⟨a,ha,hao,ha8,hM⟩ := h
    rw [hM]
    exact two_large_witness (by decide : 8≤12) ha8 (by omega) h12 (hPrime a ha hao)

theorem all_dimensions_witness (m : ℕ) (hm : 2≤m)
    (hSmall : ∀ h : ℕ, h=1 ∨ h=2 ∨ h=4 ∨ h=8 ∨ h=12 ∨ h=16 → Witness h 0)
    (hPrime : ∀ p : ℕ, p.Prime → p%2=1 → Witness (2*(p+1)) 0)
    (hGoldbach : ∀ N : ℕ, 7≤N → N%2=1 →
      ∃ p q r : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ p+q+r=N) :
    ∃ d : ℝ, 0≤d ∧ d < (if m%4=0 then 2 else if m%4=3 then 4 else 3) ∧ Witness m d := by
  let M := 4*(m/4)
  obtain ⟨hmod,hMm,hr,hsmall⟩ := residue_arithmetic m
  change M%4=0 at hmod
  change M≤m at hMm
  change m-M=0 ∨ m-M=1 ∨ m-M=2 ∨ m-M=3 at hr
  change M<20 → M=0 ∨ M=4 ∨ M=8 ∨ M=12 ∨ M=16 at hsmall
  have hmM : m≤M+3 := by omega
  have hiff0 : m=M ↔ m%4=0 := by dsimp [M]; omega
  have hiff3 : m=M+3 ↔ m%4=3 := by dsimp [M]; omega
  have h1 := hSmall 1 (by decide)
  have h2 := hSmall 2 (by decide)
  by_cases hlarge : 20≤M
  · obtain ⟨d,hd,hbd,hw⟩ := large_multiple_four_witness M hlarge hmod hPrime
      (hSmall 12 (by decide)) hGoldbach
    have hres := large_defect_residues (M : ℝ) d (by exact_mod_cast hlarge) hbd
    simpa only [hiff0,hiff3] using
      residual_witness_bound (m := m) (M := M) (by omega) hMm hmM hd hw h1 h2 hres
  · rcases hsmall (by omega) with hzero|h4|h8|h12|h16
    · have hm23 : m=2 ∨ m=3 := by omega
      rcases hm23 with rfl|rfl
      · exact ⟨0,le_rfl,by norm_num,h2⟩
      · have h := witness_extra (a := 2) (b := 1) (by decide) (by decide)
          (by decide) le_rfl h2 h1
        have h' : Witness 3 (1/2) := by
          norm_num [extra] at h ⊢
          exact h
        exact ⟨1/2,by norm_num,by norm_num,h'⟩
    all_goals
      have hM4 : 4≤M := by omega
      have hW : Witness M 0 := hSmall M (by omega)
      have hres := small_defect_residues (M : ℝ) (by exact_mod_cast hM4)
      simpa only [hiff0,hiff3] using
        residual_witness_bound (m := m) (M := M) hM4 hMm hmM (by norm_num) hW h1 h2 hres

def HadOrder (m : ℕ) : Prop :=
  ∃ (X V : Type) (_ : Fintype X) (_ : Fintype V),
    Fintype.card X+1=m ∧ Fintype.card V=m ∧
    ∃ H : V → Unit ⊕ X → ℝ, NormalizedHadamard H

theorem had_order_witness {m : ℕ} (h : HadOrder m) : Witness m 0 := by
  obtain ⟨X,V,fX,fV,hX,hV,H,hH⟩ := h
  letI := fX; letI := fV
  letI : Nonempty V := Fintype.card_pos_iff.mp (by omega)
  exact normalized_hadamard_witness m hX hV H hH

theorem all_dimensions_hadamard (m : ℕ) (hm : 2≤m)
    (hSmall : ∀ h : ℕ, h=1 ∨ h=2 ∨ h=4 ∨ h=8 ∨ h=12 ∨ h=16 → HadOrder h)
    (hPrime : ∀ p : ℕ, p.Prime → p%2=1 → HadOrder (2*(p+1)))
    (hGoldbach : ∀ N : ℕ, 7≤N → N%2=1 →
      ∃ p q r : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ p+q+r=N) :
    ∃ d : ℝ, 0≤d ∧ d < (if m%4=0 then 2 else if m%4=3 then 4 else 3) ∧ Witness m d :=
  all_dimensions_witness m hm (fun h hh => had_order_witness (hSmall h hh))
    (fun p hp ho => had_order_witness (hPrime p hp ho)) hGoldbach

def polarV {I U : Type} [Fintype I] [Fintype U] (S : Cert I U) (u : U) (i : I) : ℝ :=
  -(Fintype.card U : ℝ)*S.g u i

theorem polar_center {I U : Type} [Fintype I] [Fintype U] (S : Cert I U) :
    ∀ i, ∑ u, polarV S u i = 0 := by
  intro i
  unfold polarV
  rw [← mul_sum,S.sum_grad,mul_zero]

theorem cert_dual_matrix {I U : Type} [Fintype I] [Fintype U] [DecidableEq I] (S : Cert I U)
    (i : I) : ∀ j : I, (∑ u, S.g u i*S.v u j) =
      (if i=j then (1:ℝ) else 0) := by
  classical
  intro j
  let x : I → ℝ := fun k => if i=k then 1 else 0
  have hdot (u : U) : dot (S.g u) x=S.g u i := by
    unfold dot x
    simp
  have h := reconstruct_shift S 0 x j
  simpa only [zero_add,hdot,x] using h

theorem cert_dual_reconstruct {I U : Type} [Fintype I] [Fintype U] (S : Cert I U)
    (y : I → ℝ) (i : I) : ∑ u,dot y (S.v u)*S.g u i = y i := by
  classical
  unfold dot
  simp only [sum_mul]
  rw [sum_comm]
  calc
    _ = ∑ j,y j*(∑ u,S.g u i*S.v u j) := by
      apply sum_congr rfl
      intro j _
      rw [mul_sum]
      apply sum_congr rfl
      intro u _
      ring
    _ = _ := by simp only [cert_dual_matrix]; simp

theorem polar_pair {I U : Type} [Fintype I] [Fintype U] [Nonempty U] [DecidableEq U]
    (S : Cert I U) (u v : U) :
    dot (polarV S u) (S.v v) = 1-(Fintype.card U : ℝ)*(if u=v then 1 else 0) := by
  classical
  have hU := card_pos_real U
  have hdot : dot (polarV S u) (S.v v)=-(Fintype.card U : ℝ)*dot (S.g u) (S.v v) := by
    unfold dot polarV
    rw [mul_sum]
    apply sum_congr rfl
    intro i _
    ring
  rw [hdot]
  by_cases h : u=v
  · subst v
    simp
    have he := S.eval_self u
    have hh : dot (S.g u) (S.v u)=1-1/(Fintype.card U : ℝ) := by linarith
    rw [hh]
    field_simp
    ring
  · simp [h]
    have he := S.eval_other u v h
    have hh : dot (S.g u) (S.v v)= -(1/(Fintype.card U : ℝ)) := by linarith
    rw [hh]
    field_simp

theorem polar_hull_iff {I U : Type} [Fintype I] [Fintype U] [Nonempty U]
    (S : Cert I U) (y : I → ℝ) :
    Hull (polarV S) y ↔ ∀ u, dot y (S.v u)≤1 := by
  classical
  have hU := card_pos_real U
  constructor
  · rintro ⟨w,hw,hs,hrec⟩ v
    have hdot : dot y (S.v v)=∑ u,w u*dot (polarV S u) (S.v v) := by
      unfold dot
      calc
        _ = ∑ i, ∑ u,w u*(polarV S u i*S.v v i) := by
          apply sum_congr rfl
          intro i _
          rw [←hrec i,sum_mul]
          apply sum_congr rfl
          intro u _
          ring
        _ = _ := by rw [sum_comm]; simp [mul_sum]
    rw [hdot]
    calc
      _ ≤ ∑ u,w u := sum_le_sum fun u _ => by
        apply mul_le_of_le_one_right (hw u)
        rw [polar_pair]
        split <;> simp
      _=1 := hs
  · intro h
    let w : U → ℝ := fun u => (1-dot y (S.v u))/Fintype.card U
    refine ⟨w,fun u => div_nonneg (by linarith [h u]) hU.le,?_,?_⟩
    · have hsum : ∑ u,dot y (S.v u)=0 := by
        unfold dot
        rw [sum_comm]
        simp only [← mul_sum,S.center,mul_zero,sum_const_zero]
      unfold w
      rw [← sum_div,sum_sub_distrib,hsum]
      simp [hU.ne']
    · intro i
      have he (u : U) : w u*polarV S u i = dot y (S.v u)*S.g u i-S.g u i := by
        unfold w polarV
        field_simp
        ring
      simp only [he,sum_sub_distrib,S.sum_grad,sub_zero,cert_dual_reconstruct]

theorem polar_l1 {I U : Type} [Fintype I] [Fintype U] [Nonempty U]
    (S : Cert I U) (u : U) :
    l1 (polarV S u) = (Fintype.card U : ℝ)*l1 (S.g u) := by
  unfold l1 polarV
  simp [abs_mul,abs_of_pos (card_pos_real U),mul_sum]

theorem actual_crosspolytope_certificate {I U : Type} [Fintype I] [Fintype U] [Nonempty U]
    (S : Cert I U) (lam : ℝ)
    (hg : ∀ u, l1 (S.g u)≤lam/(Fintype.card U : ℝ)) :
    (∀ y, l1 y≤1 → Hull (polarV S) y) ∧
    (∀ y, Hull (polarV S) y → l1 y≤lam) := by
  constructor
  · intro y hy
    apply (polar_hull_iff S y).mpr
    intro u
    exact (le_abs_self _).trans ((dot_abs_bound y (S.v u) (S.cube u)).trans hy)
  · rintro y ⟨w,hw,hs,hrec⟩
    have hU := card_pos_real U
    have hbound (u : U) : l1 (polarV S u)≤lam := by
      rw [polar_l1,mul_comm]
      exact (le_div_iff₀ hU).mp (hg u)
    calc
      l1 y = ∑ i, |∑ u,w u*polarV S u i| := by unfold l1; simp only [hrec]
      _ ≤ ∑ i,∑ u,|w u*polarV S u i| := sum_le_sum fun i _ => abs_sum_le_sum_abs _ _
      _ = ∑ u,w u*l1 (polarV S u) := by
        rw [sum_comm]
        simp only [abs_mul,abs_of_nonneg (hw _),l1,mul_sum]
      _ ≤ ∑ u,w u*lam := sum_le_sum fun u _ => mul_le_mul_of_nonneg_left (hbound u) (hw u)
      _ = lam := by rw [← sum_mul,hs,one_mul]

theorem polar_affine_weights_unique {I U : Type} [Fintype I] [Fintype U] [Nonempty U]
    (S : Cert I U) (y : I → ℝ) (w w' : U → ℝ)
    (hw : ∑ u,w u=1) (hw' : ∑ u,w' u=1)
    (hrec : ∀ i, ∑ u,w u*polarV S u i=y i)
    (hrec' : ∀ i, ∑ u,w' u*polarV S u i=y i) : w=w' := by
  classical
  have hU := card_pos_real U
  have he (a : U → ℝ) (ha : ∑ u,a u=1) (hrec : ∀ i,∑ u,a u*polarV S u i=y i)
      (v : U) : dot y (S.v v)=1-(Fintype.card U : ℝ)*a v := by
    have hdot : dot y (S.v v)=∑ u,a u*dot (polarV S u) (S.v v) := by
      unfold dot
      calc
        _ = ∑ i, ∑ u,a u*(polarV S u i*S.v v i) := by
          apply sum_congr rfl
          intro i _
          rw [←hrec i,sum_mul]
          apply sum_congr rfl
          intro u _
          ring
        _ = _ := by rw [sum_comm]; simp [mul_sum]
    rw [hdot]
    simp only [polar_pair,mul_sub,mul_one,sum_sub_distrib,ha]
    congr 1
    simp
    ring
  funext u
  have h := (he w hw hrec u).symm.trans (he w' hw' hrec' u)
  exact (mul_left_cancel₀ hU.ne' (by linarith))

theorem all_dimensions_actual_certificates (m : ℕ) (hm : 2≤m)
    (hSmall : ∀ h : ℕ, h=1 ∨ h=2 ∨ h=4 ∨ h=8 ∨ h=12 ∨ h=16 → HadOrder h)
    (hPrime : ∀ p : ℕ, p.Prime → p%2=1 → HadOrder (2*(p+1)))
    (hGoldbach : ∀ N : ℕ, 7≤N → N%2=1 →
      ∃ p q r : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ p+q+r=N) :
    ∃ (d : ℝ) (X V : Type) (_ : Fintype X) (_ : Fintype V),
      0≤d ∧ d < (if m%4=0 then 2 else if m%4=3 then 4 else 3) ∧
      Fintype.card X+1=m ∧ Fintype.card V=m ∧ ∃ S : Cert X V,
      (∀ x, Hull S.v x → InCube x) ∧
      (∀ x, InCube x → ScaledHull S.v ((m : ℝ)-1+d) x) ∧
      (∀ y, l1 y≤1 → Hull (polarV S) y) ∧
      (∀ y, Hull (polarV S) y → l1 y≤(m : ℝ)-1+d) ∧
      (∀ i, ∑ u, polarV S u i = 0) := by
  obtain ⟨d,hd,hdb,hw⟩ := all_dimensions_hadamard m hm hSmall hPrime hGoldbach
  obtain ⟨X,V,fX,fV,hX,hV,S,hg⟩ := hw
  letI := fX; letI := fV
  letI : Nonempty V := Fintype.card_pos_iff.mp (by rw [hV]; omega)
  have hm' : (2:ℝ)≤m := by exact_mod_cast hm
  have hl : 0<(m : ℝ)-1+d := by linarith
  have hg' : ∀ u, l1 (S.g u) ≤ ((m : ℝ)-1+d)/Fintype.card V := by simpa [hV] using hg
  obtain ⟨hcross,hcross'⟩ := actual_crosspolytope_certificate S ((m : ℝ)-1+d) hg'
  exact ⟨d,X,V,fX,fV,hd,hdb,hX,hV,S,fun x hx => hull_cube S hx,
    fun x hx => cube_scaled_hull S hl hg' x hx,hcross,hcross',polar_center S⟩

theorem simplex_reflection_lower {I U : Type} [Fintype I] [Fintype U] [Nonempty U]
    (S : Cert I U) (lam : ℝ) (h : 0<lam) (u : U)
    (hs : ScaledHull S.v lam (fun i => -S.v u i)) :
    (Fintype.card U : ℝ)-1≤lam := by
  obtain ⟨w,hw,hsum,hrec⟩ := hs
  let y : I → ℝ := fun i => -S.v u i/lam
  have hy : ∀ i, ∑ v,w v*S.v v i=y i := by
    intro i
    apply (eq_div_iff h.ne').mpr
    rw [mul_comm]
    exact hrec i
  have hU := card_pos_real U
  have hdot : dot (S.g u) y = -dot (S.g u) (S.v u)/lam := by
    unfold dot y
    rw [←sum_neg_distrib,sum_div]
    apply sum_congr rfl
    intro i _
    ring
  have hw' : 0≤bary S y u := (bary_unique S y w hsum hy u) ▸ hw u
  unfold bary at hw'
  rw [hdot] at hw'
  have hget := S.eval_self u
  have he : dot (S.g u) (S.v u) = 1-1/(Fintype.card U : ℝ) := by linarith
  rw [he] at hw'
  have hneg : -(1/(Fintype.card U : ℝ)) ≤ -(1-1/(Fintype.card U : ℝ))/lam := by linarith
  have hh := (le_div_iff₀ h).mp hneg
  have hmul := mul_le_mul_of_nonneg_right hh hU.le
  field_simp at hmul
  linarith

#print axioms dot_sum_zero
#print axioms bary_sum
#print axioms dot_abs_bound
#print axioms cube_scaled_hull
#print axioms hull_cube
#print axioms card_pos_real
#print axioms join_dot_left
#print axioms join_dot_right
#print axioms join_left_value
#print axioms join_right_value
#print axioms join_eval_left_left
#print axioms join_eval_left_right
#print axioms join_eval_right_left
#print axioms join_eval_right_right
#print axioms sum_join_left
#print axioms sum_join_right
#print axioms reconstruct_shift
#print axioms join_l1_left
#print axioms join_l1_right
#print axioms join_gradient_bound
#print axioms actual_join_cube_certificate
#print axioms bary_unique
#print axioms affine_weights_unique
#print axioms exact_cube_factor
#print axioms join_dimension
#print axioms defect_formula
#print axioms defect_step_zero
#print axioms normalized_defect_step
#print axioms defect_nonneg
#print axioms goldbach_grouping
#print axioms extra_eq_defect
#print axioms extra_nonneg
#print axioms extra_mono
#print axioms two_block_defect
#print axioms three_block_defect
#print axioms three_block_upper
#print axioms residual_one_upper
#print axioms residual_two_upper
#print axioms large_defect_residues
#print axioms two_block_large_upper
#print axioms small_defect_residues
#print axioms residue_arithmetic
#print axioms witness_join
#print axioms witness_extra
#print axioms witness_cube
#print axioms witness_residuals
#print axioms residual_witness_bound
#print axioms normalized_hadamard_witness
#print axioms two_large_witness
#print axioms three_large_sorted
#print axioms three_large_witness
#print axioms large_multiple_four_witness
#print axioms all_dimensions_witness
#print axioms had_order_witness
#print axioms all_dimensions_hadamard
#print axioms polar_center
#print axioms cert_dual_matrix
#print axioms cert_dual_reconstruct
#print axioms polar_pair
#print axioms polar_hull_iff
#print axioms polar_l1
#print axioms actual_crosspolytope_certificate
#print axioms polar_affine_weights_unique
#print axioms all_dimensions_actual_certificates
#print axioms simplex_reflection_lower

end
end CentroidJoin
