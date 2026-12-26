# Independent exact Lean replay: BISTMajority nonabelian majority correction
26 December 2026 UTC. Recovery3 referee PASS. Exact local fresh proof build, independent importer and actual proposition-scope review. No GitHub modification.

## Exact files and build
Restored exact text from [private source locator omitted], corresponding -Check-20261226.lean and -Build-20261226.sh to new stage <fresh-build-dir> Independent SHA256 and wc -c:
- BISTMajority.lean 14525 B, 4e4de6a1db23a7d4d9d44a10e3fcaf7d7364fd642354e18916522e686d147c24
- Check.lean 1757 B, bda290d6670f5460ced8050ac70d687c34bf541780449754651c080d49a8d310
- build.sh 1639 B, bf5a50b497948e08ea87355c2e855cdf401d23ee1db554638e023cbd483f0d50.
All assigned exact hashes match. Ran exact wrapper and independently checked active compiler <workspace>/lean-4.30.0-rc1-linux/bin/lean: Lean 4.30.0-rc1 x86_64-unknown-linux-gnu Release commit 714601baf118066cbf3f282361339c6d06665b2a. Dependency directory <workspace>/simplex-pegden-cold/.lake/packages and independent git rev-parse HEAD for nine packages:
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
batteries bf597c77bf9b8e66720d724928207f5911533113
importGraph 4411c5f89c797401c609b3a946c8874569e69731
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf.
Wrapper created new <fresh-build-dir>, set LEAN_PATH to it and pinned dependency libraries, compiled source with lean -j1 --root=obj -o BISTMajority.olean BISTMajority.lean, then separately ran lean -j1 --root=obj Check.lean. Both exit 0; wrapper PASS. Fresh proof object, reused pinned dependency caches, not rebuild all Mathlib or public clean checkout.
Actual artifact hashes:
- BISTMajority.olean 702376 B, e720428d40519143996e98e0cd5bba9ce0140c8e82ffb91d06db6a65515550f5.
- BISTMajority.log 1856 B, 6a6455c27f75004169f5d757c62c7e6153fc115d33e08a740d0f3f61d74c740c.
- Check.log 7557 B, fe08b7607cce27b08d82c3f57d05f299a5adb4d2b7e6868c1a8b599f3a18af2a.
Independent regex counted exactly 21 #print axioms lines in each live proof and standalone importer log, only union propext, Quot.sound, Classical.choice. 21 #check commands in importer. Source grep found no sorry, admit, unsafe, native_decide or axiom declaration; output no sorryAx/new assumptions.

## Actual mathematical proposition verification
The imported theorem types and source use arbitrary finite groups G,H (not commutative) and arbitrary actual function f:G→H. N=Fintype.card G>0, e=card violations f counts exactly all ordered pairs x,y∈G with f(xy)≠f(x)f(y). No hidden known multiplication table assumption beyond abstract group instances to state deterministic theorem; no statistical sampling modeled. Ratio f a x=f(ax)f(x)^−1; mode chosen as maximal finite fibre (actual cardinal, not postulated majority), unique_mode subsequently proves uniqueness under 6e<N². Two maps lift₁(x,y)=(y,y⁻¹x), lift₂(a,x,y)=(ay,y⁻¹x) actually injective by cancellation. If corresponding equations hold both, group tactic verifies ratio equality, cancellation in correct nonabelian factor order. Thus collisionBad subset of preimages of violations, union ≤2e. pair_card_rows actual finite fiber-card equality turns collision count into sum over x of mismatch count; largest fibre ensures each row mismatch at least modeBad count; gives exact N*modeBad≤2e. Shifted comparison x↦b x bijective, so union of three exceptional sets size <N follows from 6e<N². Obtain x simultaneously meeting ratios for ab at x, a at bx, b at x. Actual ratio telescoping product in correct order yields mode(ab)=mode(a)mode(b); group cancellation yields mode(1)=1. correctedHom actual MonoidHom, not a function assumed hom. This is precisely classical majority correction used in prior BIST proofs and source Theorem4 (BCLR08, ILY12); threshold 1/6 conservative compared to source sharper theorem, no new testing theory claimed.

For a with f(a)≠mode(a), every x in good ratio fibre is a rowBad pair; wrong_row_lower proves N²−2e≤N*rowBad cardinal. row_error_sum exact e. Summing only wrong rows gives D*(N²−2e)≤N e where D number of actual disagreements with corrected hom. No truncation issue under 6e<N²; unconditional discrepancy_precise uses Nat.sub harmless for larger e. Therefore actual majority_correction_counts proves existence of h:G→*H with normalized discrepancy D/N≤(e/N²)/(1−2e/N²) and for every a ratio mismatches≤2e/N; theorem uses exact integers, no division approximations. mode_frequency and unique_mode confirm actual majority and unique maximal fibre. majority_correction_source under 40e<N² gives 10D<N, precisely hypothesized nearby hom condition in earlier BIST random-query prose and deterministic overlap stopping module. Arbitrary target finite group nonabelian fully supported.

This is a substantial deterministic formalization companion to BISTOverlap conditional reconstruction. It does not formalize VC dimension, epsilon-net, random-query hit event, no-medium-stopping probabilistic event, sample lower bound, representation families, target enumeration or full end-to-end statistical query count. No public repo checkout verified, no new mathematics or priority claim for classical correction.

PASS exact local fresh independent build and actual proposition scope.
