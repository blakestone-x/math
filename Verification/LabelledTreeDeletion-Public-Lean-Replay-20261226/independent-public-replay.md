# LabelledTreeDeletion independent immutable public source and fresh-object replay PASS (2026-12-26 UTC)

Immutable commit 9e85ba455e975553d583fc4eaf35d45ec516ae2f, Combinatorics/Bruner-Panholzer-Recursive-Increasing-Tree-Parking-Bessel-Enumeration-Sharp-Asymptotics-20261226/formal-labelled-tree-deletion-multinomial. All ten actual Git blobs independently fetched by immutable commit and exact base64 content, not local staged files. Git SHA1(blob header plus bytes) and SHA256 recalculated for every blob; all ten Git SHA1 and all nine SHA256SUMS entries match. No standalone lake-manifest in this packet: all nine dependency HEADs verified against exact immutable build.sh pins, Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a. Actual immutable proof bytes independently fed to Lean stdin, EXIT0 and 36 standard-only axiom reports. Root separately fetched and verified immutable public GitHub bytes and built fresh object and Check from those bytes at /tmp/labelled-tree-deletion-build.9Tl6G5; I compared both source and Check directly to independently fetched public bytes, exact match. Actual public Check bytes independently imported with this fresh compiled object and nine pinned dependency libraries only; EXIT0 2.452s. 36 theorem signatures and 36+36 standard-only reports, 12 propext/Quot.sound, one propext-only, others all standard. No sorryAx or warnings. Object 817976 B SHA256 1ea5a353adfbff50357d3f9d767e3f41d39a5425e8b4fddb9bfd6553aaa503ae. Proof log 3476 B SHA256 12e36b5a9c63ac6eaa5e074c979bed9b421af54006b91eb5395edb5e3ac95b97 and Check log 10789 B SHA256 2b8cba1bdb730cb5016b2ec07afcad34e2f3d9f02ad2d0f8694f9a1757315766, actual root logs inspected after completion and equal immutable published logs. Fresh proof object, pinned dependency cache reuse, not a clean Mathlib bootstrap.

Scope: actual labelled increasing tree parent-map deletion/reassembly, representative fibres and block minima, internal order relabeling, exact factorial subtree counts, partition-weight sum n!, arbitrary semiring weighted factorization and exact actual labelled driver multinomial counts. Not integrated path-addressed parking equivalence, full labelled SET coefficient identity, or analytic/asymptotic theorem. No human peer review or priority guarantee. No GitHub writes.

