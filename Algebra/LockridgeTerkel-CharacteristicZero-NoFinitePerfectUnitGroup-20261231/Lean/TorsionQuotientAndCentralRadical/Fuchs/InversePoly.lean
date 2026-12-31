import Fuchs.Cyclic
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.Algebra.Polynomial.Basic
namespace Fuchs
open scoped BigOperators IsMulCommutative

def bassInverseValue {R : Type*} [Ring R] (g : R) (l : ℕ) (d : ℤ) : R :=
    (∑ j∈Finset.range ((l+1)/2),g^(2*j))^(l-1)+(d:R)*∑ j∈Finset.range l,g^j

theorem bass_inverse_pair {R : Type*} [Ring R] (l : ℕ) (hp : l.Prime) (hl : 2<l)
    (g : R) (hg : g^l=1) :
    ∃ c d : ℤ, 2^(l-1)+c*l=1 ∧ (((l+1)/2:ℕ):ℤ)^(l-1)+d*l=1 ∧
    bassValue g l c*bassInverseValue g l d=1 ∧ bassInverseValue g l d*bassValue g l c=1 := by
  obtain ⟨c,hc⟩:=fermat_coefficient l 2 hp (by decide) hl
  let k:=(l+1)/2
  have hodd:= hp.eq_two_or_odd.resolve_left (by omega)
  have hk : 2*k=l+1 := by dsimp [k]; omega
  obtain ⟨d,hd⟩:=fermat_coefficient l k hp (by omega) (by omega)
  let C := Subring.closure ({g}:Set R)
  letI : IsMulCommutative C := Subring.isMulCommutative_closure (by
    intro x hx y hy
    simp only [Set.mem_singleton_iff] at hx hy
    rw [hx,hy])
  letI : CommRing C := inferInstance
  let x : C := ⟨g,Subring.subset_closure (Set.mem_singleton g)⟩
  have hx : x^l=1 := Subtype.ext hg
  let N:=geom x l
  let A:=1+x
  let B:=evenGeom x k
  have hAB : A*B=1+N := even_pair_norm x l k hk hx
  have hAN : A*N=(2:C)*N := by
    change (1+x)*geom x l=_
    rw [add_mul,one_mul,geom_fixed x l hp.pos hx]
    ring
  have hBN : B*N=(k:C)*N := by
    change evenGeom x k*geom x l=_
    rw [mul_comm,geom_even x l k hp.pos hx]
  have hNN : N*N=(l:C)*N := geom_square x l hp.pos hx
  have H := corrected_inverse A B N l k (l-1) hp.pos hk hAB hAN hBN hNN c d hc hd
  have H' : bassValue x l c*bassInverseValue x l d=1 := H
  have H'' : bassInverseValue x l d*bassValue x l c=1 := by rw [mul_comm]; exact H'
  have mapV : C.subtype (bassValue x l c)=bassValue g l c := by
    simp [bassValue]
    rfl
  have mapI : C.subtype (bassInverseValue x l d)=bassInverseValue g l d := by
    simp [bassInverseValue]
    rfl
  refine ⟨c,d,hc,hd,?_,?_⟩
  · have Hmap := congrArg C.subtype H'
    rwa [map_mul,mapV,mapI,map_one] at Hmap
  · have Hmap := congrArg C.subtype H''
    rwa [map_mul,mapV,mapI,map_one] at Hmap

open Polynomial

theorem bass_inverse_mod_poly (l : ℕ) (hp : l.Prime) (hl : 2<l) :
    ∃ c d : ℤ,2^(l-1)+c*l=1 ∧ (((l+1)/2:ℕ):ℤ)^(l-1)+d*l=1 ∧
    (X^l-1:ℤ[X])∣(bassValue (X:ℤ[X]) l c*bassInverseValue (X:ℤ[X]) l d-1) := by
  let I : Ideal ℤ[X] := Ideal.span {X^l-1}
  let π := Ideal.Quotient.mk I
  have h0 : π (X^l-1)=0 := Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (Set.mem_singleton _))
  rw [map_sub,map_pow,map_one] at h0
  obtain ⟨c,d,hc,hd,hp1,_⟩:=bass_inverse_pair l hp hl (π X) (sub_eq_zero.mp h0)
  refine ⟨c,d,hc,hd,?_⟩
  apply Ideal.mem_span_singleton.mp
  apply Ideal.Quotient.eq_zero_iff_mem.mp
  rw [map_sub,map_mul,map_one]
  have hV : π (bassValue (X:ℤ[X]) l c)=bassValue (π X) l c := by simp [bassValue,map_sum]
  have hI : π (bassInverseValue (X:ℤ[X]) l d)=bassInverseValue (π X) l d := by simp [bassInverseValue,map_sum]
  rw [hV,hI,hp1,sub_self]

end Fuchs

#print axioms Fuchs.bass_inverse_pair
#print axioms Fuchs.bass_inverse_mod_poly
