import Mathlib
import DualDPFullFormal
import DualDPRigidityFormal

namespace DualDPRigidity
open DualDP

theorem opposite_add_two (a : Nat) :
    Antipodal.opposite (a+2) = Antipodal.opposite a+2 := by
  unfold Antipodal.opposite
  have H : (a+2)%2=a%2 := by omega
  rw [H]
  split <;> omega

/-- Every fixed-point-free involution on a finite palette of size 2h
    is conjugate to the explicit adjacent-pair involution. -/
theorem pairing_conjugacy (h : Nat) (P : Finset Nat) (op : Nat→Nat)
    (hcard : P.card=2*h)
    (H : ∀ a∈P, op a∈P ∧ op (op a)=a ∧ op a≠a) :
    ∃ rel : Nat→Nat,
      (∀ a<2*h, rel a∈P) ∧
      (∀ a b, a<2*h → b<2*h → rel a=rel b → a=b) ∧
      (∀ b∈P, ∃ a<2*h, rel a=b) ∧
      (∀ a<2*h, rel (Antipodal.opposite a)=op (rel a)) := by
  induction h generalizing P with
  | zero =>
    have HP : P=∅ := Finset.card_eq_zero.mp (by omega)
    subst P
    exact ⟨id,by omega,by omega,by simp,by omega⟩
  | succ h ih =>
    have Hnon : P.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨p,hp⟩ := Hnon
    let q := op p
    have hq : q∈P := (H p hp).1
    have hqp : q≠p := (H p hp).2.2
    have Hqp : op q=p := (H p hp).2.1
    let Q := (P.erase p).erase q
    have hqe : q∈P.erase p := Finset.mem_erase.mpr ⟨hqp,hq⟩
    have hQcard : Q.card=2*h := by
      unfold Q
      rw [Finset.card_erase_of_mem hqe,Finset.card_erase_of_mem hp,hcard]
      omega
    have Hqprop : ∀ a∈Q, op a∈Q ∧ op (op a)=a ∧ op a≠a := by
      intro a ha
      have ha' := Finset.mem_erase.mp ha
      have ha'' := Finset.mem_erase.mp ha'.2
      obtain ⟨hap,haInv,haFix⟩ := H a ha''.2
      have Hoq : op a≠q := by
        intro he
        have Hp := congrArg op he
        rw [haInv,Hqp] at Hp
        exact ha''.1 Hp
      have Hop : op a≠p := by
        intro he
        have Hp := congrArg op he
        rw [haInv] at Hp
        exact ha'.1 Hp
      exact ⟨Finset.mem_erase.mpr ⟨Hoq,Finset.mem_erase.mpr ⟨Hop,hap⟩⟩,haInv,haFix⟩
    obtain ⟨rel0,Hmap,Hinj,Honto,Hconj⟩ := ih Q hQcard Hqprop
    let rel : Nat→Nat := fun a => if a=0 then p else if a=1 then q else rel0 (a-2)
    have Hhigh : ∀ a≥2, rel a=rel0 (a-2) := by
      intro a ha
      simp [rel,show a≠0 by omega,show a≠1 by omega]
    have Hrem : ∀ a≥2, a<2*(h+1) → rel a∈Q := by
      intro a ha hab
      rw [Hhigh a ha]
      exact Hmap _ (by omega)
    have H0 : rel 0=p := by simp [rel]
    have H1 : rel 1=q := by simp [rel]
    refine ⟨rel,?_,?_,?_,?_⟩
    · intro a ha
      by_cases h0 : a=0
      · subst a; rwa [H0]
      · by_cases h1 : a=1
        · subst a; rwa [H1]
        · exact (Finset.mem_erase.mp (Finset.mem_erase.mp (Hrem a (by omega) ha)).2).2
    · intro a b ha hb He
      by_cases ha0 : a=0
      · subst a
        rw [H0] at He
        by_cases hb0 : b=0
        · omega
        · by_cases hb1 : b=1
          · subst b; rw [H1] at He; exact False.elim (hqp He.symm)
          · have H := (Finset.mem_erase.mp (Finset.mem_erase.mp (Hrem b (by omega) hb)).2).1
            exact False.elim (H He.symm)
      · by_cases ha1 : a=1
        · subst a
          rw [H1] at He
          by_cases hb0 : b=0
          · subst b; rw [H0] at He; exact False.elim (hqp He)
          · by_cases hb1 : b=1
            · omega
            · have H := (Finset.mem_erase.mp (Hrem b (by omega) hb)).1
              exact False.elim (H He.symm)
        · by_cases hb0 : b=0
          · subst b
            rw [H0] at He
            exact False.elim ((Finset.mem_erase.mp (Finset.mem_erase.mp (Hrem a (by omega) ha)).2).1 He)
          · by_cases hb1 : b=1
            · subst b
              rw [H1] at He
              exact False.elim ((Finset.mem_erase.mp (Hrem a (by omega) ha)).1 He)
            · rw [Hhigh a (by omega),Hhigh b (by omega)] at He
              have H := Hinj (a-2) (b-2) (by omega) (by omega) He
              omega
    · intro b hb
      by_cases hp' : b=p
      · exact ⟨0,by omega,H0.trans hp'.symm⟩
      · by_cases hq' : b=q
        · exact ⟨1,by omega,H1.trans hq'.symm⟩
        · have HbQ : b∈Q := Finset.mem_erase.mpr ⟨hq',Finset.mem_erase.mpr ⟨hp',hb⟩⟩
          obtain ⟨a,ha,He⟩ := Honto b HbQ
          refine ⟨a+2,by omega,?_⟩
          rw [Hhigh (a+2) (by omega)]
          simpa using He
    · intro a ha
      by_cases ha0 : a=0
      · subst a
        change rel 1=op (rel 0)
        rw [H1,H0]
      · by_cases ha1 : a=1
        · subst a
          change rel 0=op (rel 1)
          rw [H0,H1,Hqp]
        · let b := a-2
          have Hba : a=b+2 := by dsimp [b]; omega
          rw [Hba,opposite_add_two,Hhigh (b+2) (by omega),Hhigh (Antipodal.opposite b+2) (by omega)]
          simp only [Nat.add_sub_cancel]
          exact Hconj b (by omega)