## Immutable Git blob, SHA256 manifest and actual pins
```
Check.lean 3834 37d319bbef1e05bda0505aa377cefb78e509f917 652cf823fabdcdbd3f4d2c2982d145ddddf32bde0d6cff7ca149fc52176e1e29
Check.log 10789 7b3183582963dcbdc896cd6dd280196f01812792 2b8cba1bdb730cb5016b2ec07afcad34e2f3d9f02ad2d0f8694f9a1757315766
LabelledTreeDeletion.lean 23375 626c246c443e7e83cb4156fa7514523f0421ecd6 b4f5722ddf35c892908fc36aa8cdfee878826022bd87f08e92fea75ef2d3b482
LabelledTreeDeletion.log 3476 8d35fa8cdc6e4b8b71b98c54840786df90883814 12e36b5a9c63ac6eaa5e074c979bed9b421af54006b91eb5395edb5e3ac95b97
README.md 1231 2a45ad2e25cb0e2bd90e0d4523f1ea00f3822971 ca88095ce9f1ceabce529e83b70327bca1f62876e54f2eb0c77548769a0d8baf
SHA256SUMS 744 77d65797ec287aeb468ea07a4d27314275da97c1 f849afc676f50e114817d6ab12d10cb0c0accbf1b8590ba780eb755a9acf0cb4
author-receipt.md 13621 0a30b803d5c1cf97b751b917c2b421daef2c44d7 1f46f497c8f2cca0d35d5de8927b896f3ecc7547ed1a4b843ad2f1649ea378f2
build.sh 1665 035739c7971c19119a125b88cf11d5bd8a1102d9 7f4d04f92ec517e745de978d7c7c8941e3ae426cb083427a2ff7cd5e280e10b9
director-replay.md 1464 dcf14d0db895c67aa750a8af42e87c198d52a375 82d73179b8dedb7bdbc72d0c16455081e1b033b6d97f776b7618f6dc5013c09a
independent-replay.md 5523 3f5f7e17edd20baf919ef745cab8efbdb53189ba 25fc05c085c940e317bbbf64d19210d2803b1aa2701698680c8e6acd76557101
manifest verified README.md
manifest verified LabelledTreeDeletion.lean
manifest verified Check.lean
manifest verified build.sh
manifest verified author-receipt.md
manifest verified independent-replay.md
manifest verified director-replay.md
manifest verified LabelledTreeDeletion.log
manifest verified Check.log
MANIFEST PASS
WRAPPER PINS
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
batteries bf597c77bf9b8e66720d724928207f5911533113
importGraph 4411c5f89c797401c609b3a946c8874569e69731
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
README: # Lean: labelled increasing-tree root deletion and multinomial car allocations
**Status:** exact frozen source compiled by author and two independent fresh-object replays against pinned Lean 4.30.0-rc1 and nine dependencies. 36 standard-axiom checks in each module and standalone importer. No sorry/admit/new axioms. Public immutable replay not yet performed; dependencies reused, not clean bootstrap.

Actual increasing-labelled parent trees, root branch fibres, split/reassembly equivalence, exact internal block factorials, partition-weight sum n!, arbitrary commutative-semiring weighted factorization, and labelled car allocation multiplicities via multivariate polynomial coefficient extraction. Finite prerequisites for the parking generating function. **Not** an integrated formal labelled parking enumeration, path-addressed parking equivalence, combined SET coefficient identity, or asymptotic theorem.

Reproduce: set `LEAN_BIN` to Lean 4.30.0-rc1 executable and `LABELLED_TREE_DELETION_DEPS` to dependency checkout/.lake/packages with the nine pins checked by build.sh; execute `bash build.sh` here. Wrapper creates fresh object directory, compiles proof and separate importer; inspect logs. See receipts and manifest.

WRAPPER: #!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
deps="${LABELLED_TREE_DELETION_DEPS:-$here/.lake/packages}"
lean_bin="${LEAN_BIN:-lean}"
command -v "$lean_bin" >/dev/null
"$lean_bin" --version | grep -F 'commit 714601baf118066cbf3f282361339c6d06665b2a'
packages=(
  'Cli f7d0ca7c926cdde0562af20394dd25d028b839a5'
  'LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843'
  'Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057'
  'aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21'
  'batteries bf597c77bf9b8e66720d724928207f5911533113'
  'importGraph 4411c5f89c797401c609b3a946c8874569e69731'
  'mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2'
  'plausible 264309b5c0c10e569025a53ab6440a45c03133e4'
  'proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf'
)
obj="$(mktemp -d "${TMPDIR:-/tmp}/labelled-tree-deletion-build.XXXXXX")"
lp="$obj"
for spec in "${packages[@]}"; do
  read -r name expected <<<"$spec"
  path="$deps/$name"
  actual="$(git -C "$path" rev-parse HEAD)"
  [[ "$actual" == "$expected" ]] || { echo "Wrong dependency pin $name: $actual"; exit 1; }
  lib="$path/.lake/build/lib/lean"
  [[ -d "$lib" ]] && lp="$lp:$lib"
done
export LEAN_PATH="$lp"
modules=(LabelledTreeDeletion)
for name in "${modules[@]}"; do
  cp "$here/$name.lean" "$obj/$name.lean"
done
cp "$here/Check.lean" "$obj/Check.lean"
cd "$obj"
echo "Fresh proof build directory $obj"
for name in "${modules[@]}"; do
  "$lean_bin" -j1 --root="$obj" -o "$name.olean" "$name.lean" 2>&1 | tee "$name.log"
  echo "EXIT0 $name"
done
"$lean_bin" -j1 --root="$obj" Check.lean 2>&1 | tee Check.log
echo "PASS proof module and standalone importer; logs and objects $obj"


```

