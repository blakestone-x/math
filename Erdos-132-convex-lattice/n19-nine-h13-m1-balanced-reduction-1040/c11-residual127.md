# Exact analytic exclusion of balanced terminal mask127

This note concerns only the regenerated `terminals/step6-mask127.json`: thirteen hull labels0,...,12, unique diameter06, and the exact second-distance mask

    05,07,16,17,18,28,29,39,3-10,4-10,4-11,5-11,5-12,6-12.

Delete vertex0. Unique diameter06 is thereby removed, so the remaining twelve sites have at most eight distances, with largest distance d. The eleven distinct vertices in the cyclic graph order

    1,6,12,5,11,4,10,3,9,2,8

form a simple cycle all of whose edges have length d (including closing edge81). Thus these eleven sites form a diameter eleven-cycle with at most eight distances.

The population-free first theorem of [the published C11 packet1006](https://github.com/blakestone-x/math/blob/ae70a7db364a53a985926b17724ac79c82a9fc00/Erdos-132-convex-lattice/n18-eight-c11-1006/theorem.md) states that every such cycle is a regular eleven-gon. Its proof uses only strict hull order of diameter endpoints, quadrilateral inequalities and ordered SSS, not n18 multiplicities or a population-dependent circle cap. In particular applying it to this twelve-point subset is valid. The eleven cycle vertices are therefore cocircular in the full nineteen-point set. This contradicts the n19 counterexample circle cap9 from batch1022, commit c0c62c26449a55f7cdfccd157c848d67cd617e17, `Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md`.

This excludes the entire fixed second-distance mask127, independently of its unfinished rank-search chambers. It does not exclude mask72 or prove a full h13 theorem. The C11 saturation extension theorem is not needed; only its population-free regularity theorem is used.
