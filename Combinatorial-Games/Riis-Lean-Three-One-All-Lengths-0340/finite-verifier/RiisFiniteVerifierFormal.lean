import Mathlib
import RiisFiniteCensusFormal
import RiisFiniteResidualFormal
open Finset Classical
noncomputable section
namespace RiisFiniteVerifier
open RiisFiniteProfile RiisFiniteIntegerRank RiisFiniteCensus RiisFiniteResidual
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean
set_option maxHeartbeats 2000000

structure Cert where
  a : Shape
  b : Shape
  T : List Int
  R : List Int
deriving Repr

def nearPositive (ell n o : Nat) (certs : List Cert) (A B : Shape) : Bool :=
  certs.any (fun c=>c.a==A && c.b==B && certPositive ell n o A B c.T c.R)

def adjacentDesc (n o : Nat) : List Shape→Bool
  | []=>true
  | [a]=>true
  | a::b::tail=>rankLessB n o b a && adjacentDesc n o (b::tail)

def verifyEarlier (ell n o : Nat) (certs : List Cert) (B : Shape) : List Shape→Bool
  | []=>true
  | A::tail=>if farGateB n o A B then true else
      nearPositive ell n o certs A B && verifyEarlier ell n o certs B tail

def verifyDesc (ell n o : Nat) (certs : List Cert) : List Shape→Bool
  | []=>true
  | B::tail=>verifyEarlier ell n o certs B tail && verifyDesc ell n o certs tail

def verifyFinite (ell n o : Nat) (rows : List Shape) (certs : List Cert) : Bool :=
  decide (rows.length=(candidates n o).length) &&
  rows.all (candidateCheck n o) && adjacentDesc n o rows &&
  verifyDesc ell n o certs rows

def goodEdge (n o : Nat) (A B : Shape) : Prop :=
  ∀ a b : Bits,wordMatches a n o A→wordMatches b n o B→1/2 < W p n n a b

def descKey (n o : Nat) (rows : List Shape) : Prop :=
  rows.Pairwise (fun B A=>key n o A < key n o B)

theorem nearPositive_sound (ell n o : Nat) (certs : List Cert) (A B : Shape)
    (hE : n ≤ ell) (H : nearPositive ell n o certs A B=true) : goodEdge n o A B := by
  obtain ⟨c,hc,Hc⟩:=List.any_eq_true.mp H
  simp only [Bool.and_eq_true,beq_iff_eq] at Hc
  intro a b HA HB
  exact exact_cert_positive a b ell n o A B c.T c.R hE HA HB Hc.2

theorem adjacent_sound (n o : Nat) (rows : List Shape)
    (Hv : ∀ P∈rows,candidateCheck n o P=true) (H : adjacentDesc n o rows=true) :
    descKey n o rows := by
  induction rows with
  | nil => exact List.Pairwise.nil
  | cons a tail ih =>
    cases tail with
    | nil => simp [descKey]
    | cons b rest =>
      simp only [adjacentDesc,Bool.and_eq_true] at H
      have HA:=Anum_pos_check n o a (Hv a (by simp))
      have HB:=Anum_pos_check n o b (Hv b (by simp))
      have Hba := (rankLess_key n o b a HB HA).mp ((rankLessB_true n o b a).mp H.1)
      have Hrec : descKey n o (b::rest) := ih (fun P hP=>Hv P (by simp [hP])) H.2
      apply List.pairwise_cons.mpr
      refine ⟨?_,Hrec⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl|hx
      · exact Hba
      · exact ((List.pairwise_cons.mp Hrec).1 x hx).trans Hba

theorem earlier_sound (ell n o : Nat) (certs : List Cert) (B : Shape) (prev : List Shape)
    (hE : n ≤ ell)
    (HB : candidateCheck n o B=true)
    (Hv : ∀ P∈prev,candidateCheck n o P=true)
    (Hsort : descKey n o prev)
    (H : verifyEarlier ell n o certs B prev=true) :
    ∀ A∈prev,goodEdge n o A B := by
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
      intro a b Ha Hb
      exact actual_far a b n o Q B Ha Hb HFQ
    · have H' : nearPositive ell n o certs A B=true ∧ verifyEarlier ell n o certs B tail=true := by
        simpa [verifyEarlier,Hfar,Bool.and_eq_true] using H
      intro Q hQ
      rcases List.mem_cons.mp hQ with rfl|hQ
      · exact nearPositive_sound ell n o certs Q B hE H'.1
      · exact ih (fun P hP=>Hv P (by simp [hP])) (List.pairwise_cons.mp Hsort).2 H'.2 Q hQ

theorem desc_sound (ell n o : Nat) (certs : List Cert) (rows : List Shape)
    (hE : n ≤ ell)
    (Hv : ∀ P∈rows,candidateCheck n o P=true)
    (Hsort : descKey n o rows) (H : verifyDesc ell n o certs rows=true) :
    rows.Pairwise (fun B A=>goodEdge n o A B) := by
  induction rows with
  | nil => exact .nil
  | cons B tail ih =>
    simp only [verifyDesc,Bool.and_eq_true] at H
    have Ht := (List.pairwise_cons.mp Hsort).2
    have Hv' : ∀ P∈tail,candidateCheck n o P=true := fun P hP=>Hv P (by simp [hP])
    exact List.pairwise_cons.mpr ⟨earlier_sound ell n o certs B tail hE (Hv B (by simp)) Hv' Ht H.1,
      ih Hv' Ht H.2⟩

