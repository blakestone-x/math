import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace CSR.Tie

def u (t : ℕ) : ℤ := 12+5005*(t:ℤ)
def L (t : ℕ) : ℤ := 88*(u t)^2+10*u t-1
def M (t : ℕ) : ℤ := 2*(L t)^2
def divisorB (t : ℕ) : ℤ := L t+4+22*u t
def divisorC (t : ℕ) : ℤ := 2*L t+3-44*u t

theorem u_ge (t : ℕ) : 12 ≤ u t := by
  unfold u
  omega

theorem L_ge (t : ℕ) : 12791 ≤ L t := by
  have hu := u_ge t
  unfold L
  nlinarith [mul_nonneg (show 0 ≤ u t-12 by omega) (show 0 ≤ u t+12 by omega)]

theorem exact_divisor_witness (t : ℕ) :
    0 < divisorB t ∧ 0 < divisorC t ∧ divisorB t*divisorC t=M t+1 ∧
    2*divisorB t+divisorC t=4*L t+11 := by
  have hu:=u_ge t
  have hL:=L_ge t
  refine ⟨?_,?_,?_,?_⟩
  · unfold divisorB; omega
  · unfold divisorC L
    nlinarith [sq_nonneg (u t)]
  · unfold divisorB divisorC M L; ring
  · unfold divisorB divisorC; ring

theorem square_discriminant (t : ℕ) (b c d : ℤ)
    (hbc : b*c=M t+1) (hd : 2*b+c=4*L t+d) :
    (2*b-c)^2=8*L t*d+d^2-8 := by
  unfold M at hbc
  have hsq:=congrArg (fun x : ℤ => x^2) hd
  nlinarith

theorem modular_exclusion (p : ℕ) [NeZero p] (t : ℕ) (z d : ℤ)
    (h5005 : (5005:ZMod p)=0) (r : ZMod p)
    (hr : 8*(88*(12:ZMod p)^2+10*12-1)*(d:ZMod p)+(d:ZMod p)^2-8=r)
    (hn : ∀ y : ZMod p, y^2 ≠ r) :
    z^2 ≠ 8*L t*d+d^2-8 := by
  intro he
  have h:=congrArg (fun a : ℤ => (a:ZMod p)) he
  push_cast [L,u] at h
  rw [h5005,zero_mul,add_zero,hr] at h
  exact hn _ h

set_option maxHeartbeats 0 in
theorem no_small_discriminant (t : ℕ) (z d : ℤ) (hd1 : 1≤d) (hd2 : d≤10) :
    z^2 ≠ 8*L t*d+d^2-8 := by
  interval_cases d
  · exact modular_exclusion 11 t z 1 (by decide) 10 (by decide) (by decide)
  · exact modular_exclusion 5 t z 2 (by decide) 2 (by decide) (by decide)
  · exact modular_exclusion 11 t z 3 (by decide) 8 (by decide) (by decide)
  · exact modular_exclusion 11 t z 4 (by decide) 10 (by decide) (by decide)
  · exact modular_exclusion 5 t z 5 (by decide) 2 (by decide) (by decide)
  · exact modular_exclusion 7 t z 6 (by decide) 5 (by decide) (by decide)
  · exact modular_exclusion 5 t z 7 (by decide) 2 (by decide) (by decide)
  · exact modular_exclusion 13 t z 8 (by decide) 5 (by decide) (by decide)
  · exact modular_exclusion 11 t z 9 (by decide) 6 (by decide) (by decide)
  · exact modular_exclusion 5 t z 10 (by decide) 2 (by decide) (by decide)

theorem exact_odd_factor_lower (t : ℕ) (b c : ℤ) (hb : 0<b) (hc : 0<c)
    (hbc : b*c=M t+1) :
    4*L t+11≤2*b+c := by
  have hL:=L_ge t
  have hfirst : 4*L t<2*b+c := by
    by_contra! H
    unfold M at hbc
    have hm := mul_nonneg (show 0≤4*L t-(2*b+c) by omega)
                       (show 0≤4*L t+2*b+c by omega)
    nlinarith [sq_nonneg (2*b-c)]
  by_contra! H
  let d:=2*b+c-4*L t
  have hd1 : 1≤d := by unfold d; omega
  have hd2 : d≤10 := by unfold d; omega
  have he := square_discriminant t b c d hbc (by unfold d; ring)
  exact no_small_discriminant t _ d hd1 hd2 he

theorem exact_even_factor_lower (t : ℕ) (b c : ℤ) (hb : 0<b) (hc : 0<c)
    (hbc : b*c=M t) :
    4*L t≤2*b+c := by
  have hL:=L_ge t
  by_contra! H
  unfold M at hbc
  have hm := mul_pos (show 0<4*L t-(2*b+c) by omega)
                     (show 0<4*L t+2*b+c by omega)
  nlinarith [sq_nonneg (2*b-c)]

end CSR.Tie
#print axioms CSR.Tie.u_ge
#print axioms CSR.Tie.L_ge
#print axioms CSR.Tie.exact_divisor_witness
#print axioms CSR.Tie.square_discriminant
#print axioms CSR.Tie.modular_exclusion
#print axioms CSR.Tie.no_small_discriminant
#print axioms CSR.Tie.exact_odd_factor_lower
#print axioms CSR.Tie.exact_even_factor_lower
