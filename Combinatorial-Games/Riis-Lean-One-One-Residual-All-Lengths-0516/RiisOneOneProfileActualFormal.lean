import Mathlib
import RiisActualDescriptorsFormal
import RiisLowCountShapeFormal
import RiisZeroMaxFormal
open Finset Classical
namespace RiisOneOneProfileActual
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage RiisP16FiniteGates RiisCatalogActual RiisProfileLists RiisImmediateParent RiisActualDescriptors RiisLowCountShape RiisZeroMax
set_option maxHeartbeats 2000000

theorem one_actual_profile (w : Bits) (n : Nat) (H:ones w n=1) :
    ∃ r≤(n-1)/2, entries w n=(n-1,1)::pureEntries r 0 := by
  have hn:0<n:=by have:=ones_le w n;omega
  obtain ⟨r,hr,HR⟩:=pure_chain w n
  have hrB: r=0 ∨ (border w n r ∧ ones w r=0) := by
    by_cases h:r=0
    · exact Or.inl h
    · have E:=mem_filter.mp ((HR r).mpr ⟨by omega,le_rfl⟩)
      exact Or.inr ⟨((mem_profile w n r).mp E.1).2,E.2⟩
  have hR0:ones w r=0:=by
    rcases hrB with rfl|E
    · simp [ones]
    · exact E.2
  have hhalf:r≤(n-1)/2:=by
    rcases hrB with rfl|E
    · omega
    · have K:=zero_border_disjoint_inside w n r n E.1 ((mem_profile w n n).mp (full_mem w n hn)).2 E.2 (by omega)
      omega
  have Hfull:=full_head w n hn
  rw [H] at Hfull
  refine ⟨r,hhalf,?_⟩
  rw [Hfull]
  congr 1
  have HP:=pure_entries_actual w r (Or.inl hR0)
  rw [hR0,Nat.sub_zero] at HP
  rw [←HP]
  apply desc_eq_of_mem
  · exact entries_desc w n (n-1)
  · exact entries_desc w r r
  intro C
  constructor
  · intro HC
    have HC' : C∈entries w n:=by rw [Hfull];simp [HC]
    have HCb:=(entries_mem w n C HC').2
    have Hlen:=len_cap w n (n-1) C HC
    have Hc:=comp_counts w n C HC'
    have Hzero:ones w (len C)=0:=by
      by_contra E
      have hlt : len C<n:=by omega
      have hpos : 0<ones w (len C):=Nat.pos_of_ne_zero E
      have J:=positive_proper_counts w n (len C) 1 H hlt HCb.2 hpos
      omega
    have hR:len C≤r:=((HR (len C)).mp (mem_filter.mpr ⟨(mem_profile w n _).mpr HCb,Hzero⟩)).2
    have B: border w r (len C):=by
      refine ⟨hR,?_⟩
      intro i hi
      rw [pure_zero_word w r hR0 i (by omega),pure_zero_word w r hR0 _ (by omega)]
    have E:=entries_mem_of_border w r (len C) B HCb.1
    have Eq:C=(len C-ones w (len C),ones w (len C)) := Prod.ext Hc.1 Hc.2
    rwa [←Eq] at E
  · intro HC
    have HC' := (entries_mem w r C HC).2
    have hc:=comp_counts w r C HC
    have Hzero:ones w (len C)=0:=(pure_prefix_counts w r (len C) HC'.2.1).1 hR0
    have E:len C∈pureZeroBorderLengths w n:=(HR _).mpr ⟨HC'.1,HC'.2.1⟩
    have HB:=((mem_profile w n _).mp (mem_filter.mp E).1).2
    have HA:=entries_mem_of_border w n (len C) HB HC'.1
    have Eq:C=(len C-ones w (len C),ones w (len C)):=Prod.ext hc.1 hc.2
    rw [←Eq,Hfull,List.mem_cons] at HA
    rcases HA with T|T
    · have E:=congrArg len T
      change len C=(n-1)+1 at E
      have Hbound:=HC'.2.1
      omega
    · exact T
end RiisOneOneProfileActual
#print axioms RiisOneOneProfileActual.one_actual_profile
