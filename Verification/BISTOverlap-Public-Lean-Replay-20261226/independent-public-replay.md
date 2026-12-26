# BISTOverlap independent immutable public source and fresh-object replay PASS (2026-12-26 UTC)

Immutable main commit 6c8b42dd8ebde7404d6b3b3fa3e6afac0c432f9f, folder Algebra/Balister-Illingworth-Scott-Tamitegama-Bounded-Target-Residual-Quotient-20261226/formal-deterministic-overlap-stopping-quotient. Independently fetched all ten actual immutable blobs and reconstructed Git SHA1 and SHA256 from exact bytes. All ten Git SHA1 match actual GitHub; nine SHA256SUMS entries match. Nine actual dependency HEADs verified against public wrapper pins (no separate lake-manifest in packet). Exact public proof source direct Lean stdin replay EXIT0 3.899s, all35 standard reports. Prior fresh object <fresh-build-dir> also accepted exact public Check, but final claim uses fresh root actual-public build directory <fresh-build-dir> Downloaded proof and Check bytewise match actual fresh object directory; separate exact public Check stdin imported object with only pinned packages EXIT0 2.859s; 35 theorem signatures and 35+35 standard-only reports, one propext/Quot.sound, others standard. No sorryAx or warnings. Object 885864 B SHA256 2f3f6a15a6c4615b79ad8d8cb11343383d5a7cdd797e8fc4f516901021d961a2. Proof log 3245 B SHA256 0ca02ac3a6e9df9dbb330490a8a0ddd00fd8dd1668dc3b06db9a17b9bc016ddb and Check log 13539 B SHA256 1acec8ce3a262b45c3b23a874ffc5dfd1ea939d97d5fd887b5e7167001f0111f both equal downloaded immutable logs. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a. Fresh proof object, reuse pinned dependency cache, not clean bootstrap.

Scope: exact deterministic group empirical overlap, retained observed subgroup generation, common stopping-set argument, Hamming cluster iff correction equality, simultaneous product residual kernel/image and quotient. Conditional on supplied genuine nearby homs, sampled consistency and absence medium stopping sets. No majority existence in this exact module (separately formalized), random sampling/VC, query complexity, matrix bound or runtime theorem. No external peer review/priority guarantee; no GitHub edits.

