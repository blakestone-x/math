import GapData
import Mathlib.Data.Finset.Card
open scoped BigOperators
namespace PinwheelGap
variable {A : Type*} [DecidableEq A]

theorem occ_mem {word : ℤ→A} {P : ℕ} {i : A} {r : ℤ} : r∈Occ word P i ↔ 0≤r ∧ r<P ∧ word r=i := by simp [Occ,and_assoc]

theorem arc_mem {word : ℤ→A} {P : ℕ} {hP : 0<P} {hp : Function.Periodic word (P:ℤ)} {i : A} {r u : ℤ} :
    u∈arc word P hP hp i r ↔ ∃ k:ℕ,k<gap word P hP hp i r ∧ (r+(k:ℤ))%(P:ℤ)=u := by simp [arc]

theorem arc_mod_start {P : ℕ} {r u : ℤ} {k : ℕ} (he : (r+(k:ℤ))%(P:ℤ)=u) : (u-(k:ℤ))%(P:ℤ)=r%(P:ℤ) := by
  rw [←he]
  have hh : ((r+(k:ℤ))%(P:ℤ)-(k:ℤ))%(P:ℤ)=(r+(k:ℤ)-(k:ℤ))%(P:ℤ) := by
    rw [Int.sub_emod,Int.emod_emod,←Int.sub_emod]
  rw [hh]; congr 1; ring

