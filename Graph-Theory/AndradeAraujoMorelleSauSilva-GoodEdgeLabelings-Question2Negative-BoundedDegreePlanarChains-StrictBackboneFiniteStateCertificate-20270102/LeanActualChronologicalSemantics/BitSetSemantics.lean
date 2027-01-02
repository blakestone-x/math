import TokenRenaming
import RawAllLengths
namespace GelChain
open GelToken

def bitSet (p : Nat) : Set Nat := {j | p.testBit j=true}

def patternSet (s : State) : Set (Set Nat) :=
  {P | ∃ p∈s.patterns,p≠0 ∧ P=bitSet p}

theorem bitSet_nonempty (p : Nat) : (bitSet p).Nonempty ↔ p≠0 := by
  constructor
  · rintro ⟨j,hj⟩ hp
    subst p
    simp [bitSet] at hj
  · intro hp
    by_contra hn
    apply hp
    apply Nat.eq_of_testBit_eq
    intro j
    have h : p.testBit j≠true := fun hh=>hn ⟨j,hh⟩
    simp [Bool.eq_false_of_not_eq_true h]

theorem bitSet_lor (p q : Nat) : bitSet (p|||q)=bitSet p∪bitSet q := by
  ext j
  simp [bitSet]

theorem bitSet_singleton (a : Nat) : bitSet (1<<<a)={a} := by
  ext j
  simp only [bitSet,Set.mem_setOf_eq,singleton_mask,decide_eq_true_eq,Set.mem_singleton_iff]
  exact eq_comm

theorem bitSet_shift (p : Nat) : bitSet (p>>>5)={j | j+5∈bitSet p} := by
  ext j
  simp [bitSet,Nat.add_comm]

theorem bitSet_forget (p : Nat) : bitSet (forgetMask p)=bitSet p∩{j | 10≤j} := by
  ext j
  simp only [bitSet,Set.mem_setOf_eq,forgetMask_bit,Bool.and_eq_true,decide_eq_true_eq,Set.mem_inter_iff]
  exact and_comm

theorem bitSet_merge (p a b : Nat) :
    bitSet (if p.testBit a || p.testBit b then p||| (1<<<a)|||(1<<<b) else p)=
      mergePattern a b (bitSet p) := by
  classical
  by_cases h : a∈bitSet p ∨ b∈bitSet p
  · have hh : (p.testBit a || p.testBit b)=true := by simpa only [Bool.or_eq_true] using h
    rw [if_pos hh,bitSet_lor,bitSet_lor,bitSet_singleton,bitSet_singleton,mergePattern,if_pos h]
    ext j
    simp only [Set.mem_union,Set.mem_singleton_iff,Set.mem_insert_iff]
    tauto
  · have hh : ¬(p.testBit a || p.testBit b)=true := fun hh=>h (by simpa only [Bool.or_eq_true] using hh)
    rw [if_neg hh,mergePattern,if_neg h]

theorem patternSet_map (s : State) (f : Nat→Nat) (T : Set Nat→Set Nat) (A : Nat)
    (hT : ∀ p,bitSet (f p)=T (bitSet p)) (h0:f 0=0) :
    patternSet ⟨A,canonical (s.patterns.map f)⟩=
      {Q | Q.Nonempty ∧ ∃ P∈patternSet s,Q=T P} := by
  ext Q
  constructor
  · rintro ⟨p,hp,hp0,rfl⟩
    obtain ⟨q,hq,rfl⟩:=List.mem_map.mp (canonical_mem _ _ |>.mp hp).1
    refine ⟨(bitSet_nonempty _).mpr hp0,bitSet q,⟨q,hq,?_,rfl⟩,hT q⟩
    intro hq0
    exact hp0 (by simp [hq0,h0])
  · rintro ⟨hQ,P,⟨p,hp,hp0,rfl⟩,rfl⟩
    have hf0 : f p≠0 := by
      apply (bitSet_nonempty _).mp
      rwa [hT]
    exact ⟨f p,(canonical_mem _ _).mpr ⟨List.mem_map.mpr ⟨p,hp,rfl⟩,hf0⟩,hf0,(hT p).symm⟩

