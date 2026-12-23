import OddRows
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup

/-! Even number of columns. The row sums force complementary values
on columns half a turn apart. -/
namespace Four
open Finset
set_option maxHeartbeats 1000000
variable {t w : ℕ} [NeZero t] [NeZero w]

theorem mids {h : ZMod t} (hn : h≠0) (hh : h+h=0) (i : ZMod t) :
    mid (i+i) = {i,i+h} := by
  have r : (mid (0:ZMod t)).card ≤ 2 := by
    simpa [mid,two_smul] using (IsAddCyclic.card_nsmul_eq_zero_le
      (α:=ZMod t) (n:=2) (by decide))
  have le : (mid (i+i)).card ≤ 2 := by
    refine (card_le_card_of_injOn (·-i) ?_ (fun _ _ _ _ e =>
      sub_left_inj.mp e)).trans r
    intro z hz
    exact mem_filter.mpr ⟨mem_univ _,by
      rw [show z-i+(z-i)=z+z-(i+i) by abel,(mem_filter.mp hz).2,sub_self]⟩
  symm
  apply eq_of_subset_of_card_le
  · intro j hj
    rcases mem_insert.mp hj with rfl|k
    · exact mem_filter.mpr ⟨mem_univ _,rfl⟩
    rw [mem_singleton] at k
    exact mem_filter.mpr ⟨mem_univ _,by rw [k,add_add_add_comm,hh,add_zero]⟩
  rw [card_insert_of_notMem (by simp [hn]),card_singleton]
  exact le

theorem pair_sum {f : ZMod t → ZMod w} {b : ZMod w} (sz : t=w+1)
    (o : Even t) (cov : Both f (-1) b) {h : ZMod t} (hn : h≠0) (hh : h+h=0) :
    ∀ i j, f i+f (i+h)=f j+f (j+h) := by
  have clean (x : ZMod t) : mid (-1-(x+x))=∅ := by
    apply eq_empty_of_forall_notMem
    intro z hz
    let π := ZMod.castHom (even_iff_two_dvd.mp o) (ZMod 2)
    have e := congrArg π (mem_filter.mp hz).2
    rw [map_add,map_sub,map_neg,map_one,map_add,← two_mul,← two_mul,
      show (2:ZMod 2)=0 by decide,zero_mul,zero_mul,sub_zero] at e
    exact (by decide : (0:ZMod 2) ≠ -1) e
  have card (x : ZMod t) : (mid (x+x)).card+(mid (-1-(x+x))).card=2 := by
    rw [mids hn hh,card_insert_of_notMem (by simp [hn]),
      card_singleton,clean,card_empty]
  have eq (x : ZMod t) := (tight sz cov (card x)).2
  intro i j
  have k (x : ZMod t) : 2*(lo (-1-(x+x))).card=t := by
    have u := count (-1-(x+x))
    rwa [clean x,card_empty,add_zero] at u
  have e := (eq i).symm.trans (eq j)
  have a : (lo (-1-(i+i))).card=(lo (-1-(j+j))).card := by
    have := k i
    have := k j
    omega
  rw [a,clean,clean,mids hn hh,mids hn hh,sum_empty,zero_sub,zero_sub,
    sum_insert (by simp [hn]),sum_insert (by simp [hn]),
    sum_singleton,sum_singleton] at e
  exact neg_injective (add_right_cancel e)

theorem once {g : ZMod t → ZMod w} (sz : t=w+1) (sur : Function.Surjective g)
    {x y : ZMod t} (ne : x≠y) (eq : g x=g y) :
    Set.InjOn g (univ.erase x) := by
  have e : (univ.erase x).image g=univ := by
    apply eq_univ_of_forall
    intro b
    obtain ⟨z,rfl⟩ := sur b
    by_cases v : z=x
    · exact mem_image.mpr ⟨y,mem_erase.mpr ⟨Ne.symm ne,mem_univ _⟩,by rw [v,eq]⟩
    exact mem_image.mpr ⟨z,mem_erase.mpr ⟨v,mem_univ _⟩,rfl⟩
  apply card_image_iff.mp
  rw [e,card_erase_of_mem (mem_univ _),card_univ,card_univ,ZMod.card,ZMod.card]
  omega

theorem even_case {f : ZMod t → ZMod w} {b : ZMod w} (sz : t=w+1)
    (o : Even t) (large : 4≤t) (d : Diff f) (cov : Both f (-1) b) : False := by
  obtain ⟨h,hn,hh⟩ := halfTurn o
  have eq := pair_sum sz o cov hn hh
  let g := fun i => f (i+h)-f i
  have sur : Function.Surjective g := by
    intro z
    obtain ⟨i,j,l,v⟩ := d h hn z
    exact ⟨j,by unfold g;rw [← l,add_sub_cancel,v]⟩
  have copied (i j : ZMod t) (r : f i=f j) : g i=g j := by
    have u := eq i j
    rw [r] at u
    unfold g
    rw [r,add_left_cancel u]
  have one : (1:ZMod t)≠0 := by
    rw [← Nat.cast_one,Ne,ZMod.natCast_eq_zero_iff]
    exact fun k => (by omega : 1<t).not_ge (Nat.le_of_dvd (by decide) k)
  obtain ⟨x,y,a,k⟩ := d 1 one 0
  have xy := sub_eq_zero.mp k
  have ne : x≠y := by intro r;exact one (by rw [← a,r,sub_self])
  have j := once sz sur ne (copied x y xy)
  have r := eq x y
  rw [xy] at r
  have p := copied (x+h) (y+h) (add_left_cancel r)
  have e : y+h=x := by
    by_contra v
    have u : x+h≠x := by simpa
    exact ne (add_right_cancel (j (mem_erase.mpr ⟨u,mem_univ _⟩)
      (mem_erase.mpr ⟨v,mem_univ _⟩) p))
  rw [← e,add_sub_cancel_left] at a
  rw [a,one_add_one_eq_two] at hh
  have z : (2:ZMod t)≠0 := by
    exact_mod_cast (show (↑(2:ℕ):ZMod t)≠0 by
      rw [Ne,ZMod.natCast_eq_zero_iff]
      exact fun k => (by omega : 2<t).not_ge (Nat.le_of_dvd (by decide) k))
  exact z hh

theorem no_four {f : ZMod t → ZMod w} {b : ZMod w} (sz : t=w+1) (large : 4≤t)
    (d : Diff f) : ¬ Both f (-1) b := by
  intro cov
  rcases Nat.even_or_odd t with o|o
  · exact even_case sz o large d cov
  exact odd_case sz o large d cov

#print axioms no_four
end Four
