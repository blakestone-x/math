import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! Rows of unordered pairs in the saturated column model.
The finite ordering trick is adapted from the earlier Saturation.lean.
All counts are now local. No coverage is assumed. -/
namespace Column
open Finset
set_option maxHeartbeats 1000000
variable {n p : ℕ} [NeZero n] [NeZero p]

def low (s : ZMod n) := univ.filter (fun i : ZMod n => i.val < (s-i).val)
def slots (s : ZMod n) := insert s (low s)

def value (f : ZMod n → ZMod p) (a : ZMod p) (s i : ZMod n) :=
  if i=s then f s-a else f i+f (s-i) + if i=0 then a else 0

theorem excl (s : ZMod n) : s ∉ low s := by simp [low]

theorem first {s : ZMod n} (hs : s≠0) : 0 ∈ low s := by
  have : s.val ≠ 0 := fun h => hs (ZMod.val_injective n (h.trans ZMod.val_zero.symm))
  simpa [low] using Nat.pos_of_ne_zero this

omit [NeZero p] in
theorem orient (f : ZMod n → ZMod p) (a : ZMod p)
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

theorem split {s t : ZMod n} (eq : t+t=s) (odd : Odd n) :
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


def row (f : ZMod n → ZMod p) (a : ZMod p) (s : ZMod n) :=
  (slots s).image (value f a s)
def lost (f : ZMod n → ZMod p) (a : ZMod p) (s : ZMod n) :=
  univ \ row f a s
def loss (f : ZMod n → ZMod p) (a : ZMod p) :=
  ∑ s ∈ univ.erase 0, (lost f a s).card

def offset (f : ZMod n → ZMod p) := (∑ z : ZMod p, z) - ∑ i, f i

omit [NeZero n] [NeZero p] in
theorem twoUnit (size : n+1=2*p) : IsUnit (2:ZMod n) := by
  have odd : Odd n := ⟨p-1,by omega⟩
  exact_mod_cast (ZMod.isUnit_iff_coprime 2 n).mpr (Nat.coprime_two_left.mpr odd)

omit [NeZero p] in
theorem mid (size : n+1=2*p) (s : ZMod n) : ∃ t, t+t=s := by
  have h : Function.Surjective (fun z : ZMod n => 2*z) :=
    Finite.surjective_of_injective (fun _ _ h => (twoUnit size).mul_left_cancel h)
  simpa only [two_mul] using h s

omit [NeZero p] in
theorem size_slots (size : n+1=2*p) {s : ZMod n} (_hs : s≠0) :
    (slots s).card=p := by
  obtain ⟨t,eq⟩ := mid size s
  have odd : Odd n := ⟨p-1,by omega⟩
  obtain ⟨ds,u⟩ := split eq odd
  have inj : Function.Injective (s-·) := fun _ _ e => sub_right_inj.mp e
  have card : (slots s).card=p := by
    have g := card_union_of_disjoint ds
    rw [u,card_image_of_injective _ inj,card_erase_of_mem (mem_univ _),card_univ,ZMod.card] at g
    rw [slots,card_insert_of_notMem (excl _)]
    omega
  exact card

theorem increment {f : ZMod n → ZMod p} {a : ZMod p}
    (size : n+1=2*p) {s t : ZMod n} (hs : s≠0)
    (eq : t+t=s) (full : (lost f a s).card=0) :
    f s-f t=offset f := by
  have odd : Odd n := ⟨p-1,by omega⟩
  obtain ⟨ds,u⟩ := split eq odd
  have inj : Function.Injective (s-·) := fun _ _ e => sub_right_inj.mp e
  have card := size_slots size hs
  have image : (slots s).image (value f a s)=univ := by
    apply eq_univ_of_forall
    intro z
    by_contra h
    have g : z ∈ lost f a s := mem_sdiff.mpr ⟨mem_univ _,h⟩
    exact (card_pos.mpr ⟨_,g⟩).ne' full
  have bij := card_image_iff.mp (show ((slots s).image (value f a s)).card=(slots s).card by
    rw [image,card,card_univ,ZMod.card])
  unfold offset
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



