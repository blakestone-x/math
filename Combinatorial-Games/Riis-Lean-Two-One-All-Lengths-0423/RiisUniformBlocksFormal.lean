import Mathlib
import RiisUniformFiniteConcludeFormal
open Finset Classical
noncomputable section
namespace RiisUniformBlocks
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisFiniteRelativeGate RiisFiniteProfile RiisFiniteIntegerRank RiisLowCountMeans RiisSparseUnscaled
open RiisUniformFiniteGate RiisUniformFiniteCheck RiisUniformFiniteConclude RiisFiniteCensus RiisFiniteVerifier
set_option maxHeartbeats 2000000

def blockCheck (M o : Nat) (A : List Shape) : Bool :=
  decide (A≠[] ∧ A.length≤2 ∧ A.Nodup) && A.all (simpleCheck M o)

def crossCheck (N M o : Nat) (A B : List Shape) : Bool :=
  A.all (fun a=>B.all (fun b=>gate N M o a b))
def crossGood (N o : Nat) (A B : List Shape) : Prop :=
  ∀ a∈A,∀ b∈B,good (v N o) (U N o) a b

def adjacentBlocks (N M o : Nat) : List (List Shape)→Bool
  | []=>true
  | [_]=>true
  | A::B::rest=>crossCheck N M o A B && adjacentBlocks N M o (B::rest)

def verifyBlocks (N M o : Nat) (blocks : List (List Shape)) : Bool :=
  decide (blocks.flatten.length=(simpleCandidates M o).length) &&
  blocks.all (blockCheck M o) && adjacentBlocks N M o blocks

theorem blockCheck_sound (M o : Nat) (A : List Shape) (H : blockCheck M o A=true) :
    (A≠[] ∧ A.length≤2 ∧ A.Nodup) ∧ ∀ a∈A,simpleCheck M o a=true := by
  simp only [blockCheck,Bool.and_eq_true,decide_eq_true_eq] at H
  exact ⟨H.1,List.all_eq_true.mp H.2⟩

theorem cross_sound (N M o : Nat) (A B : List Shape) (Ho : o=2∨o=3)
    (HA : blockCheck M o A=true) (HB : blockCheck M o B=true)
    (H : crossCheck N M o A B=true) : crossGood N o A B := by
  intro a ha b hb
  have hA:=(blockCheck_sound M o A HA).2 a ha
  have hB:=(blockCheck_sound M o B HB).2 b hb
  simp only [simpleCheck,Bool.and_eq_true] at hA hB
  have HG:=List.all_eq_true.mp (List.all_eq_true.mp H a ha) b hb
  exact gate_sound N M o a b Ho hA.1 hB.1 HG

theorem cross_trans (N o : Nat) (A B C : List Shape) (hB : B≠[])
    (H1 : crossGood N o A B) (H2 : crossGood N o B C) : crossGood N o A C := by
  obtain ⟨b,hb⟩:=List.exists_mem_of_ne_nil B hB
  intro a ha c hc
  have H : 0≤U N o := by unfold U D L;positivity
  exact good_trans _ _ H _ _ _ (H1 a ha b hb) (H2 b hb c hc)

theorem adjacent_sound (N M o : Nat) (blocks : List (List Shape)) (Ho : o=2∨o=3)
    (Hv : ∀ A∈blocks,blockCheck M o A=true) (H : adjacentBlocks N M o blocks=true) :
    blocks.Pairwise (crossGood N o) := by
  induction blocks with
  | nil=>exact .nil
  | cons A tail ih=>
    cases tail with
    | nil => simp
    | cons B rest =>
      simp only [adjacentBlocks,Bool.and_eq_true] at H
      have HA:=Hv A (by simp)
      have HB:=Hv B (by simp)
      have AB:=cross_sound N M o A B Ho HA HB H.1
      have HS:=ih (fun X hX=>Hv X (by simp [hX])) H.2
      apply List.pairwise_cons.mpr
      refine ⟨?_,HS⟩
      intro C hC
      rcases List.mem_cons.mp hC with rfl|hC
      · exact AB
      · exact cross_trans N o A B C (blockCheck_sound M o B HB).1.1 AB ((List.pairwise_cons.mp HS).1 C hC)

theorem flat_nodup (N M o : Nat) (blocks : List (List Shape))
    (Hv : ∀ A∈blocks,blockCheck M o A=true) (HS : blocks.Pairwise (crossGood N o)) :
    blocks.flatten.Nodup := by
  induction blocks with
  | nil => simp
  | cons A tail ih =>
    change (A++tail.flatten).Nodup
    have HA:=blockCheck_sound M o A (Hv A (by simp))
    have Ht:=ih (fun P hP=>Hv P (by simp [hP])) (List.pairwise_cons.mp HS).2
    apply List.Nodup.append HA.1.2.2 Ht
    intro a ha hat
    obtain ⟨B,hB,haB⟩:=List.mem_flatten.mp hat
    have E:=(List.pairwise_cons.mp HS).1 B hB a ha a haB
    exact lt_irrefl _ E.2.1

