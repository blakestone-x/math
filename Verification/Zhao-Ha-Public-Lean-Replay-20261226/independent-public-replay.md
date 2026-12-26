# Independent immutable public-source replay PASS: Ha MEC and Zhao–Zhao sparse/dense digon

26 December 2026 UTC. Immutable GitHub main commit 584ae58ef10d0370d6c3f516a206ac10f9904eb1. Three packet folders:
- Combinatorics/Ha-Neri-Annibale-AND-SCC-P-Completeness-MEC-B-Connectivity-20261226/formal-mec
- Probability/Zhao-Zhao-Random-Core-Window-Endomorphism-Monoid-Rank-Laws-20261226/formal-sparse
- Probability/Zhao-Zhao-Random-Core-Window-Endomorphism-Monoid-Rank-Laws-20261226/formal-dense-digon

Fetched all 33 files individually by immutable ref with base64 via GitHub connector, independently recomputed Git SHA1 including blob length header, verified all 33 reported blob hashes and all 30 SHA256SUMS entries. Source/check/wrapper hashes exact frozen author bytes. Independently verified actual fresh root object directories contain bytewise identical public source/Check copies, all three toolchain/dependency manifest pins match local cache. For each packet, public proof exact fetched blob bytes directly piped to Lean 4.30.0-rc1 -j1 --stdin, LEAN_PATH only dependency libs (no root or author proof object), EXIT0. Then each public Check exact fetched bytes piped to fresh Lean process with sole new matching root public object module path and pinned deps, EXIT0. 22 source and 22 importer axiom reports all standard-only or axiom-free, 22 actual signatures. Sparse module sole lint unnecessarySimpa; no proof warning, sorry/admit or new axioms.

Formal scope exactly finite deterministic propositions: Ha ANDComponent iff reversed graph MEC or leftover singleton, not P-completeness/B-reachability/runtime; Zhao sparse rigid-core endomorphism iff leaf choices, retraction existence, idempotence/images, not random graph/Poisson/rank counts; Zhao dense missing digon retraction iff pure fixed targets, unique pair/no double collapse, not arbitrary dense endomorphisms or stochastic law. Existing pinned dependency cache, no pristine network GitHub runner bootstrap or external human review claimed.

