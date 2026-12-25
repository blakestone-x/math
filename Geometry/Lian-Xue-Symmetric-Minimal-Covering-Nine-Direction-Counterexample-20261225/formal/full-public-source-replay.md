# Independent immutable public full ordinary-minimal symmetric LX9 Lean4.30 replay, December 25 2026

**PASS actual all17 proof modules plus standalone modern importer, unmodified public wrapper EXIT0**. Immutable GitHub main commit e6d19d5704b14db62050fe9b0d2d8affc5bcb0d6, path Geometry/Lian-Xue-Symmetric-Minimal-Covering-Nine-Direction-Counterexample-20261225/formal. Direct raw public fetch of all17 proof .lean files, Check.lean, build.sh, lean-toolchain and lakefile.toml. All21 fetched files compared byte-for-byte against separately independently replayed base13 and four ordinary-minimality extension sources and tooling; all matched. Fresh public working directory /path/to/replay-workspace/lx9-r4-public-e6d19, fresh proof object directory objects/lx9-lean-build.RmpCqj. Existing pinned compiled dependency cache shared; no previously built local proof objects reused. This is exact immutable public source replay with pinned dependency cache, not a fresh install of Mathlib.

Commands executed:

    w=/path/to/replay-workspace
    d="$w/lx9-r4-public-e6d19"
    mkdir -p "$d/objects"; cd "$d"
    base=https://raw.githubusercontent.com/blakestone-x/math/e6d19d5704b14db62050fe9b0d2d8affc5bcb0d6/Geometry/Lian-Xue-Symmetric-Minimal-Covering-Nine-Direction-Counterexample-20261225/formal
    export base
    printf '%s\n' LX9LinearCert.lean LX9Base.lean LX9Leaves{0..7}.lean LX9CoverTree.lean LX9Directions.lean LX9Counterexample.lean LX9MinimalSymmetricZorn.lean LX9ExposedPoint.lean LX9PairedCapLocal.lean LX9OrdinaryMinimality.lean build.sh Check.lean lean-toolchain lakefile.toml | xargs -P4 -I{} bash -c 'curl --fail --retry 2 --max-time 90 -sSL "$base/$1" -o "$1"; echo "FETCH $1"' _ {}
    for f in "$w/lx9-r4-public-64eff"/LX9*.lean "$w/lx9-r4-public-64eff"/lean-toolchain "$w/lx9-r4-public-64eff"/lakefile.toml "$w/lx9-r4-minimality-replay-20261225"/LX9*.lean "$w/lx9-r4-minimality-replay-20261225"/build.sh "$w/lx9-r4-minimality-replay-20261225"/Check.lean; do cmp "$f" "$(basename "$f")"; done
    sha256sum *.lean build.sh lean-toolchain lakefile.toml > sources.sha256
    unset LEAN_PATH
    export LX9_DEPS="$w/simplex-pegden-cold/.lake/packages" LEAN_BIN="$w/lean-4.30.0-rc1-linux/bin/lean" TMPDIR="$d/objects"
    bash -x build.sh > replay.log 2>&1

Wrapper checked all nine pinned dependency commits and Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a. All17 modules serial -j1 actual EXIT0, separate Check.lean uses module/public import LX9OrdinaryMinimality, full wrapper actual process EXIT0. Exactly108 axiom reports: 106 proof reports and two independent importer reports; 107 use propext, Classical.choice, Quot.sound, one subset propext, Quot.sound, no new axioms, sorry, admit or native_decide. 

Actual final theorem asserts existence of compact convex origin-symmetric body P in real three-space with nonempty interior, all real points covered by integer translates, and ordinary inclusion minimality: every CLOSED CONVEX covering Q included in P equals P (Q need not be symmetric). Further every unimodular integer basis fails to admit all six translated Kuhn tetrahedral vertex sets into P. The exact finite covering certificate and rejection of candidate bases use arithmetic proof objects, and symmetric-minimal-to-ordinary-minimal assertion is now kernel-checked, not merely prose. This is the formal mathematical counterexample relevant to original Lian–Xue ordinary-minimal symmetric conjecture; no external peer acceptance or priority claim. Prior base13 public independent replay receipt SHA3082935e42623731e7c48f66cf55e51c8d338aeb8bfce609cae64e45633aa880 and four-step independent receipt SHAe54c148d6a7447f0f7b5e9fd246b7fc9c190cd98586c11ab9e5dfe1b439c5d17 are distinct earlier runs. This replay checks all17 fresh in one immutable public wrapper run.