theorem arc_disjoint (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (r s : ℤ)
    (hr : r∈Occ word P i) (hs : s∈Occ word P i) (hrs : r≠s) : Disjoint (arc word P hP hp i r) (arc word P hP hp i s) := by
  apply Finset.disjoint_left.mpr
  intro u hu hv
  obtain ⟨k,hk,he⟩ := arc_mem.mp hu
  obtain ⟨l,hl,he'⟩ := arc_mem.mp hv
  obtain ⟨hr0,hrP,hri⟩ := occ_mem.mp hr
  obtain ⟨hs0,hsP,hsi⟩ := occ_mem.mp hs
  have e1 := arc_mod_start he
  have e2 := arc_mod_start he'
  have hword1 : word (u-(k:ℤ))=i := (word_congr word P hp e1).trans hri
  have hword2 : word (u-(l:ℤ))=i := (word_congr word P hp e2).trans hsi
  have hg1 := gap_mod word P hP hp i r (u-(k:ℤ)) hri hword1 e1.symm
  have hg2 := gap_mod word P hP hp i s (u-(l:ℤ)) hsi hword2 e2.symm
  rcases lt_trichotomy k l with hlt|heq|hgt
  · have hpos : 0<l-k := by omega
    have hnext : nextPred word i (u-(l:ℤ)) (l-k) := by
      refine ⟨hpos,?_⟩; rw [show u-(l:ℤ)+((l-k:ℕ):ℤ)=u-(k:ℤ) from by omega]; exact hword1
    have hh := next_gap_min word P hP hp i (u-(l:ℤ)) hword2 (l-k) hnext
    omega
  · subst l
    exact hrs (by rw [Int.emod_eq_of_lt hr0 hrP] at e1; rw [Int.emod_eq_of_lt hs0 hsP] at e2; exact e1.symm.trans e2)
  · have hpos : 0<k-l := by omega
    have hnext : nextPred word i (u-(k:ℤ)) (k-l) := by
      refine ⟨hpos,?_⟩; rw [show u-(k:ℤ)+((k-l:ℕ):ℤ)=u-(l:ℤ) from by omega]; exact hword2
    have hh := next_gap_min word P hP hp i (u-(k:ℤ)) hword1 (k-l) hnext
    omega

theorem previous_exists (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (h : (Occ word P i).Nonempty) (u : ℤ) :
    ∃ k : ℕ,word (u-(k:ℤ))=i := by
  obtain ⟨r,hr⟩ := h
  obtain ⟨_,_,hri⟩ := occ_mem.mp hr
  let k := ((u-r)%(P:ℤ)).toNat
  have hk : (k:ℤ)=(u-r)%(P:ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast hP.ne'))
  have hh := Int.emod_add_mul_ediv (u-r) (P:ℤ)
  have he : u-(k:ℤ)=r+((u-r)/(P:ℤ))*(P:ℤ) := by rw [hk]; nlinarith
  exact ⟨k,by rw [he]; exact ((hp.int_mul _ r).trans hri)⟩

theorem arc_cover (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (h : (Occ word P i).Nonempty) :
    (Occ word P i).biUnion (arc word P hP hp i)=Finset.Ico 0 (P:ℤ) := by
  classical
  have hPc : 0<(P:ℤ) := by exact_mod_cast hP
  ext u
  constructor
  · intro hu
    obtain ⟨r,hr,hu'⟩ := Finset.mem_biUnion.mp hu
    obtain ⟨k,_,he⟩ := arc_mem.mp hu'
    rw [←he]
    exact Finset.mem_Ico.mpr ⟨Int.emod_nonneg _ (ne_of_gt hPc),Int.emod_lt_of_pos _ hPc⟩
  · intro hu
    obtain ⟨hu0,huP⟩ := Finset.mem_Ico.mp hu
    let k := Nat.find (previous_exists word P hP hp i h u)
    have hk : word (u-(k:ℤ))=i := by dsimp [k]; exact Nat.find_spec (previous_exists word P hP hp i h u)
    let v := u-(k:ℤ)
    let r := v%(P:ℤ)
    have hri : word r=i := (word_mod word P hp v).trans hk
    have hr : r∈Occ word P i := occ_mem.mpr ⟨Int.emod_nonneg _ (ne_of_gt hPc),Int.emod_lt_of_pos _ hPc,hri⟩
    have he : r%(P:ℤ)=v%(P:ℤ) := Int.emod_emod _ _
    have hg := gap_mod word P hP hp i r v hri hk he
    have hkg : k<gap word P hP hp i r := by
      by_contra! hge
      let g := nextGap word P hP hp i v hk
      have hspec : nextPred word i v g := next_gap_spec _ _ _ _ _ _ _
      have hgk : g≤k := by change nextGap word P hP hp i v hk≤k; rw [←hg]; exact hge
      have hlt : k-g<k := by have hpos:=hspec.1; omega
      have he' : u-((k-g:ℕ):ℤ)=v+(g:ℤ) := by dsimp [v]; omega
      have hpast : word (u-((k-g:ℕ):ℤ))=i := he'.symm ▸ hspec.2
      exact (not_lt_of_ge (Nat.find_min' (previous_exists word P hP hp i h u) hpast)) hlt
    refine Finset.mem_biUnion.mpr ⟨r,hr,arc_mem.mpr ⟨k,hkg,?_⟩⟩
    calc
      _ = (v+(k:ℤ))%(P:ℤ) := by dsimp [r]; rw [Int.add_emod,Int.emod_emod,←Int.add_emod]
      _ = u := by dsimp [v]; rw [show u-(k:ℤ)+(k:ℤ)=u from by ring,Int.emod_eq_of_lt hu0 huP]

theorem gaps_sum_period (word : ℤ→A) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (i : A) (h : (Occ word P i).Nonempty) :
    ∑ r∈Occ word P i,gap word P hP hp i r=P := by
  have hh := congrArg Finset.card (arc_cover word P hP hp i h)
  rw [Finset.card_biUnion] at hh
  · have hr : ∀ r∈Occ word P i,(arc word P hP hp i r).card=gap word P hP hp i r := fun r hr=>arc_card _ _ _ _ _ _ (occ_mem.mp hr).2.2
    rw [Finset.sum_congr rfl hr,Int.card_Ico,sub_zero,Int.toNat_natCast] at hh
    exact hh
  · intro r hr s hs hrs
    exact arc_disjoint _ _ _ _ _ _ _ hr hs hrs
end PinwheelGap

#print axioms PinwheelGap.occ_mem
#print axioms PinwheelGap.arc_mem
#print axioms PinwheelGap.arc_mod_start
#print axioms PinwheelGap.arc_disjoint
#print axioms PinwheelGap.previous_exists
#print axioms PinwheelGap.arc_cover
#print axioms PinwheelGap.gaps_sum_period