end DualDPRigidity
#print axioms DualDPRigidity.pairing_conjugacy


namespace DualDPRigidity
open DualDP

/-- The full local-palette rigidity theorem in canonical coordinates:
    every maximizing full finite cover of K_n, n≥4, is vertexwise
    isomorphic to the explicit adjacent-pair antipodal cover. -/
theorem finite_palette_canonical_rigidity {h} (C : FinitePaletteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 4≤vs.length)
    (he : CoverCount.coverCount C.pal vs (fun _ _ => false) (fun v w a b => C.matchLabel v w a == b) =
      CoverCount.coverCount (antipodalFullCover h).pal vs (fun _ _ => false) (antipodalFullCover h).bad) :
    ∃ rel : Nat→Nat→Nat,
      (∀ v∈vs, ∀ a<2*h, rel v a ∈ C.pal) ∧
      (∀ v∈vs, ∀ a b, a<2*h → b<2*h → rel v a=rel v b → a=b) ∧
      (∀ v∈vs, ∀ b∈C.pal, ∃ a<2*h, rel v a=b) ∧
      (∀ v∈vs, ∀ w∈vs, v≠w → ∀ a<2*h,
        C.matchLabel v w (rel v a)=rel w (Antipodal.opposite a)) := by
  have Hmax : maximizer C.toConcrete vs := by
    unfold maximizer
    rw [← finite_cover_count_agrees C vs (fun _ _ => false)]
    exact he
  obtain ⟨op,R,Hop,HRmap,HRinj,HRonto,Hedge⟩ :=
    even_rigidity C.toConcrete vs hnd hh hn Hmax
  let P := C.pal.toFinset
  have HPcard : P.card=2*h := by
    unfold P
    rw [List.toFinset_card_of_nodup C.pal_nd,C.pal_len]
  have HP : ∀ a∈P, op a∈P ∧ op (op a)=a ∧ op a≠a := by
    intro a ha
    have Hpal : a∈C.toConcrete.pal := by simpa [P] using ha
    obtain ⟨Hm,Hi,Hf⟩ := Hop a Hpal
    exact ⟨by simpa [P] using Hm,Hi,Hf⟩
  obtain ⟨L,HLmap,HLinj,HLonto,HLedge⟩ := pairing_conjugacy h P op HPcard HP
  have HLpal : ∀ a<2*h, L a ∈ C.pal := by intro a ha; simpa [P] using HLmap a ha
  refine ⟨fun v a => R v (L a),?_,?_,?_,?_⟩
  · intro v hv a ha; exact HRmap v hv (L a) (HLpal a ha)
  · intro v hv a b ha hb H
    exact HLinj a b ha hb (HRinj v hv (L a) (HLpal a ha) (L b) (HLpal b hb) H)
  · intro v hv b hb
    obtain ⟨c,hc,Hc⟩ := HRonto v hv b hb
    obtain ⟨a,ha,Ha⟩ := HLonto c (by simpa [P] using hc)
    refine ⟨a,ha,?_⟩
    change R v (L a)=b
    rw [Ha,Hc]
  · intro v hv w hw hvw a ha
    have HP := Hedge v hv w hw hvw (L a) (HLpal a ha)
    rw [finite_extension_agrees C v w (R v (L a)) hvw (HRmap v hv (L a) (HLpal a ha))] at HP
    change C.matchLabel v w (R v (L a))=R w (L (Antipodal.opposite a))
    rw [HLedge a ha]
    exact HP

end DualDPRigidity
#print axioms DualDPRigidity.finite_palette_canonical_rigidity
