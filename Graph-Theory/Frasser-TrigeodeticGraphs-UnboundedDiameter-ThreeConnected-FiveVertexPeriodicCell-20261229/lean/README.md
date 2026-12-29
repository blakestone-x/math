Reproduce using `bash build.sh` with exact pinned Lean and built dependencies (CLONECHAIN_DEPS if needed).

# Frasser Q3 actual local window geodesic certificate formalization



Actual mathematical theorem: literal SimpleGraph on Fin85 encoding cells -8..8 each five types, exactly six internal and three forward edge types. Source cell0 corresponds flattened cell8, target displacement k=Fin9 index minus4. Finite inductive Walks type length-specific, Fintype cardinal recurrence exactly matches graph neighbor walk counts, lengthWalkEquiv actual Mathlib Walk length subtype bijection, distance minimality by shortest walk and zero smaller counts, reversal cardinal equivalence, Geodesics actual subtype of graph Walk length=dist AND IsPath (shortest walk automatically simple via Mathlib). window_local_geodesics proves exact distance and positive number of actual shortest simple paths ≤3 for all 225 ordered type/displacement cases. window_strict_witness proves source 0_1 to 2_2 distance5 exactly3. window_table_upper and window_table_attained prove each of nine displacement maximum distances [7,6,5,4,2,4,5,6,7] and max counts [1,2,3,2,1,2,3,2,1], independently attained. This is full exact finite local certificate (not arithmetic surrogate). Infinite lift radius bound, long-path potentials/uniqueness, finite cyclic quotient, connectivity and unbounded diameter remain prose. No full Q3 formally verified or external review claim.

Hashes, report distribution and checked signatures:
     36 [propext, Classical.choice, Quot.sound]
      2 [propext, Quot.sound]
      8 [propext]
      2 none
eb605b0a96198e38cd214fd020d269d481a40bf94006ba271c614a13ec63dede  WalkCount.lean
4ff6a8054b732297023d6af35b949f1129203933973f25ac1f4e7684c3511dfd  Window.lean
9a4bb03a523f4e1b66617a22d6fc80da1c9785cb3325950bf6d1234a67e2640a  Certificate.lean
92709e12984fe0341dce18d0bc00a51bf3ae54d9d34dce97ab82da900639c5a6  Sparse.lean
72fb69be1c4e40b9891acd9875b871378e39b69d4feb57e2e5637bd80e4e3045  Bijection.lean
0cc21ff362f6c0bfdd1e58e086877748afd2d73694bff96795ea3ba9c8bea4c0  Verify.lean
6bdc36165384c830f09b0e60ba20cb01dc1ac30610728831689123a67d1ad09a  Local.lean
3648cd725320b83de90b64bbff295c201cfe194cc6780aaa3ca64263bb034409  Geo.lean
62b1798fe37a73de5094dffa45e39184d568a1396a4e398aaf28c7099c9a4598  CheckFrasser.lean
87b7901ae52d671b4725f071af8b53b1cd3304d2e8b4b1c6ce0db4459fd2360f  build.sh
'Frasser.local_max_attained' depends on axioms: [propext, Classical.choice, Quot.sound]
'Frasser.window_table_attained' depends on axioms: [propext, Classical.choice, Quot.sound]
Frasser.window_local_geodesics (a : Fin 5) (k : Fin 9) (b : Fin 5) :
  Frasser.win.dist (Frasser.source a) (Frasser.target k b) = Frasser.localDist a k b ∧
    0 < Nat.card (Frasser.Geodesics Frasser.win (Frasser.source a) (Frasser.target k b)) ∧
      Nat.card (Frasser.Geodesics Frasser.win (Frasser.source a) (Frasser.target k b)) ≤ 3
Frasser.window_strict_witness :
  Frasser.win.dist (Frasser.source 1) (Frasser.target 6 2) = 5 ∧
    Nat.card (Frasser.Geodesics Frasser.win (Frasser.source 1) (Frasser.target 6 2)) = 3
Frasser.window_table_upper (a : Fin 5) (k : Fin 9) (b : Fin 5) :
  Frasser.win.dist (Frasser.source a) (Frasser.target k b) ≤ Frasser.maxDistance k ∧
    Nat.card (Frasser.Geodesics Frasser.win (Frasser.source a) (Frasser.target k b)) ≤ Frasser.maxCount k
Frasser.window_table_attained (k : Fin 9) :
  (∃ a b, Frasser.win.dist (Frasser.source a) (Frasser.target k b) = Frasser.maxDistance k) ∧
    ∃ a b, Nat.card (Frasser.Geodesics Frasser.win (Frasser.source a) (Frasser.target k b)) = Frasser.maxCount k
PASS proof module and standalone importer, author and director fresh replays. 24 theorem declarations /48 reports; no warnings or admissions.