## Direct downloaded-public proof elaboration
```
'LabelledTreeDeletion.branch_zero' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_nonzero' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_le' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_parent_root' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_fixed' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_idem' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_valid' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_eq_iff_parent_root' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_along_parent' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.attach_split' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.attach_branch' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.split_attach' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.rep_blocks_partition' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.rep_block_minimum' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.inner_parent_in_block' depends on axioms: [propext]
'LabelledTreeDeletion.labelled_root_deletion_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.recursive_tree_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_root_deletion_factorial' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.blockOrder_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.blockOrder_root_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.chosen_member' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_block_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.block_empty_of_not_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.block_zero_singleton' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.block_factorial_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.partition_factorial_weights' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_root_deletion_partition_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_root_deletion_partition_factorial' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'LabelledTreeDeletion.weighted_labelled_root_deletion' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.product_variable_powers' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.carMultiplicity_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.countVector_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.countVector_as_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.preference_multinomial' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.preference_countVector_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_car_count_factorial' depends on axioms: [propext, Classical.choice, Quot.sound]

```

## Exact public Check actual fresh object import
```
total 832
-rw-r--r-- 1 agent agent   3834 Dec 25 20:05 Check.lean
-rw-r--r-- 1 agent agent      0 Dec 25 20:05 Check.log
-rw-r--r-- 1 agent agent  23375 Dec 25 20:05 LabelledTreeDeletion.lean
-rw-r--r-- 1 agent agent   3476 Dec 25 20:05 LabelledTreeDeletion.log
-rw-r--r-- 1 agent agent 817976 Dec 25 20:05 LabelledTreeDeletion.olean
652cf823fabdcdbd3f4d2c2982d145ddddf32bde0d6cff7ca149fc52176e1e29  /tmp/labelled-tree-deletion-build.9Tl6G5/Check.lean
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  /tmp/labelled-tree-deletion-build.9Tl6G5/Check.log
b4f5722ddf35c892908fc36aa8cdfee878826022bd87f08e92fea75ef2d3b482  /tmp/labelled-tree-deletion-build.9Tl6G5/LabelledTreeDeletion.lean
12e36b5a9c63ac6eaa5e074c979bed9b421af54006b91eb5395edb5e3ac95b97  /tmp/labelled-tree-deletion-build.9Tl6G5/LabelledTreeDeletion.log
1ea5a353adfbff50357d3f9d767e3f41d39a5425e8b4fddb9bfd6553aaa503ae  /tmp/labelled-tree-deletion-build.9Tl6G5/LabelledTreeDeletion.olean
EXACT_PUBLIC_PROOF_AND_CHECK_MATCH
LabelledTreeDeletion.branch_zero {n : ℕ} (p : LabelledTreeDeletion.Tree n) : LabelledTreeDeletion.branch p 0 = 0
LabelledTreeDeletion.branch_nonzero {n : ℕ} (p : LabelledTreeDeletion.Tree n) (i : LabelledTreeDeletion.V n)
  (hi : i ≠ 0) : LabelledTreeDeletion.branch p i ≠ 0
LabelledTreeDeletion.branch_le {n : ℕ} (p : LabelledTreeDeletion.Tree n) (i : LabelledTreeDeletion.V n) :
  LabelledTreeDeletion.branch p i ≤ i
LabelledTreeDeletion.branch_parent_root {n : ℕ} (p : LabelledTreeDeletion.Tree n) (i : LabelledTreeDeletion.V n) :
  ↑p (LabelledTreeDeletion.branch p i) = 0
LabelledTreeDeletion.branch_fixed {n : ℕ} (p : LabelledTreeDeletion.Tree n) (i : LabelledTreeDeletion.V n)
  (hi : ↑p i = 0) : LabelledTreeDeletion.branch p i = i
LabelledTreeDeletion.branch_idem {n : ℕ} (p : LabelledTreeDeletion.Tree n) (i : LabelledTreeDeletion.V n) :
  LabelledTreeDeletion.branch p (LabelledTreeDeletion.branch p i) = LabelledTreeDeletion.branch p i
LabelledTreeDeletion.branch_valid {n : ℕ} (p : LabelledTreeDeletion.Tree n) :
  LabelledTreeDeletion.RepValid n (LabelledTreeDeletion.branch p)
LabelledTreeDeletion.branch_eq_iff_parent_root {n : ℕ} (p : LabelledTreeDeletion.Tree n)
  (i : LabelledTreeDeletion.V n) : LabelledTreeDeletion.branch p i = i ↔ ↑p i = 0
LabelledTreeDeletion.branch_along_parent {n : ℕ} (p : LabelledTreeDeletion.Tree n) (i : LabelledTreeDeletion.V n)
  (hi : ↑p i ≠ 0) : LabelledTreeDeletion.branch p (↑p i) = LabelledTreeDeletion.branch p i
LabelledTreeDeletion.attach_split {n : ℕ} (p : LabelledTreeDeletion.Tree n) :
  LabelledTreeDeletion.attachForest (LabelledTreeDeletion.splitTree p) = p
LabelledTreeDeletion.attach_branch {n : ℕ} (f : LabelledTreeDeletion.Forest n) (i : LabelledTreeDeletion.V n) :
  LabelledTreeDeletion.branch (LabelledTreeDeletion.attachForest f) i = (↑f).1 i
LabelledTreeDeletion.split_attach {n : ℕ} (f : LabelledTreeDeletion.Forest n) :
  LabelledTreeDeletion.splitTree (LabelledTreeDeletion.attachForest f) = f
LabelledTreeDeletion.rep_blocks_partition {n : ℕ} (r : LabelledTreeDeletion.Rep n) (i : LabelledTreeDeletion.V n)
  (hi : i ≠ 0) :
  i ∈ LabelledTreeDeletion.block r (↑r i) ∧
    ↑r (↑r i) = ↑r i ∧ ↑r i ≠ 0 ∧ ∀ (j : LabelledTreeDeletion.V n), i ∈ LabelledTreeDeletion.block r j → j = ↑r i
LabelledTreeDeletion.rep_block_minimum {n : ℕ} (r : LabelledTreeDeletion.Rep n) (j : LabelledTreeDeletion.V n)
  (hj : ↑r j = j) : j ∈ LabelledTreeDeletion.block r j ∧ ∀ i ∈ LabelledTreeDeletion.block r j, j ≤ i
LabelledTreeDeletion.inner_parent_in_block {n : ℕ} (f : LabelledTreeDeletion.Forest n) (i : LabelledTreeDeletion.V n)
  (hi : (↑f).1 i ≠ i) : (↑f).2 i < i ∧ (↑f).1 ((↑f).2 i) = (↑f).1 i
LabelledTreeDeletion.labelled_root_deletion_count (n : ℕ) :
  Fintype.card (LabelledTreeDeletion.Tree n) = ∑ r, ∏ i, Fintype.card (LabelledTreeDeletion.Choices r i)
LabelledTreeDeletion.recursive_tree_card (n : ℕ) : Fintype.card (LabelledTreeDeletion.Tree n) = n.factorial
LabelledTreeDeletion.labelled_root_deletion_factorial (n : ℕ) :
  ∑ r, ∏ i, Fintype.card (LabelledTreeDeletion.Choices r i) = n.factorial
LabelledTreeDeletion.blockOrder_zero {n : ℕ} (r : LabelledTreeDeletion.Rep n) (j : LabelledTreeDeletion.V n)
  (hj : ↑r j = j) : ↑((LabelledTreeDeletion.blockOrder r j hj) 0) = j
LabelledTreeDeletion.blockOrder_root_iff {n : ℕ} (r : LabelledTreeDeletion.Rep n) (j : LabelledTreeDeletion.V n)
  (hj : ↑r j = j) (k : LabelledTreeDeletion.V ((LabelledTreeDeletion.block r j).card - 1)) :
  ↑r ↑((LabelledTreeDeletion.blockOrder r j hj) k) = ↑((LabelledTreeDeletion.blockOrder r j hj) k) ↔ k = 0
LabelledTreeDeletion.chosen_member {n : ℕ} (r : LabelledTreeDeletion.Rep n) (j : LabelledTreeDeletion.V n)
  (i : ↥(LabelledTreeDeletion.block r j)) (v : LabelledTreeDeletion.Choices r ↑i) : ↑v ∈ LabelledTreeDeletion.block r j
LabelledTreeDeletion.labelled_block_count {n : ℕ} (r : LabelledTreeDeletion.Rep n) (j : LabelledTreeDeletion.V n)
  (hj : ↑r j = j) :
  Fintype.card (LabelledTreeDeletion.BlockChoices r j) = ((LabelledTreeDeletion.block r j).card - 1).factorial
LabelledTreeDeletion.block_empty_of_not_fixed {n : ℕ} (r : LabelledTreeDeletion.Rep n) (j : LabelledTreeDeletion.V n)
  (hj : ↑r j ≠ j) : LabelledTreeDeletion.block r j = ∅
LabelledTreeDeletion.block_zero_singleton {n : ℕ} (r : LabelledTreeDeletion.Rep n) :
  LabelledTreeDeletion.block r 0 = {0}
LabelledTreeDeletion.block_factorial_product {n : ℕ} (r : LabelledTreeDeletion.Rep n) (j : LabelledTreeDeletion.V n) :
  ∏ i ∈ LabelledTreeDeletion.block r j, Fintype.card (LabelledTreeDeletion.Choices r i) =
    ((LabelledTreeDeletion.block r j).card - 1).factorial
LabelledTreeDeletion.partition_factorial_weights {n : ℕ} (r : LabelledTreeDeletion.Rep n) :
  ∏ i, Fintype.card (LabelledTreeDeletion.Choices r i) = ∏ j, ((LabelledTreeDeletion.block r j).card - 1).factorial
LabelledTreeDeletion.labelled_root_deletion_partition_count (n : ℕ) :
  Fintype.card (LabelledTreeDeletion.Tree n) = ∑ r, ∏ j, ((LabelledTreeDeletion.block r j).card - 1).factorial
LabelledTreeDeletion.labelled_root_deletion_partition_factorial (n : ℕ) :
  ∑ r, ∏ j, ((LabelledTreeDeletion.block r j).card - 1).factorial = n.factorial
LabelledTreeDeletion.weighted_labelled_root_deletion.{u_1} (n : ℕ) {R : Type u_1} [CommSemiring R]
  (weight :
    (r : LabelledTreeDeletion.Rep n) → (j : LabelledTreeDeletion.V n) → LabelledTreeDeletion.BlockChoices r j → R) :
  ∑ t,
      ∏ j,
        weight ((LabelledTreeDeletion.treeBlockEquiv n) t).fst j (((LabelledTreeDeletion.treeBlockEquiv n) t).snd j) =
    ∑ r, ∏ j, ∑ f, weight r j f
LabelledTreeDeletion.product_variable_powers.{u_1, u_2} {I : Type u_1} {J : Type u_2} [DecidableEq I] [DecidableEq J]
  (s : Finset I) (f : I → J) (e : I → ℕ) :
  ∏ i ∈ s, MvPolynomial.X (f i) ^ e i = (MvPolynomial.monomial (∑ i ∈ s, Finsupp.single (f i) (e i))) 1
LabelledTreeDeletion.carMultiplicity_count.{u_1} {J : Type u_1} [DecidableEq J] (m : ℕ) (f : Fin m → J) (j : J) :
  (LabelledTreeDeletion.carMultiplicities m f) j = {i | f i = j}.card
LabelledTreeDeletion.countVector_apply.{u_1} {J : Type u_1} [Fintype J] (k : J → ℕ) (j : J) :
  (LabelledTreeDeletion.countVector k) j = k j
LabelledTreeDeletion.countVector_as_sum.{u_1} {J : Type u_1} [Fintype J] [DecidableEq J] (k : J → ℕ) :
  ∑ j, Finsupp.single j (k j) = LabelledTreeDeletion.countVector k
LabelledTreeDeletion.preference_multinomial.{u_1} {J : Type u_1} [Fintype J] [DecidableEq J] (m : ℕ) (k : J → ℕ)
  (hk : ∑ j, k j = m) :
  {f | LabelledTreeDeletion.carMultiplicities m f = LabelledTreeDeletion.countVector k}.card =
    Nat.multinomial Finset.univ k
LabelledTreeDeletion.preference_countVector_iff.{u_1} {J : Type u_1} [Fintype J] [DecidableEq J] (m : ℕ) (f : Fin m → J)
  (k : J → ℕ) :
  LabelledTreeDeletion.carMultiplicities m f = LabelledTreeDeletion.countVector k ↔ ∀ (j : J), {i | f i = j}.card = k j
LabelledTreeDeletion.labelled_car_count_factorial.{u_1} {J : Type u_1} [Fintype J] [DecidableEq J] (m : ℕ) (k : J → ℕ)
  (hk : ∑ j, k j = m) : (∏ j, (k j).factorial) * {f | ∀ (j : J), {i | f i = j}.card = k j}.card = m.factorial
'LabelledTreeDeletion.branch_zero' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_nonzero' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_le' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_parent_root' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_fixed' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_idem' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_valid' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_eq_iff_parent_root' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.branch_along_parent' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.attach_split' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.attach_branch' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.split_attach' depends on axioms: [propext, Quot.sound]
'LabelledTreeDeletion.rep_blocks_partition' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.rep_block_minimum' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.inner_parent_in_block' depends on axioms: [propext]
'LabelledTreeDeletion.labelled_root_deletion_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.recursive_tree_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_root_deletion_factorial' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.blockOrder_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.blockOrder_root_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.chosen_member' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_block_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.block_empty_of_not_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.block_zero_singleton' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.block_factorial_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.partition_factorial_weights' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_root_deletion_partition_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_root_deletion_partition_factorial' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'LabelledTreeDeletion.weighted_labelled_root_deletion' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.product_variable_powers' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.carMultiplicity_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.countVector_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.countVector_as_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.preference_multinomial' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.preference_countVector_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LabelledTreeDeletion.labelled_car_count_factorial' depends on axioms: [propext, Classical.choice, Quot.sound]

```

