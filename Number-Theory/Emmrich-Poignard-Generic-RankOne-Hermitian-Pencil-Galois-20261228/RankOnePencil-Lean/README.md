# Actual rank-one determinant and symbolic coefficient core in Lean

Independent fresh replay: exact source bytes verified by SHA-256, Lean 4.30.0-rc1 with nine pinned dependency revisions, fresh object directory, proof module and separate importer both exit 0. All 11 unique local theorem axiom reports contain only propext, Classical.choice and Quot.sound. Actual determinant principal minor expansion, invertible column basis rank-one pencil, arbitrary rectangular normalized determinant and multivariable squarefree coefficients. Galois, connected basis, spectral independence, monodromy and full spark remain prose. This is not a full formalization of the parent theorem.

Reproduce using `LEAN_BIN=/path/to/lean RANK_ONE_PENCIL_DEPS=/path/to/pinned/.lake/packages bash build.sh`. See [source](RankOnePencil.lean) and [importer](Check.lean).
