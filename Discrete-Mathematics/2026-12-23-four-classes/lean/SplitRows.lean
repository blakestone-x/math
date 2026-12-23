import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! Signed pair counts in the two odd residues modulo four. -/
namespace Four
open Finset
set_option maxHeartbeats 1100000
variable {t w : ℕ} [NeZero t] [NeZero w]

def Diff (f : ZMod t → ZMod w) : Prop :=
  ∀ s : ZMod t, s≠0 → ∀ z : ZMod w, ∃ i j, i-j=s ∧ f i-f j=z

def Both (f : ZMod t → ZMod w) (c : ZMod t) (b : ZMod w) : Prop :=
  ∀ s : ZMod t, ∀ z : ZMod w,
    (∃ i j, i≠j ∧ i+j=s ∧ f i+f j=z) ∨
      (∃ i j, i≠j ∧ i+j=c-s ∧ b-(f i+f j)=z)

def lo (s : ZMod t) := univ.filter fun i => i.val < (s-i).val
def mid (s : ZMod t) := univ.filter (fun i => i+i=s)
def score (f : ZMod t → ZMod w) (s i : ZMod t) := f i + f (s-i)

theorem geometry (s : ZMod t) :
    Disjoint (lo s) ((lo s).image (s-·)) ∧
    lo s ∪ (lo s).image (s-·) = univ \ mid s := by
  have high (i) : i ∈ (lo s).image (s-·) ↔ (s-i).val < i.val := by
    constructor
    · intro h
      obtain ⟨j,hj,rfl⟩ := mem_image.mp h
      rw [sub_sub_cancel]
      exact (mem_filter.mp hj).2
    intro h
    exact mem_image.mpr ⟨s-i,mem_filter.mpr ⟨mem_univ _,by rwa [sub_sub_cancel]⟩,sub_sub_cancel _ _⟩
  refine ⟨disjoint_left.mpr (fun {i} x y => (high i|>.mp y).not_ge (mem_filter.mp x).2.le),?_⟩
  ext i
  rw [mem_union,high,mem_sdiff]
  simp only [lo,mid,mem_filter,mem_univ,true_and,← ne_iff_lt_or_gt]
  rw [(ZMod.val_injective t).ne_iff]
  constructor
  · intro h g
    exact h (by rw [← g,add_sub_cancel_left])
  intro h g
  exact h (sub_eq_iff_eq_add.mp g.symm).symm

theorem count (s : ZMod t) : 2*(lo s).card+(mid s).card=t := by
  obtain ⟨h,g⟩ := geometry s
  have e := card_union_of_disjoint h
  rw [g,card_image_of_injective _ (show Function.Injective (s-·) from
    fun _ _ e => sub_right_inj.mp e)] at e
  rw [two_mul,← e,card_sdiff_add_card_eq_card (subset_univ _),card_univ,ZMod.card]

omit [NeZero w] in
theorem tally (f : ZMod t → ZMod w) (s : ZMod t) :
    ∑ i ∈ lo s, score f s i = (∑ i, f i) - ∑ i ∈ mid s, f i := by
  obtain ⟨h,g⟩ := geometry s
  have e := sum_union h (f:=f)
  rw [g,sum_image (show Function.Injective (s-·) from
    fun _ _ e => sub_right_inj.mp e).injOn] at e
  rw [eq_sub_iff_add_eq]
  unfold score
  rw [sum_add_distrib,← e,sum_sdiff (subset_univ _)]

omit [NeZero w] in
theorem orient (f : ZMod t → ZMod w) {s i j : ZMod t} (ne : i≠j) (eq : i+j=s) :
    ∃ k ∈ lo s, (k=i ∨ k=j) ∧ score f s k=f i+f j := by
  have aux (x y : ZMod t) (g : x.val < y.val) (e : x+y=s) :
      x ∈ lo s ∧ score f s x=f x+f y := by
    have sub : s-x=y := by rw [← e,add_sub_cancel_left]
    exact ⟨mem_filter.mpr ⟨mem_univ _,by rwa [sub]⟩,by rw [score,sub]⟩
  rcases lt_or_gt_of_ne ((ZMod.val_injective t).ne ne) with h|h
  · obtain ⟨r,k⟩ := aux i j h eq
    exact ⟨i,r,.inl rfl,k⟩
  obtain ⟨r,k⟩ := aux j i h ((add_comm _ _).trans eq)
  exact ⟨j,r,.inr rfl,k.trans (add_comm _ _)⟩

theorem tight {f : ZMod t → ZMod w} {c : ZMod t} {b : ZMod w} (sz : t=w+1)
    (cov : Both f c b) {s : ZMod t} (m : (mid s).card+(mid (c-s)).card=2) :
    Set.InjOn (score f s) (lo s) ∧
    (∑ z : ZMod w, z) = (∑ i ∈ mid (c-s), f i) - (∑ i ∈ mid s, f i) +
      (lo (c-s)).card • b := by
  let A := (lo s).image (score f s)
  let B := (lo (c-s)).image (fun i => b-score f (c-s) i)
  have e : A ∪ B = univ := by
    apply eq_univ_of_forall
    intro z
    rcases cov s z with ⟨i,j,n,g,rfl⟩|⟨i,j,n,g,rfl⟩
    · obtain ⟨k,h,_,r⟩ := orient f n g
      exact mem_union_left _ (mem_image.mpr ⟨k,h,r⟩)
    obtain ⟨k,h,_,r⟩ := orient f n g
    exact mem_union_right _ (mem_image.mpr ⟨k,h,by rw [r]⟩)
  have j := count s
  have k := count (c-s)
  have u : A.card ≤ (lo s).card := card_image_le
  have v : B.card ≤ (lo (c-s)).card := card_image_le
  have p := card_union_add_card_inter A B
  rw [e,card_univ,ZMod.card] at p
  have ab : A.card=(lo s).card := by omega
  have ba : B.card=(lo (c-s)).card := by omega
  have ds : Disjoint A B := disjoint_iff_inter_eq_empty.mpr (card_eq_zero.mp (by omega))
  have ha := card_image_iff.mp ab
  have hb := card_image_iff.mp ba
  refine ⟨ha,?_⟩
  rw [← e,sum_union ds]
  unfold A B
  rw [sum_image ha,sum_image hb,sum_sub_distrib,sum_const,tally,tally]
  abel

end Four
