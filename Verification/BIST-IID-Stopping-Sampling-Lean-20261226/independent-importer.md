# BISTSampling exact fresh four-module object independent importer PASS

Root cold fresh four-module pinned wrapper UAFwHt. Independent byte comparison of all four frozen sources and exact Check to actual fresh object source. Standalone exact Check fed as frozen stdin and imported actual new four objects and existing pinned nine library builds; EXIT0 twenty signatures and standard axiom sets. Root fresh source 35+21+17+20 plus Check20=113 reports. No warnings/errors/sorryAx. Not a fresh dependency bootstrap. Author also separate importer verifier; director cold build and geometry cold source audit separate. No public immutable replay yet. Scope actual iid finite sample no-medium stopping gate failure fraction ≤2^-n for n≥36, m≥10n, k=ceil(n/10). No VC uniform-hit probability claim.

```
exact_BISTSampling.lean
exact_Check.lean
exact_BISTOverlap.lean
exact_BISTMajority.lean
exact_BISTIntegrated.lean
a66025e58e289626c864b36495f9c469dfab243cb3459e8452d1f3448a66e48e  the fresh build directory
0f32045b5a314e80614d998a889a55875f2f26c3df6e0a61263eadfcca40c375  the fresh build directory
ce8d66d56c3b4de2b5b30bd90fda1560089e634e66bf164f376f9ce41cb299ed  the fresh build directory
4e4de6a1db23a7d4d9d44a10e3fcaf7d7364fd642354e18916522e686d147c24  the fresh build directory
6a6455c27f75004169f5d757c62c7e6153fc115d33e08a740d0f3f61d74c740c  the fresh build directory
e720428d40519143996e98e0cd5bba9ce0140c8e82ffb91d06db6a65515550f5  the fresh build directory
8380a2514bc12e71e44c82a5729b01a59db827ef5f69654bb759785bb9006a44  the fresh build directory
0ca02ac3a6e9df9dbb330490a8a0ddd00fd8dd1668dc3b06db9a17b9bc016ddb  the fresh build directory
2f3f6a15a6c4615b79ad8d8cb11343383d5a7cdd797e8fc4f516901021d961a2  the fresh build directory
ed0cc17f259e739050aed02d9279877f6ed703d65c188128893eb21a6aaec9d8  the fresh build directory
0cae6ec3f07a5681c919c21a87be45e07009cc839f18486e1aa70273d81bc693  the fresh build directory
50b634be3951f072940625ad0670f840aa911661506fa6f0a973d0c7673a5058  the fresh build directory
9fa5ebd5b7f6cefa56fdf2ab59983f2b128355400b65ffebb7d61060f4e3d6c8  the fresh build directory
91fdd78f284589685f8a5780ebba0a5923289bbbc5f2991dedf1403906453861  the fresh build directory
BISTSampling.count_equiv.{u_1} {G : Type u_1} [Group G] [Fintype G] (e : G × G ≃ G × G) (p : G × G → Prop) :
  (BISTSampling.count fun a => p (e a)) = BISTSampling.count p
BISTSampling.count_prod.{u_1} {G : Type u_1} [Group G] [Fintype G] (D E : Finset G) :
  (BISTSampling.count fun a => a.1 ∈ D ∧ a.2 ∈ E) = D.card * E.card
BISTSampling.first_count.{u_1} {G : Type u_1} [Group G] [Fintype G] (D : Finset G) :
  (BISTSampling.count fun a => a.1 ∈ D) = D.card * Fintype.card G
BISTSampling.second_count.{u_1} {G : Type u_1} [Group G] [Fintype G] (D : Finset G) :
  (BISTSampling.count fun a => a.2 ∈ D) = D.card * Fintype.card G
BISTSampling.third_count.{u_1} {G : Type u_1} [Group G] [Fintype G] (D : Finset G) :
  (BISTSampling.count fun a => a.1 * a.2 ∈ D) = D.card * Fintype.card G
BISTSampling.pair13_count.{u_1} {G : Type u_1} [Group G] [Fintype G] (D : Finset G) :
  (BISTSampling.count fun a => a.1 ∈ D ∧ a.1 * a.2 ∈ D) = D.card * D.card
BISTSampling.pair23_count.{u_1} {G : Type u_1} [Group G] [Fintype G] (D : Finset G) :
  (BISTSampling.count fun a => a.1 * a.2 ∈ D ∧ a.2 ∈ D) = D.card * D.card
BISTSampling.pointwise.{u_1} {G : Type u_1} [Group G] [Fintype G] (D : Finset G) (a : G × G) :
  BISTSampling.ind (a.1 ∈ D) + BISTSampling.ind (a.2 ∈ D) + BISTSampling.ind (a.1 * a.2 ∈ D) ≤
    BISTSampling.ind (BISTSampling.single D a) +
      2 *
        (BISTSampling.ind (a.1 ∈ D ∧ a.2 ∈ D) + BISTSampling.ind (a.1 ∈ D ∧ a.1 * a.2 ∈ D) +
          BISTSampling.ind (a.1 * a.2 ∈ D ∧ a.2 ∈ D))
BISTSampling.single_lower.{u_1} {G : Type u_1} [Group G] [Fintype G] (D : Finset G) :
  3 * D.card * Fintype.card G ≤ BISTSampling.count (BISTSampling.single D) + 6 * D.card * D.card
BISTSampling.single_band.{u_1} {G : Type u_1} [Group G] [Fintype G] (D : Finset G) (h1 : Fintype.card G ≤ 10 * D.card)
  (h2 : 4 * D.card ≤ Fintype.card G) :
  3 * Fintype.card G * Fintype.card G ≤ 20 * BISTSampling.count (BISTSampling.single D)
BISTSampling.stopping_iff.{u_1} {G : Type u_1} [Group G] [Fintype G] {m : ℕ} (s : Fin m → G × G) (D : Finset G) :
  BISTOverlap.Stopping (BISTSampling.sampleSet s) D ↔ ∀ (i : Fin m), ¬BISTSampling.single D (s i)
BISTSampling.stopSamples_card.{u_1} {G : Type u_1} [Group G] [Fintype G] (m : ℕ) (D : Finset G) :
  (BISTSampling.stopSamples m D).card =
    (Fintype.card G * Fintype.card G - BISTSampling.count (BISTSampling.single D)) ^ m
BISTSampling.bad_iff.{u_1} {G : Type u_1} [Group G] [Fintype G] {m k : ℕ} (s : Fin m → G × G) :
  s ∈ BISTSampling.badSamples m k ↔ ∃ D, BISTOverlap.Stopping (BISTSampling.sampleSet s) D ∧ k ≤ D.card ∧ D.card ≤ 2 * k
BISTSampling.bad_count.{u_1} {G : Type u_1} [Group G] [Fintype G] (m k : ℕ) (hlo : 8 * k ≤ Fintype.card G)
  (hhi : Fintype.card G ≤ 10 * k) :
  20 ^ m * (BISTSampling.badSamples m k).card ≤ 2 ^ Fintype.card G * (17 * (Fintype.card G * Fintype.card G)) ^ m
BISTSampling.good_stop_conditions.{u_1} {G : Type u_1} [Group G] [Fintype G] {m k : ℕ} (s : Fin m → G × G) (hk : 0 < k)
  (hlo : 8 * k ≤ Fintype.card G) (hhi : Fintype.card G ≤ 10 * k) (hs : s ∉ BISTSampling.badSamples m k) :
  BISTIntegrated.StopConditions (BISTSampling.sampleSet s) k
BISTSampling.bad_fraction.{u_1} {G : Type u_1} [Group G] [Fintype G] (m k : ℕ) (hlo : 8 * k ≤ Fintype.card G)
  (hhi : Fintype.card G ≤ 10 * k) :
  ↑(BISTSampling.badSamples m k).card / ↑(Fintype.card G * Fintype.card G) ^ m ≤ 2 ^ Fintype.card G * (17 / 20) ^ m
BISTSampling.bad_fraction_exponential.{u_1} {G : Type u_1} [Group G] [Fintype G] (m k : ℕ)
  (hlo : 8 * k ≤ Fintype.card G) (hhi : Fintype.card G ≤ 10 * k) (hm : 10 * Fintype.card G ≤ m) :
  ↑(BISTSampling.badSamples m k).card / ↑(Fintype.card G * Fintype.card G) ^ m ≤ (1 / 2) ^ Fintype.card G
BISTSampling.stop_failure_iff.{u_1} {G : Type u_1} [Group G] [Fintype G] {m k : ℕ} (s : Fin m → G × G) (hk : 0 < k)
  (hlo : 8 * k ≤ Fintype.card G) (hhi : Fintype.card G ≤ 10 * k) :
  s ∈ BISTSampling.badSamples m k ↔ ¬BISTIntegrated.StopConditions (BISTSampling.sampleSet s) k
BISTSampling.stop_failure_exponential.{u_1} {G : Type u_1} [Group G] [Fintype G] (m k : ℕ) (hk : 0 < k)
  (hlo : 8 * k ≤ Fintype.card G) (hhi : Fintype.card G ≤ 10 * k) (hm : 10 * Fintype.card G ≤ m) :
  ↑{s | ¬BISTIntegrated.StopConditions (BISTSampling.sampleSet s) k}.card / ↑(Fintype.card (Fin m → G × G)) ≤
    (1 / 2) ^ Fintype.card G
BISTSampling.stop_failure_all_large.{u_1} {G : Type u_1} [Group G] [Fintype G] (m : ℕ) (hN : 36 ≤ Fintype.card G)
  (hm : 10 * Fintype.card G ≤ m) :
  ↑{s | ¬BISTIntegrated.StopConditions (BISTSampling.sampleSet s) ((Fintype.card G + 9) / 10)}.card /
      ↑(Fintype.card (Fin m → G × G)) ≤
    (1 / 2) ^ Fintype.card G
'BISTSampling.count_equiv' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.count_prod' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.first_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.second_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.third_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.pair13_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.pair23_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.pointwise' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.single_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.single_band' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.stopping_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.stopSamples_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.bad_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.bad_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.good_stop_conditions' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.bad_fraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.bad_fraction_exponential' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.stop_failure_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.stop_failure_exponential' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTSampling.stop_failure_all_large' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0
```
