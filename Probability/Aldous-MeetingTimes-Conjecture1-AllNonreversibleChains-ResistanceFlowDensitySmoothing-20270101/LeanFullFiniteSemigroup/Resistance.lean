import Sorted
namespace AldousMeeting
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem passage_resistance (q : V→V→ℝ) (π : V→ℝ) (h : V→V→ℝ) (x y : V)
    (Gxy Gyx : V→ℝ) (hstat : stationary q π) (hπ : ∑ i,π i=1)
    (hpos : ∀ i,0<π i) (hdiag : ∀ i,h i i=0)
    (hq : ∀ i j,0≤q i j) (hh : ∀ a b,a≠b → gen q (fun i=>h i b) a= -1)
    (hGxy : Gxy y=0) (hGyx : Gyx x=0)
    (hnxy : ∀i,0≤Gxy i) (hnyx : ∀i,0≤Gyx i)
    (hdxy : ∀ i,divFlow (passage q Gxy) i=source x y i)
    (hdyx : ∀ i,divFlow (passage q Gyx) i=source y x i) (f : V→ℝ) :
    (f x-f y)^2≤((Fintype.card V-1:ℕ):ℝ)*(h x y+h y x)*energy (conductance q π) f := by
  have hc (i j : V) : 0≤conductance q π i j :=
    div_nonneg (add_nonneg (mul_nonneg (hpos i).le (hq i j)) (mul_nonneg (hpos j).le (hq j i))) (by norm_num)
  have H:=occupation_identity q π h x y Gxy hstat hπ hpos hdiag hh hGxy hdxy
  have H':=occupation_identity q π h y x Gyx hstat hπ hpos hdiag hh hGyx hdyx
  have hC : 0≤h x y+h y x := by
    rw [←H.1,←H'.1]
    exact add_nonneg (Finset.sum_nonneg fun i _=>hnxy i) (Finset.sum_nonneg fun i _=>hnyx i)
  have hcomm:=commute_occupation q π h x y Gxy Gyx hstat hπ hpos hdiag hh hGxy hGyx hdxy hdyx
  exact finite_resistance (avgFlow q Gxy Gyx) (conductance q π) (h x y+h y x) x y f hc hC
    (avgFlow_antisymm q Gxy Gyx) (fun i=>avgFlow_divergence q Gxy Gyx x y i (hdxy i) (hdyx i))
    (avgFlow_capacity q π Gxy Gyx _ hq hnxy hnyx hcomm)

theorem all_pair_resistance (q : V→V→ℝ) (π : V→ℝ) (h : V→V→ℝ) (G : V→V→V→ℝ) (H : ℝ)
    (hstat : stationary q π) (hπ : ∑ i,π i=1)
    (hpos : ∀ i,0<π i) (hdiag : ∀ i,h i i=0)
    (hq : ∀ i j,0≤q i j) (hh : ∀ a b,a≠b → gen q (fun i=>h i b) a= -1)
    (hG : ∀x y,G x y y=0) (hn : ∀x y i,0≤G x y i)
    (hdiv : ∀ x y i,divFlow (passage q (G x y)) i=source x y i)
    (hH : ∀ x y,h x y≤H) (f : V→ℝ) (x y : V) :
    (f x-f y)^2≤ (2*((Fintype.card V-1:ℕ):ℝ)*H)*energy (conductance q π) f := by
  have Hxy:=passage_resistance q π h x y (G x y) (G y x) hstat hπ hpos hdiag hq hh
    (hG x y) (hG y x) (hn x y) (hn y x) (hdiv x y) (hdiv y x) f
  apply Hxy.trans
  have hc (i j : V) : 0≤conductance q π i j :=
    div_nonneg (add_nonneg (mul_nonneg (hpos i).le (hq i j)) (mul_nonneg (hpos j).le (hq j i))) (by norm_num)
  have hE:=energy_nonnegative _ hc f
  apply mul_le_mul_of_nonneg_right _ hE
  have hhh : h x y+h y x≤2*H := by linarith [hH x y,hH y x]
  calc
    _ ≤ ((Fintype.card V-1:ℕ):ℝ)*(2*H) := mul_le_mul_of_nonneg_left hhh (Nat.cast_nonneg _)
    _ = _ := by ring

omit [DecidableEq V] in
theorem gen_energy_identity (q : V→V→ℝ) (π f : V→ℝ) (hstat : stationary q π) :
    -(∑ i,π i*f i*gen q f i)=energy (conductance q π) f := by
  have hzero := weighted_gen_sum q π (fun i=>f i^2) hstat
  unfold energy conductance
  have H : (∑ i,∑ j,((π i*q i j+π j*q j i)/2)*(f i-f j)^2) =
      ∑ i,∑ j,π i*q i j*(f i-f j)^2 := by
    have H' : (∑ i,∑ j,π j*q j i*(f i-f j)^2)=∑ i,∑ j,π i*q i j*(f i-f j)^2 := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      ring
    have hsplit : (∑ i,∑ j,((π i*q i j+π j*q j i)/2)*(f i-f j)^2) =
        ((∑ i,∑ j,π i*q i j*(f i-f j)^2)+(∑ i,∑ j,π j*q j i*(f i-f j)^2))/2 := by
      simp only [div_mul_eq_mul_div,add_mul]
      simp_rw [←Finset.sum_div,Finset.sum_add_distrib]
    rw [hsplit,H']
    ring
  rw [H]
  have hpoint (i j : V) :
      π i*q i j*(f i-f j)^2=π i*(q i j*(f j^2-f i^2))-2*(π i*f i*(q i j*(f j-f i))) := by ring
  simp_rw [hpoint,Finset.sum_sub_distrib,←Finset.mul_sum]
  unfold gen at hzero ⊢
  change (∑ i,π i*∑ j,q i j*(f j^2-f i^2))=0 at hzero
  rw [hzero]
  ring

end AldousMeeting

#print axioms AldousMeeting.passage_resistance
#print axioms AldousMeeting.all_pair_resistance
#print axioms AldousMeeting.gen_energy_identity
