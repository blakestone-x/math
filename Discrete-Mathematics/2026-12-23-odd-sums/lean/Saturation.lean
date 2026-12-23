import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-! One point above each nonzero residue, two opposite points above
zero. No repeated column is allowed. In the case n+1=2p each
nonzero row uses its entire budget of unordered pairs. -/
namespace Descent.Saturation
open Finset
set_option maxHeartbeats 1000000
variable {n p : ℕ} [NeZero n] [NeZero p]

def Covers (f : ZMod n → ZMod p) (a : ZMod p) : Prop :=
  ∀ s : ZMod n, s ≠ 0 → ∀ z : ZMod p, z=f s+a ∨ z=f s-a ∨
    ∃ i j, i ≠ 0 ∧ j ≠ 0 ∧ i ≠ j ∧ i+j=s ∧ z=f i+f j

private def low (s : ZMod n) := univ.filter (fun i : ZMod n => i.val < (s-i).val)
private def slots (s : ZMod n) := insert s (low s)

private def value (f : ZMod n → ZMod p) (a : ZMod p) (s i : ZMod n) :=
  if i=s then f s-a else f i+f (s-i) + if i=0 then a else 0

private theorem excl (s : ZMod n) : s ∉ low s := by simp [low]

private theorem first {s : ZMod n} (hs : s≠0) : 0 ∈ low s := by
  have : s.val ≠ 0 := fun h => hs (ZMod.val_injective n (h.trans ZMod.val_zero.symm))
  simpa [low] using Nat.pos_of_ne_zero this

omit [NeZero p] in
private theorem orient (f : ZMod n → ZMod p) (a : ZMod p)
    {s i j : ZMod n} (hi : i≠0) (hj : j≠0) (ne : i≠j) (eq : i+j=s) :
    ∃ k ∈ slots s, (k=i ∨ k=j) ∧ value f a s k=f i+f j := by
  have e (x y : ZMod n) (h : x≠0) (g : x.val < y.val) (r : x+y=s) :
      x ∈ slots s ∧ value f a s x=f x+f y := by
    have sub : s-x=y := by rw [← r,add_sub_cancel_left]
    have m : x ∈ low s := mem_filter.mpr ⟨mem_univ _,by rwa [sub]⟩
    have ns : x≠s := by rintro rfl;exact excl _ m
    exact ⟨mem_insert_of_mem m,by simp [value,ns,sub,h]⟩
  rcases lt_or_gt_of_ne ((ZMod.val_injective n).ne ne) with h|h
  · obtain ⟨r,k⟩ := e i j hi h eq
    exact ⟨i,r,.inl rfl,k⟩
  obtain ⟨r,k⟩ := e j i hj h ((add_comm _ _).trans eq)
  exact ⟨j,r,.inr rfl,k.trans (add_comm _ _)⟩

