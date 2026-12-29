import Collisions
import Mathlib.Data.Fintype.EquivFin
namespace Pak
open Step
structure Layout (H V:Type*) where
  hs : H→HSeg
  vs : V→VSeg
  hspace : ∀ i j,i≠j→4≤|(hs i).y-(hs j).y|
  vspace : ∀ i j,i≠j→4≤|(vs i).x-(vs j).x|
  strict : ∀ i j,Cross (hs i) (vs j)→StrictCross (hs i) (vs j)

variable {H V:Type*}
inductive PairId (L:Layout H V)
| hmain (h:H)
| vmain (v:V)
| hblock (h:H) (i:Fin ((L.hs h).d-1))
| vblock (v:V) (i:Fin ((L.vs v).d-1))
deriving DecidableEq, Fintype

variable (L:Layout H V)
def start : PairId L→Point
| .hmain h=>hStart (L.hs h)
| .vmain v=>vStart (L.vs v)
| .hblock h i=>hBlockStart (L.hs h) i
| .vblock v i=>vBlockStart (L.vs v) i
def finish : PairId L→Point
| .hmain h=>hEnd (L.hs h)
| .vmain v=>vEnd (L.vs v)
| .hblock h i=>hBlockEnd (L.hs h) i
| .vblock v i=>vBlockEnd (L.vs v) i

def assignmentPaths (s:H→Bool) (t:V→Bool):PairId L→List Step
| .hmain h=>hPath (L.hs h) (s h)
| .vmain v=>vPath (L.vs v) (t v)
| .hblock _ _=>[north]
| .vblock _ _=>[east]

def Independent (s:H→Bool) (t:V→Bool):Prop:=
  ∀ h v,Cross (L.hs h) (L.vs v)→¬(s h=true ∧ t v=true)

def ValidCollection (c:PairId L→List Step):Prop:=
  (∀ p,shortest (start L p) (finish L p) (c p)) ∧
  ∀ p q,p≠q→DisjointRoutes (start L p) (c p) (start L q) (c q)

theorem assignment_shortest (s:H→Bool) (t:V→Bool) (p:PairId L) :
    shortest (start L p) (finish L p) (assignmentPaths L s t p) := by
  cases p with
  | hmain h=>exact h_shortest _ _
  | vmain v=>exact v_shortest _ _
  | hblock h i=>exact (hblock_shortest _ _ _).2 rfl
  | vblock v i=>exact (vblock_shortest _ _ _).2 rfl

