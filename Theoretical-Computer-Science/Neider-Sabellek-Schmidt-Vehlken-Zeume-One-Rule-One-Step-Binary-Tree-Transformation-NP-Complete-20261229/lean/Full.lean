import Mathlib.Tactic
open scoped BigOperators
namespace BinaryAnchorFormal
inductive AnchorClass (m : ℕ) where
  | spine : Fin (4*m) → AnchorClass m
  | marker : Fin m → AnchorClass m
  | pairTF : Fin m → AnchorClass m
  | output : Fin m → AnchorClass m
  | terminal : AnchorClass m
  deriving DecidableEq, Fintype
abbrev Addr (m : ℕ) := Fin (4*m) ⊕ (Fin m ⊕ (Fin m ⊕ Unit))
def anchorAddr {m : ℕ} (hm : 0<m) : AnchorClass m→Addr m×Bool
  | .spine i => (.inl i,false)
  | .marker i => if i.val=0 then (.inl ⟨0,by omega⟩,true) else (.inr (.inl i),false)
  | .pairTF i => (.inr (.inr (.inl i)),false)
  | .output i => (.inr (.inr (.inl i)),true)
  | .terminal => (.inr (.inr (.inr ())),false)
theorem anchorAddr_injective {m : ℕ} (hm : 0<m) : Function.Injective (anchorAddr hm) := by
  intro x y h
  cases x <;> cases y <;> simp [anchorAddr] at h ⊢
  all_goals
    first
    | assumption
    | contradiction
    | (split at h <;> simp_all)
    | (split at h <;> split at h <;> simp_all; apply Fin.ext; omega)
theorem addr_card (m : ℕ) : Fintype.card (Addr m)=6*m+1 := by
  simp [Addr]
  omega
def signature {L : ℕ} (b : Fin L→Bool) (flip : Bool) : Option (Option (Fin L))→Bool
  | none => flip
  | some none => !flip
  | some (some i) => if flip then !(b i) else b i
theorem signature_nonconstant {L : ℕ} (b : Fin L→Bool) (flip : Bool) :
    (∃ i,signature b flip i=true) ∧ (∃ i,signature b flip i=false) := by
  cases flip
  · exact ⟨⟨some none,rfl⟩,⟨none,rfl⟩⟩
  · exact ⟨⟨none,rfl⟩,⟨some none,rfl⟩⟩
theorem signature_complement {L : ℕ} (b : Fin L→Bool) (s : Option (Option (Fin L))) :
    signature b true s= !(signature b false s) := by
  rcases s with _|(_|i) <;> rfl
theorem signature_injective {L : ℕ} :
    Function.Injective (fun b : (Fin L→Bool)×Bool => signature b.1 b.2) := by
  intro a b h
  have hf : a.2=b.2 := congrFun h none
  apply Prod.ext _ hf
  funext i
  have hh := congrFun h (some (some i))
  simp only [signature,hf] at hh
  cases hb:b.2 <;> simpa [hb] using hh
def addrIndex {m : ℕ} : Addr m→ℕ
  | .inl i => i.val
  | .inr (.inl i) => 4*m+i.val
  | .inr (.inr (.inl i)) => 5*m+i.val
  | .inr (.inr (.inr _)) => 6*m
theorem addrIndex_lt {m : ℕ} (a : Addr m) : addrIndex a < 6*m+1 := by
  rcases a with i|(i|(i|u)) <;> simp [addrIndex] <;> omega
theorem addrIndex_injective {m : ℕ} : Function.Injective (@addrIndex m) := by
  intro a b h
  rcases a with i|(i|(i|u)) <;> rcases b with j|(j|(j|v)) <;> simp [addrIndex] at h ⊢
  all_goals first | (apply Fin.ext; omega) | omega
def addressBits {m L : ℕ} (h : 6*m+1≤2^L) : Addr m ↪ (Fin L→Bool) where
  toFun a i := (addrIndex a).testBit i.val
  inj' := by
    intro a b he
    apply addrIndex_injective
    apply Nat.eq_of_testBit_eq
    intro i
    by_cases hi:i<L
    · exact congrFun he ⟨i,hi⟩
    · have hpow := Nat.pow_le_pow_right (by decide : 0<2) (show L ≤ i by omega)
      rw [Nat.testBit_lt_two_pow ((addrIndex_lt a).trans_le (h.trans hpow)),
        Nat.testBit_lt_two_pow ((addrIndex_lt b).trans_le (h.trans hpow))]
