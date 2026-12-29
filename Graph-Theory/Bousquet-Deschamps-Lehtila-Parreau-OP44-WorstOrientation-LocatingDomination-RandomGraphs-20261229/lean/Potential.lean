import Layers
import Mathlib.Data.Finset.Card
namespace OP44
open Finset
open scoped BigOperators
variable {V E J:Type*} [DecidableEq V] [DecidableEq E] [Fintype E] [DecidableEq J] [Fintype J]
variable {G:SimpleGraph V} (D:Orientation G) [DecidableRel D.arc]
variable (U:Finset V) (lab:V → J) (endp:E → Bool → V)

def group (j:J):Finset V:=U.filter (fun v=>lab v=j)
def splitGroup (s:V) (j:J) (b:Bool):Finset V:=
  ((group U lab j).erase s).filter (fun v=>if b then D.arc s v else ¬D.arc s v)
def sepPairs (e0:E) (i0:Bool) (j:J):Finset E:=
  univ.filter (fun f=>f≠e0∧lab (endp f false)=j∧separates D endp (endp e0 i0) f)

def pick (s:V) (f:E) (b:Bool):Bool:=
  if D.arc s (endp f false) then !b else b

omit [DecidableEq V] [DecidableEq E] [Fintype E] in theorem pick_good (s:V) (f:E) (b:Bool) (h:separates D endp s f):
    (if b then D.arc s (endp f (pick D endp s f b)) else ¬D.arc s (endp f (pick D endp s f b))):=by
  rcases h with ⟨ha,hn⟩|⟨ha,hn⟩ <;> cases b <;> simp [pick,ha,hn]

omit [Fintype J] in theorem sepPairs_bound (e0:E) (i0:Bool) (j:J) (b:Bool)
    (hU:∀ e i,endp e i∈U)
    (hlabel:∀ e,lab (endp e false)=lab (endp e true))
    (hinj:Function.Injective (fun p:E×Bool=>endp p.1 p.2)):
    (sepPairs D lab endp e0 i0 j).card≤(splitGroup D U lab (endp e0 i0) j b).card:=by
  let s:=endp e0 i0
  apply card_le_card_of_injOn (fun f=>endp f (pick D endp s f b))
  · intro f hf
    obtain ⟨_,hne,hlab,hsep⟩:=mem_filter.mp hf
    have hnot:endp f (pick D endp s f b)≠s:=by
      intro he
      have hp : (f,pick D endp s f b)=(e0,i0):=hinj (show endp f (pick D endp s f b)=endp e0 i0 from he)
      exact hne (congrArg Prod.fst hp)
    have hla:lab (endp f (pick D endp s f b))=j:=by
      cases hpick:pick D endp s f b
      · exact hlab
      · exact (hlabel f).symm.trans hlab
    exact mem_filter.mpr ⟨mem_erase.mpr ⟨hnot,mem_filter.mpr ⟨hU _ _,hla⟩⟩,pick_good D endp _ _ _ hsep⟩
  · intro f _ g _ he
    have hp : (f,pick D endp s f b)=(g,pick D endp s g b):=hinj (show endp f (pick D endp s f b)=endp g (pick D endp s g b) from he)
    exact congrArg Prod.fst hp

omit [Fintype J] in theorem group_split_card (s:V) (j:J):
    (group U lab j).card=(splitGroup D U lab s j false).card+
      (splitGroup D U lab s j true).card+(if s∈group U lab j then 1 else 0):=by
  have h:=card_filter_add_card_filter_not (s:=(group U lab j).erase s) (D.arc s)
  have he:(splitGroup D U lab s j false).card+(splitGroup D U lab s j true).card=
      ((group U lab j).erase s).card:=by
    change (((group U lab j).erase s).filter (fun v=>¬D.arc s v)).card+
      (((group U lab j).erase s).filter (D.arc s)).card=_
    rw [add_comm,h]
  rw [he]
  by_cases hs:s∈group U lab j
  · rw [if_pos hs,card_erase_of_mem hs]
    have hp:=card_pos.mpr ⟨s,hs⟩
    omega
  · rw [if_neg hs,erase_eq_of_notMem hs]
    simp

noncomputable def pot (n:ℕ):ℝ:=(n:ℝ)*((n:ℝ)-1)/2