theorem introduce_bitSet (s : State) (a : Nat) :
    bitSet (introduce s a).active=insert a (bitSet s.active) := by
  unfold introduce
  split
  · rename_i h
    exact (Set.insert_eq_of_mem (show a∈bitSet s.active from h)).symm
  · change bitSet (s.active||| (1<<<a))=_
    rw [bitSet_lor,bitSet_singleton,Set.union_comm,Set.singleton_union]

theorem introduce_patternSet (s : State) (a : Nat) :
    patternSet (introduce s a)=(if s.active.testBit a then patternSet s else insert {a} (patternSet s)) := by
  unfold introduce
  split
  · rfl
  · ext P
    constructor
    · rintro ⟨p,hp,hp0,rfl⟩
      rcases List.mem_cons.mp (canonical_mem _ _ |>.mp hp).1 with rfl|hp
      · rw [bitSet_singleton]; exact Or.inl rfl
      · exact Or.inr ⟨p,hp,hp0,rfl⟩
    · rintro (rfl|⟨p,hp,hp0,rfl⟩)
      · have h1:(1<<<a)≠0 := (bitSet_nonempty _).mp (by rw [bitSet_singleton]; exact ⟨a,rfl⟩)
        exact ⟨1<<<a,(canonical_mem _ _).mpr ⟨List.mem_cons_self,h1⟩,h1,(bitSet_singleton a).symm⟩
      · exact ⟨p,(canonical_mem _ _).mpr ⟨List.mem_cons_of_mem _ hp,hp0⟩,hp0,rfl⟩

theorem represented_introduce (s : State) (es : List (Nat×Nat)) (A : Set Nat) (a : Nat)
    (hA : bitSet s.active=A) (hP : patternSet s=occupiedPatterns es A)
    (hf : a∈A ∨ ∀ e∈es,e.1≠a ∧ e.2≠a) :
    bitSet (introduce s a).active=insert a A ∧
      patternSet (introduce s a)=occupiedPatterns es (insert a A) := by
  refine ⟨by rw [introduce_bitSet,hA],?_⟩
  rw [introduce_patternSet,hP]
  by_cases ha:a∈A
  · have hh : s.active.testBit a=true := by change a∈bitSet s.active; rwa [hA]
    simp [hh,Set.insert_eq_of_mem ha]
  · have hh : s.active.testBit a=false := Bool.eq_false_of_not_eq_true (by
      intro he; apply ha; rw [← hA]; exact he)
    simp only [hh,Bool.false_eq_true,if_false]
    exact (introduce_fresh_patterns es A a ha (hf.resolve_left ha)).symm

theorem represented_collision (s : State) (es : List (Nat×Nat)) (A : Set Nat) (a b : Nat)
    (hP : patternSet s=occupiedPatterns es A) (ha:a∈A) (hb:b∈A) :
    (s.patterns.any (fun p=>p.testBit a && p.testBit b)=true)↔
      ¬Disjoint (tokens es a) (tokens es b) := by
  rw [occupied_collision,← occupiedPatterns_collision es A a b ha hb,← hP]
  constructor
  · rintro ⟨p,hp,ha',hb'⟩
    have hp0:p≠0 := by intro he; simp [he] at ha'
    exact ⟨bitSet p,⟨p,hp,hp0,rfl⟩,ha',hb'⟩
  · rintro ⟨P,⟨p,hp,hp0,rfl⟩,ha',hb'⟩
    exact ⟨p,hp,ha',hb'⟩

end GelChain

#print axioms GelChain.bitSet
#print axioms GelChain.patternSet
#print axioms GelChain.bitSet_nonempty
#print axioms GelChain.bitSet_lor
#print axioms GelChain.bitSet_singleton
#print axioms GelChain.bitSet_shift
#print axioms GelChain.bitSet_forget
#print axioms GelChain.bitSet_merge
#print axioms GelChain.patternSet_map
#print axioms GelChain.introduce_bitSet
#print axioms GelChain.introduce_patternSet
#print axioms GelChain.represented_introduce
#print axioms GelChain.represented_collision
