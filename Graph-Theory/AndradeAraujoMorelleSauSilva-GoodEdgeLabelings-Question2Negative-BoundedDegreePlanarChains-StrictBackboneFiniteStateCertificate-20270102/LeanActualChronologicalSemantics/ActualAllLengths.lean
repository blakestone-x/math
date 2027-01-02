import EncodedShiftForget
namespace GelChain
open GelToken

abbrev SlotBounds (e : Nat×Nat) : Prop := 5≤e.1 ∧ e.1<45 ∧ 5≤e.2 ∧ e.2<45 ∧ e.1≠e.2

theorem row_slot_bounds (r : Row) (hr:r∈rows) : SlotBounds (rowSlots r) := by
  simp only [rows,List.mem_cons,List.not_mem_nil,or_false] at hr
  rcases hr with h|h|h|h|h|h|h|h|h <;> subst r <;> decide

theorem schedule_slot_bounds (M : Nat) (t : Int) (e : Nat×Nat) (he:e∈schedule M t) :
    SlotBounds e := by
  obtain ⟨r,hr,rfl⟩:=List.mem_map.mp he
  exact row_slot_bounds r (List.mem_filter.mp hr).1

def LiveBound (k low : Nat) (A : Set Nat) : Prop :=
  ∀ v∈A,k+low≤v ∧ v<k+45

def SeenBound (cutoff : Nat) (es : List (Nat×Nat)) (A : Set Nat) : Prop :=
  ∀ e∈es,(e.1∈A ∨ e.1<cutoff) ∧ (e.2∈A ∨ e.2<cutoff)

def absEvent (k : Nat) (e : Nat×Nat) : Nat×Nat := (k+e.1,k+e.2)

def advanceHistory (k : Nat) : List (Nat×Nat)→List (Nat×Nat)→List (Nat×Nat)
  | es,[]=>es
  | es,e::rest=>advanceHistory k (absEvent k e::es) rest

theorem seen_or_fresh (k : Nat) (es : List (Nat×Nat)) (A : Set Nat)
    (hseen : SeenBound (k+5) es A) (a : Nat) (ha:5≤a) :
    k+a∈A ∨ ∀ e∈es,e.1≠k+a ∧ e.2≠k+a := by
  by_cases h:k+a∈A
  · exact Or.inl h
  · right
    intro e he
    obtain ⟨h1,h2⟩:=hseen e he
    constructor
    · intro heq; rcases h1 with hh|hh
      · exact h (heq ▸ hh)
      · omega
    · intro heq; rcases h2 with hh|hh
      · exact h (heq ▸ hh)
      · omega

