import Rows
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Tactic.LinearCombination

/-! Charge two families of pairs to the same output, over all rows. -/
namespace Column
open Finset
set_option maxHeartbeats 1500000
variable {n p : ℕ} [NeZero n] [NeZero p]

def ordinary (n : ℕ) [NeZero n] := (univ : Finset (ZMod n)).filter
  fun x => 63*x≠0 ∧ 15*x≠0

theorem many : n ≤ (ordinary n).card+78 := by
  let S (m : ℕ) := univ.filter (fun x : ZMod n => m • x = 0)
  have b (m : ℕ) (h : 0<m) : (S m).card ≤ m :=
    IsAddCyclic.card_nsmul_eq_zero_le h
  have i : (univ : Finset (ZMod n)) ⊆ ordinary n ∪ (S 63 ∪ S 15) := by
    intro x _
    simp only [ordinary, S,mem_union,mem_filter,mem_univ,true_and,nsmul_eq_mul]
    push_cast
    tauto
  have k := (card_le_card i).trans ((card_union_le _ _).trans
    (Nat.add_le_add_left ((card_union_le _ _).trans
      (Nat.add_le_add (b 63 (by decide)) (b 15 (by decide)))) _))
  rw [card_univ,ZMod.card] at k
  exact k

theorem nz {x : ZMod n} (h : x ∈ ordinary n) : x≠0 := by
  rintro rfl
  exact (mem_filter.mp h).2.1 (mul_zero _)

def keep (f : ZMod n → ZMod p) (a : ZMod p) (k : ZMod n) (S : Finset (ZMod n)) :=
  S.filter (fun x => (lost f a (k*x)).card=0)

theorem pay (f : ZMod n → ZMod p) (a : ZMod p) {k : ZMod n} (hk : IsUnit k)
    {S : Finset (ZMod n)} (hS : S ⊆ ordinary n) :
    S.card ≤ (keep f a k S).card+loss f a := by
  let B := (univ.erase 0).filter (fun s : ZMod n => (lost f a s).card≠0)
  have b : B.card ≤ loss f a := by
    calc
      _ = ∑ _ ∈ B, 1 := by simp
      _ ≤ ∑ s ∈ B, (lost f a s).card :=
        sum_le_sum fun _ hs => Nat.pos_of_ne_zero (mem_filter.mp hs).2
      _ ≤ _ := sum_le_sum_of_subset (filter_subset _ _)
  have h : (S.filter (fun x => ¬(lost f a (k*x)).card=0)).card ≤ B.card := by
    apply card_le_card_of_injOn (k*·) _ (fun _ _ _ _ he => hk.mul_left_cancel he)
    intro x hx
    obtain ⟨i,t⟩ := mem_filter.mp hx
    exact mem_filter.mpr ⟨mem_erase.mpr ⟨fun e => nz (hS i)
      (hk.mul_left_cancel (e.trans (mul_zero k).symm)),mem_univ _⟩,t⟩
  have q := card_filter_add_card_filter_not (s:=S) (fun x => (lost f a (k*x)).card=0)
  exact q.ge.trans (Nat.add_le_add_left (h.trans b) _)

def rays (k : ZMod n) (S : Finset (ZMod n)) :=
  S.image fun x => (k*x, -x)

private theorem separate {x : ZMod n} (hx : x ∈ ordinary n)
    {r t : ZMod n} (hr : r=2 ∨ r=8) (ht : t=2 ∨ t=8) :
    (t*r-1)*x≠0 := by
  obtain ⟨u,v⟩ := (mem_filter.mp hx).2
  rcases hr with rfl|rfl <;> rcases ht with rfl|rfl <;> intro e
  · apply u;linear_combination 21 * e
  · apply v;linear_combination e
  · apply v;linear_combination e
  · apply u;linear_combination e

private theorem hit {f : ZMod n → ZMod p} {S : Finset (ZMod n)} {k : ZMod n}
    (hk : k=2 ∨ k=8) (u : IsUnit k) (hS : S ⊆ ordinary n)
    (sym : ∀ i, f (-i)= -f i)
    (eq : ∀ x ∈ S, f (k*x)-f x=offset f) :
    rays k S ⊆ edges f (offset f) := by
  intro v hv
  obtain ⟨x,hx,rfl⟩ := mem_image.mp hv
  have h := nz (hS hx)
  refine mem_filter.mpr ⟨mem_univ _,fun e => h (u.mul_left_cancel
    (e.trans (mul_zero _).symm)),neg_ne_zero.mpr h,?_,?_,?_⟩
  · intro e
    apply separate (hS hx) hk hk
    rw [sub_mul,one_mul,mul_assoc,e,mul_neg,e,neg_neg,sub_self]
  · intro e
    have l := eq_of_sub_eq_zero (show k*x-x=0 by rw [sub_eq_add_neg];exact e)
    apply separate (hS hx) hk hk
    rw [sub_mul,one_mul,mul_assoc,l,l,sub_self]
  · rw [sym,← sub_eq_add_neg]
    exact eq x hx

