import MSVCForest

namespace MSVCTopology
open MSVC MSVCGraph MSVCForest MSVCX3C Finset
open scoped BigOperators
variable {s:ℕ} {J:Type*} [Fintype J] [DecidableEq J] (F:J→Finset (Fin s)) (q:ℕ) (L:ℤ)

def root : TV F q L := hub (hubDegree F q L)

def level : TV F q L→ℕ
  | .inl none=>0
  | .inl (some _)=>1
  | .inr ⟨_,.inl none⟩=>1
  | .inr ⟨_,.inl (some _)⟩=>2
  | .inr ⟨_,.inr (.inl _)⟩=>2
  | .inr ⟨_,.inr (.inr _)⟩=>3

def incoming : TV F q L→Option (TE F q L)
  | .inl none=>none
  | .inl (some i)=>some (.inr (.inr i))
  | .inr ⟨i,.inl none⟩=>some (.inr (.inl i))
  | .inr ⟨i,.inl (some j)⟩=>some (.inl ⟨i,.inl j⟩)
  | .inr ⟨i,.inr x⟩=>some (.inl ⟨i,.inr x⟩)

omit [DecidableEq J] in
theorem incoming_right (e:TE F q L):incoming F q L (tRight F q L e)=some e:=by
  rcases e with e|x
  · rcases e with ⟨i,y⟩
    rcases y with j|y <;> rfl
  · rcases x with c|i <;> rfl

omit [DecidableEq J] in
theorem right_injective : Function.Injective (tRight F q L):=by
  intro e f h
  have hh:=congrArg (incoming F q L) h
  rw [incoming_right,incoming_right] at hh
  exact Option.some.inj hh

omit [DecidableEq J] in
theorem incoming_correct (v:TV F q L) (e:TE F q L) (h:incoming F q L v=some e):
    tRight F q L e=v:=by
  rcases v with v|v
  · cases v with
    | none=>simp [incoming] at h
    | some i=>simp [incoming] at h; subst e; rfl
  · rcases v with ⟨i,v⟩
    rcases v with v|v
    · cases v with
      | none=>simp [incoming] at h; subst e; rfl
      | some j=>simp [incoming] at h; subst e; rfl
    · simp [incoming] at h; subst e; rfl

omit [DecidableEq J] in
theorem incoming_none (v:TV F q L):incoming F q L v=none ↔ v=root F q L:=by
  rcases v with v|v
  · cases v <;> simp [incoming,root,hub]
  · rcases v with ⟨i,v⟩
    rcases v with v|v
    · cases v <;> simp [incoming,root,hub]
    · simp [incoming,root,hub]

omit [DecidableEq J] in
theorem level_edge (e:TE F q L):
    level F q L (tRight F q L e)=level F q L (tLeft F q L e)+1:=by
  rcases e with e|x
  · rcases e with ⟨i,y⟩
    rcases y with j|y
    · rfl
    · rcases y with x|x <;> rfl
  · rcases x with c|i <;> rfl

omit [DecidableEq J] in
theorem level_cap (v:TV F q L):level F q L v≤3:=by
  rcases v with v|v
  · cases v <;> simp [level]
  · rcases v with ⟨i,v⟩
    rcases v with v|v
    · cases v <;> simp [level]
    · rcases v with x|x <;> simp [level]

omit [DecidableEq J] in
theorem level_root : level F q L (root F q L)=0:=rfl

def Adj (u v:TV F q L):Prop:=∃ e:TE F q L,
  (tLeft F q L e=u ∧ tRight F q L e=v)∨(tLeft F q L e=v ∧ tRight F q L e=u)

omit [DecidableEq J] in
theorem adj_symm {u v:TV F q L}:Adj F q L u v→Adj F q L v u:=by
  rintro ⟨e,h⟩
  exact ⟨e,h.symm⟩

omit [DecidableEq J] in
theorem adj_level {u v:TV F q L} (h:Adj F q L u v):
    level F q L u+1=level F q L v ∨ level F q L v+1=level F q L u:=by
  obtain ⟨e,h|h⟩:=h
  · exact Or.inl (by rw [←h.1,←h.2,level_edge])
  · exact Or.inr (by rw [←h.1,←h.2,level_edge])

