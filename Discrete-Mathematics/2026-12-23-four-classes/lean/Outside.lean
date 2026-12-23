import TwoFactors
import Pairs
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-! The cost of a parity class having few distinct differences outside
the kernel of a quotient. No exact tiling is assumed here. -/
namespace Layers
open Finset
variable {m r : ℕ} [NeZero m]
set_option maxHeartbeats 1400000

def diffs (A : Finset (ZMod m)) :=
  (A ×ˢ A).image (fun z => z.1-z.2)

def Sym (A : Finset (ZMod m)) : Prop := ∃ v, ∀ x ∈ A, v-x ∈ A

def Away (h : r ∣ m) (A : Finset (ZMod m)) :=
  (diffs A).filter (fun z => ZMod.castHom h (ZMod r) z≠0)

omit [NeZero m] in
theorem mem_diffs {A : Finset (ZMod m)} {z : ZMod m} :
    z ∈ diffs A ↔ ∃ x ∈ A, ∃ y ∈ A, x-y=z := by
  constructor
  · intro h
    obtain ⟨⟨x,y⟩,k,e⟩ := mem_image.mp h
    exact ⟨_,(mem_product.mp k).1,_,(mem_product.mp k).2,e⟩
  rintro ⟨x,hx,y,hy,g⟩
  exact mem_image.mpr ⟨(x,y),mem_product.mpr ⟨hx,hy⟩,g⟩

omit [NeZero m] in
private theorem square [NeZero r] (A : Finset (ZMod m)) (π : ZMod m → ZMod r) :
    A.card^2 ≤ r*((A ×ˢ A).filter (fun v => π v.1=π v.2)).card := by
  let C := fun i => A.filter (fun x => π x=i)
  let K := (A ×ˢ A).filter (fun v => π v.1=π v.2)
  have s : ∑ i, (C i).card=A.card := by
    simpa only [mem_univ,filter_true] using
      sum_card_fiberwise_eq_card_filter A univ π
  have d : K.card=∑ i,(C i).card^2 := by
    rw [card_eq_sum_card_fiberwise (t:=univ) (f:=fun v => π v.1)
      (fun _ _ => mem_univ _)]
    refine sum_congr rfl fun i _ => ?_
    have e : K.filter (fun v => π v.1=i)=C i ×ˢ C i := by
      ext ⟨x,y⟩
      simp only [K,C,mem_filter,mem_product]
      exact ⟨fun ⟨⟨⟨hx,hy⟩,a⟩,b⟩ => ⟨⟨hx,b⟩,hy,a.symm.trans b⟩,
        fun ⟨⟨hx,a⟩,hy,b⟩ => ⟨⟨⟨hx,hy⟩,a.trans b.symm⟩,a⟩⟩
    rw [e,card_product,sq]
  have q := sum_mul_sq_le_sq_mul_sq univ (fun _ : ZMod r => (1:ℕ)) (fun i => (C i).card)
  simp only [one_mul,one_pow,sum_const,smul_eq_mul,mul_one,card_univ,ZMod.card,s,← d] at q
  exact q

omit [NeZero m] in
private theorem permute (A : Finset (ZMod m)) {v : ZMod m} (sym : ∀ i ∈ A,v-i ∈ A)
    (π : ZMod m →+* ZMod r) :
    ((A ×ˢ A).filter (fun z => π (z.1+z.2-v)=0)).card =
    ((A ×ˢ A).filter (fun z => π z.1=π z.2)).card := by
  let k := fun z : ZMod m × ZMod m => (z.1,v-z.2)
  apply card_bij' (fun x _ => k x) (fun x _ => k x)
  · rintro ⟨x,y⟩ h
    obtain ⟨xy,e⟩ := mem_filter.mp h
    obtain ⟨a,b⟩ := mem_product.mp xy
    exact mem_filter.mpr ⟨mem_product.mpr ⟨a,sym y b⟩,sub_eq_zero.mp (by
      change π x-π (v-y)=0
      rw [← map_sub,show x-(v-y)=x+y-v by abel];exact e)⟩
  · rintro ⟨x,y⟩ h
    obtain ⟨xy,e⟩ := mem_filter.mp h
    obtain ⟨a,b⟩ := mem_product.mp xy
    exact mem_filter.mpr ⟨mem_product.mpr ⟨a,sym y b⟩,by
      change π (x+(v-y)-v)=0
      rw [show x+(v-y)-v=x-y by abel,map_sub];exact sub_eq_zero.mpr e⟩
  all_goals rintro ⟨_,_⟩ _;simp [k]

theorem outside [NeZero r] (h : r ∣ m) (A : Finset (ZMod m)) (s : Sym A) :
    2*r*(Away h A).card+A.card^2 ≤ r*(A.card^2+A.card) := by
  obtain ⟨v,sym⟩ := s
  let π := ZMod.castHom h (ZMod r)
  let g := fun z : ZMod m × ZMod m => z.1+z.2-v
  let P := (A ×ˢ A).filter (fun z => π (g z)≠0)
  have t : Away h A ⊆ P.image g := by
    intro z hz
    obtain ⟨b,o⟩ := mem_filter.mp hz
    obtain ⟨x,hx,y,hy,rfl⟩ := mem_diffs.mp b
    have e : g (x,v-y)=x-y := by unfold g;dsimp;abel
    exact mem_image.mpr ⟨(x,v-y),mem_filter.mpr
      ⟨mem_product.mpr ⟨hx,sym _ hy⟩,by rw [e];exact o⟩,e⟩
  have sw : ∀ z ∈ P, Prod.swap z ∈ P := by
    rintro ⟨x,y⟩ hz
    obtain ⟨a,b⟩ := mem_filter.mp hz
    exact mem_filter.mpr ⟨mem_product.mpr (mem_product.mp a).symm,by
      change π (y+x-v)≠0;rw [add_comm];exact b⟩
  have u := Column.unordered A P g (fun i j => by simp [g,add_comm]) (filter_subset _ _) sw
  have k := card_filter_add_card_filter_not (s:=A ×ˢ A) (fun z => π (z.1+z.2-v)=0)
  rw [permute A sym π,card_product] at k
  change _ + P.card = _ at k
  have b := square A π
  have d := card_le_card t
  nlinarith [Nat.mul_le_mul_left r d,Nat.mul_le_mul_left r u,congrArg (· * r) k]

end Layers
