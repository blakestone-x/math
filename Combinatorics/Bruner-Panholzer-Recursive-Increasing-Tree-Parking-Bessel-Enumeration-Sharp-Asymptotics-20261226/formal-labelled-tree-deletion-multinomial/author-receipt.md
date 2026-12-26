# LabelledTreeDeletion author direct Lean elaboration PASS (2026-12-26 UTC)

Exact source /agent_notes/Bruner-Panholzer-Recursive-Parking-Labelled-Tree-Decomposition-Multinomial-Lean-PASS-20261226.lean 23375 B SHA256 b4f5722ddf35c892908fc36aa8cdfee878826022bd87f08e92fea75ef2d3b482. Exact Check same stem -Check-20261226.lean 3834 B SHA256 652cf823fabdcdbd3f4d2c2982d145ddddf32bde0d6cff7ca149fc52176e1e29. Wrapper same stem -Build-20261226.sh 1665 B SHA256 7f4d04f92ec517e745de978d7c7c8941e3ae426cb083427a2ff7cd5e280e10b9.

Scope: actual labelled increasing trees on Fin(n+1) represented as parent maps with root 0 fixed and all nonroot parents strictly lower. Well-founded branch recursion follows the actual parent map to its root-adjacent child; partition fibres have idempotent nonzero representative for every nonroot vertex, the representative is the genuine block minimum. Exact root deletion/reassembly inverse maps, internal parent fibres constrained to remain in their block. Increasing block labels relabelled to Fin(card(block)) by actual order-isomorphism; every block admits precisely (size−1)! increasing-tree parent choices. Nonrepresentative empty blocks and special root singleton contribute factor 1. Tree count n! proved via explicit independent parent choices. Exact root-deletion forest count and partition-weight sum equals n!, plus arbitrary commutative-semiring block weights factor by actual dependent product via weighted finite sum identity. This is the labelled increasing-tree combinatorial decomposition, not only a cardinal recurrence. Actual labelled car allocations f:Fin m→J have multiplicity Finsupp count vector; exact number with prescribed per-vertex counts k(j) satisfying ∑k=m equals multinomial via explicit multivariate polynomial coefficient extraction, and product factorials times count=m!. Thus both labelled-tree partition mechanism and labelled-car multinomial weights are actual finite Lean theorems. 

Scope boundary: not yet formal equivalence between these parent maps and TreeParking's path-addressed states, nor one combined labelled SET EGF coefficient identity with parking-dependent weights and PDE. The source manuscript /agent_notes/Bruner-Panholzer-Recursive-Increasing-Tree-Parking-All-Loads-Overflow-Bessel-Inverse-Review-20261226.md remains prose for that integration and analytic claims. No full original enumeration Lean claim. No external peer review or priority claim. No GitHub edits.

Actual exact source elaborated twice EXIT0 no warnings, pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a. 36 theorem reports all standard-only (12 propext/Quot.sound, one propext-only, 23 standard all three); no sorryAx. Fresh root wrapper pending and no public replay claim. Actual second direct signature/axiom replay EXIT0 4.546044192s:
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

```
