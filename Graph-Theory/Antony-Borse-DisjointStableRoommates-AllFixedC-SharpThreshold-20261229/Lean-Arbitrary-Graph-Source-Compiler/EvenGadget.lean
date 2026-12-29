import Gadget
namespace Roommates
variable {I W : Type*} {R c s : ℕ}

def evenMidOut (S : Source I W) (head : I→ℕ) (v : I×ZMod R) : I×ZMod R :=
  (S.flip v.1,v.2+(head (S.flip v.1):ZMod R))

def evenMidIn (S : Source I W) (head : I→ℕ) (v : I×ZMod R) : I×ZMod R :=
  (S.flip v.1,v.2-(head v.1:ZMod R))

theorem evenMid_back_one (S : Source I W) (head : I→ℕ) (v : I×ZMod R) :
    evenMidIn S head (evenMidOut S head v)=v := by
  simp [evenMidIn,evenMidOut,S.flip_invol]

theorem evenMid_back_two (S : Source I W) (head : I→ℕ) (v : I×ZMod R) :
    evenMidOut S head (evenMidIn S head v)=v := by
  simp [evenMidIn,evenMidOut,S.flip_invol]

theorem evenMid_separated (S : Source I W) (head : I→ℕ)
    (hh : ∀ i,head i+head (S.flip i)=1) (hR : 1<R) (v : I×ZMod R) :
    evenMidOut S head v≠evenMidIn S head v := by
  intro he
  have h : v.2+(head (S.flip v.1):ZMod R)=v.2-(head v.1:ZMod R) := congrArg Prod.snd he
  have h1 : (head v.1:ZMod R)+(head (S.flip v.1):ZMod R)=0 := by
    linear_combination h
  have hh' := congrArg (fun z:ℕ=>(z:ZMod R)) (hh v.1)
  push_cast at hh'
  have hzero : (1:ZMod R)=0 := hh'.symm.trans h1
  have hv:=congrArg ZMod.val hzero
  have hv' : (1:ZMod R).val=1 := by simpa only [Nat.cast_one] using ZMod.val_natCast_of_lt hR
  rw [hv',ZMod.val_zero] at hv
  omega

def evenNbr (S : Source I W) (head : I→ℕ) (s : ℕ) (v : I×ZMod R) (r : Fin c) : I×ZMod R :=
  if r.val<s then outerTop S s v r else
  if r.rev.val<s then outerBottom S s v r else
  if r.val=s then evenMidOut S head v else evenMidIn S head v

theorem even_back (S : Source I W) (head : I→ℕ) (hcs : c=2*s+2) (v : I×ZMod R) (r : Fin c) :
    evenNbr S head s (evenNbr S head s v r) r.rev=v := by
  have hr:=r.isLt
  have hrev:=Fin.val_rev r
  by_cases ht : r.val<s
  · have hb : ¬r.rev.val<s := by omega
    simp only [evenNbr,if_pos ht,if_neg hb,Fin.rev_rev,outer_back_top]
  · by_cases hb : r.rev.val<s
    · simp only [evenNbr,if_neg ht,if_pos hb,Fin.rev_rev,outer_back_bottom]
    · by_cases hm : r.val=s
      · have hmr : r.rev.val≠s := by omega
        simp only [evenNbr,if_neg ht,if_neg hb,Fin.rev_rev,if_pos hm,if_neg hmr,evenMid_back_one]
      · have hmr : r.rev.val=s := by omega
        simp only [evenNbr,if_neg ht,if_neg hb,Fin.rev_rev,if_neg hm,if_pos hmr,evenMid_back_two]

theorem even_ne (S : Source I W) (head : I→ℕ) (v : I×ZMod R) (r : Fin c) :
    evenNbr S head s v r≠v := by
  unfold evenNbr
  split_ifs
  · exact outerTop_ne S s v r
  · exact outerBottom_ne S s v r
  · intro h; exact S.no_loop v.1 (congrArg S.src (congrArg Prod.fst h))
  · intro h; exact S.no_loop v.1 (congrArg S.src (congrArg Prod.fst h))

theorem even_inj (S : Source I W) (head : I→ℕ) (hh : ∀ i,head i+head (S.flip i)=1)
    (hcs : c=2*s+2) (hR : s<R) (hR1 : 1<R) (v : I×ZMod R) :
    Function.Injective (evenNbr (c:=c) S head s v) := by
  intro r q he
  have hr:=r.isLt
  have hq:=q.isLt
  have hr' := Fin.val_rev r
  have hq' := Fin.val_rev q
  unfold evenNbr at he
  split_ifs at he with ht hb hm hqt hqb hqm
  all_goals first
    | exact outerTop_inj S s v r q hR (by assumption) (by assumption) he
    | exact outerBottom_inj S s v r q hR (by assumption) (by assumption) he
    | exact (outer_separated S s v r q he).elim
    | exact (outer_separated S s v q r he.symm).elim
    | exact (outerTop_not_middle S s v r _ he).elim
    | exact (outerTop_not_middle S s v q _ he.symm).elim
    | exact (outerBottom_not_middle S s v r _ he).elim
    | exact (outerBottom_not_middle S s v q _ he.symm).elim
    | exact (evenMid_separated S head hh hR1 v he).elim
    | exact (evenMid_separated S head hh hR1 v he.symm).elim
    | apply Fin.ext; omega

def evenInstance (S : Source I W) (head : I→ℕ) (hh : ∀ i,head i+head (S.flip i)=1)
    (hcs : c=2*s+2) (hR : s<R) (hR1 : 1<R) : Instance (I×ZMod R) c where
  nbr := evenNbr S head s
  back := even_back S head hcs
  simple := even_ne S head
  distinct := even_inj S head hh hcs hR hR1
  incomingTop := by
    intro v
    let r : Fin c:=⟨0,by omega⟩
    refine ⟨evenNbr S head s v r.rev,r,rfl,?_⟩
    have he:=even_back S head hcs v r.rev
    rwa [Fin.rev_rev] at he

end Roommates
#print axioms Roommates.evenMidOut
#print axioms Roommates.evenMidIn
#print axioms Roommates.evenMid_back_one
#print axioms Roommates.evenMid_back_two
#print axioms Roommates.evenMid_separated
#print axioms Roommates.evenNbr
#print axioms Roommates.even_back
#print axioms Roommates.even_ne
#print axioms Roommates.even_inj
#print axioms Roommates.evenInstance
