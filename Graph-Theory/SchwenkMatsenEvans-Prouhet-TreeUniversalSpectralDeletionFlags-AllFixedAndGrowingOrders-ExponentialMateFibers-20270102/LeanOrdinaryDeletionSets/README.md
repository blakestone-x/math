# Exact ordinary deleted-set histogram quotient

Companion to the [universal spectral deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md) and the literal context substitution proof.

* `graphPolyOutput_image` shows the actual degree-polynomial boundary tuple depends only on the set of deleted vertices; exact survivor index and degree-count equivalences also preserve determinant and boundary adjugate entry.
* `graphSetOutput` chooses the canonical marking of a finite deleted set S by its own elements, so this is the actual graph survivor profile indexed by an ordinary vertex subset rather than a labelled injection.
* `labelled_hist_factorial` proves exact integer equality of a labelled-support histogram and |J|! times the ordinary deleted-set histogram at deletion size |J|. It constructs actual bijections from marked partial injections to vertex embeddings and from an embedding image fibre onto all bijections to that image. Every factor is thus proved, not an assumed multiplicity constant.
* `graphProfileEq_set` cancels this nonzero factorial to derive equality of the literal unlabelled deleted-set histogram of the joint boundary tuple. This applies in every verified rooted graph context and is stronger than an equality of its determinant marginal.

Here "unlabelled deleted set" means a subset of vertices, not a quotient by graph automorphisms or deleted-card isomorphism. The subsequent typical unlabelled-tree fiber asymptotics are distinct.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`; exact earlier sibling manifests and 360 dependency source reports, then 16 matching source/fresh-import reports.
