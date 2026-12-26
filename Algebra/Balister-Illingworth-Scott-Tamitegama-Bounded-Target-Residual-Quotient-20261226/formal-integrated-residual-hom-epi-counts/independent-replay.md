# Independent cold Lean replay — PASS
Date Dec26 2026. Reviewer not source author. All three exact modules recompiled in a fresh isolated object directory, followed by standalone importer. Exact original wrapper, not a modified build. Prior manual independent compilation also passed and produced identical object hashes. No repo edits; write access granted only for private temporary build. No public clean checkout claim.

Exact source SHA256 and UTF-8 bytes independently verified after restoring:
- BISTIntegrated.lean 10191 a66025e58e289626c864b36495f9c469dfab243cb3459e8452d1f3448a66e48e (note [private source locator omitted]).
- BISTOverlap.lean 18678 8380a2514bc12e71e44c82a5729b01a59db827ef5f69654bb759785bb9006a44 (exact earlier local recovered source, copied fresh after hash).
- BISTMajority.lean 14525 4e4de6a1db23a7d4d9d44a10e3fcaf7d7364fd642354e18916522e686d147c24 (exact earlier local recovered source, copied fresh after hash).
- Check.lean 1625 4d6fb09d7d1a14d0f5988c352b558b4b397a44251597aeafe5853677576f3d58 (note [private source locator omitted]).
- build.sh 1670 9484e316cf334a4be64ae6fe2f1813a83df62c4697f04ec3ac3db02d78350442 (note [private source locator omitted]).

Lean 4.30.0-rc1 x86_64 Linux commit 714601baf118066cbf3f282361339c6d06665b2a. All nine dependency git HEADs verified by exact wrapper and independently listed:
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
batteries bf597c77bf9b8e66720d724928207f5911533113
importGraph 4411c5f89c797401c609b3a946c8874569e69731
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf

Exact wrapper exited 0, fresh object directory <fresh-build-dir>, source staging <fresh-build-dir> Manual first pass independently compiled same exact modules; same object outputs. Exact logs:
BISTOverlap.log 3245 SHA0ca02ac3a6e9df9dbb330490a8a0ddd00fd8dd1668dc3b06db9a17b9bc016ddb, 35 axiom reports.
BISTMajority.log 1856 SHA6a6455c27f75004169f5d757c62c7e6153fc115d33e08a740d0f3f61d74c740c, 21 axiom reports.
BISTIntegrated.log 1641 SHA0f32045b5a314e80614d998a889a55875f2f26c3df6e0a61263eadfcca40c375, 17 axiom reports.
Check.log 7717 SHA302834c4333fbd7c4bfe658194abbf923265621a0dd9cafe6c1897f97c110a93, 17 actual #check signatures and 17 axiom reports.
BISTOverlap.olean 885864 SHA2f3f6a15a6c4615b79ad8d8cb11343383d5a7cdd797e8fc4f516901021d961a2.
BISTMajority.olean 702376 SHAe720428d40519143996e98e0cd5bba9ce0140c8e82ffb91d06db6a65515550f5.
BISTIntegrated.olean 415784 SHAce8d66d56c3b4de2b5b30bd90fda1560089e634e66bf164f376f9ce41cb299ed.
All reports use only propext, Quot.sound and where required Classical.choice; no sorryAx, extra axioms, unsafe, admit, native_decide or compiler warning/error observed. Standalone importer executed exact #check/#print definitions from fresh objects.

## Actual theorem scope
Finite groups G,H (not necessarily commutative), finite queried pair set Q. StopConditions Q k assumes k>0, no stopping set D of size k..2k inclusive, 4k≤|G|≤10k. Stopping predicate examines three positions a,b,ab of each queried pair and excludes a unique bad position in sense of membership (including repeated positions as defined). Hit Q H is a strong explicit universal premise: every f:G→H consistent on Q has 40 times its full-domain-pair violations cardinality < |G|². Not proved that a random or small query sample satisfies Hit or StopConditions, no probability concentration/VC theorem or runtime guarantee.

BISTMajority.correctedHom uses mode of ratio f(ax)f(x)^−1 with correction theorem when six times violations < |G|². Integrated Hit gives this and discrepancy_small yields 10*|bad(f,corrected)|<|G|≤10k, so differences have size<k. By disagreement_stopping and common_bad_small they lie in one common Q-dependent bad set (<k), simultaneously for all consistent maps/targets. All true homs satisfy consistency; corrected_true recovers exactly by half-distance separation, so correction onto actual Hom(G,H). Hamming relation 4*|bad(a,b)|<|G| iff corrected homs equal, with common bad cardinality ensuring strict separation. Setoid and quotient over all consistent functions, rather than an arbitrarily selected subset, and actual equivalence clusterEquivHom, hence exact cardinality of all homomorphisms. Properly not labeled as a concrete enumeration algorithm; Quotient.out/Classical choice and all Finset powerset constructions noncomputable.

For each cluster representative (arbitrary quotient representative), retained observed rows are image values with strict overlap score >|G|/2; closure equals exact corresponding corrected hom range by deterministic observed recovery. Thus cluster subset whose retained closure is top corresponds bijectively to genuinely surjective homomorphisms (not merely arbitrary maps or epi assumption), yielding exact cardinality of Epi(G,H). No actual numeric count for unspecified finite groups.

For finite indexed family T_i of finite groups, Hit for each target and same StopConditions. Family cluster index contains every cluster for each target, correction enumerates all actual homs. Residual definition = intersection over all i and ALL monoid homs G→*T_i of their kernels, not only epis or unrestricted universal residual over every finite target. It is normal, combined corrected map has kernel exactly this. Common bad set works uniformly across family. Combined observed representative rows recover the combined hom image under subgroup closure via four-times-error threshold. Quotient group by residual is multiplicatively equivalent to that recovered subgroup, using quotientKernelEquivRange. This is actual conditional end-to-end semantic theorem about a finite family, with no computational runtime, hardware, probability/VC or random-query existence claim. No independent external priority or public clean build implied.

Verdict PASS for exact frozen conditional proof and importer. Further assertions about probability, sample complexity, VC/runtime, or generalized unbounded families must be separately proved, not attributed to this Lean result.
