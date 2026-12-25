# Independent public immutable LX9 Lean4.30 rebuild, December25 2026

**Actual public-source PASS all13 proof modules plus standalone modern importer, unmodified public wrapper EXIT0.** Immutable GitHub main commit 64eff7f09a4f4bef5d237d33f9b751fe60d27c35, path Geometry/Lian-Xue-Symmetric-Minimal-Covering-Nine-Direction-Counterexample-20261225/formal. Direct raw GitHub fetch of all 13 .lean proof files, Check.lean, build.sh, lean-toolchain, lakefile.toml from this exact commit, rather than copying local proof sources. Each publicly fetched file compared byte-for-byte to prior prior frozen source release; all matched, exact SHA below. New working directory /path/to/fresh-public-source. No reuse of prior proof objects; existing compiled pinned dependency cache shared, all nine Git revisions validated by unmodified wrapper. This verifies independently from immutable public proof sources using existing exact compiled dependency cache, not a fresh installation of Mathlib.

Commands:

    cd /path/to/fresh-public-source
    base=https://raw.githubusercontent.com/blakestone-x/math/64eff7f09a4f4bef5d237d33f9b751fe60d27c35/Geometry/Lian-Xue-Symmetric-Minimal-Covering-Nine-Direction-Counterexample-20261225/formal
    for f in LX9LinearCert.lean LX9Base.lean LX9Leaves{0..7}.lean LX9CoverTree.lean LX9Directions.lean LX9Counterexample.lean Check.lean build.sh lean-toolchain lakefile.toml; do
      curl -fsSL --retry 2 --max-time 30 "$base/$f" -o "$f"
      cmp "$f" "../prior-frozen-source/$f"
      sha256sum "$f"
    done
    mkdir -p objects
    unset LEAN_PATH
    export LX9_DEPS=/path/to/pinned/.lake/packages
    export LEAN_BIN=/path/to/lean-4.30.0-rc1-linux/bin/lean
    export TMPDIR="$PWD/objects"
    bash -x build.sh > replay.log 2>&1

Public wrapper created fresh isolated proof objects directory objects/lx9-lean-build.w5jMs8. Serial lean -j1 --root="$obj" -o name.olean name.lean for each module, and actual Check.lean with module/public import LX9Counterexample; compiler Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a. All 13 EXIT0, wrapper exit0, final PASS. 96 proof axiom reports and one independent importer report, all 97 from standard propext, Classical.choice, Quot.sound only. No sorry/admit/novel axioms/native_decide in theorem sources.

Actual final theorem compact convex symmetric real triple body K with nonempty topological interior, covers all real p by some integer translate, for any integer basis determinant abs1 it is impossible that all six Kuhn tetrahedral vertex sets have containing translates in K. Body actual 44-halfspace K, not alternative hull equality. Closed-cube exact Farkas proof no numerical reliance. Formal result addresses necessary symmetric covering counterexamples for Lian–Xue Conj6.1/6.3. Ordinary-minimal symmetric subbody lemma and v1 Conj1.4 deduction remain prose and not formalized here. No external acceptance or priority claim. Prior independent receipt 13856B SHA d5da5a42d30abb87c9875d93654597a238cb101cadd4c54cbb2041b78988bdca is separate earlier build.

