import Mathlib.Tactic
namespace TreeParking
inductive State where
  | node (preferred : ℕ) (incoming : ℕ) (children : List State)
  deriving Repr

def escaped : State → ℕ
  | .node _ n _ => n-1
def occupied : State → Prop
  | .node _ n _ => 0<n
def own : State → ℕ
  | .node l _ _ => l
def outgoing (cs : List State) : ℕ := (cs.map escaped).sum

inductive Good : State → Prop
  | node (l n : ℕ) (cs : List State)
      (balance : n=l+outgoing cs) (childrenGood : ∀ c∈cs,Good c) :
      Good (.node l n cs)

def receive (direct : Bool) : State → State × Bool
  | .node l n cs => (.node (l+direct.toNat) (n+1) cs, decide (0<n))

def updateChild (f : State→State×Bool) : ℕ→List State→List State×Bool
  | _, [] => ([],false)
  | 0,c::cs => ((f c).1::cs,(f c).2)
  | i+1,c::cs => (c::(updateChild f i cs).1,(updateChild f i cs).2)

def park : List ℕ→State→State×Bool
  | [], s => receive true s
  | i::p,.node l n cs =>
    let res := updateChild (park p) i cs
    if res.2 then receive false (.node l n res.1)
    else (.node l n res.1,false)

theorem receive_delta (d : Bool) (s : State) :
    escaped (receive d s).1 = escaped s + (receive d s).2.toNat := by
  cases s with
  | node l n cs =>
    cases n <;> simp [receive,escaped]

theorem root_receive_good (s : State) (hs : Good s) : Good (receive true s).1 := by
  cases hs with
  | node l n cs hb hg =>
    apply Good.node
    · simp at *
      omega
    · exact hg

theorem update_child_good_delta (f : State→State×Bool)
    (hf : ∀ s, Good s → Good (f s).1 ∧ escaped (f s).1=escaped s+(f s).2.toNat)
    (i : ℕ) (cs : List State) (hcs : ∀ c∈cs,Good c) :
    (∀ c∈(updateChild f i cs).1,Good c) ∧
    outgoing (updateChild f i cs).1=outgoing cs+(updateChild f i cs).2.toNat := by
  induction i generalizing cs with
  | zero =>
    cases cs with
    | nil => simp [updateChild,outgoing]
    | cons c cs =>
      have hc := hf c (hcs c (by simp))
      constructor
      · intro t ht
        simp only [updateChild,List.mem_cons] at ht
        rcases ht with h|h
        · subst t; exact hc.1
        · exact hcs t (by simp [h])
      · simp [updateChild,outgoing,hc.2]
        omega
  | succ i ih =>
    cases cs with
    | nil => simp [updateChild,outgoing]
    | cons c cs =>
      have htail := ih cs (by intro t ht; exact hcs t (by simp [ht]))
      constructor
      · intro t ht
        simp only [updateChild,List.mem_cons] at ht
        rcases ht with h|h
        · subst t; exact hcs c (by simp)
        · exact htail.1 t h
      · simp [updateChild,outgoing] at *
        -- use delta specialized to tail
        omega

theorem park_good_delta (p : List ℕ) (s : State) (hs : Good s) :
    Good (park p s).1 ∧ escaped (park p s).1=escaped s+(park p s).2.toNat := by
  induction p generalizing s with
  | nil =>
    exact ⟨root_receive_good s hs, receive_delta true s⟩
  | cons i p ih =>
    cases hs with
    | node l n cs hb hg =>
      let res := updateChild (park p) i cs
      have hres := update_child_good_delta (park p) ih i cs hg
      change (∀ c∈res.1,Good c) ∧ outgoing res.1=outgoing cs+res.2.toNat at hres
      change Good (if res.2 then receive false (.node l n res.1) else (.node l n res.1,false)).1 ∧
        escaped (if res.2 then receive false (.node l n res.1) else (.node l n res.1,false)).1 =
          escaped (.node l n cs)+(if res.2 then receive false (.node l n res.1) else (.node l n res.1,false)).2.toNat
      cases he : res.2 with
      | false =>
        simp [escaped]
        apply Good.node
        · have hd := hres.2
          rw [he] at hd
          simp at hd
          omega
        · exact hres.1
      | true =>
        simp only [if_true]
        constructor
        · apply Good.node
          · have hd := hres.2
            rw [he] at hd
            simp at *
            omega
          · exact hres.1
        · simpa only [escaped] using receive_delta false (.node l n res.1)

def lookupOwn : List ℕ→State→Option ℕ
  | [], .node l _ _ => some l
  | i::p,.node _ _ cs => cs[i]?.bind (lookupOwn p)