omit [DecidableEq J] in
theorem adj_loopless (v:TV F q L):¬Adj F q L v v:=by
  intro h
  have hh:=adj_level F q L h
  omega

omit [DecidableEq J] in
theorem lower_neighbor_unique {u v w:TV F q L}
    (hu:Adj F q L u v) (hw:Adj F q L w v)
    (hlu:level F q L u<level F q L v) (hlw:level F q L w<level F q L v):
    u=w:=by
  obtain ⟨e,he|he⟩:=hu
  · obtain ⟨f,hf|hf⟩:=hw
    · have hef:e=f:=right_injective F q L (he.2.trans hf.2.symm)
      rw [hef] at he
      exact he.1.symm.trans hf.1
    · have hh:=level_edge F q L f
      rw [hf.1,hf.2] at hh
      omega
  · have hh:=level_edge F q L e
    rw [he.1,he.2] at hh
    omega

inductive WalkLen : TV F q L→TV F q L→ℕ→Prop
  | nil (v):WalkLen v v 0
  | snoc {u v w:TV F q L} {n:ℕ}:WalkLen u v n→Adj F q L v w→WalkLen u w (n+1)

omit [DecidableEq J] in
theorem walk_append {u v w:TV F q L} {n m:ℕ}
    (p:WalkLen F q L u v n) (r:WalkLen F q L v w m):WalkLen F q L u w (n+m):=by
  induction r with
  | nil=>simpa using p
  | snoc _ h ih=>simpa [Nat.add_assoc] using (WalkLen.snoc ih h)

omit [DecidableEq J] in
theorem walk_reverse {u v:TV F q L} {n:ℕ} (p:WalkLen F q L u v n):WalkLen F q L v u n:=by
  induction p with
  | nil=>exact WalkLen.nil _
  | snoc p h ih=>
    have h1:WalkLen F q L _ _ 1:=WalkLen.snoc (.nil _) (adj_symm F q L h)
    simpa [Nat.add_comm] using walk_append F q L h1 ih

omit [DecidableEq J] in
theorem root_walk (v:TV F q L):WalkLen F q L (root F q L) v (level F q L v):=by
  have h:∀ n:ℕ,∀ v:TV F q L,level F q L v=n→WalkLen F q L (root F q L) v n:=by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih=>
      intro v hv
      cases hi:incoming F q L v with
      | none=>
        have hv':v=root F q L:=(incoming_none F q L v).mp hi
        subst v
        have hn:n=0:=hv.symm
        subst n
        exact WalkLen.nil _
      | some e=>
        have he:=incoming_correct F q L v e hi
        have hlev:=level_edge F q L e
        rw [he,hv] at hlev
        have hp:=ih _ (by omega) (tLeft F q L e) rfl
        have ha:Adj F q L (tLeft F q L e) v:=⟨e,Or.inl ⟨rfl,he⟩⟩
        rw [hlev]
        exact WalkLen.snoc hp ha
  exact h _ v rfl

omit [DecidableEq J] in
theorem diameter_six (u v:TV F q L):
    ∃ n≤6,WalkLen F q L u v n:=by
  refine ⟨level F q L u+level F q L v,?_,?_⟩
  · have hu:=level_cap F q L u
    have hv:=level_cap F q L v
    omega
  · exact walk_append F q L (walk_reverse F q L (root_walk F q L u)) (root_walk F q L v)

def next {n:ℕ} (i:Fin n):Fin n:=if h:i.val+1=n then ⟨0,by have hi:=i.isLt; omega⟩ else ⟨i.val+1,by have hi:=i.isLt; omega⟩
def prev {n:ℕ} (i:Fin n):Fin n:=if h:i.val=0 then ⟨n-1,by have hi:=i.isLt; omega⟩ else ⟨i.val-1,by have hi:=i.isLt; omega⟩

theorem next_prev {n:ℕ} (i:Fin n):next (prev i)=i:=by
  apply Fin.ext
  have hi:=i.isLt
  by_cases h:i.val=0
  · have hn:n-1+1=n:=by omega
    simp [prev,h,next,hn]
  · have hn:i.val-1+1=i.val:=by omega
    have hne:i.val≠n:=by omega
    simp [prev,h,next,hn,hne]

