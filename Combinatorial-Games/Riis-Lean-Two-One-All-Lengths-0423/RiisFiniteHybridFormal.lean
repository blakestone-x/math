import Mathlib
import RiisFiniteVerifierFormal
import RiisTightFiniteRankFormal
open Finset Classical
noncomputable section
namespace RiisFiniteHybrid
open RiisFiniteProfile RiisFiniteIntegerRank RiisFiniteCensus RiisFiniteResidual RiisFiniteVerifier
open RiisUnequal RiisProfile RiisP16Normalization RiisTightFiniteGate RiisTightFiniteRank
set_option maxHeartbeats 2000000

def nearAny (ell n o : Nat) (certs : List Cert) (A B : Shape) : Bool :=
  prefixCheck n o A B || tightCheck n o A B || nearPositive ell n o certs A B

theorem nearAny_sound (ell n o : Nat) (certs : List Cert) (A B : Shape) (hE : n≤ell)
    (H : nearAny ell n o certs A B=true) : goodEdge n o A B := by
  simp only [nearAny,Bool.or_eq_true] at H
  intro a b HA HB
  rcases H with (hp|ht)|hc
  · exact prefix_actual a b n o A B HA HB hp
  · exact tight_actual a b n o A B HA HB ht
  · exact nearPositive_sound ell n o certs A B hE hc a b HA HB

def adjacentPairs : List Shape→List (Shape×Shape)
  | []=>[]
  | [_]=>[]
  | b::a::tail=>(a,b)::adjacentPairs (a::tail)

def endpoints (pairs : List (Shape×Shape)) : List Shape :=
  pairs.flatMap (fun p=>[p.1,p.2])

def checkSwaps (rows : List Shape) (swaps : List (Shape×Shape)) : Bool :=
  swaps.all (fun p=>(adjacentPairs rows).contains p) && decide (endpoints swaps).Nodup

def goodExcept (n o : Nat) (swaps : List (Shape×Shape)) (A B : Shape) : Prop :=
  (A,B)∈swaps ∨ goodEdge n o A B

def verifyEarlierExcept (ell n o : Nat) (certs : List Cert) (swaps : List (Shape×Shape)) (B : Shape) : List Shape→Bool
  | []=>true
  | A::tail=>if farGateB n o A B then true else
      ((swaps.contains (A,B)) || nearAny ell n o certs A B) &&
      verifyEarlierExcept ell n o certs swaps B tail

def verifyDescExcept (ell n o : Nat) (certs : List Cert) (swaps : List (Shape×Shape)) : List Shape→Bool
  | []=>true
  | B::tail=>verifyEarlierExcept ell n o certs swaps B tail && verifyDescExcept ell n o certs swaps tail

def verifyFiniteExcept (ell n o : Nat) (rows : List Shape) (certs : List Cert) (swaps : List (Shape×Shape)) : Bool :=
  decide (rows.length=(candidates n o).length) &&
  rows.all (candidateCheck n o) && adjacentDesc n o rows &&
  checkSwaps rows swaps && verifyDescExcept ell n o certs swaps rows