theorem updateChild_get (f : State→State×Bool) (i j : ℕ) (cs : List State) :
    (updateChild f i cs).1[j]? =
      if i=j then cs[j]?.map (fun c=>(f c).1) else cs[j]? := by
  induction i generalizing j cs with
  | zero =>
    cases cs with
    | nil => simp [updateChild]
    | cons c cs => cases j <;> simp [updateChild]
  | succ i ih =>
    cases cs with
    | nil => simp [updateChild]
    | cons c cs =>
      cases j with
      | zero => simp [updateChild]
      | succ j => simpa [updateChild] using ih j cs

theorem park_lookup (p q : List ℕ) (s : State) :
    lookupOwn q (park p s).1 =
      (lookupOwn q s).map (fun n=>n+(if p=q then 1 else 0)) := by
  induction p generalizing q s with
  | nil =>
    cases s with
    | node l n cs =>
      cases q <;> simp [park,receive,lookupOwn]
  | cons i p ih =>
    cases s with
    | node l n cs =>
      let res := updateChild (park p) i cs
      cases q with
      | nil =>
        change lookupOwn [] (if res.2 then receive false (.node l n res.1) else (.node l n res.1,false)).1 = _
        split <;> simp [lookupOwn,receive]
      | cons j q =>
        change lookupOwn (j::q) (if res.2 then receive false (.node l n res.1) else (.node l n res.1,false)).1 = _
        have hlookup :
            lookupOwn (j::q) (if res.2 then receive false (.node l n res.1) else (.node l n res.1,false)).1 =
            res.1[j]?.bind (lookupOwn q) := by split <;> rfl
        rw [hlookup]
        change (updateChild (park p) i cs).1[j]?.bind (lookupOwn q) = _
        rw [updateChild_get]
        by_cases h : i=j
        · subst j
          simp only [List.cons.injEq,true_and,lookupOwn]
          cases hj : cs[i]? with
          | none => rfl
          | some c => simpa using ih q c
        · simp [h,lookupOwn]

def run : List (List ℕ)→State→State×ℕ
  | [],s => (s,0)
  | p::ps,s =>
    let a := park p s
    let b := run ps a.1
    (b.1,a.2.toNat+b.2)

theorem run_good_delta (ps : List (List ℕ)) (s : State) (hs : Good s) :
    Good (run ps s).1 ∧ escaped (run ps s).1=escaped s+(run ps s).2 := by
  induction ps generalizing s with
  | nil => simpa [run] using hs
  | cons p ps ih =>
    have h1 := park_good_delta p s hs
    have h2 := ih (park p s).1 h1.1
    exact ⟨h2.1,by simp only [run]; omega⟩

theorem run_lookup (ps : List (List ℕ)) (q : List ℕ) (s : State) :
    lookupOwn q (run ps s).1 = (lookupOwn q s).map (fun n=>n+ps.count q) := by
  induction ps generalizing s with
  | nil => simp [run]
  | cons p ps ih =>
    rw [run,ih,park_lookup]
    cases h : lookupOwn q s with
    | none => rfl
    | some n =>
      simp [List.count_cons]
      by_cases he : p=q <;> simp [he]; omega

