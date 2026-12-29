import Entropy
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.EquivFin
namespace OP44
open Finset
open scoped BigOperators
variable {V J:Type*} [DecidableEq V] [DecidableEq J] [Fintype J]
variable (U:Finset V) (lab:V → J)

abbrev PairIndex:=Σ j:J,Fin ((group U lab j).card/2)

def doubleIndex {m:ℕ} (i:Fin (m/2)) (b:Bool):Fin m:=
  ⟨2*i.val+(if b then 1 else 0),by have hi:=i.isLt; cases b <;> simp <;> omega⟩

theorem doubleIndex_inj {m:ℕ} {i j:Fin (m/2)} {b c:Bool}
    (h:doubleIndex i b=doubleIndex j c):i=j∧b=c:=by
  have he:=congrArg Fin.val h
  cases b <;> cases c <;> simp [doubleIndex] at he
  all_goals first | exact ⟨Fin.ext (by omega),rfl⟩ | omega

noncomputable def matchingSub (p:PairIndex U lab) (b:Bool): (group U lab p.1:Set V):=
  (Finset.equivFin (group U lab p.1)).symm (doubleIndex p.2 b)

noncomputable def matchingEnd (p:PairIndex U lab) (b:Bool):V:=(matchingSub U lab p b).1

omit [DecidableEq V] [Fintype J] in theorem matching_in_U (p:PairIndex U lab) (b:Bool):matchingEnd U lab p b∈U:=
  (mem_filter.mp (matchingSub U lab p b).2).1

omit [DecidableEq V] [Fintype J] in theorem matching_label (p:PairIndex U lab) (b:Bool):lab (matchingEnd U lab p b)=p.1:=
  (mem_filter.mp (matchingSub U lab p b).2).2

omit [DecidableEq V] [Fintype J] in theorem matching_same_label (p:PairIndex U lab):
    lab (matchingEnd U lab p false)=lab (matchingEnd U lab p true):=by
  exact (matching_label U lab p false).trans (matching_label U lab p true).symm

omit [DecidableEq V] [Fintype J] in theorem matching_inj:Function.Injective (fun p:(PairIndex U lab)×Bool=>matchingEnd U lab p.1 p.2):=by
  rintro ⟨⟨i,k⟩,b⟩ ⟨⟨j,l⟩,c⟩ he
  have hij:i=j:=by
    have hh:=congrArg lab he
    simpa only [matching_label] using hh
  subst j
  have hs:matchingSub U lab ⟨i,k⟩ b=matchingSub U lab ⟨i,l⟩ c:=Subtype.ext he
  have hi:doubleIndex k b=doubleIndex l c:=(Finset.equivFin (group U lab i)).symm.injective hs
  obtain ⟨rfl,rfl⟩:=doubleIndex_inj hi
  rfl

omit [DecidableEq V] in theorem matching_full (j:J):
    matchCount lab (matchingEnd U lab) j=(group U lab j).card/2:=by
  unfold matchCount
  have he:(univ.filter (fun e:PairIndex U lab=>lab (matchingEnd U lab e false)=j))=
      (univ:Finset (Fin ((group U lab j).card/2))).image (fun k=>Sigma.mk j k):=by
    ext p
    rcases p with ⟨i,k⟩
    rw [mem_filter,mem_image]
    simp only [mem_univ,true_and,matching_label]
    constructor
    · intro h; subst i; exact ⟨k,rfl⟩
    · rintro ⟨l,he⟩; exact congrArg Sigma.fst he |>.symm
  rw [he,card_image_of_injective]
  · simp
  · intro a b he
    cases he
    rfl

end OP44

#print axioms OP44.doubleIndex_inj
#print axioms OP44.matching_in_U
#print axioms OP44.matching_label
#print axioms OP44.matching_same_label
#print axioms OP44.matching_inj
#print axioms OP44.matching_full