theorem earlier_except_sound (ell n o : Nat) (certs : List Cert) (swaps : List (Shape×Shape))
    (B : Shape) (prev : List Shape) (hE : n ≤ ell)
    (HB : candidateCheck n o B=true)
    (Hv : ∀ P∈prev,candidateCheck n o P=true)
    (Hsort : descKey n o prev)
    (H : verifyEarlierExcept ell n o certs swaps B prev=true) :
    ∀ A∈prev,goodExcept n o swaps A B := by
  induction prev with
  | nil => simp
  | cons A tail ih =>
    by_cases Hfar : farGateB n o A B=true
    · have HA:=Anum_pos_check n o A (Hv A (by simp))
      have HBP:=Anum_pos_check n o B HB
      have HF := (farGate_key n o A B HA HBP).mp ((farGateB_true n o A B).mp Hfar)
      intro Q hQ
      have HQ:=Anum_pos_check n o Q (Hv Q hQ)
      have HQkey : key n o Q ≤ key n o A := by
        rcases List.mem_cons.mp hQ with rfl|H'
        · exact le_rfl
        · exact ((List.pairwise_cons.mp Hsort).1 Q H').le
      have HFQ := (farGate_key n o Q B HQ HBP).mpr (HQkey.trans_lt HF)
      right
      intro a b Ha Hb
      exact actual_far a b n o Q B Ha Hb HFQ
    · have H' : ((A,B)∈swaps ∨ nearAny ell n o certs A B=true) ∧
        verifyEarlierExcept ell n o certs swaps B tail=true := by
        simpa [verifyEarlierExcept,Hfar,Bool.and_eq_true,Bool.or_eq_true,List.contains_iff_mem] using H
      intro Q hQ
      rcases List.mem_cons.mp hQ with hQA|hQ
      · subst Q
        exact H'.1.imp id (nearAny_sound ell n o certs A B hE)
      · exact ih (fun P hP=>Hv P (by simp [hP])) (List.pairwise_cons.mp Hsort).2 H'.2 Q hQ

theorem desc_except_sound (ell n o : Nat) (certs : List Cert) (swaps : List (Shape×Shape)) (rows : List Shape)
    (hE : n ≤ ell) (Hv : ∀ P∈rows,candidateCheck n o P=true)
    (Hsort : descKey n o rows) (H : verifyDescExcept ell n o certs swaps rows=true) :
    rows.Pairwise (fun B A=>goodExcept n o swaps A B) := by
  induction rows with
  | nil => exact .nil
  | cons B tail ih =>
    simp only [verifyDescExcept,Bool.and_eq_true] at H
    have Ht := (List.pairwise_cons.mp Hsort).2
    have Hv' : ∀ P∈tail,candidateCheck n o P=true := fun P hP=>Hv P (by simp [hP])
    exact List.pairwise_cons.mpr ⟨earlier_except_sound ell n o certs swaps B tail hE (Hv B (by simp)) Hv' Ht H.1,
      ih Hv' Ht H.2⟩

theorem endpoint_mem (swaps : List (Shape×Shape)) (p : Shape×Shape)
    (hp : p∈swaps) (v : Shape) (Hv : v=p.1∨v=p.2) : v∈endpoints swaps := by
  unfold endpoints
  exact List.mem_flatMap.mpr ⟨p,hp,by rcases Hv with rfl|rfl <;> simp⟩

/-- A vertex cannot occur in two different declared exception pairs. -/
theorem sharing_eq (swaps : List (Shape×Shape)) (H : (endpoints swaps).Nodup)
    (p q : Shape×Shape) (hp : p∈swaps) (hq : q∈swaps) (v : Shape)
    (Hv : v=p.1∨v=p.2) (Hw : v=q.1∨v=q.2) : p=q := by
  induction swaps with
  | nil => simp at hp
  | cons x xs ih =>
    have HE : endpoints (x::xs)=x.1::x.2::endpoints xs := by simp [endpoints]
    rw [HE] at H
    have H1 := (List.nodup_cons.mp H).1
    have H2 := (List.nodup_cons.mp (List.nodup_cons.mp H).2).1
    have Ht := (List.nodup_cons.mp (List.nodup_cons.mp H).2).2
    rcases List.mem_cons.mp hp with hpx|hp <;> rcases List.mem_cons.mp hq with hqx|hq
    · exact hpx.trans hqx.symm
    · have HH := endpoint_mem xs q hq v Hw
      rw [hpx] at Hv
      rcases Hv with rfl|rfl
      · exact False.elim (H1 (by simp [HH]))
      · exact False.elim (H2 HH)
    · have HH := endpoint_mem xs p hp v Hv
      rw [hqx] at Hw
      rcases Hw with rfl|rfl
      · exact False.elim (H1 (by simp [HH]))
      · exact False.elim (H2 HH)
    · exact ih Ht hp hq

theorem adjacent_mem (rows : List Shape) (A B : Shape) (H : (A,B)∈adjacentPairs rows) :
    A∈rows ∧ B∈rows := by
  induction rows with
  | nil => simp [adjacentPairs] at H
  | cons b tail ih =>
    cases tail with
    | nil => simp [adjacentPairs] at H
    | cons a rest =>
      simp only [adjacentPairs,List.mem_cons] at H
      rcases H with HE|H
      · simp_all
      · have E:=ih H
        exact ⟨by simp [E.1],by simp [E.2]⟩

theorem adjacent_no_between (n o : Nat) (rows : List Shape) (A B C : Shape)
    (Hsort : descKey n o rows) (Hab : (A,B)∈adjacentPairs rows) (HC : C∈rows) :
    ¬(key n o A < key n o C ∧ key n o C < key n o B) := by
  induction rows with
  | nil => simp at HC
  | cons b tail ih =>
    cases tail with
    | nil => simp [adjacentPairs] at Hab
    | cons a rest =>
      have EH := List.pairwise_cons.mp Hsort
      simp only [adjacentPairs,List.mem_cons] at Hab
      rcases Hab with E|Hab
      · have hA : A=a := (Prod.mk.inj E).1
        have hB : B=b := (Prod.mk.inj E).2
        subst A B
        rintro ⟨H1,H2⟩
        rcases List.mem_cons.mp HC with HC|HC
        · rw [HC] at H2
          exact lt_irrefl _ H2
        · rcases List.mem_cons.mp HC with HC|HC
          · rw [HC] at H1
            exact lt_irrefl _ H1
          · exact (lt_irrefl _ (H1.trans ((List.pairwise_cons.mp EH.2).1 C HC)))
      · rcases List.mem_cons.mp HC with HC|HC
        · have HB := (adjacent_mem (a::rest) A B Hab).2
          rintro ⟨H1,H2⟩
          rw [HC] at H2
          exact lt_irrefl _ (H2.trans (EH.1 B HB))
        · exact ih EH.2 Hab HC

theorem checkSwaps_sound (rows : List Shape) (swaps : List (Shape×Shape))
    (H : checkSwaps rows swaps=true) :
    (∀ p∈swaps,p∈adjacentPairs rows) ∧ (endpoints swaps).Nodup := by
  simp only [checkSwaps,Bool.and_eq_true,decide_eq_true_eq] at H
  exact ⟨fun p hp=>List.contains_iff_mem.mp (List.all_eq_true.mp H.1 p hp),H.2⟩

theorem edge_key_or_reversal (ell n o : Nat) (rows : List Shape) (certs : List Cert) (swaps : List (Shape×Shape))
    (hE : n ≤ ell) (Ho : o=2∨o=3) (H : verifyFiniteExcept ell n o rows certs swaps=true)
    (a b : Bits) (P Q : Shape) (HA : wordMatches a n o P) (HB : wordMatches b n o Q)
    (Hwin : 1/2 < W p n n a b) : key n o P < key n o Q ∨ (Q,P)∈swaps := by
  simp only [verifyFiniteExcept,Bool.and_eq_true,decide_eq_true_eq] at H
  have Hv : ∀ P∈rows,candidateCheck n o P=true := List.all_eq_true.mp H.1.1.1.2
  have Hsort := adjacent_sound n o rows Hv H.1.1.2
  have Hgood := desc_except_sound ell n o certs swaps rows hE Hv Hsort H.2
  have Hcover := rows_cover n o rows Ho Hv Hsort H.1.1.1.1
  have Hp := Hcover P (word_in_candidates a n o P HA)
  have Hq := Hcover Q (word_in_candidates b n o Q HB)
  have Hne : P≠Q := by intro HE;subst Q;linarith [same_shape_tie a b n o P HA HB]
  have HR : rows.Pairwise (fun B A=>key n o A < key n o B ∧ goodExcept n o swaps A B) :=
    Hsort.and Hgood
  rcases pairwise_comparable _ _ HR P Q Hp Hq Hne with J|J
  · rcases J.2 with K|K
    · exact Or.inr K
    · have Hrev := K b a HB HA
      have E:=score_swap (lawOf hp hq a n) (lawOf hp hq b n) n n
      rw [score_half_unequal hp hq,score_half_unequal hp hq] at E
      linarith
  · exact Or.inl J.1

theorem exception_order_impossible (n o : Nat) (rows : List Shape) (swaps : List (Shape×Shape))
    (Hsort : descKey n o rows) (Hsw : checkSwaps rows swaps=true)
    (A B C : Shape) (HA : A∈rows) (HB : B∈rows) (HC : C∈rows)
    (HAB : A≠B) (HBC : B≠C) (HCA : C≠A)
    (E1 : key n o A < key n o B ∨ (B,A)∈swaps)
    (E2 : key n o B < key n o C ∨ (C,B)∈swaps)
    (E3 : key n o C < key n o A ∨ (A,C)∈swaps) : False := by
  obtain ⟨Had,Hnd⟩:=checkSwaps_sound rows swaps Hsw
  rcases E1 with H1|H1
  · rcases E2 with H2|H2
    · rcases E3 with H3|H3
      · exact lt_irrefl _ (H1.trans (H2.trans H3))
      · exact adjacent_no_between n o rows A C B Hsort (Had _ H3) HB ⟨H1,H2⟩
    · rcases E3 with H3|H3
      · exact adjacent_no_between n o rows C B A Hsort (Had _ H2) HA ⟨H3,H1⟩
      · have E := sharing_eq swaps Hnd (C,B) (A,C) H2 H3 C (Or.inl rfl) (Or.inr rfl)
        exact HCA (Prod.mk.inj E).1
  · rcases E2 with H2|H2
    · rcases E3 with H3|H3
      · exact adjacent_no_between n o rows B A C Hsort (Had _ H1) HC ⟨H2,H3⟩
      · have E := sharing_eq swaps Hnd (B,A) (A,C) H1 H3 A (Or.inr rfl) (Or.inl rfl)
        exact HAB (Prod.mk.inj E).1.symm
    · have E := sharing_eq swaps Hnd (B,A) (C,B) H1 H2 B (Or.inl rfl) (Or.inr rfl)
      exact HBC (Prod.mk.inj E).1

theorem finite_no_triangle_except (ell n o : Nat) (rows : List Shape) (certs : List Cert) (swaps : List (Shape×Shape))
    (hE : n ≤ ell) (Ho : o=2∨o=3) (H : verifyFiniteExcept ell n o rows certs swaps=true)
    (a b c : Bits) (ha : ones a n=o) (hb : ones b n=o) (hc : ones c n=o) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  have ex (w : Bits) (hw : ones w n=o) : ∃ P,wordMatches w n o P := by
    rcases Ho with rfl|rfl
    · exact matchesTwo w n hw
    · exact matchesThree w n hw
  obtain ⟨A,HA⟩:=ex a ha
  obtain ⟨B,HB⟩:=ex b hb
  obtain ⟨C,HC⟩:=ex c hc
  rintro ⟨H1,H2,H3⟩
  have E1:=edge_key_or_reversal ell n o rows certs swaps hE Ho H a b A B HA HB H1
  have E2:=edge_key_or_reversal ell n o rows certs swaps hE Ho H b c B C HB HC H2
  have E3:=edge_key_or_reversal ell n o rows certs swaps hE Ho H c a C A HC HA H3
  have HAB : A≠B := by intro E;subst B;linarith [same_shape_tie a b n o A HA HB]
  have HBC : B≠C := by intro E;subst C;linarith [same_shape_tie b c n o B HB HC]
  have HCA : C≠A := by intro E;subst A;linarith [same_shape_tie c a n o C HC HA]
  simp only [verifyFiniteExcept,Bool.and_eq_true,decide_eq_true_eq] at H
  have Hv : ∀ P∈rows,candidateCheck n o P=true := List.all_eq_true.mp H.1.1.1.2
  have Hsort := adjacent_sound n o rows Hv H.1.1.2
  have Hcover := rows_cover n o rows Ho Hv Hsort H.1.1.1.1
  exact exception_order_impossible n o rows swaps Hsort H.1.2 A B C
    (Hcover A (word_in_candidates a n o A HA)) (Hcover B (word_in_candidates b n o B HB)) (Hcover C (word_in_candidates c n o C HC))
    HAB HBC HCA E1 E2 E3

end RiisFiniteHybrid
#print axioms RiisFiniteHybrid.finite_no_triangle_except

