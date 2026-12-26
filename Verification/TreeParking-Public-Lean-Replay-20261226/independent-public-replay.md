# TreeParking independent immutable public source and compiled-object replay PASS (2026-12-26 UTC)

Immutable GitHub commit 1830ae7911eb9f2029898c03c3f0d9d94f23ba3a, folder Combinatorics/Bruner-Panholzer-Recursive-Increasing-Tree-Parking-Bessel-Enumeration-Sharp-Asymptotics-20261226/formal-root-deletion-overflow. All eleven exact immutable base64 blobs independently fetched, reconstructed Git SHA1(blob header + original bytes) and SHA256, all eleven Git blob IDs match, ten manifest SHA256 entries match, nine actual dependency HEADs equal public manifest. Direct public theorem proof bytes elaborated EXIT0 3.247s with only pinned package libraries. Exact public theorem and Check bytes match fresh root public object dir fresh object directory byte-for-byte. Independently fed actual immutable public Check bytes to Lean with that fresh object and pinned libraries only; EXIT0 2.969s, 26 theorem signatures and 26+26 standard-only or no-axiom reports (two axiom-free, two propext-only, six propext/Quot.sound, others standard all three), no sorryAx, no warnings. Root fresh object 1066560 B SHA256 576be78f827041edfb41e068a7858fea24786ad4c724c91cd18cf8e33449d7eb, proof log 57885034ebc46d33033ed93e20aa9285d81f654e666a13b22c823117c933ddcc, Check log cc2335794977a8e0ed04ebdd3548edb3a56349d69779ef1fd2f6a3c1b9382f6c. Lean4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a.

Formal scope exact actual recursive local mechanics with arbitrary finite rooted child list, path-addressed valid preferences, incoming/overflow balance and real per-car recursion, preference multiplicity and permutation invariance, exact recursive root deletion and success criterion. No labelled increasing tree EGF counting, multinomial weights, analytic theorem or complete enumeration formal claim. No human review, no priority guarantee. No GitHub writes.

## Exact immutable source hashes and pinned dependency verification
```
Check.lean 2191 073c65a5e2528364170a92cb3c6bb8d9e07a6cf4 e5ea8255216e5aa5a916785ea979288adfe95b04f971463d1888e153ae235c60
README.md 1071 b0468ed423ff3c65a708ca75f3ebde34626eef06 fce60eb668f3ef695b41fdc8db4613aeb9c28bbfee23f8ab3bf9545ce85099f5
SHA256SUMS 829 e1bafa0b926837d6ca7983b4e37c1348dcedccff a8867b15759ad10f63a224d8ab3f40b41486021c82f7256806147fd91254fdcf
TreeParking.lean 15841 1888b102dd373cf1167ce2af7131200b43d5dcf2 ff028e3f612e6202d3784355c3f294a190963fe31140a95048538bc0b81beae0
author-check.md 11059 c38570e36f20f835e82b54b8b6579e63dfde5167 58a6f8fe7197c64d64ec589a944ced3053a5c48d9929900f9a11c121a28ce24c
build.sh 1636 fae3a6991f8c7ce338d82d47e01d91a797406e92 6b2903d24018fddb788b7f70afee765ca5d2720df9f813ca6e6bc9d25408ce57
independent-importer-check.md 10471 44d0184d6f096032341277cdfeb9e7fe3657b9c1 28b789e11fad58c3458781ed61a04cf1f5f4817fc55fa1aa8314b601df87286d
independent-local-replay.md 1101 9fe87b295d2afa842c071f513fb11da451116006 784f2aa63214414aca820b6ca0f38884e0b50502574aa9866eb8238ef3fee145
lake-manifest.json 3199 d748ae132c7e639b8ba75ed418e257fd651a9be4 53109dd2841acd5056c885eec3e6c9894ef6053bb32db123cb8589198e352e56
lakefile.lean 251 657d2f31d1f607fa2896ca19ab38e49697460972 e43b8e770ef1b082c5187a885dc5b78bba560339096a249174c23fb97400dc0f
lean-toolchain 29 2210cba4ff1d0d6de554d9ae30e6beec4639726a 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
MANIFEST PASS
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
importGraph 4411c5f89c797401c609b3a946c8874569e69731
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
batteries bf597c77bf9b8e66720d724928207f5911533113
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5

```
## Direct immutable theorem elaboration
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

```
## Actual root fresh object and public Check importer
```
total 1076
-rw-r--r-- 1 agent agent    2191 Dec 25 19:35 Check.lean
-rw-r--r-- 1 agent agent    8105 Dec 25 19:36 Check.log
-rw-r--r-- 1 agent agent   15841 Dec 25 19:35 TreeParking.lean
-rw-r--r-- 1 agent agent    2172 Dec 25 19:35 TreeParking.log
-rw-r--r-- 1 agent agent 1066560 Dec 25 19:35 TreeParking.olean
e5ea8255216e5aa5a916785ea979288adfe95b04f971463d1888e153ae235c60  fresh object directory
cc2335794977a8e0ed04ebdd3548edb3a56349d69779ef1fd2f6a3c1b9382f6c  fresh object directory
ff028e3f612e6202d3784355c3f294a190963fe31140a95048538bc0b81beae0  fresh object directory
57885034ebc46d33033ed93e20aa9285d81f654e666a13b22c823117c933ddcc  fresh object directory
576be78f827041edfb41e068a7858fea24786ad4c724c91cd18cf8e33449d7eb  fresh object directory
EXACT_PUBLIC_PROOF_AND_CHECK_MATCH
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

