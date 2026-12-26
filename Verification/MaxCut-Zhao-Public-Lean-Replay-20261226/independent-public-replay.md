# MaxCutMaxST and ZhaoZhaoUndir independent immutable public source replay PASS (2026-12-26 UTC)

Immutable GitHub commit 99e21f8ac8a5e132bbf4e8ca317e9315e1701d6d in blakestone-x/math. From the commit's file listing fetched all 11 files in each formal packet independently with exact base64 encoding, not local reconstructed bytes. Recomputed Git SHA1(blob header + original bytes) and SHA256 for each; all 22 Git blob IDs match connector, both SHA256SUMS each 10 entries match independently, and all nine dependency HEAD pins verified against the actual public lake-manifest.json twice. Root fresh public build dirs independently inspected: fresh object directory and fresh object directory Public bytes for both theorem and Check compared directly byte-for-byte to each root fresh directory before independently importing actual objects. Exact public source piped directly to Lean stdin with only pinned package libraries (not either object directory), and actual public Check bytes piped to Lean stdin with only its fresh object dir + pinned packages. Both direct proofs + both imported checks EXIT0. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a.

MaxCutMaxST: twelve theorem signatures, 12+12 standard [propext, Classical.choice, Quot.sound] reports. Root object 1050096 B SHA256 61bc15b1b84ccd049392f7cebe4ae0d34b8d0229030a9c4c7531fb7e3a1d3674; direct proof 3.486 s, independent actual imported check 2.971 s. Finite cut-gain identity for actual K3 join, weighted star max over equal-cardinality edge subsets, independent set extraction and exact threshold equivalence. No Lean claim for spanning-tree cardinality, complexity class, or W[1] hardness theorem.
ZhaoZhaoUndir: thirteen theorem signatures, 13+13 standard-only reports including six with only propext/Quot.sound. Root object 770336 B SHA256 2a34cfaf15082bd1dfa81cbab283e38b0f5ff6247dd46082356cad05a73c4338; direct proof 1.582 s and independent actual imported check 1.202 s. Finite exact all endomorphism classification, dense graph complement leaf witnesses, composition, unique representation, idempotence, image properties. No Lean stochastic good-event, rank-law arithmetic or Poisson convergence claim.
No sorryAx, no nonstandard axioms, no external peer review or priority guarantee. No GitHub writes.

## Immutable blob SHA and manifest verification

Each row: basename bytes Git-SHA1 SHA256, first MaxCut and then Zhao. Both manifest PASS and package pin tables follow.

