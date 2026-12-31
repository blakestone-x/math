import Guo.Forms
import Guo.Rank
namespace Guo
open scoped BigOperators Matrix

theorem source_odd_penalty (p : Amp) (t : ℝ) (u : Vec 4) :
    quadratic (yOdd p t) u=quadratic (oddBlock p) u+t*(u 2)^2 := by
  simp [quadratic,dot,Matrix.mulVec,dotProduct,yOdd,oddBlock,proj2_explicit,Fin.sum_univ_succ]
  ring

theorem normSq_coord2 (u : Vec 4) : (u 2)^2≤normSq u := by
  simp [normSq,dot,Fin.sum_univ_succ]
  nlinarith [sq_nonneg (u 0),sq_nonneg (u 1),sq_nonneg (u 3)]

theorem source_rankone_quadratic_bound (L : ℝ) (hL : 0<L) (htq : t L<q0 L) (u : Vec 4) :
    -(q0 L+t L/(1+(r L)^2)+(t L)^2/(q0 L-t L))*normSq u≤quadratic (oddBlock (amp L)) u := by
  let q := q0 L
  let τ := t L
  let W := w (r L)
  let D := 1+(r L)^2
  let a := dot u W/D
  let z := u-a • W
  let δ := τ^2/(q-τ)
  let lam := q+τ/D+δ
  have hq : 0<q := (source_q_positive L hL).1
  have ht : 0≤τ := (source_q_positive L hL).2.2
  have hdiff : 0<q-τ := sub_pos.mpr htq
  have hD : 0<D := by dsimp [D]; positivity
  have hD1 : 1≤D := by dsimp [D]; nlinarith [sq_nonneg (r L)]
  have hδ : 0≤δ := by dsimp [δ]; positivity
  have hlamq : q≤lam := by dsimp [lam]; have h := div_nonneg ht hD.le; linarith
  have hlam : 0≤lam := hq.le.trans hlamq
  have hW : normSq W=D := norm_w _
  have ha : dot u W=a*D := by dsimp [a]; field_simp
  have horth : dot z W=0 := by
    dsimp [z]
    rw [dot_sub_left,dot_smul_left,←normSq,hW,ha,sub_self]
  have hpos := source_y_odd_complement L hL z horth
  have heig : (yOdd (amp L) τ).mulVec W=(-q) • W := source_odd_eigen L hL
  have hcross := bilinear_eigen (yOdd (amp L) τ) W u q heig
  have hww : quadratic (yOdd (amp L) τ) W=(-q)*D := quad_w_eigen heig
  have hzQ : quadratic (yOdd (amp L) τ) z =
      quadratic (yOdd (amp L) τ) u+q*a^2*D := by
    dsimp [z]
    rw [quadratic_sub_scale _ (source_y_odd_symmetric _ _),hcross,ha,hww]
    ring
  have hnorm : normSq u=normSq z+a^2*D := by
    dsimp [z]
    rw [normSq_sub_scale,ha,hW]
    ring
  have hcoord : u 2=a+z 2 := by
    simp [z,W,w]; rfl
  have hp := source_odd_penalty (amp L) τ u
  have hz2 := normSq_coord2 z
  have hnormlam := mul_le_mul_of_nonneg_left hz2 hlam
  have hlamdiff : q-τ≤lam-τ := sub_le_sub_right hlamq _
  have hlamz := mul_le_mul_of_nonneg_right hlamdiff (sq_nonneg (z 2))
  have hδD : δ*a^2≤δ*a^2*D := by
    have := mul_le_mul_of_nonneg_left hD1 (mul_nonneg hδ (sq_nonneg a))
    simpa only [mul_one] using this
  have hδeq : δ*(q-τ)=τ^2 := by dsimp [δ]; field_simp
  have hτD : τ/D*D=τ := by field_simp
  have hcomp : 0≤(q-τ)*(z 2)^2-2*τ*a*z 2+δ*a^2 := by
    have hs : 0≤((q-τ)*z 2-τ*a)^2/(q-τ) := by positivity
    convert hs using 1
    dsimp [δ]
    field_simp
    ring
  change -lam*normSq u≤quadratic (oddBlock (amp L)) u
  rw [hnorm]
  rw [hzQ] at hpos
  rw [hcoord] at hp
  have hlamD : lam*D=q*D+τ+δ*D := by dsimp [lam]; rw [add_mul,add_mul,hτD]
  have hlama : lam*D*a^2=q*D*a^2+τ*a^2+δ*D*a^2 := by rw [hlamD]; ring
  nlinarith

end Guo

#print axioms Guo.source_odd_penalty
#print axioms Guo.normSq_coord2
#print axioms Guo.source_rankone_quadratic_bound
