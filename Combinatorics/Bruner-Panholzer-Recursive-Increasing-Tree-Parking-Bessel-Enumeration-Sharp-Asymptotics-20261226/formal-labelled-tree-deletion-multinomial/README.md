# Lean: labelled increasing-tree root deletion and multinomial car allocations
**Status:** exact frozen source compiled by author and two independent fresh-object replays against pinned Lean 4.30.0-rc1 and nine dependencies. 36 standard-axiom checks in each module and standalone importer. No sorry/admit/new axioms. Public immutable replay at 9e85ba455e975553d583fc4eaf35d45ec516ae2f independently reproduced: 10 Git blobs, 9 manifest hashes, nine dependency pins; fresh object plus separate Check. Dependencies reused, not clean bootstrap.

Actual increasing-labelled parent trees, root branch fibres, split/reassembly equivalence, exact internal block factorials, partition-weight sum n!, arbitrary commutative-semiring weighted factorization, and labelled car allocation multiplicities via multivariate polynomial coefficient extraction. Finite prerequisites for the parking generating function. **Not** an integrated formal labelled parking enumeration, path-addressed parking equivalence, combined SET coefficient identity, or asymptotic theorem.

Reproduce: set `LEAN_BIN` to Lean 4.30.0-rc1 executable and `LABELLED_TREE_DELETION_DEPS` to dependency checkout/.lake/packages with the nine pins checked by build.sh; execute `bash build.sh` here. Wrapper creates fresh object directory, compiles proof and separate importer; inspect logs. See receipts and manifest.

[Public source replay receipts](../../../Verification/LabelledTreeDeletion-Public-Lean-Replay-20261226/README.md)