```
Check.lean 1175 f995d37d5afcc07ec240675f0dfbf232026c72b6 fe88b36427b5c4ec9ff16c1efc8311420226bc847e920e36510b89efa5714ae4
MaxCutMaxST.lean 15285 6fc4788b7fe309d6172deb374f3f24acc59fc8b5 445e07df57acbbc0c6a14c52d2e5b831ded62fc4a976cfe690f5fa1dc1284ab2
README.md 791 ff7667ee64be6ea1420d9f0d0a5c980a958e6a84 baa8c13b3b18925ef37ad9f713ba78f4a2dbef24fdc566b9761242c23981d6e8
SHA256SUMS 829 39a3a5260d40cc9d6c34b2f127a087c8a002d16d 80c840508711fcce87aa09ca29910b29c29c57db1a2e11b091673bb5fd946c88
author-check.md 6986 808af860eda38010486348e812ca9d61707451a7 9c71145c9add654d69796eb3387bccd58c5bb4354b7ccc14578028ef3600f068
build.sh 1636 ad36920096a8722bbbb45f27094023ff0e97fe03 93bb115652b50c14ed6e8238708806e31ef70de32b3cac40762ce6b99300e12c
independent-importer-check.md 5668 2d4cce5bb13707cb0fbdb859c8bd4c0fd39915b9 294eae9eb1ac57fbc40eec6d830f73c623dfee02327cfc08cd4539413f51d567
independent-local-replay.md 1079 39712217e6b3291f670a9606ca1e2cca8b14a25b f9b388a2a384294e285ea185b3f12992be49316d39ffde4a9ea4d032596ea98a
lake-manifest.json 3199 d748ae132c7e639b8ba75ed418e257fd651a9be4 53109dd2841acd5056c885eec3e6c9894ef6053bb32db123cb8589198e352e56
lakefile.lean 241 fabb1cea9ecedb60e18792227458471a3bdf2fd0 88fac47e63ff843af990b6d02b490ea2cc16862b2d03f5032a88f7cb0e12f80e
lean-toolchain 29 2210cba4ff1d0d6de554d9ae30e6beec4639726a 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
Check.lean 1156 41d2d196fa88549dbc2dfad34962466949ea7404 08fc90088ade6d16be59586ed43606238c1efaa1b61b2e452f3c7ac2b55bcd92
README.md 856 6b6aa99cf8cd448b2c2c4ed13089aeca2b00e985 f40561d79e01fdaf82f693bc5a5f7c615023797581f0230c920f51cdbaf79b99
SHA256SUMS 831 6c8f6c63092b534796487b621edb1e4155648a44 30d96958aa9005286f702efee882a5037f4e907241a2f02ec1291ef22efc314b
ZhaoZhaoUndir.lean 17188 6670cf8120e1900e14091126e9e502ce3a0e6be8 19fcb68f04c063cdadf36eab99eefe51b09948e1b9b4498b6f484dda4f93047a
author-check.md 7693 2124f4a7cf98dd9fdeb0e27b27dacab9f890f156 a0537c1c8e7030806998cc5e21641c5ee4f990698a8c5ff29472e87e88c36ada
build.sh 1638 93313d100d9cbc4afdca69197d63aebbb6bd7bb3 e13bdb2e38689dcabfdf4a4530bfbe098046bfc4c1b309d30e4b9eaac63f6811
independent-importer-check.md 6447 9b6dd4252c53282afb2c154dc1ad8cf9598adc6b 971ba8af0fb749c903c1abf15e3be44a1a94b640d18ba067b8dd4b15dc6b247c
independent-local-replay.md 1018 3b48d767ed23bbe987e949cd0008d6d4213afe32 5881d0eefbddf80d32e4dd050027178fa2c1a1467eb320eb05ee2d3d0acfa6a9
lake-manifest.json 3199 d748ae132c7e639b8ba75ed418e257fd651a9be4 53109dd2841acd5056c885eec3e6c9894ef6053bb32db123cb8589198e352e56
lakefile.lean 249 453104b93c01656edb13773669ae063ad5b3b941 18630722dbb372edba54ff49a06f517e475a08cf435ee6a5c91e6153f71746c5
lean-toolchain 29 2210cba4ff1d0d6de554d9ae30e6beec4639726a 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
MANIFEST PASS Computer-Science/Khargeliia-Sagunov-MaxCut-Above-MaxST-Q4-W1-Hardness-20261226/formal-reduction
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
importGraph 4411c5f89c797401c609b3a946c8874569e69731
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
batteries bf597c77bf9b8e66720d724928207f5911533113
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
MANIFEST PASS Probability/Zhao-Zhao-Dense-Undirected-Complement-Leaf-Window-Endomorphism-Monoid-20261226/formal-full-monoid
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
importGraph 4411c5f89c797401c609b3a946c8874569e69731
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
batteries bf597c77bf9b8e66720d724928207f5911533113
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5

```

## Direct immutable proof re-elaboration

MaxCut:
```
'MaxCutMaxST.join_independent_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.join_degree_ge_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.joined_exact_finite_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.unique_heavy_equal_card_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.star_unique_equal_card_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.direct_cut_weight_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.exact_finite_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.degree_sum_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.root_cut_gain_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.erase_strictly_increases_gain' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.independent_at_least_gain' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.cut_above_star_iff_independent' depends on axioms: [propext, Classical.choice, Quot.sound]

```

Zhao:
```
'ZhaoZhaoUndir.full_pair_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.mapOf_parent_in_image' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_base_in_image' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_leaf_in_image' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_hom' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.all_form_mapOf' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.mapOf_comp' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_unique' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_idempotent_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.finite_idempotent_power' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.join_retraction_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.join_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.full_endomorphism_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

```

## Independent exact public Check importing actual fresh root objects

