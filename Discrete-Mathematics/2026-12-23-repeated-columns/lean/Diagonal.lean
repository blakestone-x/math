import Model
import Chains

/-! The cost of covering a lost value. Fibers of jumps are not
assumed to be lines, to be disjoint after addition or to have equal size. -/
namespace Column
open Finset Parity
set_option maxHeartbeats 1200000
variable {n p M L W : ℕ} [NeZero n] [NeZero p] [NeZero M]
  {q : ZMod M →+ Labels n p} {S : Finset (ZMod M)}
  {f : ZMod n → ZMod p} {a : ZMod p}

def heavy (q : ZMod M →+ Labels n p) (S : Finset (ZMod M)) (W : ℕ) :=
  (univ.erase (0:ZMod n)).filter fun i => 1413*W ≤ 1000*weight q S i

namespace Model

theorem diagonal (h : Model q S f a L) {s t : ZMod n} (hs : s≠0) (ht : t+t=s)
    {z : ZMod p} (hz : z ∈ lost f a s)
    {x : ZMod M} (e : q x=(s,dbl p z)) :
    (z=f s ∧ x ∈ piece q S s) ∨
      (z=f t+f t ∧ x ∈ plus (piece q S t) (piece q S t)) := by
  have r := (mem_sdiff.mp hz).2
  rw [row_iff h.base a hs] at r
  rcases h.even hs e with b|b|b|⟨i,j,hi,hj,k,l,v⟩
  · exact False.elim (r (.inl b))
  · exact False.elim (r (.inr (.inl b)))
  · exact .inl b
  by_cases g : i=j
  · subst j
    have c : i=t := (twoUnit h.size).mul_left_cancel (by rw [two_mul,two_mul,k,ht])
    subst i
    exact .inr ⟨l,v⟩
  exact False.elim (r (.inr (.inr ⟨i,j,hi,hj,g,k,l⟩)))

private theorem halt {d b : ℕ} (big : 10000000 ≤ W) (lo : W*W ≤ L)
    (small : 1000*b < L) (cap : 2*L ≤ 2*b+d*d+d) : 1413*W ≤ 1000*d := by
  by_contra! j
  have z : (1000*d)*(1000*d) ≤ (1413*W)*(1413*W) := Nat.mul_le_mul j.le j.le
  nlinarith [Nat.mul_le_mul_right W big]

theorem price (h : Model q S f a L) (big : 10000000 ≤ W) (lo : W*W ≤ L)
    {s : ZMod n} (hs : s≠0) :
    L*(lost f a s).card ≤ (if s ∈ (heavy q S W).image (fun i => i+i) then L else 0)
      + 2000*weight q S s := by
  obtain ⟨t,ht⟩ := mid h.size s
  have nz : t≠0 := by rintro rfl;exact hs (by rw [← ht,zero_add])
  have pos : 0<L := by nlinarith
  have one (z : ZMod p) : ∃ x, q x=(s,dbl p z) := by
    obtain ⟨x,hx⟩ := card_pos.mp (show 0 < (fiber q (s,dbl p z)).card by rwa [h.width])
    exact ⟨x,(mem_filter.mp hx).2⟩
  by_cases sm : 1000*weight q S s<L
  · have each (z) (hz : z ∈ lost f a s) : z=f t+f t := by
      by_contra ne
      have sub : fiber q (s,dbl p z) ⊆ piece q S s := by
        intro x hx
        exact ((h.diagonal hs ht hz (mem_filter.mp hx).2).resolve_right
          (fun b => ne b.1)).2
      have c := card_le_card sub
      rw [h.width] at c
      unfold weight at sm
      omega
    have b : (lost f a s).card ≤ 1 :=
      (card_le_card (show lost f a s ⊆ {f t+f t} from
        fun z hz => mem_singleton.mpr (each z hz))).trans (card_singleton _).le
    by_cases em : (lost f a s).Nonempty
    · obtain ⟨z,hz⟩ := em
      have sub : fiber q (s,dbl p z) ⊆ piece q S s ∪ plus (piece q S t) (piece q S t) := by
        intro x hx
        exact mem_union.mpr ((h.diagonal hs ht hz (mem_filter.mp hx).2).imp And.right And.right)
      have c := (card_le_card sub).trans (card_union_le _ _)
      rw [h.width] at c
      have j := self (piece q S t)
      have cap : 2*L ≤ 2*weight q S s+weight q S t*weight q S t+weight q S t := by
        unfold weight;omega
      have st : t ∈ heavy q S W := mem_filter.mpr
        ⟨mem_erase.mpr ⟨nz,mem_univ _⟩,halt big lo sm cap⟩
      rw [ite_eq_left (show s ∈ (heavy q S W).image (fun i => i+i)
        from mem_image.mpr ⟨t,st,ht⟩)]
      exact (Nat.mul_le_mul_left L b).trans (by omega)
    rw [not_nonempty_iff_eq_empty.mp em,card_empty,mul_zero]
    exact Nat.zero_le _
  have sub : lost f a s ⊆ {f s,f t+f t} := by
    intro z hz
    obtain ⟨x,hx⟩ := one z
    exact mem_insert.mpr ((h.diagonal hs ht hz hx).imp And.left
      (fun g => mem_singleton.mpr g.1))
  have c := (card_le_card sub).trans (card_insert_le _ _)
  rw [card_singleton] at c
  have b := Nat.mul_le_mul_left L c
  omega

theorem thick (h : Model q S f a L) (big : 10000000 ≤ W) (lo : W*W ≤ L)
    (hp : 100000 ≤ p) (budget : S.card ≤ 4*p*W) :
    398*p ≤ 1000*(heavy q S W).card := by
  let I := univ.erase (0:ZMod n)
  let B := (heavy q S W).image fun i => i+i
  have w : (∑ s ∈ I, weight q S s) ≤ S.card :=
    (sum_le_sum_of_subset (subset_univ _)).trans (full_bill q S).le
  have b : (∑ s ∈ I, if s ∈ B then L else 0) ≤ (heavy q S W).card*L := by
    rw [← sum_filter,sum_const,smul_eq_mul]
    exact Nat.mul_le_mul_right _ ((card_le_card (show I.filter (· ∈ B) ⊆ B from
      fun _ e => (mem_filter.mp e).2)).trans card_image_le)
  have total : L*loss f a ≤ (heavy q S W).card*L+2000*S.card := by
    have g := sum_le_sum (s:=I) (fun i hi => h.price big lo (mem_erase.mp hi).1)
    rw [sum_add_distrib,← mul_sum,← mul_sum] at g
    exact g.trans (Nat.add_le_add b (Nat.mul_le_mul_left _ w))
  have count := deficit h.size f a h.sym
  have c := Nat.mul_le_mul_right L count
  have size := h.size
  have pw : 10000000*(p*W) ≤ p*L := by
    calc
      _ = p*(10000000*W) := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ ((Nat.mul_le_mul_right W big).trans lo)
  have sl := Nat.mul_le_mul_right L hp
  have ne : 0 < L := by nlinarith
  apply Nat.le_of_mul_le_mul_right _ ne
  nlinarith [congrArg (· * L) size]

#print axioms thick
end Model
end Column