## Exact immutable blob hashes, manifest and dependency pins
```
BISTOverlap.lean 18678 1769e29eb36aca1adf267d00d3e84243f7fe48e7 8380a2514bc12e71e44c82a5729b01a59db827ef5f69654bb759785bb9006a44
BISTOverlap.log 3245 a2c7714aefd36fcbdea770f04a6c88d78d1248d0 0ca02ac3a6e9df9dbb330490a8a0ddd00fd8dd1668dc3b06db9a17b9bc016ddb
Check.lean 3012 fd2c3b9f0d47f4f16c5740b6a18d622ebd2360ad 4afaad801dd4c7049a4e121dd6a8388fb75beaa2187ee310f5329385b7d9b420
Check.log 13539 8f98ee67ab042c8b4d8b09079af18e6f575257bf 1acec8ce3a262b45c3b23a874ffc5dfd1ea939d97d5fd887b5e7167001f0111f
README.md 1107 d7bc9b3174debfb4941464b2e73f6ff96d696f6b 929375875009d8b1832c99ac8d5f16d846f23d88430f57e7df45712ec00369c4
SHA256SUMS 726 1814fe9200f61e1b96024a82244b4c025933aba0 bd51bbb86a006605087bdf309d2ffdbcd6f3fb1605ded4ff16227032e5f37f1b
author-receipt.md 16556 1c508858001aa1627fbaeff92958c232ea5daf27 e8c91843cfe5e27731c0c6ecf068ac18eb6237eb4f4dcab4e57a667843f4789a
build.sh 1636 c91cfe30372bc950df382bf25fec34951d5a8c14 e546d467f54df82923774c514b63afc5c817e9d9b24e22a8c13b51bd9c082987
director-replay.md 1559 71688ac01d3d024b11192a6b3697f9b4982108a4 54f582c6a4d24080a61875113c88abc8438833a71a893508e625e696d53f8e7c
independent-replay.md 7190 7a1a1362f9aeea931e5e6d602fbdb3e17ad52729 30dd68e059ce5a9f360c854ffcbdb3e5f576865867629cbe6543588296c86f02
manifest verified README.md
manifest verified BISTOverlap.lean
manifest verified Check.lean
manifest verified build.sh
manifest verified author-receipt.md
manifest verified director-replay.md
manifest verified independent-replay.md
manifest verified BISTOverlap.log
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
README: # Lean: deterministic group residual reconstruction core
**Status:** author and two independent fresh-object Lean 4.30.0-rc1 replays passed, 35 + 35 theorem reports, standard axioms only, no placeholders. Dependency pins reused; immutable public replay not yet performed.

Formalizes the actual deterministic nonabelian mechanism of the passive group-reconstruction papers: integer empirical shift overlap identifies the true image subgroup, retained observed rows generate it, no-medium stopping set yields a common exceptional set, Hamming clusters distinguish corrected homomorphisms, simultaneous product kernel is the intersection, and the recovered subgroup is equivalent to the residual quotient. Final theorem conditional on nearby true homomorphisms, observed sample consistency and no medium stopping sets.

Not a Lean proof of probabilistic VC sampling, majority-correction existence, query complexity, matrix polynomial bound or algorithmic runtime. Reproduce with pinned dependencies and Lean executable using BIST_OVERLAP_DEPS and LEAN_BIN, then bash build.sh. See exact wrapper and receipts.

WRAPPER: #!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
deps="${BIST_OVERLAP_DEPS:-$here/.lake/packages}"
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
obj="$(mktemp -d "${TMPDIR:-/tmp}/bist-overlap-build.XXXXXX")"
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
modules=(BISTOverlap)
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
## Direct actual downloaded public proof elaboration
```
'BISTOverlap.sum_countOn' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.sum_count_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.good_bad_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.count_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.good_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.hom_count_translation' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.count_zero_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.disjoint_coset_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_threshold' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.retained_subgroup_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.good_image_retained' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.subgroup_more_than_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.retained_generates_range' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.robust_reconstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.disagreement_stopping' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.stopping_union' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.stopping_empty' depends on axioms: [propext, Quot.sound]
'BISTOverlap.stopping_small_union' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.common_bad_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.disagreement_in_common_bad' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.equalizer_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.distinct_hom_disagree_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.hamming_cluster_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.count_zero_not_observed' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_on_observed' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.retainedRows_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.deterministic_observed_recovery' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_bad_subset' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_recovered_range' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_recovered_quotient' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.simultaneous_common_exception' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.simultaneous_residual_recovered' depends on axioms: [propext, Classical.choice, Quot.sound]