MaxCut:
```
total 1060
-rw-r--r-- 1 agent agent    1175 Dec 25 18:49 Check.lean
-rw-r--r-- 1 agent agent    4250 Dec 25 18:49 Check.log
-rw-r--r-- 1 agent agent   15285 Dec 25 18:49 MaxCutMaxST.lean
-rw-r--r-- 1 agent agent    1183 Dec 25 18:49 MaxCutMaxST.log
-rw-r--r-- 1 agent agent 1050096 Dec 25 18:49 MaxCutMaxST.olean
fe88b36427b5c4ec9ff16c1efc8311420226bc847e920e36510b89efa5714ae4  fresh object directory
d21d3a077dbe8fbaf2f8f1ccd2bbb86dcebc54361ea93c54ac9b6140760297f1  fresh object directory
445e07df57acbbc0c6a14c52d2e5b831ded62fc4a976cfe690f5fa1dc1284ab2  fresh object directory
ba813649c5a2eba421edd00defcf3647c14a9f07ad44145c0d81ceaf7b0a4ce5  fresh object directory
61bc15b1b84ccd049392f7cebe4ae0d34b8d0229030a9c4c7531fb7e3a1d3674  fresh object directory
EXACT_PUBLIC_PROOF_AND_CHECK_MATCH
MaxCutMaxST.join_independent_iff.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V)) (k : ℤ)
  (hk : 2 ≤ k) :
  (∃ T, MaxCutMaxST.independent (MaxCutMaxST.joinEdges E) T ∧ ↑T.card ≥ k) ↔
    ∃ S, MaxCutMaxST.independent E S ∧ ↑S.card ≥ k
MaxCutMaxST.join_degree_ge_three.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] [Nonempty V] (E : Finset (V × V))
  (v : V ⊕ Fin 3) : 3 ≤ MaxCutMaxST.degree (MaxCutMaxST.joinEdges E) v
MaxCutMaxST.joined_exact_finite_reduction.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V)) (k : ℤ)
  (hk : 2 ≤ k) :
  (∃ S,
      MaxCutMaxST.directCutWeight (MaxCutMaxST.joinEdges E) S ≥
        ∑ e ∈ MaxCutMaxST.starEdges, MaxCutMaxST.weight (MaxCutMaxST.joinEdges E) e + k) ↔
    ∃ T, MaxCutMaxST.independent E T ∧ ↑T.card ≥ k
MaxCutMaxST.unique_heavy_equal_card_max.{u_2} {A : Type u_2} [DecidableEq A] (R T : Finset A) (w : A → ℤ)
  (hc : R.card = T.card) (hne : R ≠ T) (hR : ∀ e ∈ R, 2 ≤ w e) (hT : ∀ e ∈ T \ R, w e = 1) : ∑ e ∈ T, w e < ∑ e ∈ R, w e
MaxCutMaxST.star_unique_equal_card_max.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V))
  (hd : ∀ (v : V), 3 ≤ MaxCutMaxST.degree E v) (T : Finset (V ⊕ V × V)) (hc : MaxCutMaxST.starEdges.card = T.card)
  (hne : MaxCutMaxST.starEdges ≠ T) :
  ∑ e ∈ T, MaxCutMaxST.weight E e < ∑ e ∈ MaxCutMaxST.starEdges, MaxCutMaxST.weight E e
MaxCutMaxST.direct_cut_weight_identity.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V))
  (S : Finset V) : MaxCutMaxST.directCutWeight E S = MaxCutMaxST.rootCutWeight E S
MaxCutMaxST.exact_finite_reduction.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V)) (k : ℤ) :
  (∃ S, MaxCutMaxST.directCutWeight E S ≥ ∑ e ∈ MaxCutMaxST.starEdges, MaxCutMaxST.weight E e + k) ↔
    ∃ T, MaxCutMaxST.independent E T ∧ ↑T.card ≥ k
MaxCutMaxST.degree_sum_identity.{u_1} {V : Type u_1} [DecidableEq V] (E : Finset (V × V)) (S : Finset V) :
  ∑ v ∈ S, MaxCutMaxST.degree E v = 2 * ↑(MaxCutMaxST.internal E S).card + ↑(MaxCutMaxST.crossing E S).card
MaxCutMaxST.root_cut_gain_identity.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V))
  (S : Finset V) : MaxCutMaxST.rootCutWeight E S - MaxCutMaxST.starTotal E = MaxCutMaxST.gain E S
MaxCutMaxST.erase_strictly_increases_gain.{u_1} {V : Type u_1} [DecidableEq V] (E : Finset (V × V)) (S : Finset V)
  (e : V × V) (he : e ∈ E) (h1 : e.1 ∈ S) (h2 : e.2 ∈ S) : MaxCutMaxST.gain E S < MaxCutMaxST.gain E (S.erase e.1)
MaxCutMaxST.independent_at_least_gain.{u_1} {V : Type u_1} [DecidableEq V] (E : Finset (V × V)) (S : Finset V) :
  ∃ T ⊆ S, MaxCutMaxST.independent E T ∧ MaxCutMaxST.gain E S ≤ ↑T.card
MaxCutMaxST.cut_above_star_iff_independent.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (E : Finset (V × V))
  (k : ℤ) :
  (∃ S, MaxCutMaxST.rootCutWeight E S ≥ MaxCutMaxST.starTotal E + k) ↔ ∃ T, MaxCutMaxST.independent E T ∧ ↑T.card ≥ k
'MaxCutMaxST.join_independent_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.join_degree_ge_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.joined_exact_finite_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.unique_heavy_equal_card_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.star_unique_equal_card_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.direct_cut_weight_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.exact_finite_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.degree_sum_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.root_cut_gain_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.erase_strictly_increases_gain' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.independent_at_least_gain' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaxCutMaxST.cut_above_star_iff_independent' depends on axioms: [propext, Classical.choice, Quot.sound]

```