theorem hspace_ne {h h':H} (hne:h≠h'):(L.hs h).y≠(L.hs h').y := by
  intro he
  have hsp:=L.hspace h h' hne
  rw [he,sub_self,abs_zero] at hsp
  omega
theorem vspace_ne {v v':V} (hne:v≠v'):(L.vs v).x≠(L.vs v').x := by
  intro he
  have hsp:=L.vspace v v' hne
  rw [he,sub_self,abs_zero] at hsp
  omega

theorem assignment_disjoint (s:H→Bool) (t:V→Bool) (hi:Independent L s t)
    (p q:PairId L) (hne:p≠q):
    DisjointRoutes (start L p) (assignmentPaths L s t p) (start L q) (assignmentPaths L s t q) := by
  cases p with
  | hmain h =>
    cases q with
    | hmain h' =>
      have hh:h≠h':=fun he=>hne (by rw [he])
      exact h_main_disjoint _ _ (hspace_ne L hh) _ _
    | vmain v =>
      by_contra hn
      have hc:Cross (L.hs h) (L.vs v) ∧ s h=true ∧ t v=true:=(cross_collision _ _ (L.strict h v) _ _).1 hn
      exact hi h v hc.1 hc.2
    | hblock h' i =>
      by_cases hh:h=h'
      · subst h'; exact own_hblock_disjoint _ _ _
      · exact other_hblock_disjoint _ _ (L.hspace h h' hh) _ _
    | vblock v i=>exact hmain_vblock_disjoint _ _ _ _
  | vmain v =>
    cases q with
    | hmain h =>
      apply (disjoint_symm _ _ _ _).2
      by_contra hn
      have hc:Cross (L.hs h) (L.vs v) ∧ s h=true ∧ t v=true:=(cross_collision _ _ (L.strict h v) _ _).1 hn
      exact hi h v hc.1 hc.2
    | vmain v' =>
      have hh:v≠v':=fun he=>hne (by rw [he])
      exact v_main_disjoint _ _ (vspace_ne L hh) _ _
    | hblock h i=>exact vmain_hblock_disjoint _ _ _ _
    | vblock v' i =>
      by_cases hh:v=v'
      · subst v'; exact own_vblock_disjoint _ _ _
      · exact other_vblock_disjoint _ _ (L.vspace v v' hh) _ _
  | hblock h i =>
    cases q with
    | hmain h' =>
      apply (disjoint_symm _ _ _ _).2
      by_cases hh:h'=h
      · subst h'; exact own_hblock_disjoint _ _ _
      · exact other_hblock_disjoint _ _ (L.hspace h' h hh) _ _
    | vmain v=>exact (disjoint_symm _ _ _ _).2 (vmain_hblock_disjoint _ _ _ _)
    | hblock h' j =>
      by_cases hh:h=h'
      · subst h'
        have hij:i≠j:=fun he=>hne (by rw [he])
        exact hblock_same_disjoint _ _ _ hij
      · exact hblock_other_disjoint _ _ (L.hspace h h' hh) _ _
    | vblock v j=>exact hvblock_disjoint _ _ _ _
  | vblock v i =>
    cases q with
    | hmain h=>exact (disjoint_symm _ _ _ _).2 (hmain_vblock_disjoint _ _ _ _)
    | vmain v' =>
      apply (disjoint_symm _ _ _ _).2
      by_cases hh:v'=v
      · subst v'; exact own_vblock_disjoint _ _ _
      · exact other_vblock_disjoint _ _ (L.vspace v' v hh) _ _
    | hblock h j=>exact (disjoint_symm _ _ _ _).2 (hvblock_disjoint _ _ _ _)
    | vblock v' j =>
      by_cases hh:v=v'
      · subst v'
        have hij:i≠j:=fun he=>hne (by rw [he])
        exact vblock_same_disjoint _ _ _ hij
      · exact vblock_other_disjoint _ _ (L.vspace v v' hh) _ _

theorem assignment_valid (s:H→Bool) (t:V→Bool) (hi:Independent L s t):
    ValidCollection L (assignmentPaths L s t) :=
  ⟨assignment_shortest L s t,assignment_disjoint L s t hi⟩

theorem hblock_index (h:HSeg) (x:ℤ) (h1:h.a<x) (h2:x<h.a+h.d):
    ∃ i:Fin (h.d-1),h.a+i.val+1=x := by
  let n:ℕ:=(x-h.a-1).toNat
  have he:(n:ℤ)=x-h.a-1:=Int.toNat_of_nonneg (by omega)
  refine ⟨⟨n,by omega⟩,?_⟩
  change h.a+(n:ℤ)+1=x
  omega

theorem vblock_index (v:VSeg) (y:ℤ) (h1:v.a<y) (h2:y<v.a+v.d):
    ∃ i:Fin (v.d-1),v.a+i.val+1=y := by
  let n:ℕ:=(y-v.a-1).toNat
  have he:(n:ℤ)=y-v.a-1:=Int.toNat_of_nonneg (by omega)
  refine ⟨⟨n,by omega⟩,?_⟩
  change v.a+(n:ℤ)+1=y
  omega

theorem recover_h (c:PairId L→List Step) (hc:ValidCollection L c) (h:H):
    c (.hmain h)=offTrack (L.hs h).d ∨ c (.hmain h)=onTrack (L.hs h).d := by
  apply horizontal_two_tracks _ _ _ _ (L.hs h).hd _ (hc.1 (.hmain h))
  intro x hx hb hp
  obtain ⟨i,he⟩:=hblock_index (L.hs h) x hx hb
  have hd:=hc.2 (.hmain h) (.hblock h i) (by simp)
  have hm: c (.hblock h i)=[north]:=(hblock_shortest _ _ _).1 (hc.1 (.hblock h i))
  have hs:start L (.hblock h i)=(x,(L.hs h).y,1):=by simp [start,hBlockStart,he]
  apply hd (x,(L.hs h).y,1) hp
  rw [←hs]
  exact mem_vertices_start _ _

theorem recover_v (c:PairId L→List Step) (hc:ValidCollection L c) (v:V):
    c (.vmain v)=verticalOn (L.vs v).d ∨ c (.vmain v)=verticalOff (L.vs v).d := by
  apply vertical_two_tracks _ _ _ _ (L.vs v).hd _ (hc.1 (.vmain v))
  intro y hy hb hp
  obtain ⟨i,he⟩:=vblock_index (L.vs v) y hy hb
  have hd:=hc.2 (.vmain v) (.vblock v i) (by simp)
  have hs:start L (.vblock v i)=((L.vs v).x,y,-1):=by simp [start,vBlockStart,he]
  apply hd ((L.vs v).x,y,-1) (by norm_num [start,vStart] at hp ⊢; exact hp)
  rw [←hs]
  exact mem_vertices_start _ _

def recoverH (c:PairId L→List Step) (h:H):Bool:=decide (c (.hmain h)=onTrack (L.hs h).d)
def recoverV (c:PairId L→List Step) (v:V):Bool:=decide (c (.vmain v)=verticalOn (L.vs v).d)

theorem track_distinct (d:ℕ) (hd:0<d):offTrack d≠onTrack d := by
  intro he
  cases d with
  | zero=>omega
  | succ d=>simp [offTrack,onTrack,List.replicate_succ] at he

theorem vertical_distinct (d:ℕ) (hd:0<d):verticalOff d≠verticalOn d := by
  intro he
  have h:=congrArg (List.map swapStep) he
  change ((onTrack d).map swapStep).map swapStep=((offTrack d).map swapStep).map swapStep at h
  rw [swap_list_inv,swap_list_inv] at h
  exact track_distinct d hd h.symm

theorem recover_paths (c:PairId L→List Step) (hc:ValidCollection L c):
    assignmentPaths L (recoverH L c) (recoverV L c)=c := by
  funext p
  cases p with
  | hmain h =>
    rcases recover_h L c hc h with he|he
    · have hn:=track_distinct (L.hs h).d (by have hh:=(L.hs h).hd; omega)
      simp [assignmentPaths,hPath,recoverH,he,hn]
    · simp [assignmentPaths,hPath,recoverH,he]
  | vmain v =>
    rcases recover_v L c hc v with he|he
    · simp [assignmentPaths,vPath,recoverV,he]
    · have hn:=vertical_distinct (L.vs v).d (by have hh:=(L.vs v).hd; omega)
      simp [assignmentPaths,vPath,recoverV,he,hn]
  | hblock h i=>exact ((hblock_shortest _ _ _).1 (hc.1 (.hblock h i))).symm
  | vblock v i=>exact ((vblock_shortest _ _ _).1 (hc.1 (.vblock v i))).symm

theorem recover_independent (c:PairId L→List Step) (hc:ValidCollection L c):
    Independent L (recoverH L c) (recoverV L c) := by
  intro h v he hh
  have hp:=recover_paths L c hc
  have hd:=hc.2 (.hmain h) (.vmain v) (by simp)
  rw [←hp] at hd
  exact (cross_collision _ _ (L.strict h v) _ _).2 ⟨he,hh.1,hh.2⟩ hd

theorem recoverH_assignment (s:H→Bool) (t:V→Bool):recoverH L (assignmentPaths L s t)=s := by
  funext h
  have hn:=track_distinct (L.hs h).d (by have hh:=(L.hs h).hd; omega)
  cases hs:s h <;> simp [recoverH,assignmentPaths,hPath,hs,hn]
theorem recoverV_assignment (s:H→Bool) (t:V→Bool):recoverV L (assignmentPaths L s t)=t := by
  funext v
  have hn:=vertical_distinct (L.vs v).d (by have hh:=(L.vs v).hd; omega)
  cases ht:t v <;> simp [recoverV,assignmentPaths,vPath,ht,hn]

def exactBijection :
    {st:(H→Bool)×(V→Bool)//Independent L st.1 st.2} ≃
      {c:PairId L→List Step//ValidCollection L c} where
  toFun st:=⟨assignmentPaths L st.val.1 st.val.2,assignment_valid L _ _ st.property⟩
  invFun c:=⟨(recoverH L c.val,recoverV L c.val),recover_independent L c.val c.property⟩
  left_inv st:=Subtype.ext (Prod.ext (recoverH_assignment L st.val.1 st.val.2) (recoverV_assignment L st.val.1 st.val.2))
  right_inv c:=Subtype.ext (recover_paths L _ c.property)

end Pak

#print axioms Pak.Layout
#print axioms Pak.PairId
#print axioms Pak.start
#print axioms Pak.finish
#print axioms Pak.assignmentPaths
#print axioms Pak.Independent
#print axioms Pak.ValidCollection
#print axioms Pak.assignment_shortest
#print axioms Pak.hspace_ne
#print axioms Pak.vspace_ne
#print axioms Pak.assignment_disjoint
#print axioms Pak.assignment_valid
#print axioms Pak.hblock_index
#print axioms Pak.vblock_index
#print axioms Pak.recover_h
#print axioms Pak.recover_v
#print axioms Pak.recoverH
#print axioms Pak.recoverV
#print axioms Pak.track_distinct
#print axioms Pak.vertical_distinct
#print axioms Pak.recover_paths
#print axioms Pak.recover_independent
#print axioms Pak.recoverH_assignment
#print axioms Pak.recoverV_assignment
#print axioms Pak.exactBijection
