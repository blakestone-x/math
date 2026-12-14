# Inputs, comparison and reproduction (2650)

## Direct dependencies

The following individual Markdown files were read and pinned on 2026-12-14. All links point to the same repository revision.

* [1346](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md), SHA-256 `758d668dcda5cc07da378140afdbd6b1993c32bfefc4795f1344006775f57963`: summability and convergence of the chosen scores, using a comparison to unrotated insertions.
* [1350](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-positive-greedy-density-1350/theorem.md), SHA-256 `deff0c44db72a03214755051215258e9817d61d7dffdd999b80827d100ef7987`: positive limiting density, for this seed and these tie choices.
* [2361](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-uniform-deletion-radius-profile-2361/theorem.md), SHA-256 `c7ba3937da7aa41e569f894dac4476a0fdba5c4ee6f03098c5223a603fa27be1`: §2 contains the scattered safe-gap estimates, as transferred to rotations in 2452.
* [2452](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-forward-birth-pressure-2452/theorem.md), SHA-256 `8360d352f2fa0acb475984b59fa96348e3b0ac2bc05fb91e5ad9d6066fe0ab2b`: §2 (6) is precisely the row-local input (4), with its safe sets; §1 (1)–(2) is the small initial rank excess under a separated **future** block. Our tracking and local two-rank code are based on §§2, 4 and 7. Here we also need the end of the block and unrestricted transitions on either side.
* [2461](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-single-defect-forward-birth-2461/theorem.md), SHA-256 `38dd49877a93030e810244d2bd3e022d38802e5fcd471eca4eb5d15be0d8255c`: finite host theorem (2) converts a breadth-at-most-three row at positive density to a fixed lower bound on maximum rank excess. The single-defect theorem in that file supplies a future birth at lag zero; it is not used to infer a past birth.
* [2410](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-unrestricted-seam-information-2410/theorem.md), SHA-256 `a2154ff22e5ba48a9038df641f5dc7de72ac5f86595dcedc10fad83937d31354`: §2 is the rotation edge comparison, rederived and also applied here to bases of old extensions.

The specific problem is [OEIS A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq) for [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq). Fixed deletion order two corresponds to linear breadth at least four by [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25).

## Distinct earlier statements

* [1545](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS-A371823/greedy-gap-ambiguity-and-old-arc-recut-1545/theorem.md), SHA-256 `aa97141de05a9db0a97a1399801b3e0dd66c20083d17304d7ee9a018f059a116`: the old-arc theorem uses an additional threshold on limiting density. Unconditional gap rigidity there concerns ambiguous type count, not the total excess of all attainable ranks.
* [1602](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-stable-prescriptions-and-common-recut-1602/theorem.md), SHA-256 `188118a120c483c01e420f649b3cac55e4f9b13f23a9ca2a7bc0e172c590e05a`: a common recut can hide sufficiently old arcs; the recut need not be the chosen one, and its bounded-age version permits exceptional rows.
* [1615](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-logarithmic-exception-bound-1615/theorem.md), SHA-256 `777ba5ffc5a8d790fd5cf231c927e09eb6e1ece9f1717b5560041fc026ab8b93`: bounds counts of short births or failures, rather than finding bounded births in both detached windows of each failure.
* [2380](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-score-jump-criterion-2380/theorem.md), SHA-256 `4f937866e2a6756e21dc8c38b169c8a03bf7b8a814d6b91a4d681da0a9039ca8`: a bounded **past score** witness uses scaled score increments, not a bounded past circular birth. The increments in (1) of the present paper have no row-size multiplier.

The statements here do not rule out isolated late failures, prove eventual distinctness or establish priority or external review. We use the unrestricted rotation rule throughout. There is no assumption that the detached witnesses are the original defect, that they are visible in their own chosen words, or that the same birth works for every lag.

## Reproduction

Run `python3 -IB verify.py` with Python 3.10+ and compare stdout to [replay.txt](replay.txt). The finite test uses unnormalized integers throughout; a selected letter's mask bit is keyed by its value, not by its position. For inequalities over arbitrary type families it tests the sum of the positive parts after subtracting the per-type baseline. The local record code is decoded for every mask, including coincident cut and insertion gaps. These diagnostics are not tests of any limiting rate.
