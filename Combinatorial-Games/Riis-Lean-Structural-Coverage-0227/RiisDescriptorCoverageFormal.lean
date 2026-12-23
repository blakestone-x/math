import Mathlib
import RiisBorderDescriptorCapsFormal
/-! Formal soundness of every structural descriptor branch for a genuine
    border profile. This is the word-to-descriptor direction, not the finite
    arithmetic catalog search itself. -/
open Finset Classical
namespace RiisDescriptorCoverage
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisBorderPeriods
noncomputable section

def profile (w : Bits) (n : Nat) : Finset Nat :=
  (range (n+1)).filter (fun j => 0 < j ∧ border w n j)

theorem mem_profile (w : Bits) (n j : Nat) : j∈profile w n ↔ 0 < j ∧ border w n j := by
  unfold profile
  rw [mem_filter]
  constructor
  · exact fun H=>H.2
  · intro H;exact ⟨mem_range.mpr (by have := H.2.1;omega),H⟩

theorem full_mem (w : Bits) (n : Nat) (hn : 0 < n) : n∈profile w n := by
  rw [mem_profile]; exact ⟨hn,⟨le_rfl,by rw [Nat.sub_self];exact full_overlap w n⟩⟩

theorem cut_profile_eq_prefix (w : Bits) (n k : Nat) (h : k∈profile w n) :
    (profile w n).filter (fun j=> j≤k)=profile w k := by
  ext j
  rw [mem_filter,mem_profile,mem_profile]
  have hk := (mem_profile w n k).mp h
  constructor
  · rintro ⟨⟨hj,hb⟩,hjk⟩
    exact ⟨hj,borderNested w n j k hjk hb hk.2⟩
  · intro H
    exact ⟨⟨H.1,borderTrans w n j k hk.2 H.2⟩,H.2.1⟩

/-- The unknown short tail either is empty or equals the entire profile of
    its largest genuine prefix. No profile sequences are lost recursively. -/
theorem short_tail (w : Bits) (n cap : Nat) :
    let T := (profile w n).filter (fun j=>j < cap)
    T=∅ ∨ ∃ k, k∈T ∧ T=profile w k := by
  dsimp only
  let T := (profile w n).filter (fun j=>j < cap)
  by_cases H : T.Nonempty
  · let k := T.max' H
    have hk : k∈T := max'_mem _ _
    have hP := (mem_filter.mp hk).1
    have hcap := (mem_filter.mp hk).2
    refine Or.inr ⟨k,hk,?_⟩
    rw [←cut_profile_eq_prefix w n k hP]
    ext j
    change j∈T ↔ j∈(profile w n).filter (fun j=>j≤k)
    constructor
    · intro H
      exact mem_filter.mpr ⟨(mem_filter.mp H).1,le_max' _ _ H⟩
    · intro H
      have H' := mem_filter.mp H
      exact mem_filter.mpr ⟨H'.1,H'.2.trans_lt hcap⟩
  · exact Or.inl (not_nonempty_iff_eq_empty.mp H)

theorem pure_zero_word (w : Bits) (n : Nat) (h : ones w n=0) :
    ∀ i,i < n→w i=false := by
  intro i hi
  by_contra! H
  have HT : w i=true := by cases E:w i <;> simp_all
  have E : (oneSet w n).card=0 := (ones_card w n).symm.trans h
  have Hmem : i∈oneSet w n := mem_filter.mpr ⟨mem_range.mpr hi,HT⟩
  have HC : 0 < (oneSet w n).card := card_pos.mpr ⟨i,Hmem⟩
  omega

theorem pure_one_word (w : Bits) (n : Nat) (h : n-ones w n=0) :
    ∀ i,i < n→w i=true := by
  intro i hi
  have H := pure_zero_word (fun j=> !(w j)) n (by rwa [complement_ones]) i hi
  simpa using H

theorem pure_profile (w : Bits) (n : Nat) (h : ones w n=0 ∨ n-ones w n=0) :
    profile w n=(range (n+1)).erase 0 := by
  ext j
  rw [mem_profile,mem_erase,mem_range]
  constructor
  · intro H;exact ⟨by omega,by have := H.2.1;omega⟩
  · intro H
    have Hn : j≤n := by omega
    refine ⟨by omega,⟨Hn,?_⟩⟩
    intro i hi
    rcases h with h|h
    · rw [pure_zero_word w n h _ (by omega),pure_zero_word w n h _ (by omega)]
    · rw [pure_one_word w n h _ (by omega),pure_one_word w n h _ (by omega)]

theorem pure_prefix_counts (w : Bits) (n j : Nat) (hj : j≤n) :
    (ones w n=0 → ones w j=0) ∧
    (n-ones w n=0→j-ones w j=0) := by
  exact ⟨fun H=>Nat.eq_zero_of_le_zero ((ones_mono w hj).trans (by omega)),
    fun H=>Nat.eq_zero_of_le_zero ((zeros_mono w hj).trans (by omega))⟩

