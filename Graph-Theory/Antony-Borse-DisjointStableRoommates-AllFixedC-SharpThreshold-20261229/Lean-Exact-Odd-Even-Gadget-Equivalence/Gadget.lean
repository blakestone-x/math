import Circuit
namespace Roommates
variable {I W : Type*} {R c s : ℕ}

-- Source directed incidences: flip exchanges endpoints of a simple source edge;
-- next is the cyclic incidence successor at one endpoint.
structure Source (I W : Type*) where
  src : I→W
  flip : I≃I
  next : I≃I
  flip_invol : ∀ i,flip (flip i)=i
  no_loop : ∀ i,src (flip i)≠src i
  next_same : ∀ i,src (next i)=src i
  next_ne : ∀ i,next i≠i
  simple : ∀ i j,src i=src j → src (flip i)=src (flip j) → i=j

theorem Source.prev_same (S : Source I W) (i : I) : S.src (S.next.symm i)=S.src i := by
  have h:=S.next_same (S.next.symm i)
  simpa using h.symm

theorem Source.prev_ne (S : Source I W) (i : I) : S.next.symm i≠i := by
  intro h
  have h':=congrArg S.next h
  simp at h'
  exact S.next_ne i h'.symm

def outerTop (S : Source I W) (s : ℕ) (v : I×ZMod R) (r : Fin c) : I×ZMod R :=
  (S.next (S.flip v.1),v.2+(s-1-r.val:ℕ))

def outerBottom (S : Source I W) (s : ℕ) (v : I×ZMod R) (r : Fin c) : I×ZMod R :=
  (S.flip (S.next.symm v.1),v.2-(s-1-r.rev.val:ℕ))

theorem outer_back_top (S : Source I W) (s : ℕ) (v : I×ZMod R) (r : Fin c) :
    outerBottom S s (outerTop S s v r) r.rev=v := by
  simp [outerTop,outerBottom,Fin.rev_rev,S.flip_invol]

theorem outer_back_bottom (S : Source I W) (s : ℕ) (v : I×ZMod R) (r : Fin c) :
    outerTop S s (outerBottom S s v r) r.rev=v := by
  simp [outerTop,outerBottom,S.flip_invol]

theorem outerTop_ne (S : Source I W) (s : ℕ) (v : I×ZMod R) (r : Fin c) :
    outerTop S s v r≠v := by
  intro h
  have h0:=congrArg Prod.fst h
  change S.next (S.flip v.1)=v.1 at h0
  have he:=S.next_same (S.flip v.1)
  rw [h0] at he
  exact S.no_loop v.1 he.symm

theorem outerBottom_ne (S : Source I W) (s : ℕ) (v : I×ZMod R) (r : Fin c) :
    outerBottom S s v r≠v := by
  intro h
  have h0:=congrArg Prod.fst h
  change S.flip (S.next.symm v.1)=v.1 at h0
  have he:=congrArg S.flip h0
  rw [S.flip_invol] at he
  have ht:=S.prev_same v.1
  rw [he] at ht
  exact S.no_loop v.1 ht

theorem outerTop_not_middle (S : Source I W) (s : ℕ) (v : I×ZMod R) (r : Fin c) (a : ZMod R) :
    outerTop S s v r≠(S.flip v.1,a) := by
  intro h
  exact S.next_ne _ (congrArg Prod.fst h)

theorem outerBottom_not_middle (S : Source I W) (s : ℕ) (v : I×ZMod R) (r : Fin c) (a : ZMod R) :
    outerBottom S s v r≠(S.flip v.1,a) := by
  intro h
  exact S.prev_ne _ (S.flip.injective (congrArg Prod.fst h))

theorem outer_separated (S : Source I W) (s : ℕ) (v : I×ZMod R) (r q : Fin c) :
    outerTop S s v r≠outerBottom S s v q := by
  intro h
  have he : S.next (S.flip v.1)=S.flip (S.next.symm v.1) := congrArg Prod.fst h
  have he1:=S.next_same (S.flip v.1)
  rw [he] at he1
  have he2:=S.prev_same v.1
  have hident:=S.simple (S.next.symm v.1) v.1 he2 he1
  exact S.prev_ne _ hident

theorem outerTop_inj (S : Source I W) (s : ℕ) (v : I×ZMod R) (r q : Fin c)
    (hsR : s<R) (hr : r.val<s) (hq : q.val<s)
    (h : outerTop S s v r=outerTop S s v q) : r=q := by
  have h2 : v.2+(s-1-r.val:ℕ)=v.2+(s-1-q.val:ℕ) := congrArg Prod.snd h
  have hc := add_left_cancel h2
  have hv:=congrArg ZMod.val hc
  rw [ZMod.val_natCast_of_lt (show s-1-r.val<R by omega),
    ZMod.val_natCast_of_lt (show s-1-q.val<R by omega)] at hv
  apply Fin.ext
  omega

