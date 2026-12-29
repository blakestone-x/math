import Mathlib.Tactic
import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
namespace NonsplitTrace
variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]
theorem character_reflection (c : F) :
 (∀ a : F, quadraticChar F a + quadraticChar F (c-a)=0) ↔
 (c=0 ∧ quadraticChar F (-1)=-1) := by
  constructor
  · intro h
    have h0 := h 0
    rw [quadraticChar_zero, sub_zero, zero_add, quadraticChar_eq_zero_iff] at h0
    refine ⟨h0,?_⟩
    have h1 := h 1
    rw [h0,zero_sub,map_one] at h1
    omega
  · rintro ⟨rfl,hneg⟩ a
    rw [zero_sub,← neg_one_mul,map_mul,hneg]
    ring
theorem trace_criterion (tau : F) (h2 : (2:F)≠0) :
 (∀ u : F, (1-quadraticChar F (tau^2-4*u))+(1-quadraticChar F (tau^2-4*(1-u)))=2) ↔
 (tau^2=2 ∧ quadraticChar F (-1)=-1) := by
  have h4 : (4:F)≠0 := by
    have h : (4:F)=2*2 := by ring
    rw [h]; exact mul_ne_zero h2 h2
  have he (u : F) : tau^2-4*(1-u)=(2*tau^2-4)-(tau^2-4*u) := by ring
  constructor
  · intro h
    have H : ∀ a : F, quadraticChar F a+quadraticChar F ((2*tau^2-4)-a)=0 := by
      intro a
      have hx := h ((tau^2-a)/4)
      have hu : tau^2-4*((tau^2-a)/4)=a := by field_simp; ring
      rw [he,hu] at hx
      omega
    obtain ⟨hc,hn⟩ := (character_reflection (2*tau^2-4)).mp H
    have he' : (2:F)*(tau^2-2)=0 := by linear_combination hc
    exact ⟨sub_eq_zero.mp ((mul_eq_zero.mp he').resolve_left h2),hn⟩
  · rintro ⟨hT,hn⟩ u
    have hc : 2*tau^2-4=0 := by rw [hT]; ring
    have H := (character_reflection (2*tau^2-4)).mpr ⟨hc,hn⟩ (tau^2-4*u)
    rw [he]
    omega
def bitSign (x : ZMod 2) : ℤ := if x=0 then 1 else -1
theorem bitSign_complement (x : ZMod 2) : bitSign x+bitSign (1-x)=0 := by
  have h : ∀ y : ZMod 2, bitSign y+bitSign (1-y)=0 := by decide
  exact h x
omit [Fintype F] [DecidableEq F] in
theorem even_trace_constant (tr : F →+ ZMod 2) (tau : F)
    (h : tr (1/tau^2)=1) (u : F) :
 (1-bitSign (tr (u/tau^2)))+(1-bitSign (tr ((1-u)/tau^2)))=2 := by
  rw [sub_div,map_sub,h]
  have H := bitSign_complement (tr (u/tau^2))
  omega
theorem nonsplit_discriminant (tau : F) (h2 : (2:F)≠0)
    (hT : tau^2=2) (hn : quadraticChar F (-1)=-1) :
    quadraticChar F (tau^2-4)=-1 := by
  have ht : tau≠0 := by
    intro hz
    rw [hz,zero_pow (by decide)] at hT
    exact h2 hT.symm
  have hsq := quadraticChar_sq_one' (F:=F) ht
  rw [hT] at hsq
  have he : tau^2-4=(-1:F)*2 := by rw [hT]; ring
  rw [he,map_mul,hn,hsq,mul_one]
end NonsplitTrace
namespace EigenOrder
variable {K : Type*} [Field K]
theorem trace_square_two (a : K) (ha : a≠0) :
  (a+a⁻¹)^2=2 ↔ a^4=-1 := by
  constructor
  · intro h
    have he := congrArg (fun x => a^2*x) h
    field_simp at he
    linear_combination he
  · intro h
    field_simp
    linear_combination h
theorem eighth_root (a : K) (h2 : (2:K)≠0) (h : a^4=-1) :
 a^8=1 ∧ a^4≠1 := by
  constructor
  · calc
      a^8 = (a^4)^2 := by ring
      _ = 1 := by rw [h]; ring
  · intro he
    have H : (2:K)=0 := by linear_combination h-he
    exact h2 H
theorem exact_order_eight (a : K) (h2 : (2:K)≠0) (h : a^4=-1) :
 orderOf a=8 := by
  obtain ⟨h8,h4⟩ := eighth_root a h2 h
  have hd := orderOf_dvd_of_pow_eq_one h8
  have hb : orderOf a≤8 := Nat.le_of_dvd (by decide) hd
  by_contra hn
  have hdiv : orderOf a∣4 := by
    interval_cases hh : orderOf a <;> simp_all
  exact h4 (orderOf_dvd_iff_pow_eq_one.mp hdiv)
end EigenOrder


#print axioms NonsplitTrace.character_reflection
#print axioms NonsplitTrace.trace_criterion
#print axioms NonsplitTrace.bitSign_complement
#print axioms NonsplitTrace.even_trace_constant
#print axioms NonsplitTrace.nonsplit_discriminant
#print axioms EigenOrder.trace_square_two
#print axioms EigenOrder.eighth_root
#print axioms EigenOrder.exact_order_eight