Immutable fetched hash rows (file size, Git blob SHA1, SHA256):
```text
formal-mec
Check.lean 829 662352f237f94caa3f3abff49752d374494bf060 477484c68857731d9c788a1f1a92e59fdc72fd14e421549776a96746c5996bcb
HaMEC.lean 10263 b2a4db2a47cecf24fcd381a3bd331c7e14313f96 b3da2b018d3518e48e450cd1a3fe0bb4c1f7649435fa2e63f932d3a76b1f651f
README.md 923 110ce8304039ce1ccdf345173512c244d432bb77 b9381855775b1d5c176cd4fcff4a763f54d3596ff44ef2252fd6e5282785eae6
SHA256SUMS 823 c416ae79000f52023579ec687578c4e75f966cce 89c91fb2bbd73ce2b790735ecc69867ee68368c982f0862c80afbe34f982d1b4
author-check.md 5516 7220bbe2e4f5a5a669fb1bfa1cd0f0d93c702aad 014cea1a3110df717b90a66f7a747eaae6ecf93f1799a501aaeb6256af9e2042
build.sh 1618 f99c5894b40d830f85ba14893707e369e9e27b89 17ff4dc74c1945cc26f371e709d67d88fc232f0c5d74e2db556dc6ff4878e450
independent-importer-check.md 4464 f58e0a399d261489f307d39a9da4120b6c7f7e2a ae48f871bbb4ef988406075dd2c34ce87c432f10c586f3ae7662e013295e1de8
independent-local-replay.md 1032 dcaa6258ad273bb5a60bce1f3d30302d574f86f8 7953ee81ba821ad71a1878973d3a5aa2778a5404c7b15ddb45ac570576b26ef8
lake-manifest.json 3199 d748ae132c7e639b8ba75ed418e257fd651a9be4 53109dd2841acd5056c885eec3e6c9894ef6053bb32db123cb8589198e352e56
lakefile.lean 235 777a488d8fd5c9d7d965e3e8c9ee0810e66cf10a 329371afb302c192824dd7c135596b05d5acaa97e048fdfc07ee496aa87e8118
lean-toolchain 29 2210cba4ff1d0d6de554d9ae30e6beec4639726a 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
MANIFEST PASS

formal-dense-digon
Check.lean 462 69ff1c8dfc7005732181ea089384892b1d5a4e55 986ef8cf60785d9d0b352a582917f25b40cb7c741c4e8fdef8da5bb45174f069
README.md 757 712e0b0cf7087be766b5b25a8689f2b2d5ac8e9c 0b7ff8383335b6655132a2c11e211927b293063ff9c71b083589919003168b4e
SHA256SUMS 831 06d10ba9a3b81ccf61a6ced6e5de0e4d15d623c4 c4dd2b793971a970a63a2229a3f3e37e59cc380c49c3e4e12a9672f9f5d3ddc3
ZhaoZhaoDense.lean 4648 6b24df77064026dfbe9d9d0dadf1cd89857a6ea2 9dae29fd5e6b95d3e5d693f2916cf0497aa1133c99f55b46c337e06437b6d5d3
author-check.md 4024 1c707a62f39958e0b3f76e6091b9fff422ad6485 fde40428990e51e9462304d9b7f28ad802f9b7362cff60b00654b8885504a128
build.sh 1638 e301609c1cc9d6a5c52de641b76959929292c481 558c0cb02501426e4ee31b441a52d4d58d778ac5956cc6675aeaab6384b3d236
independent-importer-check.md 1473 c28c68941479e6a14ee9435e4cc5a9522eed5496 9435e27b1bebd8c9ca7ac46798c3ae14bba613cbcc27adbaf415e3c609ca3da3
independent-local-replay.md 1239 491dc12990fb50648ca0c46e7cfb1fbd31696956 973e4dd96c19c61061af4a3854b46688dfd02e1b6eaed2b7a6b3291ce7b0b72d
lake-manifest.json 3198 7af93723073545f819755da64c1638e205f8424a e4c5ded13aed93d5a0cc1c684835266e86f3d2e35a3cb244fca5b5fdbf044db9
lakefile.lean 244 9cfc6b845f38727e7f313ea9f6a31c03e42e3948 4ab686fa68e46ad49f02a32612da8ba27904fd45c15b966564a3deefcba77166
lean-toolchain 29 2210cba4ff1d0d6de554d9ae30e6beec4639726a 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
MANIFEST PASS

formal-sparse
Check.lean 629 e65e57a79b569c9b9e0640b01c179eee2ca6dbff e9418e3d8de53e7b41185c9aec86bf1ca02897091b7d20657736a47319a140bc
README.md 741 8e36467a66751b8a79a359f7c5edb0aab05ea5d2 293fbb945e52afbc4e6e1ae8aae8e0986dd03f5037ee07e4cb152353def71692
SHA256SUMS 826 826e551c6035fb093a6df62c0b0c51950bb803bc 0d34e12166b988b9af729f24b59145038c86013d54b86c81e0166f98fd1d1645
ZhaoZhao.lean 7542 281024f33854e1379a2b8f6724bdfb3986a0b149 b1cabf24b954f9102d57de243cc49e9c7aece1a90f3d6a65bb14d73d81bc9598
author-check.md 7318 cc25568b38fc33d5006a230e10890734b4280fe4 bce8656bc6c945cb4f4d0d55080a25fb218614505867c4c5ac6a69e43e7b39e2
build.sh 1627 3ce00e916b2fd40c7d9b93736f08d1af9badca20 16ccaaa5407bbc9f7906d03399a4331fbcdd939c0fe3ed4c83969b4fbd871b29
independent-importer-check.md 1326 3505872bc6384744e8bc967ee1abbb6d079a5ed6 66eb32b359498c1c1b8f34dc705f678235d608d73e16f7188c845324781d3214
independent-local-replay.md 1363 2b44ed7efd52ea3d76942b7b5210d065f3579147 189aef7d81235bbd376e22cc30581f11cdaa62967e344171e6946a219f926206
lake-manifest.json 3199 d748ae132c7e639b8ba75ed418e257fd651a9be4 53109dd2841acd5056c885eec3e6c9894ef6053bb32db123cb8589198e352e56
lakefile.lean 245 a54b5459dbecd8e10fb52bc04dabe31a4fe80b79 dfcd1b8d2720e3ce78dbe6ff8cf878298ba4d20ab9331de0d7af38572d6a1a22
lean-toolchain 29 2210cba4ff1d0d6de554d9ae30e6beec4639726a 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
MANIFEST PASS

```

