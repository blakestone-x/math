import Outside

/-! A stability inequality for a parity split. Any nontrivial quotient
works. A surplus of mixed pairs makes the constraint stronger. -/
namespace Layers
open Finset
variable {m r : ℕ} [NeZero m]
set_option maxHeartbeats 1500000

private theorem kernels [NeZero r] (h : r ∣ m) :
    r*(univ.filter (fun x => ZMod.castHom h (ZMod r) x=0)).card ≤ m := by
  let π := ZMod.castHom h (ZMod r)
  let C := fun i => univ.filter (fun x => π x=i)
  have s (i : ZMod r) : (C 0).card ≤ (C i).card := by
    obtain ⟨x,hx⟩ := ZMod.castHom_surjective h i
    refine card_le_card_of_injOn (·+x) ?_ (fun _ _ _ _ g => add_right_cancel g)
    intro y hy
    exact mem_filter.mpr ⟨mem_univ _,by
      rw [map_add,(mem_filter.mp hy).2,zero_add];exact hx⟩
  have u := sum_le_sum (s:=univ) (fun i _ => s i)
  have t : (∑ i, (C i).card)=m := by
    simpa only [mem_univ,filter_true,card_univ,ZMod.card] using
      sum_card_fiberwise_eq_card_filter univ univ π
  rwa [sum_const,smul_eq_mul,card_univ,ZMod.card,t] at u

private theorem balance {a e d m r : ℕ} (r2 : 2≤r) (c : r*m ≤ m+r*(d+e))
    (k : 2*r*d+a^2 ≤ r*(a^2+a)) : 2*m ≤ a^2+2*a+4*e := by
  by_contra! g
  have l : r-1+1=r := by omega
  have s := Nat.mul_lt_mul_of_pos_left g (by omega : 0<r-1)
  rw [Nat.sub_mul,Nat.sub_mul] at s
  have u : 2*m≤r*(2*m) := Nat.le_mul_of_pos_left _ (by omega)
  have v : a^2+2*a+4*e ≤ r*(a^2+2*a+4*e) := Nat.le_mul_of_pos_left _ (by omega)
  nlinarith [Nat.mul_le_mul_right (a+2*e) r2,Nat.sub_add_cancel u,Nat.sub_add_cancel v]

theorem offset {A B : Finset (ZMod m)} (s : Sym A)
    (cover : ∀ z, z ∈ diffs A ∨ z ∈ diffs B) (h : r ∣ m) (r2 : 2≤r) :
    2*m ≤ A.card^2+2*A.card+4*(Away h B).card := by
  have : NeZero r := ⟨by omega⟩
  let K := univ.filter (fun x => ZMod.castHom h (ZMod r) x=0)
  have u : (univ : Finset (ZMod m)) ⊆ K ∪ (Away h A ∪ Away h B) := by
    intro z _
    by_cases g : ZMod.castHom h (ZMod r) z=0
    · exact mem_union_left _ (mem_filter.mpr ⟨mem_univ _,g⟩)
    exact mem_union_right _ (mem_union.mpr ((cover z).imp
      (fun e => mem_filter.mpr ⟨e,g⟩) (fun e => mem_filter.mpr ⟨e,g⟩)))
  have b := (card_le_card u).trans
    ((card_union_le _ _).trans (Nat.add_le_add_left (card_union_le _ _) _))
  rw [card_univ,ZMod.card] at b
  apply balance r2 _ (outside h A s)
  apply (Nat.mul_le_mul_left r b).trans
  rw [mul_add]
  exact Nat.add_le_add_right (kernels h) _

private theorem penalty {a b e m : ℕ}
    (h : 2*m ≤ a^2+2*a+4*e) :
    18*m+12*(a*b-m)+((a:ℤ)-2*b-1)^2 ≤ (2*((a:ℤ)+b)+1)^2+12*e := by
  have k : (2:ℤ)*m ≤ (a:ℤ)^2+2*a+4*e := by exact_mod_cast h
  nlinarith

theorem stability {A B : Finset (ZMod m)} (s : Sym A)
    (cover : ∀ z, z ∈ diffs A ∨ z ∈ diffs B)
    (h : r ∣ m) (r2 : 2≤r) :
    18*m+12*(A.card*B.card-m)+((A.card:ℤ)-2*B.card-1)^2 ≤
      (2*((A.card:ℤ)+B.card)+1)^2+12*(Away h B).card :=
  penalty (offset s cover h r2)

theorem bound {A B : Finset (ZMod m)} (s : Sym A)
    (cover : ∀ z, z ∈ diffs A ∨ z ∈ diffs B) (mix : m ≤ A.card*B.card)
    (con : Confined B) :
    18*m ≤ (2*(A.card+B.card)+1)^2 := by
  obtain ⟨r,h,r2,g⟩ := con
  have a : Away h B=∅ := by
    apply eq_empty_of_forall_notMem
    intro z hz
    obtain ⟨e,k⟩ := mem_filter.mp hz
    obtain ⟨x,hx,y,hy,rfl⟩ := mem_diffs.mp e
    exact k (by rw [map_sub,g x hx y hy,sub_self])
  have l := stability s cover h r2
  rw [a,card_empty] at l
  have t : (18:ℤ)*m ≤ (2*((A.card:ℤ)+B.card)+1)^2 := by
    have v : (0:ℤ) ≤ (A.card:ℤ)*B.card-m := by
      have : (m:ℤ) ≤ (A.card:ℤ)*B.card := by exact_mod_cast mix
      linarith
    norm_num at l
    nlinarith [sq_nonneg ((A.card:ℤ)-2*B.card-1)]
  exact_mod_cast t

theorem two_factors {A B : Finset (ZMod m)} (fac : TwoPrimes m)
    (s : Sym A) (t : Sym B) (cover : ∀ z, z ∈ diffs A ∨ z ∈ diffs B)
    (sz : A.card*B.card=m) (h : onto A B 1) : 18*m ≤ (2*(A.card+B.card)+1)^2 := by
  rcases side fac sz h with e|e
  · rw [add_comm A.card B.card]
    exact bound t (fun z => (cover z).symm) (by rw [mul_comm,sz]) e
  exact bound s cover sz.ge e

#print axioms stability
#print axioms two_factors
end Layers
