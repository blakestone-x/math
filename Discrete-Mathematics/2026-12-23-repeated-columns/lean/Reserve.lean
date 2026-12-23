import Model

/-! Uniform lower bound on the total number of jumps over ANY sufficiently
large subset U of nonzero columns. Count targets outside the image of
all pairs that use a column outside U. -/
namespace Column
open Finset Parity
set_option maxHeartbeats 1300000

variable {n p M L W : ℕ} [NeZero n] [NeZero p] [NeZero M]
  {q : ZMod M →+ Labels n p} {S : Finset (ZMod M)}
  {f : ZMod n → ZMod p} {a : ZMod p}

def exterior (U : Finset (ZMod n)) := (univ ×ˢ univ) \ (U ×ˢ U)
def addLabels (f : ZMod n → ZMod p) (v : ZMod n × ZMod n) :=
  (v.1+v.2,f v.1+f v.2)
def needed (f : ZMod n → ZMod p) (a : ZMod p) (U : Finset (ZMod n)) :=
  univ \ (((exterior U).image (addLabels f) ∪ univ.image (fun i => (i,f i+a))) ∪
    (univ.image (fun i => (i,f i-a)) ∪ ({0} ×ˢ univ)))

theorem reserve_count (size : n+1=2*p) (f : ZMod n → ZMod p)
    (a : ZMod p) (U : Finset (ZMod n)) :
    U.card*U.card ≤ 2*(needed f a U).card+10*p := by
  have ext : (exterior U).card+U.card*U.card=n*n := by
    have e := card_sdiff_add_card_eq_card
      (show U ×ˢ U ⊆ (univ ×ˢ univ) from fun _ _ => mem_product.mpr ⟨mem_univ _,mem_univ _⟩)
    rw [card_product,card_product,card_univ,ZMod.card] at e
    exact e
  have b : 2*((exterior U).image (addLabels f)).card ≤ (exterior U).card+n := by
    have r := unordered univ (exterior U) (addLabels f)
      (by intro i j;simp [addLabels,add_comm]) sdiff_subset
      (by
        intro v hv
        exact mem_sdiff.mpr ⟨mem_product.mpr ⟨mem_univ _,mem_univ _⟩,fun h =>
          (mem_sdiff.mp hv).2 (mem_product.mpr (mem_product.mp h).symm)⟩)
    rwa [card_univ,ZMod.card] at r
  let A := (exterior U).image (addLabels f)
  let B := univ.image (fun i => (i,f i+a))
  let C := univ.image (fun i => (i,f i-a))
  let D := ({0} : Finset (ZMod n)) ×ˢ (univ : Finset (ZMod p))
  have e : (needed f a U).card+((A ∪ B) ∪ (C ∪ D)).card=n*p := by
    unfold needed
    rw [card_sdiff_add_card_eq_card (subset_univ _),card_univ,Fintype.card_prod,ZMod.card,ZMod.card]
  have t := (card_union_le (A ∪ B) (C ∪ D)).trans
    (Nat.add_le_add (card_union_le _ _) (card_union_le _ _))
  have b1 : B.card ≤ n := card_image_le.trans (by rw [card_univ,ZMod.card])
  have b2 : C.card ≤ n := card_image_le.trans (by rw [card_univ,ZMod.card])
  have d : D.card=p := by simp [D,ZMod.card]
  change 2*A.card ≤ (exterior U).card+n at b
  nlinarith [congrArg (n*·) size]

namespace Model

theorem internal (h : Model q S f a L) {U : Finset (ZMod n)} (no : 0 ∉ U)
    {s : ZMod n} {z : ZMod p} (hz : (s,z) ∈ needed f a U)
    {x : ZMod M} (e : q x=(s,dbl p z)) :
    x ∈ plus (select q S U) (select q S U) := by
  have out := (mem_sdiff.mp hz).2
  simp only [mem_union,mem_product,mem_singleton,mem_univ,and_true,not_or] at out
  obtain ⟨⟨r,b⟩,c,d⟩ := out
  have take (i j : ZMod n) (eq : i+j=s) (g : z=f i+f j) : i ∈ U ∧ j ∈ U := by
    by_contra ne
    apply r
    exact mem_image.mpr ⟨(i,j),mem_sdiff.mpr
      ⟨mem_product.mpr ⟨mem_univ _,mem_univ _⟩,fun m => ne (mem_product.mp m)⟩,
        Prod.ext eq g.symm⟩
  rcases h.even d e with w|w|⟨w,_⟩|⟨i,j,_,_,u,g,k⟩
  · exact False.elim (b (mem_image.mpr ⟨s,mem_univ _,Prod.ext rfl w.symm⟩))
  · exact False.elim (c (mem_image.mpr ⟨s,mem_univ _,Prod.ext rfl w.symm⟩))
  · exact False.elim (no (take 0 s (zero_add _) (by rw [h.base,zero_add,w])).1)
  obtain ⟨l,v⟩ := take i j u g
  obtain ⟨⟨y,t⟩,hy,rfl⟩ := mem_image.mp k
  have incl {j} (hj : j ∈ U) : piece q S j ⊆ select q S U := by
    intro y he
    obtain ⟨y',r⟩ := mem_filter.mp he
    exact mem_filter.mpr ⟨y',by rwa [r]⟩
  exact add_mem (incl l (mem_product.mp hy).1) (incl v (mem_product.mp hy).2)

theorem reserve (h : Model q S f a L) {U : Finset (ZMod n)} (no : 0 ∉ U)
    (hp : 100000 ≤ p) (big : p ≤ 2*U.card) (lo : W*W ≤ L) :
    U.card*W ≤ (∑ i ∈ U,weight q S i)+20*W := by
  let F : ZMod n × ZMod p → Labels n p := fun v => (v.1,dbl p v.2)
  have inj : Function.Injective F := by
    rintro ⟨i,z⟩ ⟨j,t⟩ e
    exact Prod.ext (Prod.mk.inj e).1 (even_inj (Prod.mk.inj e).2)
  let A := select q S U
  have cap : (needed f a U).card*L ≤ (plus A A).card := by
    have c := fiber_cost h.width ((needed f a U).image F) (plus A A)
      (by
        intro x hx
        obtain ⟨⟨i,z⟩,hz,e⟩ := mem_image.mp hx
        exact h.internal no hz e.symm)
    rwa [card_image_of_injective _ inj] at c
  have b := reserve_count h.size f a U
  have t := self A
  have r : (U.card-19)*(U.card-19) ≤ 2*(needed f a U).card := by
    have c : U.card=U.card-19+19 := by omega
    nlinarith
  have v : ((U.card-19)*W)^2 ≤ A.card*A.card+A.card := by
    rw [mul_pow,sq,sq]
    exact (Nat.mul_le_mul r lo).trans (by nlinarith)
  rw [← bill]
  change U.card*W ≤ A.card+20*W
  by_cases b : W=0
  · simp [b]
  have ok : (U.card-19)*W ≤ A.card := by
    by_contra! e
    nlinarith [Nat.mul_le_mul (Nat.succ_le_of_lt e) (Nat.succ_le_of_lt e)]
  rw [Nat.sub_mul] at ok
  omega

#print axioms reserve
end Model
end Column
