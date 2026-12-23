import EvenRows
import Mathlib.Data.Finset.Prod

/-! Work in the actual cyclic coordinates of the search.
Positive odd jumps are 1+4A(i) in the cyclic group of order 4tw. -/
namespace Four
open Finset
set_option maxHeartbeats 1000000
variable {t w : ℕ} [NeZero t] [NeZero w]

def col (t w : ℕ) := ZMod.castHom (dvd_mul_right t w) (ZMod t)
def Transversal (t w : ℕ) (A : ZMod t → ZMod (t*w)) : Prop :=
  ∀ i, col t w (A i)=i
def Differences (t w : ℕ) (A : ZMod t → ZMod (t*w)) : Prop :=
  ∀ z, col t w z≠0 → ∃ i j, A i-A j=z
def Reflected (t w : ℕ) (A : ZMod t → ZMod (t*w)) : Prop :=
  ∀ z, ∃ i j, i≠j ∧ (A i+A j=z ∨ -1-(A i+A j)=z)

private theorem capacity (A : ZMod t → ZMod (t*w)) (c : Reflected t w A) :
    w+1 ≤ t := by
  let S := (univ : Finset (ZMod t × ZMod t)).filter fun x => x.1≠x.2
  let g := fun x : ZMod t × ZMod t =>
    if x.1.val<x.2.val then A x.1+A x.2 else -1-(A x.1+A x.2)
  have h (i j : ZMod t) (ne : i≠j) :
      A i+A j ∈ S.image g ∧ -1-(A i+A j) ∈ S.image g := by
    have go (x y : ZMod t) (l : x.val<y.val) :
        A x+A y ∈ S.image g ∧ -1-(A x+A y) ∈ S.image g := by
      have r := fun e : x=y => l.ne (congrArg ZMod.val e)
      exact ⟨mem_image.mpr ⟨(x,y),mem_filter.mpr ⟨mem_univ _,r⟩,by simp [g,l]⟩,
        mem_image.mpr ⟨(y,x),mem_filter.mpr ⟨mem_univ _,Ne.symm r⟩,
          by simp [g,l.not_gt,add_comm]⟩⟩
    rcases lt_or_gt_of_ne ((ZMod.val_injective t).ne ne) with l|l
    · exact go i j l
    rw [add_comm (A i) (A j)]
    exact go j i l
  have all : S.image g=univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨i,j,ne,hz⟩ := c z
    rcases hz with rfl|rfl
    · exact (h i j ne).1
    exact (h i j ne).2
  let diag := (univ : Finset (ZMod t)).image (fun i => (i,i))
  have cd : diag.card=t := by
    unfold diag
    rw [card_image_of_injective _ (by intro i j e;exact (Prod.mk.inj e).1),card_univ,ZMod.card]
  have ds : Disjoint S diag := by
    apply disjoint_left.mpr
    intro z hz hy
    obtain ⟨i,_,rfl⟩ := mem_image.mp hy
    exact (mem_filter.mp hz).2 rfl
  have k : S.card+t ≤ t*t := by
    have d := card_le_card (subset_univ (S ∪ diag))
    rwa [card_union_of_disjoint ds,cd,card_univ,Fintype.card_prod,ZMod.card] at d
  have j := card_image_le (s:=S) (f:=g)
  rw [all,card_univ,ZMod.card] at j
  apply Nat.le_of_mul_le_mul_left _ (NeZero.pos t)
  rw [mul_add,mul_one]
  omega

omit [NeZero t] [NeZero w] in
private theorem joined (sz : t=w+1) (x : ZMod t) (z : ZMod w) :
    ∃ y, col t w y=x ∧ ZMod.castHom (dvd_mul_left w t) (ZMod w) y=z := by
  have cp : t.Coprime w := by rw [sz,Nat.coprime_self_add_left];simp
  obtain ⟨y,hy⟩ := (ZMod.chineseRemainder cp).surjective (x,z)
  obtain ⟨k,rfl⟩ := ZMod.intCast_surjective y
  rw [map_intCast] at hy
  refine ⟨(k : ZMod (t*w)),?_⟩
  rw [map_intCast,map_intCast]
  exact ⟨congrArg Prod.fst hy,congrArg Prod.snd hy⟩

theorem slack (large : 4≤t) (A : ZMod t → ZMod (t*w))
    (tr : Transversal t w A) (d : Differences t w A) (c : Reflected t w A) :
    w+2 ≤ t := by
  have k := capacity A c
  by_contra! g
  have sz : t=w+1 := by omega
  let φ := ZMod.castHom (dvd_mul_left w t) (ZMod w)
  let f := fun i => φ (A i)
  have diff : Diff f := by
    intro s hs z
    obtain ⟨y,u,v⟩ := joined sz s z
    obtain ⟨i,j,e⟩ := d y (by rwa [u])
    exact ⟨i,j,by rw [← e,map_sub,tr i,tr j] at u;exact u,by
      unfold f;rw [← map_sub,e];exact v⟩
  apply no_four (b:=-1) sz large diff
  intro s z
  obtain ⟨y,u,v⟩ := joined sz s z
  obtain ⟨i,j,ne,e|e⟩ := c y
  · left
    rw [← e,map_add,tr i,tr j] at u
    exact ⟨i,j,ne,u,by unfold f;rw [← map_add,e];exact v⟩
  right
  rw [← e,map_sub,map_neg,map_one,map_add,tr i,tr j] at u
  have r := congrArg φ e
  rw [map_sub,map_neg,map_one,map_add] at r
  exact ⟨i,j,ne,by rw [← u,sub_sub_cancel],r.trans v⟩

#print axioms slack
end Four
