# BISTVCNet exact fresh object independent importer PASS

Root cold fresh pinned wrapper zytTPr. Independent frozen source/Check byte comparison and separate exact frozen Check stdin importing fresh compiled object, pinned nine dependency objects. EXIT0 twenty signatures and standard axiom sets (three propext+Quot.sound, seventeen usual three). 20+20 root cold standard axiom reports. No warnings/errors/sorryAx. Not a clean dependency bootstrap. Author also separate importer verifier; director cold build and geometry independent mathematical scope audit separate. No public immutable replay yet. Actual finite uniform iid sample generic VC epsilon net threshold 1/40; m=2560r, r≥VCdim> or =0 and r>0, failure fraction≤2^-r. No actual group representation/reconstruction bridge in this module.

```
exact_BISTVCNet.lean
exact_Check.lean
18c1bbf83903be747b1e56962ab351b1ae303cd9cd8c12df0f58fef4afc459ad  the fresh build directory
9cf63c4386c04a59aeb4a1f58206575f14c55d85f30105be6f7acc25d018cc7a  the fresh build directory
9a71d25da923578f1fe2af0dde78f1d1cd2e228a436c64e9e45b66c51600d924  the fresh build directory
53aa61731a7f70ab5fd7586c3433a6adbc5425e50b5c132a8a1d21a14215246d  the fresh build directory
67f2d841b1c2af821bddfa5fc8db89b061b8ef949e9c27f4a6177ef9f89de8d5  the fresh build directory
BISTVCNet.trace_shattering.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I]
  [DecidableEq I] (F : Finset (Finset Ω)) (s : I → Ω) (A : Finset I) (h : (BISTVCNet.traceFamily F s).Shatters A) :
  F.Shatters (Finset.image s A) ∧ (Finset.image s A).card = A.card
BISTVCNet.trace_vc.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
  (F : Finset (Finset Ω)) (s : I → Ω) : (BISTVCNet.traceFamily F s).vcDim ≤ F.vcDim
BISTVCNet.trace_card.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
  (F : Finset (Finset Ω)) (s : I → Ω) :
  (BISTVCNet.traceFamily F s).card ≤ ∑ j ∈ Finset.Iic F.vcDim, (Fintype.card I).choose j
BISTVCNet.active_right.{u_2} {I : Type u_2} [Fintype I] [DecidableEq I] (T : Finset (I × Bool)) (b : I → Bool)
  (h : ∀ (i : I), (i, b i) ∉ T) : BISTVCNet.active T = BISTVCNet.rightHits T b
BISTVCNet.active_forces.{u_2} {I : Type u_2} [Fintype I] [DecidableEq I] (T : Finset (I × Bool)) (b c : I → Bool)
  (hb : ∀ (i : I), (i, b i) ∉ T) (hc : ∀ (i : I), (i, c i) ∉ T) {i : I} (hi : i ∈ BISTVCNet.active T) : b i = c i
BISTVCNet.goodFlip_count.{u_2} {I : Type u_2} [Fintype I] [DecidableEq I] (T : Finset (I × Bool)) (k : ℕ) :
  (BISTVCNet.goodFlip T k).card ≤ 2 ^ (Fintype.card I - k)
BISTVCNet.swap_ghost_iff.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I]
  [DecidableEq I] (F : Finset (Finset Ω)) (k : ℕ) (s : BISTVCNet.PairSample I Ω) (b : I → Bool) :
  BISTVCNet.ghost F k (BISTVCNet.swap s b) ↔ b ∈ BISTVCNet.goodSwaps F k s
BISTVCNet.goodSwaps_bound.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I]
  [DecidableEq I] (F : Finset (Finset Ω)) (k : ℕ) (s : BISTVCNet.PairSample I Ω) :
  (BISTVCNet.goodSwaps F k s).card ≤
    (∑ j ∈ Finset.Iic F.vcDim, (Fintype.card (I × Bool)).choose j) * 2 ^ (Fintype.card I - k)
BISTVCNet.swap_swap.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
  (s : BISTVCNet.PairSample I Ω) (b : I → Bool) : BISTVCNet.swap (BISTVCNet.swap s b) b = s
BISTVCNet.trip_card.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
  (F : Finset (Finset Ω)) (k : ℕ) : (BISTVCNet.trip F k).card = (BISTVCNet.ghostPairs F k).card * 2 ^ Fintype.card I
BISTVCNet.ghost_upper.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
  (F : Finset (Finset Ω)) (k : ℕ) :
  (BISTVCNet.ghostPairs F k).card * 2 ^ Fintype.card I ≤
    Fintype.card (BISTVCNet.PairSample I Ω) *
      ((∑ j ∈ Finset.Iic F.vcDim, (Fintype.card (I × Bool)).choose j) * 2 ^ (Fintype.card I - k))
BISTVCNet.coord_count.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
  (R : Finset Ω) (i : I) : {s | s i ∈ R}.card = R.card * Fintype.card Ω ^ (Fintype.card I - 1)
BISTVCNet.sum_hits.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
  (R : Finset Ω) : ∑ s, (BISTVCNet.hits R s).card = Fintype.card I * R.card * Fintype.card Ω ^ (Fintype.card I - 1)
BISTVCNet.ghostGood_lower.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I]
  [DecidableEq I] (R : Finset Ω) (k : ℕ) (hm : 0 < Fintype.card I) (hR : Fintype.card Ω ≤ 40 * R.card)
  (hk : 80 * k ≤ Fintype.card I) : Fintype.card (I → Ω) ≤ 80 * (BISTVCNet.ghostGood R k).card
BISTVCNet.badWitness_spec.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I]
  [DecidableEq I] (F : Finset (Finset Ω)) (s : ↥(BISTVCNet.bad F)) :
  BISTVCNet.badWitness F s ∈ F ∧
    Fintype.card Ω ≤ 40 * (BISTVCNet.badWitness F s).card ∧ ∀ (i : I), ↑s i ∉ BISTVCNet.badWitness F s
BISTVCNet.ghost_lower.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I]
  (F : Finset (Finset Ω)) (k : ℕ) (hm : 0 < Fintype.card I) (hk : 80 * k ≤ Fintype.card I) :
  (BISTVCNet.bad F).card * Fintype.card (I → Ω) ≤ 80 * (BISTVCNet.ghostPairs F k).card
BISTVCNet.pair_card.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I] [DecidableEq I] :
  Fintype.card (BISTVCNet.PairSample I Ω) = Fintype.card (I → Ω) * Fintype.card (I → Ω)
BISTVCNet.epsilon_net_count.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I]
  [DecidableEq I] (F : Finset (Finset Ω)) (k : ℕ) (hm : 0 < Fintype.card I) (hk : 80 * k ≤ Fintype.card I)
  (hΩ : 0 < Fintype.card Ω) :
  (BISTVCNet.bad F).card * 2 ^ k ≤
    80 * Fintype.card (I → Ω) * ∑ j ∈ Finset.Iic F.vcDim, (Fintype.card (I × Bool)).choose j
BISTVCNet.weighted_sum (n v : ℕ) (hv : v ≤ n) : ∑ j ∈ Finset.Iic v, ↑(n.choose j) ≤ 1024 ^ v * (1025 / 1024) ^ n
BISTVCNet.epsilon_net_fraction.{u_1, u_2} {Ω : Type u_1} {I : Type u_2} [Fintype Ω] [DecidableEq Ω] [Fintype I]
  [DecidableEq I] (F : Finset (Finset Ω)) (r : ℕ) (hr : 0 < r) (hv : F.vcDim ≤ r) (hI : Fintype.card I = 2560 * r)
  (hΩ : 0 < Fintype.card Ω) : ↑(BISTVCNet.bad F).card / ↑(Fintype.card (I → Ω)) ≤ (1 / 2) ^ r
'BISTVCNet.trace_shattering' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.trace_vc' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.trace_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.active_right' depends on axioms: [propext, Quot.sound]
'BISTVCNet.active_forces' depends on axioms: [propext, Quot.sound]
'BISTVCNet.goodFlip_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.swap_ghost_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.goodSwaps_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.swap_swap' depends on axioms: [propext, Quot.sound]
'BISTVCNet.trip_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.ghost_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.coord_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.sum_hits' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.ghostGood_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.badWitness_spec' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.ghost_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.pair_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.epsilon_net_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.weighted_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTVCNet.epsilon_net_fraction' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0
```