theorem cycle_neighbors_distinct {n:ℕ} (hn:3≤n) (i:Fin n):prev i≠next i:=by
  intro h
  have he:=congrArg Fin.val h
  unfold next prev at he
  have hi:=i.isLt
  split_ifs at he <;> simp_all <;> omega

omit [DecidableEq J] in
theorem acyclic (n:ℕ) (hn:3≤n) (cyc:Fin n→TV F q L)
    (hinj:Function.Injective cyc) (hadj:∀ i,Adj F q L (cyc i) (cyc (next i))):False:=by
  classical
  let A:Finset ℕ:=univ.image (fun i:Fin n=>level F q L (cyc i))
  have hA:A.Nonempty:=⟨level F q L (cyc ⟨0,by omega⟩),mem_image.mpr ⟨_,mem_univ _,rfl⟩⟩
  obtain ⟨i,hi,himax⟩:=mem_image.mp (max'_mem A hA)
  have hmax:∀ k:Fin n,level F q L (cyc k)≤level F q L (cyc i):=by
    intro k
    have h:=le_max' A _ (mem_image.mpr ⟨k,mem_univ _,rfl⟩)
    simpa [himax] using h
  have hprev:Adj F q L (cyc (prev i)) (cyc i):=by simpa [next_prev] using hadj (prev i)
  have hnext:Adj F q L (cyc (next i)) (cyc i):=adj_symm F q L (hadj i)
  have hp:=adj_level F q L hprev
  have hq:=adj_level F q L hnext
  have hmp:=hmax (prev i)
  have hmq:=hmax (next i)
  have hh:=lower_neighbor_unique F q L hprev hnext (by omega) (by omega)
  exact cycle_neighbors_distinct hn i (hinj hh)

omit [DecidableEq J] in
theorem edge_unique (e f:TE F q L)
    (h:(tLeft F q L e=tLeft F q L f ∧ tRight F q L e=tRight F q L f)∨
      (tLeft F q L e=tRight F q L f ∧ tRight F q L e=tLeft F q L f)):e=f:=by
  rcases h with h|h
  · exact right_injective F q L h.2
  · have he:=level_edge F q L e
    have hf:=level_edge F q L f
    rw [h.1,h.2] at he
    omega

omit [DecidableEq J] in
/-- Literal rooted finite graph is simple, connected, has no simple cycle,
    and all vertex pairs are joined by a walk of length at most six. -/
theorem literal_tree_properties :
    (∀ v:TV F q L,¬Adj F q L v v) ∧
    (∀ e f:TE F q L,
      ((tLeft F q L e=tLeft F q L f ∧ tRight F q L e=tRight F q L f)∨
       (tLeft F q L e=tRight F q L f ∧ tRight F q L e=tLeft F q L f))→e=f) ∧
    (∀ u v:TV F q L,∃ n≤6,WalkLen F q L u v n) ∧
    (∀ n:ℕ,3≤n→∀ cyc:Fin n→TV F q L,Function.Injective cyc→(∀ i,Adj F q L (cyc i) (cyc (next i)))→False) :=
  ⟨adj_loopless F q L,edge_unique F q L,diameter_six F q L,acyclic F q L⟩

end MSVCTopology

#print axioms MSVCTopology.incoming_right
#print axioms MSVCTopology.right_injective
#print axioms MSVCTopology.incoming_correct
#print axioms MSVCTopology.incoming_none
#print axioms MSVCTopology.level_edge
#print axioms MSVCTopology.level_cap
#print axioms MSVCTopology.level_root
#print axioms MSVCTopology.adj_symm
#print axioms MSVCTopology.adj_level
#print axioms MSVCTopology.adj_loopless
#print axioms MSVCTopology.lower_neighbor_unique
#print axioms MSVCTopology.walk_append
#print axioms MSVCTopology.walk_reverse
#print axioms MSVCTopology.root_walk
#print axioms MSVCTopology.diameter_six
#print axioms MSVCTopology.next_prev
#print axioms MSVCTopology.cycle_neighbors_distinct
#print axioms MSVCTopology.acyclic
#print axioms MSVCTopology.edge_unique
#print axioms MSVCTopology.literal_tree_properties