```
## Exact public Check imported against actual fresh root proof object
```
total 912
-rw-r--r-- 1 agent agent  18678 Dec 25 20:21 BISTOverlap.lean
-rw-r--r-- 1 agent agent   3245 Dec 25 20:21 BISTOverlap.log
-rw-r--r-- 1 agent agent 885864 Dec 25 20:21 BISTOverlap.olean
-rw-r--r-- 1 agent agent   3012 Dec 25 20:21 Check.lean
-rw-r--r-- 1 agent agent  13539 Dec 25 20:21 Check.log
8380a2514bc12e71e44c82a5729b01a59db827ef5f69654bb759785bb9006a44  <fresh-build-dir>/BISTOverlap.lean
0ca02ac3a6e9df9dbb330490a8a0ddd00fd8dd1668dc3b06db9a17b9bc016ddb  <fresh-build-dir>/BISTOverlap.log
2f3f6a15a6c4615b79ad8d8cb11343383d5a7cdd797e8fc4f516901021d961a2  <fresh-build-dir>/BISTOverlap.olean
4afaad801dd4c7049a4e121dd6a8388fb75beaa2187ee310f5329385b7d9b420  <fresh-build-dir>/Check.lean
1acec8ce3a262b45c3b23a874ffc5dfd1ea939d97d5fd887b5e7167001f0111f  <fresh-build-dir>/Check.log
EXACT_PUBLIC_PROOF_AND_CHECK_MATCH
BISTOverlap.sum_countOn.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (s : Finset G) (f : G → H) : ∑ z, BISTOverlap.countOn s f z = s.card
BISTOverlap.sum_count_shift.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (s : Finset G) (f : G → H) (r : H) : ∑ z, BISTOverlap.countOn s f (r⁻¹ * z) = s.card
BISTOverlap.good_bad_card.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f h : G → H) : (BISTOverlap.good f h).card + (BISTOverlap.bad f h).card = Fintype.card G
BISTOverlap.count_split.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f h k : G → H) (z : H) :
  BISTOverlap.count k z = BISTOverlap.countOn (BISTOverlap.good f h) k z + BISTOverlap.countOn (BISTOverlap.bad f h) k z
BISTOverlap.good_counts.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f h : G → H) (z : H) :
  BISTOverlap.countOn (BISTOverlap.good f h) f z = BISTOverlap.countOn (BISTOverlap.good f h) h z
BISTOverlap.hom_count_translation.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (h : G →* H) (r : H) (hr : r ∈ h.range) (z : H) : BISTOverlap.count (⇑h) z = BISTOverlap.count (⇑h) (r⁻¹ * z)
BISTOverlap.count_zero_outside.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (h : G →* H) (z : H) (hz : z ∉ h.range) : BISTOverlap.count (⇑h) z = 0
BISTOverlap.disjoint_coset_count.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (h : G →* H) (r : H) (hr : r ∉ h.range) (z : H) : BISTOverlap.count (⇑h) z = 0 ∨ BISTOverlap.count (⇑h) (r⁻¹ * z) = 0
BISTOverlap.overlap_lower.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (r : H) (hr : r ∈ h.range) :
  Fintype.card G ≤ BISTOverlap.overlap f r + 2 * (BISTOverlap.bad f ⇑h).card
BISTOverlap.overlap_upper.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (r : H) (hr : r ∉ h.range) : BISTOverlap.overlap f r ≤ 2 * (BISTOverlap.bad f ⇑h).card
BISTOverlap.overlap_threshold.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) (r : H) :
  2 * BISTOverlap.overlap f r > Fintype.card G ↔ r ∈ h.range
BISTOverlap.retained_subgroup_le.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) :
  Subgroup.closure (BISTOverlap.retained f) ≤ h.range
BISTOverlap.good_image_retained.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) (x : G) (hx : f x = h x) :
  h x ∈ BISTOverlap.retained f
BISTOverlap.subgroup_more_than_half.{u_1} {G : Type u_1} [Group G] [Fintype G] (J : Subgroup G)
  (hj : Fintype.card G < 2 * Nat.card ↥J) : J = ⊤
BISTOverlap.retained_generates_range.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) :
  Subgroup.closure (BISTOverlap.retained f) = h.range
BISTOverlap.robust_reconstruction.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) :
  (∀ (r : H), 2 * BISTOverlap.overlap f r > Fintype.card G ↔ r ∈ h.range) ∧
    Subgroup.closure (BISTOverlap.retained f) = h.range
BISTOverlap.disagreement_stopping.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (Q : Finset (G × G)) (f : G → H) (h : G →* H) (hf : BISTOverlap.Consistent Q f) :
  BISTOverlap.Stopping Q (BISTOverlap.bad f ⇑h)
BISTOverlap.stopping_union.{u_1} {G : Type u_1} [Group G] [Fintype G] (Q : Finset (G × G)) (D E : Finset G)
  (hd : BISTOverlap.Stopping Q D) (he : BISTOverlap.Stopping Q E) : BISTOverlap.Stopping Q (D ∪ E)