Zhao:
```
total 792
-rw-r--r-- 1 agent agent   1156 Dec 25 18:49 Check.lean
-rw-r--r-- 1 agent agent   5102 Dec 25 18:49 Check.log
-rw-r--r-- 1 agent agent  17188 Dec 25 18:49 ZhaoZhaoUndir.lean
-rw-r--r-- 1 agent agent   1115 Dec 25 18:49 ZhaoZhaoUndir.log
-rw-r--r-- 1 agent agent 770336 Dec 25 18:49 ZhaoZhaoUndir.olean
08fc90088ade6d16be59586ed43606238c1efaa1b61b2e452f3c7ac2b55bcd92  fresh object directory
d2be96c0d1327266e2b567a5eb111ed77b388d3ad7e320eae1a0eacf8d6a34aa  fresh object directory
19fcb68f04c063cdadf36eab99eefe51b09948e1b9b4498b6f484dda4f93047a  fresh object directory
d24707e356cbf59039b268ebdaaed8a29e2736f710bf2b93408fec2e12691a9a  fresh object directory
2a34cfaf15082bd1dfa81cbab283e38b0f5ff6247dd46082356cad05a73c4338  fresh object directory
EXACT_PUBLIC_PROOF_AND_CHECK_MATCH
ZhaoZhaoUndir.full_pair_classification.{u_2, u_3} {W : Type u_2} {I : Type u_3} [Fintype W] [Fintype I] [DecidableEq I]
  (A : W → W → Prop) (B : I → W → Prop) (ha : ∀ (w : W), ¬A w w) (hr : ZhaoZhaoUndir.Rigid A)
  (hn : ∀ (w : W), ∃ z, z ≠ w ∧ ¬A w z) (hb : ∀ (i : I), ∃ w, B i w)
  (hbase_sep : ∀ (i : I) (w : W), B i w → ∃ z, z ≠ w ∧ ¬A w z ∧ ¬B i z)
  (hparent_sep : ∀ (i j : I), i ≠ j → ∃ w, B j w ∧ ¬B i w) (f : ZhaoZhaoUndir.Vertex W I → ZhaoZhaoUndir.Vertex W I) :
  ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Dense A B) f ↔ ∃ σ K, (∀ i ∈ K, σ i = i) ∧ f = ZhaoZhaoUndir.mapOf σ K
ZhaoZhaoUndir.mapOf_parent_in_image.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ : I ≃ I) (K : Finset I)
  (i : I) : (∃ v, ZhaoZhaoUndir.mapOf σ K v = ZhaoZhaoUndir.Vertex.parent i) ↔ i ∈ K
ZhaoZhaoUndir.mapOf_base_in_image.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ : I ≃ I) (K : Finset I)
  (w : W) : ∃ v, ZhaoZhaoUndir.mapOf σ K v = ZhaoZhaoUndir.Vertex.base w
ZhaoZhaoUndir.mapOf_leaf_in_image.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ : I ≃ I) (K : Finset I)
  (i : I) : ∃ v, ZhaoZhaoUndir.mapOf σ K v = ZhaoZhaoUndir.Vertex.leaf i
ZhaoZhaoUndir.mapOf_hom.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (A : W → W → Prop) (B : I → W → Prop)
  (σ : I ≃ I) (K : Finset I) (hk : ∀ i ∈ K, σ i = i) :
  ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Dense A B) (ZhaoZhaoUndir.mapOf σ K)
ZhaoZhaoUndir.all_form_mapOf.{u_2, u_3} {W : Type u_2} {I : Type u_3} [Fintype I] [DecidableEq I] (σ : I ≃ I)
  (f : ZhaoZhaoUndir.Vertex W I → ZhaoZhaoUndir.Vertex W I) (h : ZhaoZhaoUndir.Form f σ) :
  ∃ K, (∀ i ∈ K, σ i = i) ∧ f = ZhaoZhaoUndir.mapOf σ K
ZhaoZhaoUndir.mapOf_comp.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ τ : I ≃ I) (K L : Finset I)
  (hk : ∀ i ∈ K, σ i = i) : ZhaoZhaoUndir.mapOf τ L ∘ ZhaoZhaoUndir.mapOf σ K = ZhaoZhaoUndir.mapOf (σ.trans τ) (K ∩ L)
ZhaoZhaoUndir.mapOf_unique.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ τ : I ≃ I) (K L : Finset I)
  (he : ZhaoZhaoUndir.mapOf σ K = ZhaoZhaoUndir.mapOf τ L) : σ = τ ∧ K = L
ZhaoZhaoUndir.mapOf_idempotent_iff.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ : I ≃ I) (K : Finset I)
  (hk : ∀ i ∈ K, σ i = i) :
  (∀ (v : ZhaoZhaoUndir.Vertex W I), ZhaoZhaoUndir.mapOf σ K (ZhaoZhaoUndir.mapOf σ K v) = ZhaoZhaoUndir.mapOf σ K v) ↔
    σ = Equiv.refl I
ZhaoZhaoUndir.finite_idempotent_power.{u_1} {V : Type u_1} [Fintype V] (f : V → V) :
  ∃ n, 0 < n ∧ ∀ (x : V), f^[n] (f^[n] x) = f^[n] x
ZhaoZhaoUndir.join_retraction_identity.{u_2, u_3} {W : Type u_2} {I : Type u_3} (A : W → W → Prop)
  (ha : ∀ (w : W), ¬A w w) (hr : ZhaoZhaoUndir.Rigid A) (g : W ⊕ I → W ⊕ I)
  (hg : ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Join A) g) (hi : ∀ (v : W ⊕ I), g (g v) = g v) (v : W ⊕ I) : g v = v
ZhaoZhaoUndir.join_classification.{u_2, u_3} {W : Type u_2} {I : Type u_3} [Fintype W] [Fintype I] (A : W → W → Prop)
  (ha : ∀ (w : W), ¬A w w) (hr : ZhaoZhaoUndir.Rigid A) (hn : ∀ (w : W), ∃ z, z ≠ w ∧ ¬A w z) (g : W ⊕ I → W ⊕ I)
  (hg : ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Join A) g) :
  ∃ σ, (∀ (w : W), g (Sum.inl w) = Sum.inl w) ∧ ∀ (i : I), g (Sum.inr i) = Sum.inr (σ i)
ZhaoZhaoUndir.full_endomorphism_iff.{u_2, u_3} {W : Type u_2} {I : Type u_3} [Fintype W] [Fintype I] (A : W → W → Prop)
  (B : I → W → Prop) (ha : ∀ (w : W), ¬A w w) (hr : ZhaoZhaoUndir.Rigid A) (hn : ∀ (w : W), ∃ z, z ≠ w ∧ ¬A w z)
  (hb : ∀ (i : I), ∃ w, B i w) (hbase_sep : ∀ (i : I) (w : W), B i w → ∃ z, z ≠ w ∧ ¬A w z ∧ ¬B i z)
  (hparent_sep : ∀ (i j : I), i ≠ j → ∃ w, B j w ∧ ¬B i w) (f : ZhaoZhaoUndir.Vertex W I → ZhaoZhaoUndir.Vertex W I) :
  ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Dense A B) f ↔ ∃ σ, ZhaoZhaoUndir.Form f σ
'ZhaoZhaoUndir.full_pair_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.mapOf_parent_in_image' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_base_in_image' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_leaf_in_image' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_hom' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.all_form_mapOf' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.mapOf_comp' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_unique' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_idempotent_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.finite_idempotent_power' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.join_retraction_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.join_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.full_endomorphism_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

```

