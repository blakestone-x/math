# Verification and scope

## Mathematical checks

- The exact frozen 13,892-byte theorem/proof note received independent full PASS verdicts from the Jordan and Matroid reviewers, in addition to the coordinating review.
- The checks covered homogeneous minimal-generator counts in the private Laurent-degree ring, absence of accidental target relations, exact smooth polynomial projection, common scalar weighting and returns, center equality, trace closure and multiplicity-one profile, and domain transfer.
- The two necessary obstructions received the same independent checks: cyclic target over a completed local center, using componentwise generic ranks (the generalized surjective-slice statement received fresh independent PASS verdicts from both Jordan and Matroid on the exact 27,366-byte TeX); and the rank-one dual-image criterion via a centered valuation and the generic matrix row.
- The exact construction works in arbitrary characteristic over algebraically closed k. The Segre dimension argument is a necessary obstruction, not a sufficiency claim. Neither a fixed-center realization nor a general unrestricted surjective noninjective classification is asserted.

## Independent computation

Run:
```sh
python3 check.py
```
An actual execution gave PASS in characteristics 2, 3 and 5:
108 fixtures, 432 target maps (29 injective, 403 noninjective),
4,426 independent degree-one generator checks, 34,443 private-absorber products,
and 55,023 smooth-projection products. All calculations use exact finite-field
arithmetic and sparse Laurent polynomial coefficient projections. The checker
does not assert an independent proof of the complete theorem.

## Attribution and prior-art checks

Canonical repository sweep at immutable revision
8bebfd7196070d7988cf5e5c4f462fa69ff9f726
covered untruncated Algebra, Algebraic Geometry, Combinatorics,
Representation, notes and Papers trees and the index/archive/ledger.
The rolling 90-day and older targeted primary search identified the adjacent
classical constructions and previous research cited in the paper, but no
exact construction with a single unused target output for arbitrary joint
three-layer tensor kernels. Priority remains provisional.

The classical affine modification A[I/f] is due to the literature explicitly
credited here: Kaliman–Zaidenberg (1999), Proposition 1.1. Tiled orders and
structure systems, including known minimum-dimensional degenerations, are
not claimed as novel ingredients; Fujita (2003), Fujita–Sakai–Simson (2007)
and the internal minimum-fiber companion are credited precisely. The
exact-fiber domain transfer and scheme-level refinement are prior Kelvin
results rather than claims of this article.

## Artifact checks

The LaTeX source compiled twice with pdfTeX/LaTeX. The resulting eight pages
were rendered to PNG and visually inspected. No build warnings were reported.
A final editorial sentence clarifies the absence of a closed-form classification here; no mathematical changes were made after the two renewed reviews. No formal proof-assistant or external referee acceptance is claimed.