theorem pairwise_comparable {α : Type} (R : α→α→Prop) (xs : List α) (H : xs.Pairwise R)
    (a b : α) (Ha : a∈xs) (Hb : b∈xs) (hne : a≠b) : R a b∨R b a := by
  induction xs with
  | nil => simp at Ha
  | cons x xs ih =>
    have H' := List.pairwise_cons.mp H
    rcases List.mem_cons.mp Ha with ha|Ha
    · rcases List.mem_cons.mp Hb with hb|Hb
      · exact False.elim (hne (ha.trans hb.symm))
      · left;rw [ha];exact H'.1 b Hb
    · rcases List.mem_cons.mp Hb with hb|Hb
      · right;rw [hb];exact H'.1 a Ha
      · exact ih H'.2 Ha Hb

theorem rows_cover (n o : Nat) (rows : List Shape) (Ho : o=2∨o=3)
    (Hv : ∀ P∈rows,candidateCheck n o P=true)
    (Hsort : descKey n o rows) (Hlen : rows.length=(candidates n o).length) :
    ∀ P∈candidates n o,P∈rows := by
  classical
  have Hnd : rows.Nodup := Hsort.imp (fun {a b} h=>by intro HE;subst b;exact lt_irrefl _ h)
  have Hsub : rows.toFinset⊆(candidates n o).toFinset := by
    intro P hP
    exact List.mem_toFinset.mpr (check_mem n o P Ho (Hv P (List.mem_toFinset.mp hP)))
  have Hcard : (candidates n o).toFinset.card ≤ rows.toFinset.card := by
    rw [List.toFinset_card_of_nodup Hnd,Hlen]
    exact (candidates n o).toFinset_card_le
  have HE := Finset.eq_of_subset_of_card_le Hsub Hcard
  intro P hP
  have Hm : P∈(candidates n o).toFinset := List.mem_toFinset.mpr hP
  rw [←HE] at Hm
  exact List.mem_toFinset.mp Hm

theorem same_shape_tie (a b : Bits) (n o : Nat) (P : Shape)
    (HA : wordMatches a n o P) (HB : wordMatches b n o P) : W p n n a b=1/2 := by
  have hn : 0 < n := by have := HA.1;have:=HA.2.1;have:=ones_le a n;omega
  have Hμ : mean (lawOf hp hq a n)=mean (lawOf hp hq b n) := by
    rw [actual_mean_shape a n o P HA,actual_mean_shape b n o P HB]
  exact RiisP16ActualMean.equal_actual_means_tie a b n n hn hn Hμ

theorem edge_increases_key (ell n o : Nat) (rows : List Shape) (certs : List Cert)
    (hE : n ≤ ell) (Ho : o=2∨o=3) (H : verifyFinite ell n o rows certs=true)
    (a b : Bits) (P Q : Shape) (HA : wordMatches a n o P) (HB : wordMatches b n o Q)
    (Hwin : 1/2 < W p n n a b) : key n o P < key n o Q := by
  simp only [verifyFinite,Bool.and_eq_true,decide_eq_true_eq] at H
  have Hv : ∀ P∈rows,candidateCheck n o P=true := List.all_eq_true.mp H.1.1.2
  have Hsort := adjacent_sound n o rows Hv H.1.2
  have Hgood := desc_sound ell n o certs rows hE Hv Hsort H.2
  have Hcover := rows_cover n o rows Ho Hv Hsort H.1.1.1
  have Hp := Hcover P (word_in_candidates a n o P HA)
  have Hq := Hcover Q (word_in_candidates b n o Q HB)
  have Hne : P≠Q := by
    intro HE
    subst Q
    linarith [same_shape_tie a b n o P HA HB]
  have HR : rows.Pairwise (fun B A=>key n o A < key n o B ∧ goodEdge n o A B) :=
    Hsort.and Hgood
  rcases pairwise_comparable _ _ HR P Q Hp Hq Hne with J|J
  · have Hrev := J.2 b a HB HA
    have E:=score_swap (lawOf hp hq a n) (lawOf hp hq b n) n n
    rw [score_half_unequal hp hq,score_half_unequal hp hq] at E
    linarith
  · exact J.1

theorem finite_no_triangle (ell n o : Nat) (rows : List Shape) (certs : List Cert)
    (hE : n ≤ ell) (Ho : o=2∨o=3) (H : verifyFinite ell n o rows certs=true)
    (a b c : Bits) (ha : ones a n=o) (hb : ones b n=o) (hc : ones c n=o) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  have ex (w : Bits) (hw : ones w n=o) : ∃ P, wordMatches w n o P := by
    rcases Ho with rfl|rfl
    · exact matchesTwo w n hw
    · exact matchesThree w n hw
  obtain ⟨P,HP⟩:=ex a ha
  obtain ⟨Q,HQ⟩:=ex b hb
  obtain ⟨R,HR⟩:=ex c hc
  rintro ⟨H1,H2,H3⟩
  have E1:=edge_increases_key ell n o rows certs hE Ho H a b P Q HP HQ H1
  have E2:=edge_increases_key ell n o rows certs hE Ho H b c Q R HQ HR H2
  have E3:=edge_increases_key ell n o rows certs hE Ho H c a R P HR HP H3
  exact lt_irrefl _ (E1.trans (E2.trans E3))

end RiisFiniteVerifier
#print axioms RiisFiniteVerifier.finite_no_triangle

