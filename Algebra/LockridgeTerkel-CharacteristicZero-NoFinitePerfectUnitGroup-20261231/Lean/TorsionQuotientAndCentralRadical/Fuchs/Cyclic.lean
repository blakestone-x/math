import Fuchs.Bass
namespace Fuchs
open scoped BigOperators IsMulCommutative

theorem fermat_coefficient (l a : ℕ) (hp : l.Prime) (ha : 0<a) (hal : a<l) :
    ∃ c : ℤ,(a:ℤ)^(l-1)+c*l=1 := by
  letI : Fact l.Prime := ⟨hp⟩
  have Hnz : (a:ZMod l)≠0 := by
    intro h
    have H := (ZMod.natCast_eq_zero_iff a l).mp h
    exact (not_le_of_gt hal) (Nat.le_of_dvd ha H)
  have H := ZMod.pow_card_sub_one_eq_one Hnz
  have H' : ((1-(a:ℤ)^(l-1):ℤ):ZMod l)=0 := by
    push_cast
    rw [H,sub_self]
  obtain ⟨c,hc⟩:=(ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp H'
  exact ⟨c,by linear_combination -hc⟩

theorem bass_commutative {R : Type*} [CommRing R] (l : ℕ) (hp : l.Prime) (hl : 2<l)
    (g : R) (hg : g^l=1) :
    ∃ c : ℤ, 2^(l-1)+c*l=1 ∧ IsUnit ((1+g)^(l-1)+(c:R)*geom g l) := by
  obtain ⟨c,hc⟩:=fermat_coefficient l 2 hp (by decide) hl
  let k:= (l+1)/2
  have hodd := hp.eq_two_or_odd.resolve_left (by omega)
  have hk : 2*k=l+1 := by dsimp [k]; omega
  have hk0 : 0<k := by omega
  have hkl : k<l := by omega
  obtain ⟨d,hd⟩:=fermat_coefficient l k hp hk0 hkl
  let N:=geom g l
  let A:=1+g
  let B:=evenGeom g k
  have hAB : A*B=1+N := even_pair_norm g l k hk hg
  have hAN : A*N=(2:R)*N := by
    change (1+g)*geom g l=_
    rw [add_mul,one_mul,geom_fixed g l hp.pos hg]
    ring
  have hBN : B*N=(k:R)*N := by
    change evenGeom g k*geom g l=_
    rw [mul_comm,geom_even g l k hp.pos hg]
  have hNN : N*N=(l:R)*N := geom_square g l hp.pos hg
  have H := corrected_inverse A B N l k (l-1) hp.pos hk hAB hAN hBN hNN c d hc hd
  refine ⟨c,hc,?_⟩
  exact ⟨⟨A^(l-1)+(c:R)*N,B^(l-1)+(d:R)*N,H,by rw [mul_comm]; exact H⟩,rfl⟩

def bassValue {R : Type*} [Ring R] (g : R) (l : ℕ) (c : ℤ) : R :=
    (1+g)^(l-1)+(c:R)*∑ j∈Finset.range l,g^j

theorem bass_unit_arbitrary_ring {R : Type*} [Ring R] (l : ℕ) (hp : l.Prime) (hl : 2<l)
    (g : R) (hg : g^l=1) :
    ∃ c : ℤ, 2^(l-1)+c*l=1 ∧ IsUnit (bassValue g l c) := by
  let C := Subring.closure ({g}:Set R)
  letI : IsMulCommutative C := Subring.isMulCommutative_closure (by
    intro x hx y hy
    simp only [Set.mem_singleton_iff] at hx hy
    rw [hx,hy])
  letI : CommRing C := inferInstance
  let x : C := ⟨g,Subring.subset_closure (Set.mem_singleton g)⟩
  have hx : x^l=1 := Subtype.ext hg
  obtain ⟨c,hc,hu⟩:=bass_commutative l hp hl x hx
  refine ⟨c,hc,?_⟩
  have H := hu.map C.subtype.toMonoidHom
  change IsUnit (C.subtype ((1+x)^(l-1)+(c:C)*geom x l)) at H
  rw [map_add,map_pow,map_add,map_one,map_mul,map_intCast,geom,map_sum] at H
  simp only [map_pow] at H
  exact H

end Fuchs

#print axioms Fuchs.fermat_coefficient
#print axioms Fuchs.bass_commutative
#print axioms Fuchs.bass_unit_arbitrary_ring
