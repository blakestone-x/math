import Selected
namespace Roommates
variable {I W : Type*} {R c s : ℕ}

def labelColor (A : Finset (Fin 2)) : Fin 3 :=
  if 0∈A then 0 else if 1∈A then 1 else 2

theorem labelColor_adjacent (A B : Finset (Fin 2)) (hdis : Disjoint A B)
    (hne : ¬(A=∅ ∧ B=∅)) : labelColor A≠labelColor B := by
  intro he
  have hd:=Finset.disjoint_left.mp hdis
  by_cases ha0 : 0∈A
  · by_cases hb0 : 0∈B
    · exact hd ha0 hb0
    · by_cases hb1 : 1∈B
      · simp [labelColor,ha0,hb0,hb1] at he
      · simp [labelColor,ha0,hb0,hb1] at he
  · by_cases ha1 : 1∈A
    · by_cases hb0 : 0∈B
      · simp [labelColor,ha0,ha1,hb0] at he
      · by_cases hb1 : 1∈B
        · exact hd ha1 hb1
        · simp [labelColor,ha0,ha1,hb0,hb1] at he
    · by_cases hb0 : 0∈B
      · simp [labelColor,ha0,ha1,hb0] at he
      · by_cases hb1 : 1∈B
        · simp [labelColor,ha0,ha1,hb0,hb1] at he
        · apply hne
          constructor <;> apply Finset.eq_empty_iff_forall_notMem.mpr <;> intro j
          · rcases (show j=0∨j=1 by omega) with rfl|rfl <;> assumption
          · rcases (show j=0∨j=1 by omega) with rfl|rfl <;> assumption

def IncidenceThreeColor (S : Source I W) (f : W→Fin 3) : Prop :=
  ∀ i,f (S.src i)≠f (S.src (S.flip i))

theorem odd_pair_three_color [Fintype I] [NeZero R] (S : Source I W) (hcs : c=2*s+1)
    (hs0 : 0<s) (hR : s<R) (rep : W→I)
    (htrans : ∀ i,∃ n,(S.next : I→I)^[n] i=rep (S.src i)) :
    (∃ m,SelectedPair (oddInstance (R:=R) S hcs hs0 hR) m) →
      ∃ f,IncidenceThreeColor S f := by
  rintro ⟨m,hm⟩
  let G:=oddInstance (R:=R) S hcs hs0 hR
  obtain ⟨p,hp⟩:=selected_ranks m hm
  let B : I→ZMod R→Finset (Fin 2):=fun i a=>labelBottom p s (i,a)
  have hmid : ∀ i a,B i a=labelTop p s (S.flip i,a) := by
    intro i a
    have he:=selected_middle_transfer p hp (S.flip i,a) (⟨s,by omega⟩:Fin c)
    change labelTop p s (S.flip i,a)=labelBottom p s (G.nbr (S.flip i,a) ⟨s,by omega⟩) at he
    rw [odd_connector_middle S hcs hs0 hR,S.flip_invol] at he
    exact he.symm
  have hout : ∀ i a,labelTop p s (S.flip i,a)=B (S.next i) a := by
    intro i a
    have he:=selected_outer_transfer p hp (S.flip i,a) (⟨s-1,by omega⟩:Fin c)
    have hr : s-1+1=s := by omega
    change labelTop p (s-1+1) (S.flip i,a)=labelBottom p (s-1+1) (G.nbr (S.flip i,a) ⟨s-1,by omega⟩) at he
    rw [odd_connector_outer S hcs hs0 hR,hr] at he
    exact he
  have hstep : ∀ i a,B i a=B (S.next i) a := fun i a=>(hmid i a).trans (hout i a)
  have hi : ∀ n i a,B i a=B ((S.next : I→I)^[n] i) a := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => intro i a; rw [hstep i a,ih (S.next i),Function.iterate_succ_apply]
  let A : W→Finset (Fin 2):=fun w=>B (rep w) 0
  have hA : ∀ i,B i 0=A (S.src i) := by
    intro i
    obtain ⟨n,hn⟩:=htrans i
    have he:=hi n i 0
    rwa [hn] at he
  refine ⟨fun w=>labelColor (A w),?_⟩
  intro i
  have he:=hmid (S.flip i) 0
  rw [S.flip_invol] at he
  apply labelColor_adjacent
  · rw [←hA i,←hA (S.flip i),he]
    exact (label_disjoint p (by omega) (i,0)).symm
  · rw [←hA i,←hA (S.flip i),he]
    intro h
    exact label_nonempty p hp hcs (i,0) h.symm

