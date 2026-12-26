# TreeParking author direct Lean elaboration PASS (2026-12-26 UTC)

Exact source frozen source 15841 B SHA256 ff028e3f612e6202d3784355c3f294a190963fe31140a95048538bc0b81beae0. Exact Check stem -Check-20261226.lean 2191 B SHA256 e5ea8255216e5aa5a916785ea979288adfe95b04f971463d1888e153ae235c60. Wrapper stem -Build-20261226.sh 1636 B SHA256 6b2903d24018fddb788b7f70afee765ca5d2720df9f813ca6e6bc9d25408ce57.

Finite actual rooted-tree online parking semantics: arbitrary finite child lists, path-addressed driver preferences, recursive child insertion and upward escape flag. A node state stores count of preferences and count of incoming cars; occupied iff incoming>0, escaped=incoming−1. On a root arrival, first incoming occupies and all subsequent emit; direct requests increment local count, child emitted requests propagate without incrementing local preference count. Formal invariant: at every node incoming=local preference count+sum immediate children's escaped counts; preserved by every actual online arrival. Valid tree paths tracked via lookupOwn and remain exactly valid; per-node local preference multiplicity from list count proven (invalid addresses silently ignored, but manuscript only uses valid paths). Actual root emitted-count delta equals escaped count delta for every run. From initially empty tree, final emitted escape count equals recursively computed staticOverflow (bottom-up local count+children's overflow−1), every node multiplicity matches actual request counts. Stronger result, entire final state and emitted count unchanged under arbitrary permutation of driver sequence. Exact child deletion semantics: each immediate subtree result equals independently running the subsequence of preferences in that subtree, first address removed, not just an equal aggregate. This gives actual final root emitted-overflow recurrence (run ps s).2 = count [] ps + sum child-specific standalone emitted overflows −1, success iff that sum≤1. All statements apply every finite rooted tree represented in child order (source increasing-label family can be represented by arbitrary fixed child ordering; labels not necessary for local semantics). This is the finite root-deletion argument in manuscript frozen source Does NOT formalize labelled increasing-tree enumeration, SET factorial combinatorial coefficients, multinomial labelled-car weights, mapping to the previously formalized generating PDE, logarithm/Lagrange extraction or asymptotics. No claim whole original enumeration Lean formalized. 

