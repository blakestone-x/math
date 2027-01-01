import Green
import SemigroupBounds
namespace AldousSemigroup
open scoped BigOperators
open MeasureTheory Set
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem irreducible_semigroup_mean (q : V→V→ℝ) (π : V→ℝ)
    (hq : ∀i j,0≤q i j) (hconn : irreducible q) (hπ : ∀i,0<π i) (hπ1 : ∑i,π i=1)
    (hstat : AldousMeeting.stationary q π) (hN : 2≤Fintype.card V) (H : ℝ)
    (hH : ∀ x y,hittingMean q hq hconn x y≤H) (x y : V) :
    (∫ t in Ioi 0,productSurvival q t x y)≤(3/2+Real.log 3)*((Fintype.card V-1:ℕ):ℝ)*H := by
  obtain ⟨z,hz⟩:=Fintype.exists_ne_of_one_lt_card (show 1<Fintype.card V by omega) x
  have hHp : 0<H := (hitting_pos q hq hconn z x hz).trans_le (hH z x)
  exact NH_semigroup_mean q π (hittingMean q hq hconn) (green q hq hconn) H x y hN hHp hq
    hπ hπ1 hstat (hitting_diag q hq hconn) (hitting_offtarget q hq hconn)
    (green_target_zero q hq hconn) (green_nonneg q hq hconn) (green_divergence q hq hconn) hH

theorem exact_maximal_hitting_bound (q : V→V→ℝ) (π : V→ℝ)
    (hq : ∀i j,0≤q i j) (hconn : irreducible q) (hπ : ∀i,0<π i) (hπ1 : ∑i,π i=1)
    (hstat : AldousMeeting.stationary q π) (hN : 2≤Fintype.card V) :
    ∃ H : ℝ,0<H ∧ (∀ x y,hittingMean q hq hconn x y≤H) ∧
      (∃ x y,hittingMean q hq hconn x y=H) ∧
      (∀ x y,(∫ t in Ioi 0,productSurvival q t x y)≤
        (3/2+Real.log 3)*((Fintype.card V-1:ℕ):ℝ)*H) := by
  classical
  obtain ⟨a,b,hab⟩:=Fintype.one_lt_card_iff.mp (show 1<Fintype.card V by omega)
  obtain ⟨z,_,hz⟩:=Finset.exists_max_image (Finset.univ:Finset (V×V))
    (fun z=>hittingMean q hq hconn z.1 z.2) ⟨(a,b),Finset.mem_univ _⟩
  let H:=hittingMean q hq hconn z.1 z.2
  have hH (x y : V) : hittingMean q hq hconn x y≤H := hz (x,y) (Finset.mem_univ _)
  have hHp : 0<H := (hitting_pos q hq hconn a b hab).trans_le (hH a b)
  exact ⟨H,hHp,hH,⟨z.1,z.2,rfl⟩,
    fun x y=>irreducible_semigroup_mean q π hq hconn hπ hπ1 hstat hN H hH x y⟩

end AldousSemigroup

#print axioms AldousSemigroup.irreducible_semigroup_mean
#print axioms AldousSemigroup.exact_maximal_hitting_bound