theorem good_counts_determine_state (s t : State) (hs : Good s) (ht : Good t)
    (hc : ∀ p, lookupOwn p s=lookupOwn p t) : s=t := by
  induction hs generalizing t with
  | node l n cs hb hg ih =>
    cases ht with
    | node l' n' ds hb' hg' =>
      have hloc : l=l' := by simpa [lookupOwn] using hc []
      have he : cs=ds := by
        apply List.ext_getElem?
        intro i
        have hlookup (p : List ℕ) : cs[i]?.bind (lookupOwn p) = ds[i]?.bind (lookupOwn p) :=
          hc (i::p)
        cases h1 : cs[i]? with
        | none =>
          cases h2 : ds[i]? with
          | none => rfl
          | some c =>
            have h0 := hlookup []
            rw [h1,h2] at h0
            cases c
            simp [lookupOwn] at h0
        | some c =>
          cases h2 : ds[i]? with
          | none =>
            have h0 := hlookup []
            rw [h1,h2] at h0
            cases c
            simp [lookupOwn] at h0
          | some d =>
            congr 1
            apply ih c (List.mem_of_getElem? h1) d (hg' d (List.mem_of_getElem? h2))
            intro p
            have h := hlookup p
            simpa [h1,h2] using h
      subst l'
      subst ds
      have hn : n=n' := hb.trans hb'.symm
      subst n'
      rw [hb]

theorem run_order_independent (s : State) (hs : Good s) (ps qs : List (List ℕ))
    (h : ps.Perm qs) : run ps s = run qs s := by
  have hp := run_good_delta ps s hs
  have hq := run_good_delta qs s hs
  have he : (run ps s).1=(run qs s).1 := by
    apply good_counts_determine_state _ _ hp.1 hq.1
    intro p
    rw [run_lookup,run_lookup,h.count_eq p]
  have he' : (run ps s).2=(run qs s).2 := by
    have hc := congrArg escaped he
    omega
  exact Prod.ext he he'

theorem root_overflow_formula (l n : ℕ) (cs : List State) (hs : Good (.node l n cs)) :
    escaped (.node l n cs)=l+outgoing cs-1 ∧
      (occupied (.node l n cs) ↔ 0<l+outgoing cs) := by
  cases hs with
  | node _ _ _ h _ => simp [escaped,occupied,h]

def staticOverflow (s : State) : ℕ :=
  match s with
  | .node l _ cs => l+(cs.attach.map (fun c=>staticOverflow c.1)).sum-1
termination_by sizeOf s
decreasing_by
  have h := List.sizeOf_lt_of_mem c.property
  simp_wf
  omega

theorem staticOverflow_root (l n : ℕ) (cs : List State) :
    staticOverflow (.node l n cs) = l+(cs.map staticOverflow).sum-1 := by
  rw [staticOverflow,List.attach_map_val]

theorem good_staticOverflow (s : State) (hs : Good s) :
    escaped s=staticOverflow s := by
  induction hs with
  | node l n cs hb hg ih =>
    rw [staticOverflow_root]
    have he : cs.map escaped=cs.map staticOverflow := List.map_congr_left ih
    simp [escaped,hb,outgoing,he]

inductive Empty : State→Prop
  | node (cs : List State) (childrenEmpty : ∀ c∈cs,Empty c) : Empty (.node 0 0 cs)

theorem empty_good (s : State) (he : Empty s) : Good s := by
  induction he with
  | node cs hc ih =>
    apply Good.node
    · simp [outgoing]
      have hz : ∀ c∈cs,escaped c=0 := by
        intro c hm
        cases hc c hm with
        | node => rfl
      have he : cs.map escaped=cs.map (fun _=>0) := List.map_congr_left hz
      rw [he]
      simp
    · exact ih

theorem empty_escape (s : State) (he : Empty s) : escaped s=0 := by
  cases he with | node => rfl

theorem empty_lookup_zero (s : State) (he : Empty s) (p : List ℕ) :
    lookupOwn p s = none ∨ lookupOwn p s = some 0 := by
  induction he generalizing p with
  | node cs hc ih =>
    cases p with
    | nil => exact Or.inr rfl
    | cons i p =>
      simp only [lookupOwn]
      cases h : cs[i]? with
      | none => exact Or.inl rfl
      | some c => exact ih c (List.mem_of_getElem? h) p

theorem actual_run_from_empty (s : State) (he : Empty s) (ps : List (List ℕ)) :
    let out := run ps s
    out.2=staticOverflow out.1 ∧ Good out.1 ∧
      (∀ p, lookupOwn p s=some 0 → lookupOwn p out.1=some (ps.count p)) := by
  dsimp
  have h := run_good_delta ps s (empty_good s he)
  have hf := good_staticOverflow (run ps s).1 h.1
  have h0 := empty_escape s he
  refine ⟨by omega,h.1,?_⟩
  intro p hp
  rw [run_lookup,hp]
  simp

theorem empty_run_permutation (s : State) (he : Empty s) (ps qs : List (List ℕ))
    (hp : ps.Perm qs) : run ps s=run qs s :=
  run_order_independent s (empty_good s he) ps qs hp

def children : State→List State
  | .node _ _ cs => cs

def childRequests (i : ℕ) : List (List ℕ)→List (List ℕ)
  | [] => []
  | []::ps => childRequests i ps
  | (j::p)::ps => if j=i then p::childRequests i ps else childRequests i ps

theorem park_children_nil (s : State) : children (park [] s).1=children s := by
  cases s; rfl

theorem park_children_cons (j : ℕ) (p : List ℕ) (s : State) :
    children (park (j::p) s).1=(updateChild (park p) j (children s)).1 := by
  cases s with
  | node l n cs =>
    by_cases h : (updateChild (park p) j cs).2=true <;> simp [park,h,receive,children]

theorem run_child_deletion (ps : List (List ℕ)) (i : ℕ) (s : State) :
    (children (run ps s).1)[i]? =
      (children s)[i]?.map (fun c=>(run (childRequests i ps) c).1) := by
  induction ps generalizing s with
  | nil => simp [run,childRequests]
  | cons p ps ih =>
    rw [run,ih]
    cases p with
    | nil => rw [park_children_nil]; rfl
    | cons j p =>
      rw [park_children_cons,updateChild_get]
      by_cases h : j=i
      · subst j
        simp only [childRequests]
        cases hc : (children s)[i]? with
        | none => rfl
        | some c => rfl
      · simp [h,childRequests]

theorem root_incoming_after_run (s : State) (he : Empty s) (ps : List (List ℕ)) :
    let r := (run ps s).1
    escaped r=ps.count []+outgoing (children r)-1 ∧
      (occupied r ↔ 0<ps.count []+outgoing (children r)) := by
  dsimp
  have h := actual_run_from_empty s he ps
  have hl : lookupOwn [] s=some 0 := by cases he; rfl
  have hc := h.2.2 [] hl
  have hg := h.2.1
  cases hres : (run ps s).1 with
  | node l n cs =>
    rw [hres] at hc hg
    have hlocal : l=ps.count [] := by simpa [lookupOwn] using hc
    have hf := root_overflow_formula l n cs hg
    simpa [hlocal,children] using hf

theorem run_children_all (ps : List (List ℕ)) (s : State) :
    children (run ps s).1 =
      (children s).mapIdx (fun i c=>(run (childRequests i ps) c).1) := by
  apply List.ext_getElem?
  intro i
  rw [run_child_deletion,List.getElem?_mapIdx]

theorem recursive_root_deletion_overflow (s : State) (he : Empty s) (ps : List (List ℕ)) :
    (run ps s).2 = ps.count []+
      ((children s).mapIdx (fun i c=>(run (childRequests i ps) c).2)).sum-1 := by
  have hroot := (root_incoming_after_run s he ps).1
  have hd := run_good_delta ps s (empty_good s he)
  have hzero := empty_escape s he
  have hc (c : State) (hm : c∈children s) : Empty c := by
    cases he with | node cs h => exact h c hm
  have heq :
    (children (run ps s).1).map escaped =
      (children s).mapIdx (fun i c=>(run (childRequests i ps) c).2) := by
    rw [run_children_all]
    apply List.ext_getElem?
    intro i
    rw [List.getElem?_map,List.getElem?_mapIdx,List.getElem?_mapIdx]
    cases h : (children s)[i]? with
    | none => rfl
    | some c =>
      have hce := hc c (List.mem_of_getElem? h)
      have hce0 := empty_escape c hce
      have hchild := run_good_delta (childRequests i ps) c (empty_good c hce)
      simp only [Option.map_some,Option.some.injEq]
      omega
  rw [outgoing,heq] at hroot
  omega
theorem validity_preserved (ps : List (List ℕ)) (p : List ℕ) (s : State) :
    lookupOwn p (run ps s).1 ≠ none ↔ lookupOwn p s ≠ none := by
  rw [run_lookup]
  cases lookupOwn p s <;> simp

theorem recursive_root_success_iff (s : State) (he : Empty s) (ps : List (List ℕ)) :
    (run ps s).2=0 ↔ ps.count []+
      ((children s).mapIdx (fun i c=>(run (childRequests i ps) c).2)).sum≤1 := by
  rw [recursive_root_deletion_overflow s he ps]
  omega

end TreeParking
#print axioms TreeParking.receive_delta
#print axioms TreeParking.root_receive_good
#print axioms TreeParking.update_child_good_delta
#print axioms TreeParking.park_good_delta
#print axioms TreeParking.updateChild_get
#print axioms TreeParking.park_lookup
#print axioms TreeParking.run_good_delta
#print axioms TreeParking.run_lookup
#print axioms TreeParking.good_counts_determine_state
#print axioms TreeParking.run_order_independent
#print axioms TreeParking.root_overflow_formula
#print axioms TreeParking.staticOverflow_root
#print axioms TreeParking.good_staticOverflow
#print axioms TreeParking.empty_good
#print axioms TreeParking.empty_escape
#print axioms TreeParking.empty_lookup_zero
#print axioms TreeParking.actual_run_from_empty
#print axioms TreeParking.empty_run_permutation
#print axioms TreeParking.park_children_nil
#print axioms TreeParking.park_children_cons
#print axioms TreeParking.run_child_deletion
#print axioms TreeParking.root_incoming_after_run
#print axioms TreeParking.run_children_all
#print axioms TreeParking.recursive_root_deletion_overflow
#print axioms TreeParking.validity_preserved
#print axioms TreeParking.recursive_root_success_iff