def anchorSig {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (a : AnchorClass m) :
    Option (Option (Fin L))→Bool :=
  signature (addressBits h (anchorAddr hm a).1) (anchorAddr hm a).2
theorem anchorSig_injective {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) :
    Function.Injective (anchorSig hm h) := by
  intro a b he
  have he' : (addressBits h (anchorAddr hm a).1, (anchorAddr hm a).2) =
      (addressBits h (anchorAddr hm b).1, (anchorAddr hm b).2) := by
    apply signature_injective
    exact he
  apply anchorAddr_injective hm
  apply Prod.ext
  · apply (addressBits h).injective
    exact congrArg Prod.fst he'
  · exact congrArg (fun p : (Fin L→Bool)×Bool => p.2) he'
theorem each_nonconstant {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (a : AnchorClass m) :
    (∃ i,anchorSig hm h a i=true) ∧ (∃ i,anchorSig hm h a i=false) :=
  signature_nonconstant _ _
theorem output_complement {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (i : Fin m)
    (s : Option (Option (Fin L))) :
    anchorSig hm h (.output i) s= !(anchorSig hm h (.pairTF i) s) :=
  signature_complement _ _
theorem marker_complement {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L)
    (s : Option (Option (Fin L))) :
    anchorSig hm h (.marker ⟨0,hm⟩) s= !(anchorSig hm h (.spine ⟨0,by omega⟩) s) := by
  simpa [anchorSig,anchorAddr] using (signature_complement (addressBits h (.inl ⟨0,by omega⟩)) s)
inductive Position (m : ℕ) where
  | spine : Fin (4*m) → Position m
  | marker : Fin m → Position m
  | tLeaf : Fin m → Position m
  | fLeaf : Fin m → Position m
  | output : Fin m → Position m
  | terminal : Position m
  deriving DecidableEq,Fintype
def sourceClass {m : ℕ} : Position m→AnchorClass m
  | .spine i => .spine i
  | .marker i => .marker i
  | .tLeaf i => .pairTF i
  | .fLeaf i => .pairTF i
  | .output i => .output i
  | .terminal => .terminal
def targetClass {m : ℕ} (hm : 0<m) : Position m→AnchorClass m
  | .spine i => if i.val=0 then .marker ⟨0,hm⟩ else .spine i
  | .output i => .pairTF i
  | p => sourceClass p
def sourceLabel {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (p : Position m) :
    Option (Option (Fin L))→Bool := anchorSig hm h (sourceClass p)
def targetLabel {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (p : Position m) :
    Option (Option (Fin L))→Bool := anchorSig hm h (targetClass hm p)
theorem source_target_match {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (p q : Position m) :
    (∀ i,targetLabel hm h p i=sourceLabel hm h q i) ↔ targetClass hm p=sourceClass q := by
  constructor
  · intro he
    apply anchorSig_injective hm h
    exact funext he
  · intro he i
    exact congrFun (congrArg (anchorSig hm h) he) i
theorem anchor_root_origin {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (q : Position m)
    (he : ∀ i,targetLabel hm h (.spine ⟨0,by omega⟩) i=sourceLabel hm h q i) :
    q=.marker ⟨0,hm⟩ := by
  have hh := (source_target_match hm h (.spine ⟨0,by omega⟩) q).mp he
  cases q <;> simp [targetClass,sourceClass] at hh ⊢; exact hh.symm
theorem anchor_output_origin {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (j : Fin m) (q : Position m)
    (he : ∀ i,targetLabel hm h (.output j) i=sourceLabel hm h q i) :
    q=.tLeaf j ∨ q=.fLeaf j := by
  have hh := (source_target_match hm h (.output j) q).mp he
  cases q <;> simp [targetClass,sourceClass] at hh ⊢ <;> omega
theorem unchanged_spine_origin {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (j : Fin (4*m))
    (hj : j.val≠0) (q : Position m)
    (he : ∀ i,targetLabel hm h (.spine j) i=sourceLabel hm h q i) :
    q=.spine j := by
  have hh := (source_target_match hm h (.spine j) q).mp he
  cases q <;> simp [targetClass,sourceClass,hj] at hh ⊢; exact hh.symm
theorem target_no_literal {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (p : Position m) (b : Bool) :
    ¬ ∀ i,targetLabel hm h p i=b := by
  obtain ⟨⟨i,hi⟩,⟨j,hj⟩⟩ := each_nonconstant hm h (targetClass hm p)
  intro hh
  have h1 := hh i
  have h2 := hh j
  change anchorSig hm h (targetClass hm p) i=b at h1
  change anchorSig hm h (targetClass hm p) j=b at h2
  rw [hi] at h1
  rw [hj] at h2
  cases b <;> simp_all
theorem source_no_literal {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (p : Position m) (b : Bool) :
    ¬ ∀ i,sourceLabel hm h p i=b := by
  obtain ⟨⟨i,hi⟩,⟨j,hj⟩⟩ := each_nonconstant hm h (sourceClass p)
  intro hh
  have h1 := hh i
  have h2 := hh j
  change anchorSig hm h (sourceClass p) i=b at h1
  change anchorSig hm h (sourceClass p) j=b at h2
  rw [hi] at h1
  rw [hj] at h2
  cases b <;> simp_all
theorem output_changes {m L : ℕ} (hm : 0<m) (h : 6*m+1≤2^L) (j : Fin m)
    (i : Option (Option (Fin L))) :
    targetLabel hm h (.output j) i≠sourceLabel hm h (.output j) i := by
  change anchorSig hm h (.pairTF j) i≠anchorSig hm h (.output j) i
  rw [output_complement]
  cases anchorSig hm h (.pairTF j) i <;> decide
def aligned (m : ℕ) (C : Finset ℕ) (p : ℕ) : Prop :=
  p%4=0 ∧ p/4<m ∧ m-p/4∈C
def clauseSpine (m : ℕ) (C : Finset ℕ) (left : ℕ→Bool) (p : ℕ) : Bool :=
  if p%4=0 then if p/4<m ∧ m-p/4∈C then false else true else !(left p)
theorem guard_exact (m : ℕ) (C : Finset ℕ) (left : ℕ→Bool)
    (hm : ∀ p,p%4=0→left p=false) (p : ℕ) :
    clauseSpine m C left p=left p ↔ aligned m C p := by
  by_cases hp:p%4=0
  · simp [clauseSpine,aligned,hp,hm p hp]
  · simp [clauseSpine,aligned,hp]
theorem marker_alignment (m : ℕ) (C : Finset ℕ) (p : ℕ) (h : aligned m C p) :
    ∃ g i : ℕ, g<m ∧ 1 ≤ i ∧ i ≤ m ∧ i∈C ∧ p=4*g ∧ g+i=m := by
  obtain ⟨hp,hg,hi⟩ := h
  refine ⟨p/4,m-p/4,hg,?_,?_,hi,?_,?_⟩ <;> omega
def selectedLabel (truth : ℕ→Bool) (i : ℕ) : Bool := !(truth i)
theorem clause_alignment_iff (m : ℕ) (C : Finset ℕ)
    (hC : ∀ i∈C,1 ≤ i ∧ i ≤ m) (truth : ℕ→Bool) (target : Bool) :
    (∃ p,aligned m C p ∧ selectedLabel truth (m-p/4)=target) ↔
      ∃ i∈C,truth i= !target := by
  constructor
  · rintro ⟨p,hp,he⟩
    refine ⟨m-p/4,hp.2.2,?_⟩
    simp only [selectedLabel] at he
    cases h:truth (m-p/4) <;> simp_all
  · rintro ⟨i,hi,he⟩
    have h := hC i hi
    refine ⟨4*(m-i),⟨by omega,by omega,?_⟩,?_⟩
    · have hh : m-4*(m-i)/4=i := by omega
      rwa [hh]
    · have hh : m-4*(m-i)/4=i := by omega
      rw [hh,selectedLabel,he,Bool.not_not]
theorem NAE_encoding (m : ℕ) (C : Finset ℕ)
    (hC : ∀ i∈C,1 ≤ i ∧ i ≤ m) (truth : ℕ→Bool) :
    ((∃ p,aligned m C p ∧ selectedLabel truth (m-p/4)=false) ∧
      (∃ p,aligned m C p ∧ selectedLabel truth (m-p/4)=true)) ↔
      (∃ i∈C,truth i=true) ∧ (∃ i∈C,truth i=false) := by
  rw [clause_alignment_iff m C hC truth false,clause_alignment_iff m C hC truth true]
  rfl
#print axioms anchorAddr_injective
#print axioms addr_card
#print axioms signature_injective
#print axioms anchorSig_injective
#print axioms each_nonconstant
#print axioms output_complement
#print axioms marker_complement
#print axioms addrIndex_injective
#print axioms source_target_match
#print axioms anchor_root_origin
#print axioms anchor_output_origin
#print axioms unchanged_spine_origin
#print axioms target_no_literal
#print axioms source_no_literal
#print axioms output_changes
#print axioms guard_exact
#print axioms marker_alignment
#print axioms clause_alignment_iff
#print axioms NAE_encoding
end BinaryAnchorFormal