omit [NeZero p] in
theorem row_iff {f : ZMod n → ZMod p} (h0 : f 0=0) (a : ZMod p)
    {s : ZMod n} (hs : s≠0) (z : ZMod p) :
    z ∈ row f a s ↔ z=f s+a ∨ z=f s-a ∨
      ∃ i j, i≠0 ∧ j≠0 ∧ i≠j ∧ i+j=s ∧ z=f i+f j := by
  constructor
  · intro h
    obtain ⟨k,hk,rfl⟩ := mem_image.mp h
    by_cases g : k=s
    · exact .inr (.inl (by simp [value,g]))
    by_cases e : k=0
    · exact .inl (by simp [value,e,hs.symm,h0])
    have l := (mem_filter.mp ((mem_insert.mp hk).resolve_left g)).2
    exact .inr (.inr ⟨k,s-k,e,sub_ne_zero.mpr (Ne.symm g),
      fun he => l.ne (congrArg ZMod.val he),add_sub_cancel _ _,by simp [value,g,e]⟩)
  · rintro (rfl|rfl|⟨i,j,hi,hj,ne,e,rfl⟩)
    · exact mem_image.mpr ⟨0,mem_insert_of_mem (first hs),by simp [value,hs.symm,h0]⟩
    · exact mem_image.mpr ⟨s,mem_insert_self _ _,by simp [value]⟩
    obtain ⟨k,hk,_,e⟩ := orient f a hi hj ne e
    exact mem_image.mpr ⟨k,hk,e⟩

def edges (f : ZMod n → ZMod p) (z : ZMod p) :=
  (univ : Finset (ZMod n × ZMod n)).filter fun (x,y) =>
    x≠0 ∧ y≠0 ∧ x≠y ∧ x+y≠0 ∧ f x+f y=z

-- The number of unordered representations of one value cannot exceed
-- one plus the number of missing outputs in that row.
theorem at_most (size : n+1=2*p) (f : ZMod n → ZMod p) (a z : ZMod p)
    {s : ZMod n} (hs : s≠0) :
    ((slots s).filter (fun i => value f a s i=z)).card ≤ 1+(lost f a s).card := by
  let U := (slots s).filter (fun i => ¬value f a s i=z)
  have r : row f a s ⊆ insert z (U.image (value f a s)) := by
    intro y hy
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
    by_cases e : value f a s i=z
    · exact mem_insert.mpr (.inl e)
    exact mem_insert_of_mem (mem_image.mpr ⟨i,mem_filter.mpr ⟨hi,e⟩,rfl⟩)
  have h := (card_le_card r).trans ((card_insert_le _ _).trans
    (Nat.add_le_add_right card_image_le 1))
  have c : (lost f a s).card+(row f a s).card=p := by
    rw [lost,card_sdiff_add_card_eq_card (subset_univ _),card_univ,ZMod.card]
  have g := card_filter_add_card_filter_not (s:=slots s) (fun i => value f a s i=z)
  rw [size_slots size hs] at g
  change _ + U.card=p at g
  omega

theorem bound_edges (size : n+1=2*p) (f : ZMod n → ZMod p) (a z : ZMod p) :
    (edges f z).card ≤ 2*((n-1)+loss f a) := by
  let w := fun t : ZMod n × ZMod n => t.1+t.2
  have h : Set.MapsTo w (↑(edges f z)) (↑(univ.erase (0:ZMod n))) := by
    rintro ⟨i,j⟩ hg
    exact mem_erase.mpr ⟨(mem_filter.mp hg).2.2.2.2.1,mem_univ _⟩
  rw [card_eq_sum_card_fiberwise h]
  calc
    _ ≤ ∑ s ∈ univ.erase (0:ZMod n), 2*(1+(lost f a s).card) := by
      apply sum_le_sum
      intro s hs
      let H := (slots s).filter (fun i => value f a s i=z)
      let S := H.image fun i => (i,s-i)
      have u : ((edges f z).filter (w · = s)) ⊆ S ∪ S.image Prod.swap := by
        rintro ⟨i,j⟩ he
        obtain ⟨m,(eq : i+j=s)⟩ := mem_filter.mp he
        obtain ⟨hi,hj,ne,_,g⟩ := (mem_filter.mp m).2
        obtain ⟨k,hk,e,b⟩ := orient f a hi hj ne eq
        have incl : (k,s-k) ∈ S := mem_image.mpr ⟨k,mem_filter.mpr ⟨hk,b.trans g⟩,rfl⟩
        rcases e with rfl|rfl
        · exact mem_union_left _ (by simpa [← eq] using incl)
        exact mem_union_right _ (mem_image.mpr ⟨_,incl,by simp [← eq]⟩)
      have v : S.card ≤ 1+(lost f a s).card :=
        card_image_le.trans (at_most size f a z (mem_erase.mp hs).1)
      exact (card_le_card u).trans ((card_union_le _ _).trans
        (by rw [two_mul]; exact Nat.add_le_add v (card_image_le.trans v)))
    _ = _ := by
      rw [← mul_sum,sum_add_distrib,sum_const,smul_eq_mul,mul_one,
        card_erase_of_mem (mem_univ _),card_univ,ZMod.card,loss]

end Column
