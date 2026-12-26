# Independent exact Lean artifact replay: LabelledTreeDeletion
26 December 2026 UTC. Recovery3 independent referee. PASS, local dependency-pinned fresh build and actual proposition-scope audit. No GitHub write; no claim of public clean-checkout replay or full parking enumeration.

## Exact sources
Recovered all 3 text files from their frozen durable notes, copied exact bytes to newly allocated stage /tmp/labelled-deletion-recovery3.SUaqOG, and independently ran sha256sum and wc -c:
- LabelledTreeDeletion.lean: 23375 B, b4f5722ddf35c892908fc36aa8cdfee878826022bd87f08e92fea75ef2d3b482.
- Check.lean: 3834 B, 652cf823fabdcdbd3f4d2c2982d145ddddf32bde0d6cff7ca149fc52176e1e29.
- build.sh: 1665 B, 7f4d04f92ec517e745de978d7c7c8941e3ae426cb083427a2ff7cd5e280e10b9.
All match assigned exact hashes. Source files transferred from /agent_notes/Bruner-Panholzer-Recursive-Parking-Labelled-Tree-Decomposition-Multinomial-Lean-PASS-20261226.lean, corresponding -Check-20261226.lean and -Build-20261226.sh note paths. No prebuilt proof objects used.

## Build
Used Lean 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, actual executable /workspace/scratch/01fd41cb57a8/lean-4.30.0-rc1-linux/bin/lean. Dependencies actual /workspace/scratch/01fd41cb57a8/simplex-pegden-cold/.lake/packages. Independently git rev-parse HEAD verified all 9 dependency pins:
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
batteries bf597c77bf9b8e66720d724928207f5911533113
importGraph 4411c5f89c797401c609b3a946c8874569e69731
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf.

Ran exact build.sh with LEAN_BIN and LABELLED_TREE_DELETION_DEPS pointing at above. Wrapper allocated distinct fresh object directory /tmp/labelled-tree-deletion-build.i5Vqbi, initial listing confirmed only 2 source copies and empty active log; LEAN_PATH set to fresh directory plus pinned dependency library dirs. Compiled with lean -j1 --root=objectdir -o LabelledTreeDeletion.olean LabelledTreeDeletion.lean and imported from separately run Check.lean. Both exit 0; wrapper prints PASS. Dependency library objects are reused pinned installations, not freshly compiled Mathlib, and full public repo checkout is not claimed.
Object 817976 B, SHA 1ea5a353adfbff50357d3f9d767e3f41d39a5425e8b4fddb9bfd6553aaa503ae.
Proof log 3476 B SHA 12e36b5a9c63ac6eaa5e074c979bed9b421af54006b91eb5395edb5e3ac95b97.
Importer log 10789 B SHA 2b8cba1bdb730cb5016b2ec07ad2d0f8694f9a1757315766.
Independent regex scanned all printed axiom rows: 36 in proof, 36 in separate importer, exactly standard propext, Quot.sound, Classical.choice union. Checked 36 #check commands in importer. No sorry, admit, axiom, unsafe, native_decide tokens in proof. Output contains no sorryAx or unrecognized axiom. No claims about axioms of all Mathlib independent of this theorem.

## Proposition audit
Tree n is actual subtype of functions Fin(n+1) → Fin(n+1) with p(0)=0 and p(i)<i for nonzero i, hence a rooted increasing tree with n nonroot labels. This forces all parent chains to reach 0, prohibits cycles and is not an assumed abstract counting label. branch follows strictly smaller parents recursively to first child of 0. Rep n is actual idempotent r with r(0)=0, nonzero labels never map to 0, r(i)≤i. It gives authentic blocks with least element fixed and singleton 0, in correspondence to partitions of n nonroot vertices. Forest requires inner parent j=i at block minimum, otherwise j<i and remains within same block. splitTree and attachForest satisfy both inverse laws on these subtypes; not merely equal cardinalities. BlockOrder is order isomorphism to Fin(card block), with minimum maps from 0 and block choices biject with Tree (card−1). Empty nonfixed blocks have factorial weight 0!=1, root zero weight 0!=1. ParentChoices independent array has i+1 possible parents for ith nonroot label, so card(Tree n)=n! also n=0. Partition count sums product of factorial weights over actual representatives once each; weighted_labelled_root_deletion arbitrary CommSemiring factorization uses actual block-local choice weights and exact bijections to sum all trees. It does not assume cardinality formulas.
Car preference f is actual labelled assignment Fin m → J; carMultiplicities is sum of one-hot Finsupp vectors, and exact equality to countVector k iff each fiber cardinality k j. preference_multinomial proves cardinal of filtered assignments equals Nat.multinomial over J when ∑ k=m, via coefficient extraction in MvPolynomial J ℕ. labelled_car_count_factorial uses Nat.multinomial_spec to prove factorial product times count = m!, including empty and zero fibers under the supplied sum condition. All are meaningful nonvacuous combinatorial statements and imported #checks match. 
Strict scope: actual labelled recursive-tree root deletion bijection, per-block relabeling/count, generic multiplicative weight identity, actual labelled-car occupancy multinomial. There is no parking dynamics/check of success or overflow, no parking enumeration EGF/PDE correspondence, no probability limit or Bessel/Lambert-W law in this module. The full project should not be labelled Lean-proved from this artifact alone.

PASS exact local fresh independent replay under the recorded pinned dependencies.