BISTOverlap.stopping_empty.{u_1} {G : Type u_1} [Group G] [Fintype G] (Q : Finset (G × G)) : BISTOverlap.Stopping Q ∅
BISTOverlap.stopping_small_union.{u_1} {G : Type u_1} [Group G] [Fintype G] (Q : Finset (G × G)) (k : ℕ) (hk : 0 < k)
  (hforbid : ∀ (D : Finset G), BISTOverlap.Stopping Q D → k ≤ D.card → D.card ≤ 2 * k → False) (A : Finset (Finset G))
  (ha : ∀ D ∈ A, BISTOverlap.Stopping Q D ∧ D.card < k) :
  BISTOverlap.Stopping Q (A.biUnion id) ∧ (A.biUnion id).card < k
BISTOverlap.common_bad_small.{u_1} {G : Type u_1} [Group G] [Fintype G] (Q : Finset (G × G)) (k : ℕ) (hk : 0 < k)
  (hforbid : ∀ (D : Finset G), BISTOverlap.Stopping Q D → k ≤ D.card → D.card ≤ 2 * k → False) :
  BISTOverlap.Stopping Q (BISTOverlap.commonBad Q k) ∧ (BISTOverlap.commonBad Q k).card < k
BISTOverlap.disagreement_in_common_bad.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (Q : Finset (G × G)) (k : ℕ) (f : G → H) (h : G →* H) (hf : BISTOverlap.Consistent Q f)
  (hb : (BISTOverlap.bad f ⇑h).card < k) : BISTOverlap.bad f ⇑h ⊆ BISTOverlap.commonBad Q k
BISTOverlap.equalizer_card.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (h₁ h₂ : G →* H) : (BISTOverlap.good ⇑h₁ ⇑h₂).card = Nat.card ↥(h₁.eqLocus h₂)
BISTOverlap.distinct_hom_disagree_half.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (h₁ h₂ : G →* H) (hne : h₁ ≠ h₂) : Fintype.card G ≤ 2 * (BISTOverlap.bad ⇑h₁ ⇑h₂).card
BISTOverlap.hamming_cluster_iff.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f₁ f₂ : G → H) (h₁ h₂ : G →* H) (U : Finset G) (hu : 4 * U.card < Fintype.card G) (hf₁ : ∀ x ∉ U, f₁ x = h₁ x)
  (hf₂ : ∀ x ∉ U, f₂ x = h₂ x) : 4 * (BISTOverlap.bad f₁ f₂).card < Fintype.card G ↔ h₁ = h₂
BISTOverlap.count_zero_not_observed.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (z : H) (hz : z ∉ BISTOverlap.observed f) : BISTOverlap.count f z = 0
BISTOverlap.overlap_on_observed.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) (r : H) :
  BISTOverlap.overlap f r = ∑ z ∈ BISTOverlap.observed f, min (BISTOverlap.count f z) (BISTOverlap.count f (r⁻¹ * z))
BISTOverlap.retainedRows_eq.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G] [Fintype H]
  (f : G → H) : ↑(BISTOverlap.retainedRows f) = BISTOverlap.retained f
BISTOverlap.deterministic_observed_recovery.{u_1, u_2} {G : Type u_1} {H : Type u_2} [Group G] [Group H] [Fintype G]
  [Fintype H] (f : G → H) (h : G →* H) (hb : 4 * (BISTOverlap.bad f ⇑h).card < Fintype.card G) :
  Subgroup.closure ↑(BISTOverlap.retainedRows f) = h.range