theorem odd_middle_feasible (S : Source I W) (hcs : c=2*s+1) (hs0 : 0<s) (hR : s<R) :
    ∃ m,Stable (oddInstance (R:=R) S hcs hs0 hR) m := by
  let G:=oddInstance (R:=R) S hcs hs0 hR
  let r0 : Fin c:=⟨s,by omega⟩
  have hrev : r0.rev=r0 := by
    apply Fin.ext
    rw [Fin.val_rev]
    change c-(s+1)=s
    omega
  refine ⟨fun _=>some r0,⟨?_,?_⟩⟩
  · intro v r he
    have hr:=Option.some.inj he
    rw [←hr,hrev]
  · intro v r hb
    have hv : r<r0 := by simpa [Prefers] using hb.1
    have hu : r.rev<r0 := by simpa [Prefers] using hb.2
    rw [←hrev,Fin.rev_lt_rev] at hu
    exact (not_lt_of_ge (le_of_lt hv)) hu

def GraphThreeColor {W : Type*} (H : SimpleGraph W) (f : W→Fin 3) : Prop :=
    ∀ v w,H.Adj v w→f v≠f w

def CycleHom {W : Type*} (H : SimpleGraph W) (s : ℕ) (f : W→ZMod (2*s+1)) : Prop :=
    ∀ v w,H.Adj v w→ f w=f v+1 ∨ f v=f w+1

theorem cycle_to_kneser {W : Type*} (H : SimpleGraph W) (f : W→ZMod (2*s+1))
    (hf : CycleHom H s f) (hcs : c=2*s+1) :
    ∃ A,GraphKneserColoring H c s A := by
  let A : W→Finset (Fin c):=fun v=>kneserInterval (c:=c) (s:=s) (by omega) (f v*(s:ZMod (2*s+1)))
  refine ⟨A,⟨fun v=>kneserInterval_card (c:=c) (s:=s) _ _,?_⟩⟩
  intro v w he
  rcases hf v w he with h|h
  · change Disjoint (kneserInterval (c:=c) (s:=s) _ (f v*(s:ZMod (2*s+1)))) (kneserInterval (c:=c) (s:=s) _ (f w*(s:ZMod (2*s+1))))
    rw [h,add_mul,one_mul]
    exact kneserInterval_disjoint _ _
  · change Disjoint (kneserInterval (c:=c) (s:=s) _ (f v*(s:ZMod (2*s+1)))) (kneserInterval (c:=c) (s:=s) _ (f w*(s:ZMod (2*s+1))))
    rw [h,add_mul,one_mul]
    exact (kneserInterval_disjoint _ _).symm

-- Exact mathematical promise gap: feasible on every constructed graph;
-- full d-family for an odd-cycle coloring; no selected pair without a 3-coloring.
theorem arbitrary_promise_gap {W : Type*} [Fintype W] [DecidableEq W] (H : SimpleGraph W) [DecidableRel H.Adj]
    [NeZero R] (hcs : c=2*s+1) (hs0 : 0<s) (hR : s<R) :
    let S:=sourceFromGraph (augment H) (augment_min_degree H)
    let G:=oddInstance (R:=R) S hcs hs0 hR
    (∃ m,Stable G m) ∧
    ((∃ f,CycleHom H s f)→∃ m,DisjointFamily G m) ∧
    ((¬∃ f,GraphThreeColor H f)→¬∃ m,SelectedPair G m) := by
  dsimp only
  refine ⟨odd_middle_feasible _ hcs hs0 hR,⟨?_,?_⟩⟩
  · rintro ⟨f,hf⟩
    exact (arbitrary_graph_odd H hcs hs0 hR).2 (cycle_to_kneser H f hf hcs)
  · intro hn hp
    obtain ⟨f,hf⟩:=odd_pair_three_color (sourceFromGraph (augment H) (augment_min_degree H)) hcs hs0 hR
      (graphRep (augment H) (augment_min_degree H)) (graphNext_trans (augment H) (augment_min_degree H)) hp
    apply hn
    refine ⟨fun w=>f (Sum.inl w),?_⟩
    intro v w he
    exact hf ⟨Sum.inl v,⟨Sum.inl w,he⟩⟩

end Roommates
#print axioms Roommates.labelColor
#print axioms Roommates.labelColor_adjacent
#print axioms Roommates.IncidenceThreeColor
#print axioms Roommates.odd_pair_three_color
#print axioms Roommates.odd_middle_feasible
#print axioms Roommates.GraphThreeColor
#print axioms Roommates.CycleHom
#print axioms Roommates.cycle_to_kneser
#print axioms Roommates.arbitrary_promise_gap
