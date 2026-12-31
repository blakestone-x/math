import Sylvester.Source
open Set Real
namespace Sylvester
noncomputable section
def cap (A rho t : ℝ) := sourcePsi A (min t rho)

theorem cap_monotone (A rho peak : ℝ) (hr : 0≤rho) (hrp : rho≤peak)
    (hmono : StrictMonoOn (sourcePsi A) (Icc 0 peak)) :
    MonotoneOn (cap A rho) (Ici 0) := by
  intro x hx y hy hxy
  unfold cap
  apply hmono.monotoneOn
  · exact ⟨le_min hx hr,(min_le_right _ _).trans hrp⟩
  · exact ⟨le_min hy hr,(min_le_right _ _).trans hrp⟩
  · exact min_le_min_right _ hxy

theorem cap_equal (A rho t : ℝ) (ht : t≤rho) : cap A rho t=sourcePsi A t := by
  simp [cap,min_eq_left ht]

theorem cap_strict (A rho ell peak t : ℝ) (hr : 0≤rho) (hrp : rho≤peak)
    (hmono : StrictMonoOn (sourcePsi A) (Icc 0 peak))
    (hanti : StrictAntiOn (sourcePsi A) (Icc peak 1))
    (he : ell≤1) (hcomp : sourcePsi A rho<sourcePsi A ell)
    (ht : rho<t) (hte : t≤ell) : cap A rho t<sourcePsi A t := by
  unfold cap
  rw [min_eq_right ht.le]
  by_cases htp : t≤peak
  · exact hmono ⟨hr,hrp⟩ ⟨hr.trans ht.le,htp⟩ ht
  · have hp : peak≤t := le_of_lt (lt_of_not_ge htp)
    exact hcomp.trans_le (hanti.antitoneOn ⟨hp,hte.trans he⟩ ⟨hp.trans hte,he⟩ hte)

theorem cap_majorant (A rho ell peak : ℝ) (hr : 0≤rho) (hrp : rho≤peak)
    (hmono : StrictMonoOn (sourcePsi A) (Icc 0 peak))
    (hanti : StrictAntiOn (sourcePsi A) (Icc peak 1))
    (he : ell≤1) (hcomp : sourcePsi A rho<sourcePsi A ell) :
    ∀ t ∈ Icc 0 ell, cap A rho t≤sourcePsi A t := by
  intro t ht
  rcases le_or_gt t rho with h|h
  · rw [cap_equal _ _ _ h]
  · exact (cap_strict A rho ell peak t hr hrp hmono hanti he hcomp h ht.2).le

-- Complete analytic endpoint ranges with the actual source kernel and cap.
theorem source_endpoint_cap {A ell peak : ℝ} (hA : 0<A) (hpi : A<π)
    (hell : 0≤ell) (hell1 : ell≤1) (hV : sourceV ell=A)
    (hrange : A≤π/2 ∨ 19*π/20≤A)
    (hrp : √(A/π)≤peak)
    (hmono : StrictMonoOn (sourcePsi A) (Icc 0 peak))
    (hanti : StrictAntiOn (sourcePsi A) (Icc peak 1)) :
    MonotoneOn (cap A (√(A/π))) (Ici 0) ∧
    (∀ t ∈ Icc 0 ell, cap A (√(A/π)) t≤sourcePsi A t) ∧
    (∀ t≤√(A/π), cap A (√(A/π)) t=sourcePsi A t) ∧
    (∀ t, √(A/π)<t → t≤ell → cap A (√(A/π)) t<sourcePsi A t) := by
  have hcomp := source_endpoint_comparison hA hpi hell hell1 hV hrange
  exact ⟨cap_monotone A _ peak (sqrt_nonneg _) hrp hmono,
    cap_majorant A _ ell peak (sqrt_nonneg _) hrp hmono hanti hell1 hcomp,
    fun t ht=>cap_equal A _ t ht,
    fun t ht hte=>cap_strict A _ ell peak t (sqrt_nonneg _) hrp hmono hanti hell1 hcomp ht hte⟩
end
end Sylvester

#print axioms Sylvester.cap
#print axioms Sylvester.cap_monotone
#print axioms Sylvester.cap_equal
#print axioms Sylvester.cap_strict
#print axioms Sylvester.cap_majorant
#print axioms Sylvester.source_endpoint_cap