theorem lower (size : n+1=2*p) (f : ZMod n → ZMod p)
    (sym : ∀ i, f (-i)= -f i) {S T : Finset (ZMod n)}
    (hS : S ⊆ ordinary n) (hT : T ⊆ ordinary n)
    (eq : ∀ x ∈ S, f (2*x)-f x=offset f)
    (eq' : ∀ x ∈ T, f (8*x)-f x=offset f) :
    2*(S.card+T.card) ≤ (edges f (offset f)).card := by
  have u := twoUnit size
  have u8 : IsUnit (8:ZMod n) := by convert u.pow 3 using 1;norm_num
  have d : Disjoint (rays 2 S) (rays 8 T) := by
    apply disjoint_left.mpr
    intro z hz h
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz
    obtain ⟨y,_,he⟩ := mem_image.mp h
    obtain ⟨e,r⟩ := Prod.mk.inj he
    obtain rfl := neg_injective r
    have j : (63:ZMod n)*y=0 := by
      apply u.mul_left_cancel
      linear_combination 21 * e
    exact (mem_filter.mp (hS hx)).2.1 j
  let A := rays 2 S ∪ rays 8 T
  have c (k : ZMod n) (V : Finset (ZMod n)) : (rays k V).card=V.card :=
    card_image_of_injective _ (fun _ _ h => neg_injective (Prod.mk.inj h).2)
  have ac : A.card=S.card+T.card := by unfold A;rw [card_union_of_disjoint d,c,c]
  have splitA (z : ZMod n × ZMod n) (hz : z ∈ A) :
      ∃ x ∈ ordinary n, ∃ k : ZMod n, (k=2 ∨ k=8) ∧ z=(k*x,-x) := by
    rcases mem_union.mp hz with h|h
    · obtain ⟨x,hx,rfl⟩ := mem_image.mp h
      exact ⟨x,hS hx,2,.inl rfl,rfl⟩
    obtain ⟨x,hx,rfl⟩ := mem_image.mp h
    exact ⟨x,hT hx,8,.inr rfl,rfl⟩
  have da : Disjoint A (A.image Prod.swap) := by
    apply disjoint_left.mpr
    intro z hz hg
    obtain ⟨x,hx,r,hr,rfl⟩ := splitA _ hz
    obtain ⟨w,hw,e⟩ := mem_image.mp hg
    obtain ⟨y,_,t,ht,rfl⟩ := splitA _ hw
    obtain ⟨i,j⟩ := Prod.mk.inj e
    change t*y = -x at j
    apply separate hx hr ht
    rw [sub_mul,one_mul,mul_assoc,← i,mul_neg,j,neg_neg,sub_self]
  have incl : A ⊆ edges f (offset f) :=
    union_subset (hit (.inl rfl) u hS sym eq) (hit (.inr rfl) u8 hT sym eq')
  have all : A ∪ A.image Prod.swap ⊆ edges f (offset f) := by
    apply union_subset incl
    intro z hz
    obtain ⟨⟨x,y⟩,hm,rfl⟩ := mem_image.mp hz
    obtain ⟨a,b,l,m,w⟩ := (mem_filter.mp (incl hm)).2
    exact mem_filter.mpr ⟨mem_univ _,b,a,Ne.symm l,by rwa [add_comm],by rwa [add_comm]⟩
  have e := card_le_card all
  rw [card_union_of_disjoint da,card_image_of_injective _ Prod.swap_injective,ac,← two_mul] at e
  exact e


theorem deficit (size : n+1=2*p) (f : ZMod n → ZMod p) (a : ZMod p)
    (sym : ∀ i, f (-i)= -f i) : n ≤ 5*loss f a+155 := by
  have u := twoUnit size
  have m : IsUnit (-4:ZMod n) := by convert (u.pow 2).neg using 1;norm_num
  have v : IsUnit (8:ZMod n) := by convert u.pow 3 using 1;norm_num
  let S := keep f a 2 (ordinary n)
  let R := keep f a (-4) S
  let T := keep f a 8 R
  have s : S ⊆ ordinary n := filter_subset _ _
  have r : R ⊆ S := filter_subset _ _
  have t : T ⊆ R := filter_subset _ _
  have short : ∀ x ∈ S, f (2*x)-f x=offset f := by
    intro x hx
    exact increment size (fun h => nz (s hx)
      (u.mul_left_cancel (h.trans (mul_zero _).symm))) (two_mul _).symm (mem_filter.mp hx).2
  have long : ∀ x ∈ T, f (8*x)-f x=offset f := by
    intro x hx
    have h := nz (s (r (t hx)))
    have e := increment (f:=f) (a:=a) size (s:=-4*x)
      (fun k => h (m.mul_left_cancel (k.trans (mul_zero _).symm)))
      (show -(2*x)+ -(2*x)= -4*x by ring) (mem_filter.mp (t hx)).2
    rw [neg_mul,sym,sym] at e
    have g := increment (f:=f) (a:=a) size (s:=8*x)
      (fun k => h (v.mul_left_cancel (k.trans (mul_zero _).symm)))
      (show 4*x+4*x=8*x by ring) (mem_filter.mp hx).2
    have i := short x (r (t hx))
    rw [show f (8*x)-f x = (f (8*x)-f (4*x))-(-f (4*x)- -f (2*x))+(f (2*x)-f x)
      by abel, g,e,i,sub_self,zero_add]
  have b := (lower size f sym s (t.trans (r.trans s)) short long).trans
    (bound_edges size f a _)
  have b1 : (ordinary n).card ≤ S.card+loss f a := pay f a u (Subset.refl _)
  have b2 : S.card ≤ R.card+loss f a := pay f a m s
  have b3 : R.card ≤ T.card+loss f a := pay f a v (r.trans s)
  have h := many (n:=n)
  have pn := NeZero.pos n
  omega

#print axioms deficit
end Column