private theorem split {s t : ZMod n} (eq : t+t=s) (odd : Odd n) :
    Disjoint (low s) ((low s).image (s-·)) ∧
    low s ∪ (low s).image (s-·) = univ.erase t := by
  have cancel : IsUnit (2:ZMod n) := by
    exact_mod_cast (ZMod.isUnit_iff_coprime 2 n).mpr (Nat.coprime_two_left.mpr odd)
  have high (i) : i ∈ (low s).image (s-·) ↔ (s-i).val < i.val := by
    constructor
    · intro h
      obtain ⟨j,hj,rfl⟩ := mem_image.mp h
      rw [sub_sub_cancel]
      exact (mem_filter.mp hj).2
    intro h
    exact mem_image.mpr ⟨s-i,mem_filter.mpr ⟨mem_univ _,by rwa [sub_sub_cancel]⟩,sub_sub_cancel _ _⟩
  refine ⟨disjoint_left.mpr (fun {i} x y => (high i|>.mp y).not_ge (mem_filter.mp x).2.le),?_⟩
  ext i
  rw [mem_union,high,mem_erase,and_iff_left (mem_univ _)]
  simp only [low,mem_filter,mem_univ,true_and,← ne_iff_lt_or_gt]
  constructor
  · rintro h rfl
    exact h (by rw [← eq,add_sub_cancel_left])
  intro h g
  have e := ZMod.val_injective n g
  apply h
  apply cancel.mul_left_cancel
  rw [two_mul,two_mul,eq,← sub_eq_iff_eq_add'.mp e.symm]

theorem saturated {f : ZMod n → ZMod p} {a : ZMod p}
    (size : n+1=2*p) (h0 : f 0=0) (cov : Covers f a) (s : ZMod n) (hs : s≠0) :
    ∀ t, t+t=s → Set.InjOn (value f a s) (slots s) ∧
      f s-f t=(∑ z : ZMod p, z) - ∑ i, f i := by
  intro t eq
  have odd : Odd n := ⟨p-1,by omega⟩
  obtain ⟨ds,u⟩ := split eq odd
  have inj : Function.Injective (s-·) := fun _ _ e => sub_right_inj.mp e
  have card : (slots s).card=p := by
    have g := card_union_of_disjoint ds
    rw [u,card_image_of_injective _ inj,card_erase_of_mem (mem_univ _),card_univ,ZMod.card] at g
    rw [slots,card_insert_of_notMem (excl _)]
    omega
  have image : (slots s).image (value f a s)=univ := by
    apply eq_univ_of_forall
    intro z
    rcases cov s hs z with rfl|rfl|⟨i,j,hi,hj,ne,e,rfl⟩
    · exact mem_image.mpr ⟨0,mem_insert_of_mem (first hs),by simp [value,hs.symm,h0]⟩
    · exact mem_image.mpr ⟨s,mem_insert_self _ _,by simp [value]⟩
    obtain ⟨k,hk,_,e⟩ := orient f a hi hj ne e
    exact mem_image.mpr ⟨k,hk,e⟩
  have bij := card_image_iff.mp (show ((slots s).image (value f a s)).card=(slots s).card by
    rw [image,card,card_univ,ZMod.card])
  refine ⟨bij,?_⟩
  have all := sum_union ds (f:=f)
  rw [u,sum_erase_eq_sub (mem_univ _),sum_image inj.injOn] at all
  have tot : (∑ z : ZMod p,z) = f s-a + ((∑ i ∈ low s,f i)+(∑ i ∈ low s,f (s-i))+a) := by
    rw [← image,sum_image bij,slots,sum_insert (excl _)]
    have n (i) (hi : i ∈ low s) : i ≠ s := by rintro rfl;exact excl _ hi
    simp only [value,ite_true]
    rw [sum_congr rfl (fun i hi => ite_eq_right (n i hi)),sum_add_distrib,sum_add_distrib,
        sum_ite_eq',ite_eq_left (first hs)]
  rw [← all] at tot
  rw [tot]
  abel


omit [NeZero n] [NeZero p] in
private theorem twice {t : ZMod n} (h : t≠0) (size : n+1=2*p) : t+t≠0 := by
  have odd : Odd n := ⟨p-1,by omega⟩
  have c : IsUnit (2:ZMod n) := by
    exact_mod_cast (ZMod.isUnit_iff_coprime 2 n).mpr (Nat.coprime_two_left.mpr odd)
  intro e
  exact h (c.mul_left_cancel (by rw [two_mul,mul_zero,e]))

structure Rigidity (f : ZMod n → ZMod p) : Prop where
  dbl : ∀ x y : ZMod n, x ≠ 0 → y ≠ 0 → f (x+x)+f (y+y)=f x+f y
  four : ∀ x : ZMod n, x ≠ 0 → f (x+x+(x+x))=f x
  unique : ∀ i j k l : ZMod n, i≠0 → j≠0 → k≠0 → l≠0 → i≠j → k≠l →
    i+j≠0 → i+j=k+l → f i+f j=f k+f l → i=k ∨ i=l

theorem rigid {f : ZMod n → ZMod p} {a : ZMod p} (size : n+1=2*p)
    (h0 : f 0=0) (sym : ∀ i, f (-i) = -f i) (cov : Covers f a) : Rigidity f := by
  have dc (t : ZMod n) (ht : t≠0) :=
    (saturated size h0 cov _ (twice ht size) t rfl).2
  have flip (x y : ZMod n) (hx : x≠0) (hy : y≠0) :
      f (x+x)+f (y+y)=f x+f y := by
    have h := (dc x hx).trans (dc (-y) (neg_ne_zero.mpr hy)).symm
    rw [← neg_add,sym,sym] at h
    exact (by
      have g := congrArg (fun z => z+f x+f (y+y)) h
      rw [show f (x+x)-f x+f x+f (y+y)=f (x+x)+f (y+y) by abel,
        show -f (y+y)- -f y+f x+f (y+y)=f x+f y by abel] at g
      exact g)
  refine ⟨flip,?_,?_⟩
  · intro x hx
    have h := flip (x+x) x (twice hx size) hx
    rw [add_comm (f (x+x)) (f x)] at h
    exact add_right_cancel h
  intro i j k l hi hj hk hl a₁ a₂ hz eq hh
  obtain ⟨b,hb,eb,gb⟩ := orient f a hi hj a₁ rfl
  obtain ⟨c,hc,ec,gc⟩ := orient f a hk hl a₂ eq.symm
  have odd : Odd n := ⟨p-1,by omega⟩
  have unit : IsUnit (2:ZMod n) := by
    exact_mod_cast (ZMod.isUnit_iff_coprime 2 n).mpr (Nat.coprime_two_left.mpr odd)
  have sur : Function.Surjective (fun z : ZMod n => 2*z) :=
    Finite.surjective_of_injective (fun _ _ h => unit.mul_left_cancel h)
  obtain ⟨t,ht⟩ := sur (i+j)
  change 2*t=i+j at ht
  rw [two_mul] at ht
  have e : b=c := (saturated size h0 cov _ hz t ht).1 hb hc (gb.trans (hh.trans gc.symm))
  rcases eb with h|h <;> rcases ec with g|g
  · exact .inl (h.symm.trans (e.trans g))
  · exact .inr (h.symm.trans (e.trans g))
  · have jk := h.symm.trans (e.trans g)
    rw [jk,add_comm] at eq
    exact .inr (add_left_cancel eq)
  · have jl := h.symm.trans (e.trans g)
    rw [jl] at eq
    exact .inl (add_right_cancel eq)

end Descent.Saturation