Exact source twice elaborated EXIT0, no warnings. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a. 26 theorem signatures, standard-only reports; two axiom-free, two propext-only, six propext/Quot.sound, remaining standard all three. No sorryAx or unsupported assumptions. Root fresh compilation pending, no public replay claim, no GitHub writes. Actual signature and report replay EXIT0 3.244842546s:
```
'TreeParking.receive_delta' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.root_receive_good' depends on axioms: [propext, Quot.sound]
'TreeParking.update_child_good_delta' depends on axioms: [propext, Quot.sound]
'TreeParking.park_good_delta' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.updateChild_get' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.park_lookup' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.run_good_delta' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.run_lookup' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.good_counts_determine_state' depends on axioms: [propext, Quot.sound]
'TreeParking.run_order_independent' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.root_overflow_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.staticOverflow_root' depends on axioms: [propext, Quot.sound]
'TreeParking.good_staticOverflow' depends on axioms: [propext, Quot.sound]
'TreeParking.empty_good' depends on axioms: [propext, Quot.sound]
'TreeParking.empty_escape' does not depend on any axioms
'TreeParking.empty_lookup_zero' depends on axioms: [propext]
'TreeParking.actual_run_from_empty' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.empty_run_permutation' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.park_children_nil' does not depend on any axioms
'TreeParking.park_children_cons' depends on axioms: [propext]
'TreeParking.run_child_deletion' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.root_incoming_after_run' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.run_children_all' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.recursive_root_deletion_overflow' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.validity_preserved' depends on axioms: [propext, Classical.choice, Quot.sound]
'TreeParking.recursive_root_success_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
TreeParking.receive_delta (d : Bool) (s : TreeParking.State) :
  TreeParking.escaped (TreeParking.receive d s).1 = TreeParking.escaped s + (TreeParking.receive d s).2.toNat
TreeParking.root_receive_good (s : TreeParking.State) (hs : TreeParking.Good s) :
  TreeParking.Good (TreeParking.receive true s).1
TreeParking.update_child_good_delta (f : TreeParking.State → TreeParking.State × Bool)
  (hf :
    ∀ (s : TreeParking.State),
      TreeParking.Good s →
        TreeParking.Good (f s).1 ∧ TreeParking.escaped (f s).1 = TreeParking.escaped s + (f s).2.toNat)
  (i : ℕ) (cs : List TreeParking.State) (hcs : ∀ c ∈ cs, TreeParking.Good c) :
  (∀ c ∈ (TreeParking.updateChild f i cs).1, TreeParking.Good c) ∧
    TreeParking.outgoing (TreeParking.updateChild f i cs).1 =
      TreeParking.outgoing cs + (TreeParking.updateChild f i cs).2.toNat
TreeParking.park_good_delta (p : List ℕ) (s : TreeParking.State) (hs : TreeParking.Good s) :
  TreeParking.Good (TreeParking.park p s).1 ∧
    TreeParking.escaped (TreeParking.park p s).1 = TreeParking.escaped s + (TreeParking.park p s).2.toNat
TreeParking.updateChild_get (f : TreeParking.State → TreeParking.State × Bool) (i j : ℕ) (cs : List TreeParking.State) :
  (TreeParking.updateChild f i cs).1[j]? = if i = j then Option.map (fun c => (f c).1) cs[j]? else cs[j]?
TreeParking.park_lookup (p q : List ℕ) (s : TreeParking.State) :
  TreeParking.lookupOwn q (TreeParking.park p s).1 =
    Option.map (fun n => n + if p = q then 1 else 0) (TreeParking.lookupOwn q s)
TreeParking.run_good_delta (ps : List (List ℕ)) (s : TreeParking.State) (hs : TreeParking.Good s) :
  TreeParking.Good (TreeParking.run ps s).1 ∧
    TreeParking.escaped (TreeParking.run ps s).1 = TreeParking.escaped s + (TreeParking.run ps s).2
TreeParking.run_lookup (ps : List (List ℕ)) (q : List ℕ) (s : TreeParking.State) :
  TreeParking.lookupOwn q (TreeParking.run ps s).1 =
    Option.map (fun n => n + List.count q ps) (TreeParking.lookupOwn q s)
TreeParking.good_counts_determine_state (s t : TreeParking.State) (hs : TreeParking.Good s) (ht : TreeParking.Good t)
  (hc : ∀ (p : List ℕ), TreeParking.lookupOwn p s = TreeParking.lookupOwn p t) : s = t
TreeParking.run_order_independent (s : TreeParking.State) (hs : TreeParking.Good s) (ps qs : List (List ℕ))
  (h : ps.Perm qs) : TreeParking.run ps s = TreeParking.run qs s
TreeParking.root_overflow_formula (l n : ℕ) (cs : List TreeParking.State)
  (hs : TreeParking.Good (TreeParking.State.node l n cs)) :
  TreeParking.escaped (TreeParking.State.node l n cs) = l + TreeParking.outgoing cs - 1 ∧
    (TreeParking.occupied (TreeParking.State.node l n cs) ↔ 0 < l + TreeParking.outgoing cs)
TreeParking.staticOverflow_root (l n : ℕ) (cs : List TreeParking.State) :
  TreeParking.staticOverflow (TreeParking.State.node l n cs) = l + (List.map TreeParking.staticOverflow cs).sum - 1
TreeParking.good_staticOverflow (s : TreeParking.State) (hs : TreeParking.Good s) :
  TreeParking.escaped s = TreeParking.staticOverflow s
TreeParking.empty_good (s : TreeParking.State) (he : TreeParking.Empty s) : TreeParking.Good s
TreeParking.empty_escape (s : TreeParking.State) (he : TreeParking.Empty s) : TreeParking.escaped s = 0
TreeParking.empty_lookup_zero (s : TreeParking.State) (he : TreeParking.Empty s) (p : List ℕ) :
  TreeParking.lookupOwn p s = none ∨ TreeParking.lookupOwn p s = some 0
TreeParking.actual_run_from_empty (s : TreeParking.State) (he : TreeParking.Empty s) (ps : List (List ℕ)) :
  have out := TreeParking.run ps s;
  out.2 = TreeParking.staticOverflow out.1 ∧
    TreeParking.Good out.1 ∧
      ∀ (p : List ℕ), TreeParking.lookupOwn p s = some 0 → TreeParking.lookupOwn p out.1 = some (List.count p ps)
TreeParking.empty_run_permutation (s : TreeParking.State) (he : TreeParking.Empty s) (ps qs : List (List ℕ))
  (hp : ps.Perm qs) : TreeParking.run ps s = TreeParking.run qs s
TreeParking.park_children_nil (s : TreeParking.State) :
  TreeParking.children (TreeParking.park [] s).1 = TreeParking.children s
TreeParking.park_children_cons (j : ℕ) (p : List ℕ) (s : TreeParking.State) :
  TreeParking.children (TreeParking.park (j :: p) s).1 =
    (TreeParking.updateChild (TreeParking.park p) j (TreeParking.children s)).1
TreeParking.run_child_deletion (ps : List (List ℕ)) (i : ℕ) (s : TreeParking.State) :
  (TreeParking.children (TreeParking.run ps s).1)[i]? =
    Option.map (fun c => (TreeParking.run (TreeParking.childRequests i ps) c).1) (TreeParking.children s)[i]?
TreeParking.root_incoming_after_run (s : TreeParking.State) (he : TreeParking.Empty s) (ps : List (List ℕ)) :
  have r := (TreeParking.run ps s).1;
  TreeParking.escaped r = List.count [] ps + TreeParking.outgoing (TreeParking.children r) - 1 ∧
    (TreeParking.occupied r ↔ 0 < List.count [] ps + TreeParking.outgoing (TreeParking.children r))
TreeParking.run_children_all (ps : List (List ℕ)) (s : TreeParking.State) :
  TreeParking.children (TreeParking.run ps s).1 =
    List.mapIdx (fun i c => (TreeParking.run (TreeParking.childRequests i ps) c).1) (TreeParking.children s)
TreeParking.recursive_root_deletion_overflow (s : TreeParking.State) (he : TreeParking.Empty s) (ps : List (List ℕ)) :
  (TreeParking.run ps s).2 =
    List.count [] ps +
        (List.mapIdx (fun i c => (TreeParking.run (TreeParking.childRequests i ps) c).2) (TreeParking.children s)).sum -
      1
TreeParking.validity_preserved (ps : List (List ℕ)) (p : List ℕ) (s : TreeParking.State) :
  TreeParking.lookupOwn p (TreeParking.run ps s).1 ≠ none ↔ TreeParking.lookupOwn p s ≠ none
TreeParking.recursive_root_success_iff (s : TreeParking.State) (he : TreeParking.Empty s) (ps : List (List ℕ)) :
  (TreeParking.run ps s).2 = 0 ↔
    List.count [] ps +
        (List.mapIdx (fun i c => (TreeParking.run (TreeParking.childRequests i ps) c).2) (TreeParking.children s)).sum ≤
      1

```