Actual public source and fresh-object independent importer output including all pin checks and object/log hashes:
```text
Lean (version 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release)
=== formal-mec ===
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
importGraph 4411c5f89c797401c609b3a946c8874569e69731
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
batteries bf597c77bf9b8e66720d724928207f5911533113
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
477484c68857731d9c788a1f1a92e59fdc72fd14e421549776a96746c5996bcb  fresh object directory
3a94bf5a09b106ff6b491711818cae27d33032f6da33bfe4a3d7f32585465b76  fresh object directory
b3da2b018d3518e48e450cd1a3fe0bb4c1f7649435fa2e63f932d3a76b1f651f  fresh object directory
5d8c043d0c04aff43f6e0f65d83b63b82011f27d589bd600623e002557973367  fresh object directory
c57bb4f6f9b9f2c0c30d5d2bdd5c9da0ba6717e8ca1dc09be817145f68b31648  fresh object directory

'HaMEC.exists_mec_containing' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.singleton_leftover_is_and' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.and_components_iff_mec_or_leftover' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.total_reverse_strong' depends on axioms: [propext, Quot.sound]
'HaMEC.closure_iff' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_internal_move' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_and_iff_ec' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_components_iff' depends on axioms: [propext, Quot.sound]
'HaMEC.singleton_and_iff_no_nontrivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.singleton_mec_is_and' depends on axioms: [propext, Classical.choice, Quot.sound]
HaMEC PUBLIC SOURCE EXIT0
HaMEC.total_reverse_strong.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (S : Finset V) :
  HaMEC.Strong R S ↔ HaMEC.Strong (HaMEC.TotalReverse R) S
HaMEC.closure_iff.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (S : Finset V) :
  HaMEC.TailClosed R W S ↔ HaMEC.RandomClosed R W S
HaMEC.nontrivial_internal_move.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (S : Finset V)
  (hne : HaMEC.Nontrivial S) (h : HaMEC.Strong (HaMEC.TotalReverse R) S) : HaMEC.InternalMove R S
HaMEC.nontrivial_and_iff_ec.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (S : Finset V)
  (hne : HaMEC.Nontrivial S) : HaMEC.ANDStrong R W S ↔ HaMEC.EndComponent R W S
HaMEC.nontrivial_components_iff.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (S : Finset V)
  (hne : HaMEC.Nontrivial S) : HaMEC.ANDComponent R W S ↔ HaMEC.MEC R W S
HaMEC.singleton_and_iff_no_nontrivial.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (a : V) :
  HaMEC.ANDComponent R W {a} ↔ ¬∃ T, a ∈ T ∧ HaMEC.Nontrivial T ∧ HaMEC.EndComponent R W T
HaMEC.singleton_mec_is_and.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (a : V)
  (h : HaMEC.MEC R W {a}) : HaMEC.ANDComponent R W {a}
HaMEC.exists_mec_containing.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (R : V → V → Prop) (W : V → Prop)
  (S : Finset V) (hS : HaMEC.EndComponent R W S) : ∃ T, HaMEC.MEC R W T ∧ S ⊆ T
HaMEC.singleton_leftover_is_and.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (R : V → V → Prop) (W : V → Prop)
  (a : V) (h : ¬∃ S, HaMEC.MEC R W S ∧ a ∈ S) : HaMEC.ANDComponent R W {a}
HaMEC.and_components_iff_mec_or_leftover.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (R : V → V → Prop)
  (W : V → Prop) (S : Finset V) :
  HaMEC.ANDComponent R W S ↔ HaMEC.MEC R W S ∨ ∃ a, S = {a} ∧ ¬∃ T, HaMEC.MEC R W T ∧ a ∈ T
'HaMEC.total_reverse_strong' depends on axioms: [propext, Quot.sound]
'HaMEC.closure_iff' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_internal_move' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_and_iff_ec' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_components_iff' depends on axioms: [propext, Quot.sound]
'HaMEC.singleton_and_iff_no_nontrivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.singleton_mec_is_and' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.exists_mec_containing' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.singleton_leftover_is_and' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.and_components_iff_mec_or_leftover' depends on axioms: [propext, Classical.choice, Quot.sound]
HaMEC PUBLIC IMPORTER EXIT0
=== formal-dense-digon ===
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
importGraph 4411c5f89c797401c609b3a946c8874569e69731
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
batteries bf597c77bf9b8e66720d724928207f5911533113
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
986ef8cf60785d9d0b352a582917f25b40cb7c741c4e8fdef8da5bb45174f069  fresh object directory
0f402874235f3f44c396edaaceeaa2f669bf5873b092a1f7a3127a3e75af1f12  fresh object directory
9dae29fd5e6b95d3e5d693f2916cf0497aa1133c99f55b46c337e06437b6d5d3  fresh object directory
55a1d73858dee1c34bd477c36d11ff69ddac4dc8c1a9c31d8d9c6fcb50bcef73  fresh object directory
a4bb6b55b0cfef080d3d777bf867951fb344198224ff2925fd4033c7dbe371e8  fresh object directory
'ZhaoZhaoDense.moved_digon' does not depend on any axioms
'ZhaoZhaoDense.necessary_pure_target' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoDense.retraction_iff_pure_moves' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoDense.unique_move_target' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoDense.no_double_collapse' depends on axioms: [propext, Classical.choice, Quot.sound]
ZhaoZhaoDense PUBLIC SOURCE EXIT0
ZhaoZhaoDense.moved_digon.{u_1} {V : Type u_1} {A : V → V → Prop} {f : V → V} (loopless : ∀ (x : V), ¬A x x)
  (hr : ZhaoZhaoDense.Retr A f) (x : V) (hx : f x ≠ x) : ZhaoZhaoDense.Digon A x (f x)
ZhaoZhaoDense.necessary_pure_target.{u_1} {V : Type u_1} {A : V → V → Prop} {f : V → V} (loopless : ∀ (x : V), ¬A x x)
  (hu : ZhaoZhaoDense.UniqueMates A) (hc : ZhaoZhaoDense.CrossPresent A) (hn : ZhaoZhaoDense.NoCommonMissing A)
  (hr : ZhaoZhaoDense.Retr A f) (x : V) (hx : f x ≠ x) : ZhaoZhaoDense.PureTarget A x (f x)
ZhaoZhaoDense.retraction_iff_pure_moves.{u_1} {V : Type u_1} (A : V → V → Prop) (f : V → V)
  (loopless : ∀ (x : V), ¬A x x) (hu : ZhaoZhaoDense.UniqueMates A) (hc : ZhaoZhaoDense.CrossPresent A)
  (hn : ZhaoZhaoDense.NoCommonMissing A) :
  ZhaoZhaoDense.Retr A f ↔
    ∀ (x : V), f x ≠ x → ZhaoZhaoDense.Digon A x (f x) ∧ ZhaoZhaoDense.PureTarget A x (f x) ∧ f (f x) = f x
ZhaoZhaoDense.unique_move_target.{u_1} {V : Type u_1} (A : V → V → Prop) (f : V → V) (loopless : ∀ (x : V), ¬A x x)
  (hu : ZhaoZhaoDense.UniqueMates A) (hr : ZhaoZhaoDense.Retr A f) (x y : V) (h : ZhaoZhaoDense.Digon A x y) :
  f x = x ∨ f x = y
ZhaoZhaoDense.no_double_collapse.{u_1} {V : Type u_1} (A : V → V → Prop) (f : V → V) (loopless : ∀ (x : V), ¬A x x)
  (hu : ZhaoZhaoDense.UniqueMates A) (hr : ZhaoZhaoDense.Retr A f) (x y : V) (h : ZhaoZhaoDense.Digon A x y) :
  f x = x ∨ f y = y
'ZhaoZhaoDense.moved_digon' does not depend on any axioms
'ZhaoZhaoDense.necessary_pure_target' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoDense.retraction_iff_pure_moves' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoDense.unique_move_target' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoDense.no_double_collapse' depends on axioms: [propext, Classical.choice, Quot.sound]
ZhaoZhaoDense PUBLIC IMPORTER EXIT0
=== formal-sparse ===
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
importGraph 4411c5f89c797401c609b3a946c8874569e69731
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
batteries bf597c77bf9b8e66720d724928207f5911533113
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
e9418e3d8de53e7b41185c9aec86bf1ca02897091b7d20657736a47319a140bc  fresh object directory
ccc586cd68c26e31aa80bcff8b8c5070b8e528913d7cd61821e021bbac5576ab  fresh object directory
b1cabf24b954f9102d57de243cc49e9c7aece1a90f3d6a65bb14d73d81bc9598  fresh object directory
94b92212521339fbced3896fb65cb59b1e9f705b2c01d98368981b599c11e958  fresh object directory
04358cb580a8b264c6ea3e1198e0f6e4b16b7c07684521bf614d15688b80fcc8  fresh object directory
<stdin>:136:6: warning: try 'simp' instead of 'simpa'

Note: This linter can be disabled with `set_option linter.unnecessarySimpa false`
'ZhaoZhao.exists_core_retraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.sparse_endomorphism_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.sparse_image_iff_core_or_fixed_leaf' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.fixes_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.endomorphism_iff_leaf_choices' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.leaf_choice_self_or_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.all_maps_idempotent' depends on axioms: [propext, Classical.choice, Quot.sound]
ZhaoZhao PUBLIC SOURCE EXIT0
ZhaoZhao.fixes_core.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent r f : V → V)
  (rig : ZhaoZhao.RigidCore A H) (hrange : ∀ (x : V), H (r x)) (hrfix : ∀ (x : V), H x → r x = x)
  (hr : ZhaoZhao.Hom A r) (hf : ZhaoZhao.Hom A f)
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hdeg : ∀ (x : V), H x → ∃ y z, H y ∧ H z ∧ y ≠ z ∧ ZhaoZhao.Adj A x y ∧ ZhaoZhao.Adj A x z) (x : V) : H x → f x = x
ZhaoZhao.exists_core_retraction.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent : V → V)
  (hparent : ∀ (x : V), ¬H x → H (parent x)) (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (htarget : ∀ (x : V), ¬H x → ∃ y, H y ∧ ZhaoZhao.Allowed A parent x y) :
  ∃ r, (∀ (x : V), H (r x)) ∧ (∀ (x : V), H x → r x = x) ∧ ZhaoZhao.Hom A r
ZhaoZhao.sparse_endomorphism_iff.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent f : V → V)
  (rig : ZhaoZhao.RigidCore A H) (hparent : ∀ (x : V), ¬H x → H (parent x))
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (htarget : ∀ (x : V), ¬H x → ∃ y, H y ∧ ZhaoZhao.Allowed A parent x y)
  (hdeg : ∀ (x : V), H x → ∃ y z, H y ∧ H z ∧ y ≠ z ∧ ZhaoZhao.Adj A x y ∧ ZhaoZhao.Adj A x z) :
  ZhaoZhao.Hom A f ↔ (∀ (x : V), H x → f x = x) ∧ ∀ (x : V), ¬H x → ZhaoZhao.Allowed A parent x (f x)
ZhaoZhao.endomorphism_iff_leaf_choices.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent r f : V → V)
  (rig : ZhaoZhao.RigidCore A H) (hrange : ∀ (x : V), H (r x)) (hrfix : ∀ (x : V), H x → r x = x)
  (hr : ZhaoZhao.Hom A r) (hparent : ∀ (x : V), ¬H x → H (parent x))
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hdeg : ∀ (x : V), H x → ∃ y z, H y ∧ H z ∧ y ≠ z ∧ ZhaoZhao.Adj A x y ∧ ZhaoZhao.Adj A x z) :
  ZhaoZhao.Hom A f ↔ (∀ (x : V), H x → f x = x) ∧ ∀ (x : V), ¬H x → ZhaoZhao.Allowed A parent x (f x)
ZhaoZhao.leaf_choice_self_or_core.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent : V → V)
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hhas : ∀ (x : V), ¬H x → ZhaoZhao.Adj A x (parent x)) (hinj : ∀ (x y : V), ¬H x → ¬H y → parent x = parent y → x = y)
  (x y : V) (hx : ¬H x) (ha : ZhaoZhao.Allowed A parent x y) : y = x ∨ H y
ZhaoZhao.all_maps_idempotent.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent f : V → V)
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hhas : ∀ (x : V), ¬H x → ZhaoZhao.Adj A x (parent x)) (hinj : ∀ (x y : V), ¬H x → ¬H y → parent x = parent y → x = y)
  (hfix : ∀ (x : V), H x → f x = x) (hallowed : ∀ (x : V), ¬H x → ZhaoZhao.Allowed A parent x (f x)) (x : V) :
  f (f x) = f x
ZhaoZhao.sparse_image_iff_core_or_fixed_leaf.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent f : V → V)
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hhas : ∀ (x : V), ¬H x → ZhaoZhao.Adj A x (parent x)) (hinj : ∀ (x y : V), ¬H x → ¬H y → parent x = parent y → x = y)
  (hfix : ∀ (x : V), H x → f x = x) (hallowed : ∀ (x : V), ¬H x → ZhaoZhao.Allowed A parent x (f x)) (x : V) :
  (∃ y, f y = x) ↔ H x ∨ ¬H x ∧ f x = x
'ZhaoZhao.fixes_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.exists_core_retraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.sparse_endomorphism_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.endomorphism_iff_leaf_choices' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.leaf_choice_self_or_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.all_maps_idempotent' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.sparse_image_iff_core_or_fixed_leaf' depends on axioms: [propext, Classical.choice, Quot.sound]
ZhaoZhao PUBLIC IMPORTER EXIT0

```

