# TreeParking independent local compiled-object importer PASS (2026-12-26 UTC)

Actual fresh root object fresh object directory independently inspected. Exact Check.lean imported with actual fresh object and pinned dependency libraries only; EXIT0 2.654s. All 26 statements and 26 standard-only dependency reports (two axiom-free, two propext-only, six propext and Quot.sound, others all standard); no sorryAx or warnings. Exact object and source hashes:
TreeParking.lean 15841 B SHA256 ff028e3f612e6202d3784355c3f294a190963fe31140a95048538bc0b81beae0
Check.lean 2191 B SHA256 e5ea8255216e5aa5a916785ea979288adfe95b04f971463d1888e153ae235c60
TreeParking.olean 1066560 B SHA256 576be78f827041edfb41e068a7858fea24786ad4c724c91cd18cf8e33449d7eb
TreeParking.log 2172 B SHA256 57885034ebc46d33033ed93e20aa9285d81f654e666a13b22c823117c933ddcc
Check.log 8105 B SHA256 cc2335794977a8e0ed04ebdd3548edb3a56349d69779ef1fd2f6a3c1b9382f6c

Lean4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and nine dependencies pinned as in wrapper. Actual recursively defined arbitrary finite rooted-child tree process, dynamic balance and output delta, actual local preference counts, entire final-state and escaped-count permutation invariance, actual recursive bottom-up overflow, exact child deletion by filtered requests, root overflow formula and success criterion. No labelled increasing tree EGF assembly, multinomial weights, analytic theorem or complete parking enumeration formal claim. No immutable public replay yet, no external peer review or priority guarantee. No GitHub writes.

Actual importer:
```
total 1076
-rw-r--r-- 1 agent agent    2191 Dec 25 19:27 Check.lean
-rw-r--r-- 1 agent agent    8105 Dec 25 19:27 Check.log
-rw-r--r-- 1 agent agent   15841 Dec 25 19:27 TreeParking.lean
-rw-r--r-- 1 agent agent    2172 Dec 25 19:27 TreeParking.log
-rw-r--r-- 1 agent agent 1066560 Dec 25 19:27 TreeParking.olean
e5ea8255216e5aa5a916785ea979288adfe95b04f971463d1888e153ae235c60  fresh object directory
cc2335794977a8e0ed04ebdd3548edb3a56349d69779ef1fd2f6a3c1b9382f6c  fresh object directory
ff028e3f612e6202d3784355c3f294a190963fe31140a95048538bc0b81beae0  fresh object directory
57885034ebc46d33033ed93e20aa9285d81f654e666a13b22c823117c933ddcc  fresh object directory
576be78f827041edfb41e068a7858fea24786ad4c724c91cd18cf8e33449d7eb  fresh object directory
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

```