Raw actual source/object/pin/axiom and standalone theorem evidence:
```
SOURCES
c18cabacaf62645297b46ab5ef243178a41f29b39566d23599f41fc2e90e604c  LX9Base.lean
dbf69e04f97e6b020cde9ea2cd6b81ed3e89fb5266178e9ab43d7b460d7312c9  LX9Counterexample.lean
cc86a0ab30ae0beaa3104ddc044bd7f41bee9fbb70269140191ec13f09fc04fc  LX9CoverTree.lean
3d19ebe9fb69894fc6b531ea4ce8985a72e14d08e8dcf6e5de955511ee8a0b46  LX9Directions.lean
7fca28f0cef42a6a65c6dc41ffb7799fdc7d6b21200aababd301c4fb8f9b427c  LX9Leaves0.lean
413aef92f9cf0141dd7539f3b4716d36da045ae5003d31f7f36eae22c8ae860e  LX9Leaves1.lean
027a4ddbafac1f376650a911336b919103c05b069f34650b49c83a3d4c85cd94  LX9Leaves2.lean
b7bc3cdad1e5edea89af7c547065ee3371ffb4ac4daaa01784bcd00f4b175d7b  LX9Leaves3.lean
72a10acdbdd5b16b3a2df33e77cb2a87f77c5a046d8c8a01366909cf8f9796d7  LX9Leaves4.lean
06e4e43a6e7ec2fa34021432339935c3043f0355810a8a5952d9b06df5013f83  LX9Leaves5.lean
4498e6bc932f2f9dcbcd13972dfee9f31560cdf56a0ba611f8f8ac0f90466914  LX9Leaves6.lean
6eb3ed0d74b2029bcdcdc2594426aa3b3e79212b3c20dc6db7b46b86ba51d095  LX9Leaves7.lean
f910f4cdbf93fcad51d69241fb54cb3173333cf973c2b57776fdc7d848fb1598  LX9LinearCert.lean
e1862114dd88b7e68ea9451a875855bed68adc5acf55791bf00eaeba10133cb7  Check.lean
02ff1c1b46a808c9f6a5aca0b32abbdba01ad61b071891b571e1f942a6fb982f  build.sh
1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76  lean-toolchain
6e837d05787daa516db89b1818fb20553f9b668b8bdf0c312468b0e8a52d31fd  lakefile.toml
OBJECTS
659ebf4eb2e696dd44cd36774ba76bdfbd7435e7ceb4dfe834f7c8cf955bdd6d  LX9Base.olean
3c719f045c047b2042cf4bc95d5c5e0c35d19ea3715544ead5b19d30e61fe73b  LX9Counterexample.olean
afbf86cac6c5ec2af09dfdebd5c3dfcbd0e093a70d0fb402a742954bfd1069b7  LX9CoverTree.olean
276c4be3e4846ce9b4b12a35466661fdcbc18f1a3b729f624d3dc99bfde08a45  LX9Directions.olean
6a11f88fa4e781d5ab5413e08c4e5ecc6fd5015df4ba78122c1df7f6255d6498  LX9Leaves0.olean
dcc7d73705dd50c01d9f93e9d2feeae244d3c1fa6d6d52d447f6a49fbf4d8820  LX9Leaves1.olean
a79a8603959fece75ec65a891f99abe1a59f5bec3dac44509b256e5d3f208d10  LX9Leaves2.olean
62c3ecaa94afe0b90d3814ef24347edc23dfbc8345113c53a923c063cb42159c  LX9Leaves3.olean
637d9b17568e8f99c210512c24d1a039ccba0dbe727c2c424b326fcb60e9bf7e  LX9Leaves4.olean
fbf4a32dd2949923fb080fd2cdb996d325983e66482ed1e5a586aaa6908a7471  LX9Leaves5.olean
f2f7f87ba95480ebd7f3522c4747abd287bc37c38841ab65fc1f67e667ce80bd  LX9Leaves6.olean
068325840687338bad7e5629d82fdd882e2701b62601e175dcfa2bf1d60de65a  LX9Leaves7.olean
43e9029de9f8e2320ac94c81786f08687b371f3d3ef8a88d788667500b3f6363  LX9LinearCert.olean
IMPORT
LX9.cover_cube (x : LX9.Point) (hx : LX9.Sat LX9.cubeRows x) : LX9.CoverResult LX9.baseRows x
LX9.cover_all (p : LX9.Point) : ∃ z, p - LX9.castZ z ∈ LX9.K
LX9.no_Kuhn (a b c : LX9.ZTriple) (hdet : |LX9.det3 a b c| = 1) :
  ¬∀ t ∈ LX9.family a b c, ∃ p, ∀ v ∈ t, LX9.Sat LX9.baseRows (p + LX9.castZ v)
LX9.symmetric_no_Kuhn_counterexample :
  IsCompact LX9.K ∧
    Convex ℝ LX9.K ∧
      (interior LX9.K).Nonempty ∧
        (∀ x ∈ LX9.K, -x ∈ LX9.K) ∧
          (∀ (p : LX9.Point), ∃ z, p - LX9.castZ z ∈ LX9.K) ∧
            ∀ (a b c : LX9.ZTriple),
              |LX9.det3 a b c| = 1 → ¬∀ t ∈ LX9.family a b c, ∃ p, ∀ v ∈ t, p + LX9.castZ v ∈ LX9.K
'LX9.symmetric_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
REPORTS
'LX9.goodCert_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.checkRows_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_leaf' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_node' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf0' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf1' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf2' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf3' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf4' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf5' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf6' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf7' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf8' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf9' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf10' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf11' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf12' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf13' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf14' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf15' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf16' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf17' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf18' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf19' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf20' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf21' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf22' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf23' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf24' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf25' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf26' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf27' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf28' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf29' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf30' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf31' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf32' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf33' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf34' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf35' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf36' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf37' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf38' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf39' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf40' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf41' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf42' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf43' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf44' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf45' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf46' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf47' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf48' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf49' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf50' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf51' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf52' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf53' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf54' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf55' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf56' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf57' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf58' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf59' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf60' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf61' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf62' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf63' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf64' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf65' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf66' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf67' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf68' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf69' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf70' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf71' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf72' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf73' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf74' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf75' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf76' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf77' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf78' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_cube' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.short_table' depends on axioms: [propext, Quot.sound]
'LX9.short_of_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.reject_table' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_all' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.K_symmetric' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.K_compact' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.K_convex' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.K_interior_nonempty' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.U1_forbidden' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.U2_forbidden' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.no_Kuhn' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.symmetric_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.symmetric_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
DEPENDENCIES
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
batteries bf597c77bf9b8e66720d724928207f5911533113
importGraph 4411c5f89c797401c609b3a946c8874569e69731
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
EXIT
EXIT0 LX9LinearCert
EXIT0 LX9Base
EXIT0 LX9Leaves0
EXIT0 LX9Leaves1
EXIT0 LX9Leaves2
EXIT0 LX9Leaves3
EXIT0 LX9Leaves4
EXIT0 LX9Leaves5
EXIT0 LX9Leaves6
EXIT0 LX9Leaves7
EXIT0 LX9CoverTree
EXIT0 LX9Directions
EXIT0 LX9Counterexample
NONSTANDARD_AXIOMS
```