theorem outerBottom_inj (S : Source I W) (s : ℕ) (v : I×ZMod R) (r q : Fin c)
    (hsR : s<R) (hr : r.rev.val<s) (hq : q.rev.val<s)
    (h : outerBottom S s v r=outerBottom S s v q) : r=q := by
  have h2 : v.2-(s-1-r.rev.val:ℕ)=v.2-(s-1-q.rev.val:ℕ) := congrArg Prod.snd h
  have hc := sub_right_inj.mp h2
  have hv:=congrArg ZMod.val hc
  rw [ZMod.val_natCast_of_lt (show s-1-r.rev.val<R by omega),
    ZMod.val_natCast_of_lt (show s-1-q.rev.val<R by omega)] at hv
  have he : r.rev=q.rev := Fin.ext (by omega)
  exact Fin.rev_injective he

def oddNbr (S : Source I W) (s : ℕ) (v : I×ZMod R) (r : Fin c) : I×ZMod R :=
  if r.val<s then outerTop S s v r else
  if r.rev.val<s then outerBottom S s v r else (S.flip v.1,v.2)

theorem odd_back (S : Source I W) (hcs : c=2*s+1) (v : I×ZMod R) (r : Fin c) :
    oddNbr S s (oddNbr S s v r) r.rev=v := by
  have hr:=r.isLt
  have hrev:=Fin.val_rev r
  by_cases ht : r.val<s
  · have hb : ¬r.rev.val<s := by omega
    simp only [oddNbr,if_pos ht,if_neg hb,Fin.rev_rev,outer_back_top]
  · by_cases hb : r.rev.val<s
    · simp only [oddNbr,if_neg ht,if_pos hb,Fin.rev_rev,outer_back_bottom]
    · simp only [oddNbr,if_neg ht,if_neg hb,Fin.rev_rev,S.flip_invol]

theorem odd_ne (S : Source I W) (v : I×ZMod R) (r : Fin c) : oddNbr S s v r≠v := by
  unfold oddNbr
  split_ifs
  · exact outerTop_ne S s v r
  · exact outerBottom_ne S s v r
  · intro h; exact S.no_loop v.1 (congrArg S.src (congrArg Prod.fst h))

theorem odd_inj (S : Source I W) (hcs : c=2*s+1) (hR : s<R) (v : I×ZMod R) :
    Function.Injective (oddNbr (c:=c) S s v) := by
  intro r q he
  have hr:=r.isLt
  have hq:=q.isLt
  have hr' := Fin.val_rev r
  have hq' := Fin.val_rev q
  unfold oddNbr at he
  split_ifs at he with ht hb hqt hqb
  all_goals first
    | exact outerTop_inj S s v r q hR (by assumption) (by assumption) he
    | exact outerBottom_inj S s v r q hR (by assumption) (by assumption) he
    | exact (outer_separated S s v r q he).elim
    | exact (outer_separated S s v q r he.symm).elim
    | exact (outerTop_not_middle S s v r _ he).elim
    | exact (outerTop_not_middle S s v q _ he.symm).elim
    | exact (outerBottom_not_middle S s v r _ he).elim
    | exact (outerBottom_not_middle S s v q _ he.symm).elim
    | apply Fin.ext; omega

def oddInstance (S : Source I W) (hcs : c=2*s+1) (_hs0 : 0<s) (hR : s<R) :
    Instance (I×ZMod R) c where
  nbr := oddNbr S s
  back := odd_back S hcs
  simple := odd_ne S
  distinct := odd_inj S hcs hR
  incomingTop := by
    intro v
    let r : Fin c:=⟨0,by omega⟩
    refine ⟨oddNbr S s v r.rev,r,rfl,?_⟩
    have he:=odd_back S hcs v r.rev
    rwa [Fin.rev_rev] at he

end Roommates
#print axioms Roommates.Source
#print axioms Roommates.Source.prev_same
#print axioms Roommates.Source.prev_ne
#print axioms Roommates.outerTop
#print axioms Roommates.outerBottom
#print axioms Roommates.outer_back_top
#print axioms Roommates.outer_back_bottom
#print axioms Roommates.outerTop_ne
#print axioms Roommates.outerBottom_ne
#print axioms Roommates.outerTop_not_middle
#print axioms Roommates.outerBottom_not_middle
#print axioms Roommates.outer_separated
#print axioms Roommates.outerTop_inj
#print axioms Roommates.outerBottom_inj
#print axioms Roommates.oddNbr
#print axioms Roommates.odd_back
#print axioms Roommates.odd_ne
#print axioms Roommates.odd_inj
#print axioms Roommates.oddInstance
