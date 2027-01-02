import Probability
import FiniteGreedy
open scoped BigOperators
namespace Erdos318
theorem residual_rational_denominator {m : ℕ} (hm : 0<m) {Y S : Finset ℕ}
    (hY : ∀ d∈Y,d∣m) (hS : ∀ d∈S,d∣m)
    (hpos : 0<weightSum reciprocalDenWeight Y-weightSum reciprocalDenWeight S)
    (hsmall : weightSum reciprocalDenWeight Y-weightSum reciprocalDenWeight S<1) :
    ∃ b : ℕ,0<b ∧ b<m ∧
      weightSum reciprocalDenWeight Y-weightSum reciprocalDenWeight S=(b:ℝ)/(m:ℝ) := by
  let ny := ∑ d∈Y,m/d
  let ns := ∑ d∈S,m/d
  have hy : (m:ℝ)*weightSum reciprocalDenWeight Y=(ny:ℝ) := reciprocal_sum_numerator hm _ hY
  have hs : (m:ℝ)*weightSum reciprocalDenWeight S=(ns:ℝ) := reciprocal_sum_numerator hm _ hS
  have hm' : 0<(m:ℝ) := by exact_mod_cast hm
  have hltReal : (ns:ℝ)<(ny:ℝ) := by nlinarith
  have hlt : ns<ny := by exact_mod_cast hltReal
  refine ⟨ny-ns,by omega,?_,?_⟩
  · have hlt' : ((ny-ns:ℕ):ℝ)<(m:ℝ) := by
      rw [Nat.cast_sub hlt.le]
      nlinarith
    exact_mod_cast hlt'
  · rw [Nat.cast_sub hlt.le]
    apply (eq_div_iff hm'.ne').mpr
    nlinarith
theorem conditional_signed_partition_fourier {m : ℕ} [NeZero m] {ε K : ℝ}
    (he : 0<ε) (hK : (1+ε)^2≤K*ε)
    (xs : List ℕ) (hn : xs.Nodup) (D X Y : Finset ℕ)
    (hdis : Disjoint xs.toFinset D) (hcover : xs.toFinset∪D⊆X∪Y)
    (hpositive : ∀ d∈X∪Y,0<d)
    (hdiv : ∀ d∈X∪Y,d∣m)
    (hsmall : weightSum reciprocalDenWeight D<1)
    (hg : Good ε K (weightSum reciprocalDenWeight (xs.toFinset∪D)) (weightSum reciprocalDenWeight Y))
    (hmargin : ∀ pre x post,xs=pre++x::post→
      (1+ε)^2*reciprocalDenWeight x<weightSum reciprocalDenWeight (xs.toFinset∪D)-
      (pre.map reciprocalDenWeight).sum-reciprocalDenWeight x)
    (hFourier : ∀ b : ℕ,0<b→b<m→
      Good ε K (weightSum reciprocalDenWeight D) ((b:ℝ)/(m:ℝ))→
      ∃ P p : ℝ,0≤P ∧ P≤1 ∧ P≤p ∧ 1-P≤p ∧
      (m:ℝ)*p^D.card<
        (∑ h : ZMod m,centeredCharProduct D (P:ℂ) (fun d=>((m/d:ℕ):ZMod m)) (b:ZMod m) h).re) :
    ∃ U T : Finset ℕ,U⊆X ∧ T⊆Y ∧ U.Nonempty ∧ T.Nonempty ∧
      weightSum reciprocalDenWeight U=weightSum reciprocalDenWeight T := by
  let w := reciprocalDenWeight
  have hm : 0<m := Nat.pos_of_ne_zero (NeZero.ne m)
  have hpos (d : ℕ) (hd : d∈X∪Y) : 0<w d := by
    have hh := hpositive d hd
    unfold w reciprocalDenWeight
    positivity
  have hpList (d : ℕ) (hd : d∈xs) : 0<w d :=
    hpos d (hcover (Finset.mem_union_left D (List.mem_toFinset.mpr hd)))
  obtain ⟨S,hS,hSD,hgood⟩ := greedy_finite_residual he hK w xs hn D Y hdis hpList hg hmargin
  let b0 := weightSum w Y-weightSum w S
  have hb0 : 0<b0 := hgood.1
  have hbsmall : b0<1 := by
    have hh := hgood.2.1
    nlinarith [mul_pos he hb0]
  have hSdiv (d : ℕ) (hd : d∈S) : d∣m := hdiv d (hcover (Finset.mem_union_left D (hS hd)))
  have hYdiv (d : ℕ) (hd : d∈Y) : d∣m := hdiv d (Finset.mem_union_right X hd)
  obtain ⟨b,hb,hbm,hber⟩ := residual_rational_denominator hm hYdiv hSdiv hb0 hbsmall
  have hgood' : Good ε K (weightSum w D) ((b:ℝ)/(m:ℝ)) := by rw [←hber]; exact hgood
  obtain ⟨P,p,hP0,hP1,hp1,hp2,hF⟩ := hFourier b hb hbm hgood'
  obtain ⟨V,W,hV,hW,hne,hv,hw⟩ := two_reciprocal_solutions_from_fourier D hbm
    (fun d hd=>hdiv d (hcover (Finset.mem_union_right xs.toFinset hd))) hsmall hP0 hP1 hp1 hp2 hF
  have hcov : S∪D⊆X∪Y := by
    intro d hd
    exact hcover (Finset.mem_union.mpr ((Finset.mem_union.mp hd).imp (fun hd=>hS hd) id))
  exact two_reservoir_solutions_partition hpos hcov hSD hV hW hne (by change weightSum w S+weightSum w V=weightSum w Y; linarith)
    (by change weightSum w S+weightSum w W=weightSum w Y; linarith)
end Erdos318

#print axioms Erdos318.residual_rational_denominator
#print axioms Erdos318.conditional_signed_partition_fourier