The root's fresh Check.log was in progress (0 bytes) only at the moment initial importer listing was printed; independent import was successful. After root completion actual proof and Check logs were separately rechecked:
```
total 844
-rw-r--r-- 1 agent agent   3834 Dec 25 20:05 Check.lean
-rw-r--r-- 1 agent agent  10789 Dec 25 20:05 Check.log
-rw-r--r-- 1 agent agent  23375 Dec 25 20:05 LabelledTreeDeletion.lean
-rw-r--r-- 1 agent agent   3476 Dec 25 20:05 LabelledTreeDeletion.log
-rw-r--r-- 1 agent agent 817976 Dec 25 20:05 LabelledTreeDeletion.olean
652cf823fabdcdbd3f4d2c2982d145ddddf32bde0d6cff7ca149fc52176e1e29  /tmp/labelled-tree-deletion-build.9Tl6G5/Check.lean
2b8cba1bdb730cb5016b2ec07afcad34e2f3d9f02ad2d0f8694f9a1757315766  /tmp/labelled-tree-deletion-build.9Tl6G5/Check.log
b4f5722ddf35c892908fc36aa8cdfee878826022bd87f08e92fea75ef2d3b482  /tmp/labelled-tree-deletion-build.9Tl6G5/LabelledTreeDeletion.lean
12e36b5a9c63ac6eaa5e074c979bed9b421af54006b91eb5395edb5e3ac95b97  /tmp/labelled-tree-deletion-build.9Tl6G5/LabelledTreeDeletion.log
1ea5a353adfbff50357d3f9d767e3f41d39a5425e8b4fddb9bfd6553aaa503ae  /tmp/labelled-tree-deletion-build.9Tl6G5/LabelledTreeDeletion.olean
36
36

```