def longChain (n d : Nat) : Finset Nat :=
  (range (n/d)).image (fun k=>n-k*d)

theorem longChain_eq (w : Bits) (n d : Nat) (hd : leastPeriod w n d) :
    (profile w n).filter (fun j=>d≤j)=longChain n d := by
  classical
  ext j
  unfold longChain
  rw [mem_filter,mem_profile,mem_image]
  constructor
  · rintro ⟨⟨hj,hb⟩,hjd⟩
    obtain ⟨k,hk⟩ := (long_border_iff w n d j hd hb.1 hjd).mp hb
    have hjn := hb.1
    have E : n-j=k*d := by simpa [Nat.mul_comm] using hk
    have Hmul : (k+1)*d≤n := by rw [Nat.succ_mul];omega
    exact ⟨k,mem_range.mpr (by have := (Nat.le_div_iff_mul_le hd.1).2 Hmul;omega),by omega⟩
  · rintro ⟨k,hk,rfl⟩
    have Hk := mem_range.mp hk
    have Hmul : (k+1)*d≤n := (Nat.le_div_iff_mul_le hd.1).1 (by omega)
    have HE : k*d+d≤n := by simpa [Nat.succ_mul] using Hmul
    have hdj : d≤n-k*d := by omega
    have hdp := hd.1
    refine ⟨⟨by omega, (long_border_iff w n d (n-k*d) hd (Nat.sub_le _ _) hdj).2 ?_⟩,hdj⟩
    refine ⟨k,?_⟩
    rw [Nat.mul_comm d k]
    omega

/-- Structural alternatives exactly match the pure, disjoint, and overlapping
    branches of the descriptor recursion. The short residual cut is genuine
    and recursively equals a smaller prefix profile or is empty. -/
theorem genuine_descriptor (w : Bits) (n : Nat) (hn : 0 < n) :
    (ones w n=0 ∨ n-ones w n=0) ∨
    (∀ j∈(profile w n).erase n,
      2*j≤n ∧ 2*ones w j≤ones w n ∧ 2*(j-ones w j)≤n-ones w n) ∨
    ∃ d, leastPeriod w n d ∧ 2*d < n ∧
      0 < ones w d ∧ 0 < d-ones w d ∧
      2*ones w d≤ones w n ∧ 2*(d-ones w d)≤n-ones w n ∧
      (profile w n).filter (fun j=>d≤j)=longChain n d ∧
      (∀ k, k < n/d→
        ones w (n-k*d)=ones w n-k*ones w d ∧
        (n-k*d)-ones w (n-k*d)=(n-ones w n)-k*(d-ones w d)) ∧
      (0 < n%d→n%d∈(profile w n).filter (fun j=>j < d)) ∧
      (∀ j∈(profile w n).filter (fun j=>j < d),
        ones w j ≤ min (ones w d) (ones w (n%d)+ones w d-1) ∧
        j-ones w j ≤ min (d-ones w d) ((n%d-ones w (n%d))+(d-ones w d)-1)) := by
  by_cases hpure : ones w n=0 ∨ n-ones w n=0
  · exact Or.inl hpure
  have hmixed1 : 0 < ones w n := by omega
  have hmixed0 : 0 < n-ones w n := by omega
  obtain ⟨d,hd⟩:=least_period_exists w n hn
  apply Or.inr
  by_cases hdis : n≤2*d
  · apply Or.inl
    intro j hj
    have H := mem_erase.mp hj
    have hb := (mem_profile w n j).mp H.2
    exact all_proper_disjoint w n d j hd hdis (lt_of_le_of_ne hb.2.1 H.1) hb.2
  · right
    have Hmix := overlap_period_counts w n d hd (by omega) hmixed1 hmixed0
    refine ⟨d,hd,by omega,Hmix.1,Hmix.2.1,Hmix.2.2.1,Hmix.2.2.2,longChain_eq w n d hd,?_,?_,?_⟩
    · exact fun k hk=>period_chain_count w n d k hd.2.1 hk.le
    · intro hr
      exact mem_filter.mpr ⟨(mem_profile _ _ _).2 ⟨hr,remainder_border w n d hd.2.1⟩,Nat.mod_lt n hd.1⟩
    · intro j hj
      have H:=mem_filter.mp hj
      exact short_border_caps w n d j hd (by omega) H.2 ((mem_profile _ _ _).1 H.1).2 hmixed1 hmixed0

end
end RiisDescriptorCoverage
#print axioms RiisDescriptorCoverage.genuine_descriptor
#print axioms RiisDescriptorCoverage.short_tail
#print axioms RiisDescriptorCoverage.pure_profile

