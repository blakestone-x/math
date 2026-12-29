import Mathlib.Algebra.Ring.Periodic
import Mathlib.Data.Int.Interval
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
open scoped BigOperators
namespace PinwheelGap
variable {A : Type*} [DecidableEq A]

def Occ (word : ℤ→A) (P : ℕ) (i : A) : Finset ℤ := (Finset.Ico 0 (P:ℤ)).filter (fun n=>word n=i)

omit [DecidableEq A] in
theorem word_mod (word : ℤ→A) (P : ℕ) (hp : Function.Periodic word (P:ℤ)) (n : ℤ) : word (n%(P:ℤ))=word n := by
  have hh := hp.int_mul (n/(P:ℤ)) (n%(P:ℤ))
  have he := Int.emod_add_mul_ediv n (P:ℤ)
  change word (n%(P:ℤ)+(n/(P:ℤ))*(P:ℤ))=word (n%(P:ℤ)) at hh
  rw [mul_comm (n/(P:ℤ)) (P:ℤ),he] at hh
  exact hh.symm

omit [DecidableEq A] in
theorem word_congr (word : ℤ→A) (P : ℕ) (hp : Function.Periodic word (P:ℤ)) {n m : ℤ} (h : n%(P:ℤ)=m%(P:ℤ)) : word n=word m := by
  rw [←word_mod word P hp n,←word_mod word P hp m,h]

def nextPred (word : ℤ→A) (i : A) (n : ℤ) (g : ℕ) : Prop := 0<g ∧ word (n+(g:ℤ))=i

omit [DecidableEq A] in
theorem next_exists (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (n : ℤ) (hn : word n=i) : ∃ g,nextPred word i n g := ⟨P,hP,(hp n).trans hn⟩

noncomputable def nextGap (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (n : ℤ) (hn : word n=i) : ℕ := by
  classical
  exact Nat.find (next_exists word P hP hp i n hn)

omit [DecidableEq A] in
theorem next_gap_spec (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (n : ℤ) (hn : word n=i) : nextPred word i n (nextGap word P hP hp i n hn) := by
  classical
  unfold nextGap
  exact Nat.find_spec _

omit [DecidableEq A] in
theorem next_gap_min (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (n : ℤ) (hn : word n=i) (g : ℕ) (hg : nextPred word i n g) :
    nextGap word P hP hp i n hn≤g := by
  classical
  unfold nextGap
  exact Nat.find_min' _ hg

omit [DecidableEq A] in
theorem next_gap_le_period (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (n : ℤ) (hn : word n=i) :
    nextGap word P hP hp i n hn≤P := next_gap_min word P hP hp i n hn P ⟨hP,(hp n).trans hn⟩

omit [DecidableEq A] in
theorem next_gap_mod (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (n m : ℤ) (hn : word n=i) (hm : word m=i)
    (hmod : n%(P:ℤ)=m%(P:ℤ)) : nextGap word P hP hp i n hn=nextGap word P hP hp i m hm := by
  have he : ∀ g:ℕ,nextPred word i n g ↔ nextPred word i m g := by
    intro g
    unfold nextPred
    have hh : (n+(g:ℤ))%(P:ℤ)=(m+(g:ℤ))%(P:ℤ) := by
      calc
        _ = (n%(P:ℤ)+(g:ℤ)%(P:ℤ))%(P:ℤ) := Int.add_emod _ _ _
        _ = _ := by rw [hmod]; exact (Int.add_emod _ _ _).symm
    rw [word_congr word P hp hh]
  apply le_antisymm
  · exact next_gap_min _ _ _ _ _ _ _ _ ((he _).mpr (next_gap_spec word P hP hp i m hm))
  · exact next_gap_min _ _ _ _ _ _ _ _ ((he _).mp (next_gap_spec word P hP hp i n hn))

noncomputable def gap (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (r : ℤ) : ℕ := by
  classical
  exact if h:word r=i then nextGap word P hP hp i r h else 0

theorem gap_eq_next (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (r : ℤ) (hr : word r=i) : gap word P hP hp i r=nextGap word P hP hp i r hr := by
  unfold gap; rw [dif_pos hr]

theorem gap_mod (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (r n : ℤ) (hr : word r=i) (hn : word n=i)
    (he : r%(P:ℤ)=n%(P:ℤ)) : gap word P hP hp i r=nextGap word P hP hp i n hn := by
  rw [gap_eq_next word P hP hp i r hr]; exact next_gap_mod _ _ _ _ _ _ _ _ _ he

-- Actual finite period arcs, including a gap wrapping around the period.
noncomputable def arc (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (r : ℤ) : Finset ℤ :=
    (Finset.range (gap word P hP hp i r)).image (fun k : ℕ=>(r+(k:ℤ))%(P:ℤ))

theorem arc_card (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (r : ℤ) (hr : word r=i) :
    (arc word P hP hp i r).card=gap word P hP hp i r := by
  classical
  have hg : gap word P hP hp i r≤P := by rw [gap_eq_next word P hP hp i r hr]; exact next_gap_le_period _ _ _ _ _ _ _
  unfold arc
  rw [Finset.card_image_of_injOn]
  · exact Finset.card_range _
  · intro k hk l hl he
    have hk' := Finset.mem_range.mp hk
    have hl' := Finset.mem_range.mp hl
    change (r+(k:ℤ))%(P:ℤ)=(r+(l:ℤ))%(P:ℤ) at he
    have hh : ((r+(k:ℤ))-(r+(l:ℤ)))%(P:ℤ)=0 := by rw [Int.sub_emod,he,sub_self,Int.zero_emod]
    have he' : (P:ℤ)∣(k:ℤ)-l := by apply Int.dvd_of_emod_eq_zero; simpa only [add_sub_add_left_eq_sub] using hh
    obtain ⟨a,ha⟩ := he'
    have hp' : 0<(P:ℤ) := by exact_mod_cast hP
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt|hlt
    · have ha0 : a≤-1 := by
        by_contra! hn
        have hm := mul_nonneg (le_of_lt hp') (show 0≤a by omega)
        omega
      have hm := mul_le_mul_of_nonneg_left ha0 (le_of_lt hp')
      omega
    · have ha0 : 1≤a := by
        by_contra! hn
        have hm := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hp') (show a≤0 by omega)
        omega
      have hm := mul_le_mul_of_nonneg_left ha0 (le_of_lt hp')
      omega
end PinwheelGap

#print axioms PinwheelGap.Occ
#print axioms PinwheelGap.word_mod
#print axioms PinwheelGap.word_congr
#print axioms PinwheelGap.nextPred
#print axioms PinwheelGap.next_exists
#print axioms PinwheelGap.nextGap
#print axioms PinwheelGap.next_gap_spec
#print axioms PinwheelGap.next_gap_min
#print axioms PinwheelGap.next_gap_le_period
#print axioms PinwheelGap.next_gap_mod
#print axioms PinwheelGap.gap
#print axioms PinwheelGap.gap_eq_next
#print axioms PinwheelGap.gap_mod
#print axioms PinwheelGap.arc
#print axioms PinwheelGap.arc_card