BISTOverlap.combined_kernel.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3} [Fintype I]
  [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (h : (i : I) → G →* T i) :
  (BISTOverlap.combinedHom h).ker = ⨅ i, (h i).ker
BISTOverlap.combined_bad_subset.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3} [Fintype I]
  [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (f : (i : I) → G → T i)
  (h : (i : I) → G →* T i) (U : Finset G) (hf : ∀ (i : I), ∀ x ∉ U, f i x = (h i) x) :
  BISTOverlap.bad (BISTOverlap.combinedRows f) ⇑(BISTOverlap.combinedHom h) ⊆ U
BISTOverlap.combined_recovered_range.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3} [Fintype I]
  [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (f : (i : I) → G → T i)
  (h : (i : I) → G →* T i) (U : Finset G) (hu : 4 * U.card < Fintype.card G)
  (hf : ∀ (i : I), ∀ x ∉ U, f i x = (h i) x) :
  Subgroup.closure (BISTOverlap.retained (BISTOverlap.combinedRows f)) = (BISTOverlap.combinedHom h).range
BISTOverlap.combined_recovered_quotient.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3} [Fintype I]
  [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (f : (i : I) → G → T i)
  (h : (i : I) → G →* T i) (U : Finset G) (hu : 4 * U.card < Fintype.card G)
  (hf : ∀ (i : I), ∀ x ∉ U, f i x = (h i) x) :
  G ⧸ (BISTOverlap.combinedHom h).ker ≃* ↥(Subgroup.closure (BISTOverlap.retained (BISTOverlap.combinedRows f)))
BISTOverlap.simultaneous_common_exception.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3}
  [Fintype I] [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (Q : Finset (G × G))
  (k : ℕ) (hk : 0 < k) (hforbid : ∀ (D : Finset G), BISTOverlap.Stopping Q D → k ≤ D.card → D.card ≤ 2 * k → False)
  (f : (i : I) → G → T i) (h : (i : I) → G →* T i) (hf : ∀ (i : I), BISTOverlap.Consistent Q (f i))
  (hh : ∀ (i : I), (BISTOverlap.bad (f i) ⇑(h i)).card < k) :
  BISTOverlap.Stopping Q (BISTOverlap.commonBad Q k) ∧
    (BISTOverlap.commonBad Q k).card < k ∧ ∀ (i : I), ∀ x ∉ BISTOverlap.commonBad Q k, f i x = (h i) x
BISTOverlap.simultaneous_residual_recovered.{u_1, u_3, u_4} {G : Type u_1} [Group G] [Fintype G] {I : Type u_3}
  [Fintype I] [DecidableEq I] {T : I → Type u_4} [(i : I) → Group (T i)] [(i : I) → Fintype (T i)] (Q : Finset (G × G))
  (k : ℕ) (hk : 0 < k) (hforbid : ∀ (D : Finset G), BISTOverlap.Stopping Q D → k ≤ D.card → D.card ≤ 2 * k → False)
  (hsize : 4 * k ≤ Fintype.card G) (f : (i : I) → G → T i) (h : (i : I) → G →* T i)
  (hf : ∀ (i : I), BISTOverlap.Consistent Q (f i)) (hh : ∀ (i : I), (BISTOverlap.bad (f i) ⇑(h i)).card < k) :
  Subgroup.closure ↑(BISTOverlap.retainedRows (BISTOverlap.combinedRows f)) = (BISTOverlap.combinedHom h).range
'BISTOverlap.sum_countOn' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.sum_count_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.good_bad_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.count_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.good_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.hom_count_translation' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.count_zero_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.disjoint_coset_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_threshold' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.retained_subgroup_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.good_image_retained' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.subgroup_more_than_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.retained_generates_range' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.robust_reconstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.disagreement_stopping' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.stopping_union' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.stopping_empty' depends on axioms: [propext, Quot.sound]
'BISTOverlap.stopping_small_union' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.common_bad_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.disagreement_in_common_bad' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.equalizer_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.distinct_hom_disagree_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.hamming_cluster_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.count_zero_not_observed' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.overlap_on_observed' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.retainedRows_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.deterministic_observed_recovery' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_bad_subset' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_recovered_range' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.combined_recovered_quotient' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.simultaneous_common_exception' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTOverlap.simultaneous_residual_recovered' depends on axioms: [propext, Classical.choice, Quot.sound]

```
