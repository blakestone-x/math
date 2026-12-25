# Public-source independent Lean replay: complete Lian–Xue Conjecture 3.4 counterexample

December 25 2026. Immutable public commit 7ee426afcdb9f3cd934e2d30ab8fb4c7be3b22af in blakestone-x/math, Geometry/Lian-Xue-Conjecture34-Minimal-Lattice-Covering-Interior-Tetrahedron-20261225/formal. **Unmodified public wrapper completed exit 0**, including actual standalone modern Check.lean import. All four Lean files and metadata fetched directly from public raw immutable commit. Verified all four source hashes from SOURCE-SHA256SUMS and independently compared to prior exact reviewed notes. Compiler version official Lean4.30.0-rc1 714601baf118066cbf3f282361339c6d06665b2a. All 9 dependency checkout commits independently matched public lake-manifest.json:
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
importGraph 4411c5f89c797401c609b3a946c8874569e69731
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
batteries bf597c77bf9b8e66720d724928207f5911533113
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5

Fresh source directory [local replay path] and new proof object directory build-tmp/tmp.SevMBuOimB. No pre-existing proof objects reused; previously built dependency-only cache. Actual invocation:
```bash
set -euo pipefail
w=[local replay root]
cd "$w/lx104-r4-public-7ee4"
mkdir -p "$PWD/build-tmp"
export TMPDIR="$PWD/build-tmp"
export MATHLIB_ROOT="$w/simplex-pegden-cold/.lake/packages/mathlib"
export LEAN_BIN="$w/lean-4.30.0-rc1-linux/bin/lean"
unset LEAN_PATH
bash -x build.sh >public-wrapper.log 2>&1
```
Build exited 0 at 08:52:45 UTC. Exact unmodified Check.lean:
```lean
module
public import LianXue104Counterexample
#check LX104.counterexample_LX34
#print axioms LX104.counterexample_LX34
```
19 total axiom reports (18 source and 1 importer) use only subsets of standard [propext, Classical.choice, Quot.sound]. The same actual complete theorem as previous independent review: compact convex full-dimensional H in real RTriple, discrete full-rank additive subgroup lattice, all-real cover, minimal among all closed convex covering subsets, actual explicit four lattice vertices whose convex hull Q has nonempty interior, entire translated Q inside H interior. No conditional wrapper or finite-only statement. This public replay independently verifies actual kernel proof and import. It does not establish novelty or external peer review.

Exact hashes and actual theorem/axiom output:
a5b723a7afcad31a7ba16aeb7ea01287ffcb84b558bdf9c744bba2c8c11514f8  Check.lean
b207146525cdd6a314acc836711668f591f3665c33943818f983708381239161  LianXue104.lean
5ca761840f5957fb7200928494d53134ce01153a00830ab911dc2b70e1bb8996  LianXue104Counterexample.lean
badf8276a434e792e4e069d0421b2d717a3ddab42ec6442023a5a3eb60224723  LianXue104Minimality.lean
3806e706a1b4f965c06fb687d340474d36b757d2922a732b23a59cbb11c9ebbc  compile-order.txt
b63cb936d4068bbe39021ab04fec6e777e8a11ef2086698be631396d6569bbbe  build.sh
b613ef162b86844c969ad9a49c5d1d9528c8676fbf38db60d2c1484dcaba6ba0  SOURCE-SHA256SUMS
1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76  lean-toolchain
36791283008c89efd8fdbea754aeb2ee79eded453fd2ed38e5f4937edd6a1fbf  lake-manifest.json
067139a11c29283ef27938ba09bf2de8545b6b048bd2a948fe3d2fb128c82b34  public-wrapper.log
9215e5397522d4524c0096d741bdaad3e2f5f57dedd614d00e6483f1f584e1db  build-tmp/tmp.SevMBuOimB/LianXue104.olean
ee03f27f3cbfa111af5352f080932c00d4349db9d8305aef2bb67bba36a435f3  build-tmp/tmp.SevMBuOimB/LianXue104Counterexample.olean
9bffb09f48ca6f39e5075f3f649a701c17d9c37c6fa0752570803c0ba76bec0a  build-tmp/tmp.SevMBuOimB/LianXue104Minimality.olean
'LX104.whole_table_cert' depends on axioms: [propext, Quot.sound]
'LX104.cover_fraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.cover_H' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.forced_residue_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.tetrahedron_arithmetic' depends on axioms: [propext]
'LX104.tetrahedron_strict' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.root_res_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.forced_open' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.forced_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_minimal' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_convex' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_compact' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.lattice_discrete' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.lattice_full_rank' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.Q_full_dim' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.shifted_Q_inside' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.counterexample_LX34' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.counterexample_LX34' depends on axioms: [propext, Classical.choice, Quot.sound]
LX104.counterexample_LX34 :
  IsCompact LX104.H ∧
    Convex ℝ LX104.H ∧
      (interior LX104.H).Nonempty ∧
        DiscreteTopology ↥LX104.lattice ∧
          Submodule.span ℝ ↑LX104.lattice = ⊤ ∧
            (∀ (p : LX104.RTriple), ∃ h ∈ LX104.H, ∃ l ∈ ↑LX104.lattice, p = h + l) ∧
              (∀ C ⊆ LX104.H,
                  IsClosed C →
                    Convex ℝ C → (∀ (p : LX104.RTriple), ∃ h ∈ C, ∃ l ∈ ↑LX104.lattice, p = h + l) → C = LX104.H) ∧
                (∀ (i : Fin 4), LX104.vertices i ∈ LX104.lattice) ∧
                  (interior LX104.Q).Nonempty ∧ ∀ q ∈ LX104.Q, LX104.shift + q ∈ interior LX104.H
'LX104.counterexample_LX34' depends on axioms: [propext, Classical.choice, Quot.sound]