theorem cover (N M o : Nat) (blocks : List (List Shape)) (Ho : o=2∨o=3)
    (H : verifyBlocks N M o blocks=true) : ∀ A∈simpleCandidates M o,A∈blocks.flatten := by
  simp only [verifyBlocks,Bool.and_eq_true,decide_eq_true_eq] at H
  have Hv:=List.all_eq_true.mp H.1.2
  have HS:=adjacent_sound N M o blocks Ho Hv H.2
  have Hnd:=flat_nodup N M o blocks Hv HS
  have Hsub : blocks.flatten.toFinset⊆(simpleCandidates M o).toFinset := by
    intro P hP
    obtain ⟨B,hB,hPB⟩:=List.mem_flatten.mp (List.mem_toFinset.mp hP)
    exact List.mem_toFinset.mpr (simple_mem M o P Ho ((blockCheck_sound M o B (Hv B hB)).2 P hPB))
  have Hcard : (simpleCandidates M o).toFinset.card ≤ blocks.flatten.toFinset.card := by
    rw [List.toFinset_card_of_nodup Hnd,H.1.1]
    exact (simpleCandidates M o).toFinset_card_le
  have HE:=Finset.eq_of_subset_of_card_le Hsub Hcard
  intro P hP
  have HP:=List.mem_toFinset.mpr hP
  rw [←HE] at HP
  exact List.mem_toFinset.mp HP

theorem no_three_mem_two (A : List Shape) (h : A.length≤2) (a b c : Shape)
    (ha:a∈A) (hb:b∈A) (hc:c∈A) (hab:a≠b) (hbc:b≠c) (hca:c≠a) : False := by
  cases A with
  | nil => simp at ha
  | cons x tail =>
    cases tail with
    | nil => simp at ha hb hc; exact hab (ha.trans hb.symm)
    | cons y rest =>
      cases rest with
      | nil =>
        simp at ha hb hc
        rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;> rcases hc with rfl|rfl <;> contradiction
      | cons z rest => simp at h

theorem block_no_triangle (n N M o : Nat) (blocks : List (List Shape)) (hN : 15≤N) (hNn : N≤n)
    (Ho : o=2∨o=3) (Hv : ∀ A∈blocks,blockCheck M o A=true) (HS : blocks.Pairwise (crossGood N o))
    (a b c : Bits) (A B C : Shape) (HA : wordMatches a n o A) (HB : wordMatches b n o B) (HC : wordMatches c n o C)
    (hA : A∈blocks.flatten) (hB : B∈blocks.flatten) (hC : C∈blocks.flatten) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  intro H
  have hab : A≠B := by intro E;subst B;linarith [same_shape_tie a b n o A HA HB]
  have hbc : B≠C := by intro E;subst C;linarith [same_shape_tie b c n o B HB HC]
  have hca : C≠A := by intro E;subst A;linarith [same_shape_tie c a n o C HC HA]
  have contra (a b : Bits) (A B : Shape) (HA : wordMatches a n o A) (HB : wordMatches b n o B)
      (G : good (v N o) (U N o) A B) (Hwin : 1/2 < W p n n b a) : False := by
    have E:=actual_bounds a n N o hN hNn (by omega) HA.1
    have J:=actual_good a b n o A B _ _ HA HB E.2 E.1 G
    have S:=score_swap (lawOf hp hq a n) (lawOf hp hq b n) n n
    rw [score_half_unequal hp hq,score_half_unequal hp hq] at S
    linarith
  induction blocks with
  | nil => simp at hA
  | cons X rest ih =>
    have HX:=blockCheck_sound M o X (Hv X (by simp))
    have G (A B : Shape) (HA : A∈X) (HB : B∈rest.flatten) : good (v N o) (U N o) A B := by
      obtain ⟨Y,hY,hBY⟩:=List.mem_flatten.mp HB
      exact (List.pairwise_cons.mp HS).1 Y hY A HA B hBY
    change A∈X++rest.flatten at hA
    change B∈X++rest.flatten at hB
    change C∈X++rest.flatten at hC
    rcases List.mem_append.mp hA with hA|hA
    · rcases List.mem_append.mp hC with hC|hC
      · rcases List.mem_append.mp hB with hB|hB
        · exact no_three_mem_two X HX.1.2.1 A B C hA hB hC hab hbc hca
        · exact contra c b C B HC HB (G C B hC hB) H.2.1
      · exact contra a c A C HA HC (G A C hA hC) H.2.2
    · rcases List.mem_append.mp hB with hB|hB
      · exact contra b a B A HB HA (G B A hB hA) H.1
      · rcases List.mem_append.mp hC with hC|hC
        · exact contra c b C B HC HB (G C B hC hB) H.2.1
        · exact ih (fun P hP=>Hv P (by simp [hP])) (List.pairwise_cons.mp HS).2 hA hB hC

theorem uniform_block_actual_no_triangle (n N M o : Nat) (blocks : List (List Shape))
    (hN : 15≤N) (hNn : N≤n) (hnM : n≤M) (Ho : o=2∨o=3)
    (H : verifyBlocks N M o blocks=true)
    (a b c : Bits) (A B C : Shape) (HA : wordMatches a n o A) (HB : wordMatches b n o B) (HC : wordMatches c n o C)
    (ra : A.r=none) (rb : B.r=none) (rc : C.r=none) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  have Hcover:=cover N M o blocks Ho H
  simp only [verifyBlocks,Bool.and_eq_true,decide_eq_true_eq] at H
  have Hv:=List.all_eq_true.mp H.1.2
  have HS:=adjacent_sound N M o blocks Ho Hv H.2
  exact block_no_triangle n N M o blocks hN hNn Ho Hv HS a b c A B C HA HB HC
    (Hcover A (simple_monotone n M o A Ho hnM HA.2.2.1 ra))
    (Hcover B (simple_monotone n M o B Ho hnM HB.2.2.1 rb))
    (Hcover C (simple_monotone n M o C Ho hnM HC.2.2.1 rc))

end RiisUniformBlocks
#print axioms RiisUniformBlocks.uniform_block_actual_no_triangle

