# Actual global zero-separating extremality classification in Lean

**Status:** Actual finite-coordinate invariant proposition compiled, including necessity and converse. All 74 reports from the fresh pinned Lean 4.30.0-rc1 build show only standard axioms; independent standalone object import and direct source elaboration passed. No claim of externally reproduced public clean-checkout build yet.

The theorem `ElmerRegular.actual_global_sigma_classification` proves σ(G)=|G| iff there exists a normal Sylow p-subgroup with cyclic quotient, in the stated algebraically closed characteristic-p field, group and prime parameters. The routine basis transport to arbitrary finite-dimensional representations is standard prose; the separating (β_sep) and prime-local classifications, normal-p factorization and gaps are not formalized here. Elmer–Kohls's converse is prior work.

[Actual theorem](ElmerRegular.lean) · [Global necessity](ElmerGlobal.lean) · [Orbit polynomial](ElmerKohls.lean) · [Pinned build](build.sh) · [Independent replay](independent-import-audit.md) · [Source](https://arxiv.org/abs/1308.0991)