theorem process_actual (k : Nat) (events es : List (Nat×Nat)) (s s' : State) (A : Set Nat)
    (hslot : ∀ e∈events,SlotBounds e) (hrep : EncodedRep k s es A)
    (hA : LiveBound k 5 A) (hseen : SeenBound (k+5) es A) (hno:noCollision es)
    (h : process events s=some s') :
    ∃ B, EncodedRep k s' (advanceHistory k es events) B ∧
      LiveBound k 5 B ∧ SeenBound (k+5) (advanceHistory k es events) B ∧ noCollision (advanceHistory k es events) := by
  induction events generalizing s es A with
  | nil=>
      have he:s=s' := Option.some.inj h
      subst s
      exact ⟨A,hrep,hA,hseen,hno⟩
  | cons e events ih=>
      obtain ⟨ha,ha',hb,hb',hab⟩:=hslot e (by simp)
      cases he : edgeStep s e with
      | none=>simp [process,he] at h
      | some s1=>
          have hh:=represented_encoded_step k s s1 es A e.1 e.2 ha' hb' hab hrep
            (seen_or_fresh k es A hseen e.1 ha) (seen_or_fresh k es A hseen e.2 hb) hno he
          let B := insert (k+e.2) (insert (k+e.1) A)
          have hB : LiveBound k 5 B := by
            intro v hv
            rcases hv with rfl|rfl|hv
            · omega
            · omega
            · exact hA v hv
          have hseenB : SeenBound (k+5) (absEvent k e::es) B := by
            intro e' he'
            rcases List.mem_cons.mp he' with rfl|he'
            · exact ⟨Or.inl (Or.inr (Or.inl rfl)),Or.inl (Or.inl rfl)⟩
            · obtain ⟨h1,h2⟩:=hseen e' he'
              exact ⟨h1.imp (fun hh=>Or.inr (Or.inr hh)) id,h2.imp (fun hh=>Or.inr (Or.inr hh)) id⟩
          exact ih (absEvent k e::es) s1 B (fun e he=>hslot e (by simp [he]))
            hh.2 hB hseenB hh.1 (by simpa [process,he] using h)

theorem bucket_actual (k : Nat) (events es : List (Nat×Nat)) (s s' : State) (A : Set Nat)
    (hslot : ∀ e∈events,SlotBounds e) (hrep : EncodedRep k s es A)
    (hA : LiveBound k 10 A) (hseen : SeenBound (k+10) es A) (hno:noCollision es)
    (h : bucket events s=some s') :
    ∃ B, EncodedRep (k+5) s' (advanceHistory (k+5) es events) B ∧
      LiveBound (k+5) 10 B ∧ SeenBound (k+5+10) (advanceHistory (k+5) es events) B ∧
        noCollision (advanceHistory (k+5) es events) := by
  have hs:=represented_encoded_shift k s es A hrep hA
  have hA' : LiveBound (k+5) 5 A := by
    intro v hv
    obtain ⟨hl,hu⟩:=hA v hv
    omega
  have hseen' : SeenBound (k+5+5) es A := by simpa [Nat.add_assoc] using hseen
  cases he:process events (shift s) with
  | none=>simp [bucket,he] at h
  | some s1=>
      have hss : forget s1=s' := by simpa [bucket,he] using h
      subst s'
      obtain ⟨B,hB,hBl,hBs,hBn⟩:=process_actual (k+5) events es (shift s) s1 A
        hslot hs hA' hseen' hno he
      let C := B∩{v | k+5+10≤v}
      refine ⟨C,represented_encoded_forget (k+5) s1 _ B hB (fun v hv=> by
        obtain ⟨hl,hu⟩:=hBl v hv; exact ⟨by omega,hu⟩),?_,?_,hBn⟩
      · intro v hv
        exact ⟨hv.2,(hBl v hv.1).2⟩
      · intro e he'
        obtain ⟨h1,h2⟩:=hBs e he'
        constructor
        · rcases h1 with h1|h1
          · by_cases hh:e.1<k+5+10
            · exact Or.inr hh
            · exact Or.inl ⟨h1,by change k+5+10≤e.1; omega⟩
          · exact Or.inr (by omega)
        · rcases h2 with h2|h2
          · by_cases hh:e.2<k+5+10
            · exact Or.inr hh
            · exact Or.inl ⟨h2,by change k+5+10≤e.2; omega⟩
          · exact Or.inr (by omega)

def absoluteHistory (M : Nat) (t : Int) (k : Nat) : Nat→List (Nat×Nat)→List (Nat×Nat)
  | 0,es=>es
  | n+1,es=>absoluteHistory M (t+1) (k+5) n (advanceHistory (k+5) es (schedule M t))

theorem runFrom_actual (M : Nat) (t : Int) (k n : Nat) (es : List (Nat×Nat))
    (s s' : State) (A : Set Nat) (hrep : EncodedRep k s es A)
    (hA : LiveBound k 10 A) (hseen : SeenBound (k+10) es A) (hno:noCollision es)
    (h : runFrom M t n s=some s') :
    ∃ B, EncodedRep (k+5*n) s' (absoluteHistory M t k n es) B ∧
      LiveBound (k+5*n) 10 B ∧ SeenBound (k+5*n+10) (absoluteHistory M t k n es) B ∧
        noCollision (absoluteHistory M t k n es) := by
  induction n generalizing t k es s A with
  | zero=>
      have he:s=s' := Option.some.inj h
      subst s
      simpa [absoluteHistory] using ⟨A,hrep,hA,hseen,hno⟩
  | succ n ih=>
      cases he:bucket (schedule M t) s with
      | none=>simp [runFrom,he] at h
      | some s1=>
          obtain ⟨B,hB,hBl,hBs,hBn⟩:=bucket_actual k (schedule M t) es s s1 A
            (schedule_slot_bounds M t) hrep hA hseen hno he
          have hh:=ih (t+1) (k+5) _ s1 B hB hBl hBs hBn (by simpa [runFrom,he] using h)
          simpa [absoluteHistory,show k+5*n.succ=k+5+5*n by omega] using hh

theorem absolute_all_length_noCollision (M : Nat) (hM:0<M) :
    noCollision (absoluteHistory M (-2) 0 (M+6) []) := by
  have h := complete_good M hM
  obtain ⟨s',hs⟩:=Option.isSome_iff_exists.mp h
  have hrep : EncodedRep 0 initial [] ∅ := by
    constructor
    · ext j; simp [bitSet,initial]
    · ext P; simp [patternSet,initial,occupiedPatterns,tokenPattern]
  obtain ⟨B,_,_,_,hn⟩:=runFrom_actual M (-2) 0 (M+6) [] initial s' ∅ hrep
    (by simp [LiveBound]) (by simp [SeenBound]) trivial hs
  exact hn

end GelChain

#print axioms GelChain.SlotBounds
#print axioms GelChain.row_slot_bounds
#print axioms GelChain.schedule_slot_bounds
#print axioms GelChain.LiveBound
#print axioms GelChain.SeenBound
#print axioms GelChain.absEvent
#print axioms GelChain.advanceHistory
#print axioms GelChain.seen_or_fresh
#print axioms GelChain.process_actual
#print axioms GelChain.bucket_actual
#print axioms GelChain.absoluteHistory
#print axioms GelChain.runFrom_actual
#print axioms GelChain.absolute_all_length_noCollision