theorem scalar_half_drop (m a b q:ℕ) (removed:Bool)
    (hm:m=a+b+(if removed then 1 else 0)) (ha:q≤a) (hb:q≤b):
    (m:ℝ)*q/2≤pot m-pot a-pot b:=by
  have hqa:(q:ℝ)≤a:=by exact_mod_cast ha
  have hqb:(q:ℝ)≤b:=by exact_mod_cast hb
  have ha0:0≤(a:ℝ):=Nat.cast_nonneg _
  have hb0:0≤(b:ℝ):=Nat.cast_nonneg _
  have h1:=mul_le_mul_of_nonneg_right hqa hb0
  have h2:=mul_le_mul_of_nonneg_right hqb ha0
  unfold pot
  cases removed
  · simp at hm
    have he:(m:ℝ)=(a:ℝ)+b:=by exact_mod_cast hm
    rw [he]
    nlinarith
  · simp at hm
    have he:(m:ℝ)=(a:ℝ)+b+1:=by exact_mod_cast hm
    rw [he]
    nlinarith

omit [Fintype J] in theorem class_drop (e0:E) (i0:Bool) (j:J)
    (hU:∀ e i,endp e i∈U) (hlabel:∀ e,lab (endp e false)=lab (endp e true))
    (hinj:Function.Injective (fun p:E×Bool=>endp p.1 p.2)):
    ((group U lab j).card:ℝ)*(sepPairs D lab endp e0 i0 j).card/2≤
      pot (group U lab j).card-pot (splitGroup D U lab (endp e0 i0) j false).card-
        pot (splitGroup D U lab (endp e0 i0) j true).card:=by
  have hm:=group_split_card D U lab (endp e0 i0) j
  have h0:=sepPairs_bound D U lab endp e0 i0 j false hU hlabel hinj
  have h1:=sepPairs_bound D U lab endp e0 i0 j true hU hlabel hinj
  by_cases hs:endp e0 i0∈group U lab j
  · exact scalar_half_drop _ _ _ _ true (by simpa [hs] using hm) h0 h1
  · exact scalar_half_drop _ _ _ _ false (by simpa [hs] using hm) h0 h1

def classWeight (e:E):ℕ:=(group U lab (lab (endp e false))).card

omit [DecidableEq V] in theorem score_eq_class_counts (e0:E) (i0:Bool):
    T D endp (fun e=>(classWeight U lab endp e:ℝ)) e0 i0=
      ∑ j,((group U lab j).card:ℝ)*(sepPairs D lab endp e0 i0 j).card:=by
  have hcard(j:J):((sepPairs D lab endp e0 i0 j).card:ℝ)=
      ∑ f,if f≠e0∧lab (endp f false)=j∧separates D endp (endp e0 i0) f then (1:ℝ) else 0:=by
    unfold sepPairs
    rw [←sum_filter]
    simp
  simp_rw [hcard,mul_sum]
  rw [sum_comm]
  unfold T classWeight
  apply sum_congr rfl
  intro f _
  by_cases h:f=e0
  · simp [h]
  · by_cases hs:separates D endp (endp e0 i0) f
    · simp [h,Ne.symm h,hs,ind]
    · simp [h,Ne.symm h,hs,ind]

noncomputable def potential:ℝ:=∑ j:J,pot (group U lab j).card
noncomputable def afterPotential (s:V):ℝ:=∑ j:J,(pot (splitGroup D U lab s j false).card+pot (splitGroup D U lab s j true).card)

theorem score_half_drop (e0:E) (i0:Bool)
    (hU:∀e i,endp e i∈U) (hlabel:∀e,lab (endp e false)=lab (endp e true))
    (hinj:Function.Injective (fun p:E×Bool=>endp p.1 p.2)):
    T D endp (fun f=>(classWeight U lab endp f:ℝ)) e0 i0/2≤
      potential U lab-afterPotential D U lab (endp e0 i0):=by
  rw [score_eq_class_counts D U lab endp]
  have hh:=sum_le_sum (s:=(univ:Finset J)) (fun j _=>class_drop D U lab endp e0 i0 j hU hlabel hinj)
  unfold potential afterPotential
  simp_rw [sum_sub_distrib] at hh
  rw [sum_add_distrib]
  simp_rw [div_eq_mul_inv] at hh ⊢
  rw [←sum_mul] at hh
  linarith

end OP44

#print axioms OP44.pick_good
#print axioms OP44.sepPairs_bound
#print axioms OP44.group_split_card
#print axioms OP44.scalar_half_drop
#print axioms OP44.class_drop
#print axioms OP44.score_eq_class_counts
#print axioms OP44.score_half_drop