Exact source/object hashes, actual pins, axiom reports, importer and exit evidence:
```
SOURCES
a41ac14ca9c34049294404f4cb93d5882d94a137314b6190820636e38f65246f  Check.lean
c18cabacaf62645297b46ab5ef243178a41f29b39566d23599f41fc2e90e604c  LX9Base.lean
dbf69e04f97e6b020cde9ea2cd6b81ed3e89fb5266178e9ab43d7b460d7312c9  LX9Counterexample.lean
cc86a0ab30ae0beaa3104ddc044bd7f41bee9fbb70269140191ec13f09fc04fc  LX9CoverTree.lean
3d19ebe9fb69894fc6b531ea4ce8985a72e14d08e8dcf6e5de955511ee8a0b46  LX9Directions.lean
ef8ce3a6215496fd1d36d449ca8c8d0dccb4c81a22bdc1dd9ba05a9537ff8cad  LX9ExposedPoint.lean
7fca28f0cef42a6a65c6dc41ffb7799fdc7d6b21200aababd301c4fb8f9b427c  LX9Leaves0.lean
413aef92f9cf0141dd7539f3b4716d36da045ae5003d31f7f36eae22c8ae860e  LX9Leaves1.lean
027a4ddbafac1f376650a911336b919103c05b069f34650b49c83a3d4c85cd94  LX9Leaves2.lean
b7bc3cdad1e5edea89af7c547065ee3371ffb4ac4daaa01784bcd00f4b175d7b  LX9Leaves3.lean
72a10acdbdd5b16b3a2df33e77cb2a87f77c5a046d8c8a01366909cf8f9796d7  LX9Leaves4.lean
06e4e43a6e7ec2fa34021432339935c3043f0355810a8a5952d9b06df5013f83  LX9Leaves5.lean
4498e6bc932f2f9dcbcd13972dfee9f31560cdf56a0ba611f8f8ac0f90466914  LX9Leaves6.lean
6eb3ed0d74b2029bcdcdc2594426aa3b3e79212b3c20dc6db7b46b86ba51d095  LX9Leaves7.lean
f910f4cdbf93fcad51d69241fb54cb3173333cf973c2b57776fdc7d848fb1598  LX9LinearCert.lean
fd707436193c81ae7dcc5e93d42ea73cfa2b0c40a8ae66093b869d8a2bee378b  LX9MinimalSymmetricZorn.lean
499384031e2a485ccf142cd7672b43e1d3bc67a22d99ffca6271c1e55a999694  LX9OrdinaryMinimality.lean
f60b681f12c9b402a5a656d0359b4c0a0bef57d434cf51bfcd5f5425820a5734  LX9PairedCapLocal.lean
7e81fc769a0cc16e5e8bfd0b6fef0db579a59e879564b1831917c549d0c04b54  build.sh
1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76  lean-toolchain
6e837d05787daa516db89b1818fb20553f9b668b8bdf0c312468b0e8a52d31fd  lakefile.toml
OBJECTS
659ebf4eb2e696dd44cd36774ba76bdfbd7435e7ceb4dfe834f7c8cf955bdd6d  LX9Base.olean
3c719f045c047b2042cf4bc95d5c5e0c35d19ea3715544ead5b19d30e61fe73b  LX9Counterexample.olean
afbf86cac6c5ec2af09dfdebd5c3dfcbd0e093a70d0fb402a742954bfd1069b7  LX9CoverTree.olean
276c4be3e4846ce9b4b12a35466661fdcbc18f1a3b729f624d3dc99bfde08a45  LX9Directions.olean
20965a59ab792ee1d74b2e599cb526ecd8284adcf54431acc02ade8ae753cee1  LX9ExposedPoint.olean
6a11f88fa4e781d5ab5413e08c4e5ecc6fd5015df4ba78122c1df7f6255d6498  LX9Leaves0.olean
dcc7d73705dd50c01d9f93e9d2feeae244d3c1fa6d6d52d447f6a49fbf4d8820  LX9Leaves1.olean
a79a8603959fece75ec65a891f99abe1a59f5bec3dac44509b256e5d3f208d10  LX9Leaves2.olean
62c3ecaa94afe0b90d3814ef24347edc23dfbc8345113c53a923c063cb42159c  LX9Leaves3.olean
637d9b17568e8f99c210512c24d1a039ccba0dbe727c2c424b326fcb60e9bf7e  LX9Leaves4.olean
fbf4a32dd2949923fb080fd2cdb996d325983e66482ed1e5a586aaa6908a7471  LX9Leaves5.olean
f2f7f87ba95480ebd7f3522c4747abd287bc37c38841ab65fc1f67e667ce80bd  LX9Leaves6.olean
068325840687338bad7e5629d82fdd882e2701b62601e175dcfa2bf1d60de65a  LX9Leaves7.olean
43e9029de9f8e2320ac94c81786f08687b371f3d3ef8a88d788667500b3f6363  LX9LinearCert.olean
0b5926b636ed418aab3beb5baf6070c12badd6f70f22b0793ec15f24109c9de5  LX9MinimalSymmetricZorn.olean
551245b42c618fe475bb3636975224d5703111c06705247e98f2446d27aec487  LX9OrdinaryMinimality.olean
0a94c6e26535eb35c5d802c96a2866d4b30dceeca5ca4b02c09141d823753722  LX9PairedCapLocal.olean
PINS
Lean (version 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release)
+ read -r name expected
+ actual=f7d0ca7c926cdde0562af20394dd25d028b839a5
+ read -r name expected
+ actual=c5d5b8fe6e5158def25cd28eb94e4141ad97c843
+ read -r name expected
+ actual=7aa86cb20b8458748dc24d55dab2d7ea01161057
+ read -r name expected
+ actual=f74c7555aaa94eadd7b7bff9170f7983f92aac21
+ read -r name expected
+ actual=bf597c77bf9b8e66720d724928207f5911533113
+ read -r name expected
+ actual=4411c5f89c797401c609b3a946c8874569e69731
+ read -r name expected
+ actual=a090f46da78e9af11fee348cd7ee47bf8dd219d2
+ read -r name expected
+ actual=264309b5c0c10e569025a53ab6440a45c03133e4
+ read -r name expected
+ actual=82d457fb3bdd9efadbae06608ff337d689efdddf
AXIOMS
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
'LX9.exists_minimal_symmetric' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_nonempty_interior' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.exposed_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.lattice_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.lattice_isolation' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.third_rep' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cap_close' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.trim_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.symmetric_minimal_is_ordinary' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.symmetric_minimal_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.symmetric_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.symmetric_minimal_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
AXIOM_COUNTS
108
    107 [propext, Classical.choice, Quot.sound]
      1 [propext, Quot.sound]
IMPORTER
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
LX9.symmetric_minimal_no_Kuhn_counterexample :
  ∃ P,
    IsCompact P ∧
      Convex ℝ P ∧
        (interior P).Nonempty ∧
          LX9.Symmetric P ∧
            LX9.Cover P ∧
              (∀ Q ⊆ P, IsClosed Q → Convex ℝ Q → LX9.Cover Q → Q = P) ∧
                ∀ (a b c : LX9.ZTriple),
                  |LX9.det3 a b c| = 1 → ¬∀ t ∈ LX9.family a b c, ∃ p, ∀ v ∈ t, p + LX9.castZ v ∈ P
'LX9.symmetric_minimal_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT
EXIT0 LX9Base
EXIT0 LX9Counterexample
EXIT0 LX9CoverTree
EXIT0 LX9Directions
EXIT0 LX9ExposedPoint
EXIT0 LX9Leaves0
EXIT0 LX9Leaves1
EXIT0 LX9Leaves2
EXIT0 LX9Leaves3
EXIT0 LX9Leaves4
EXIT0 LX9Leaves5
EXIT0 LX9Leaves6
EXIT0 LX9Leaves7
EXIT0 LX9LinearCert
EXIT0 LX9MinimalSymmetricZorn
EXIT0 LX9OrdinaryMinimality
EXIT0 LX9PairedCapLocal
PASS all 17 proof modules and independent importer; logs and objects /path/to/replay-workspace/lx9-r4-public-e6d19/objects/lx9-lean-build.RmpCqj
SOURCE_SCAN
No forbidden tokens in source scan

```
