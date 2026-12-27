# GMN finite deterministic separator/cocircuit Lean verification

Source: Gao–Mausberg–Nelson, arXiv:2404.17024v1, Theorem 19(b). The checked finite-rank statements correspond to the deterministic core of the exact manuscript Gao-Mausberg-Nelson-RandomRepresentableMatroids-Theorem19b-LinearVerticalConnectivity-AllInteriorFractions-Exact-EntropyThreshold-Cocircuit-MinimumDistance-Equality-HittingLaw-Review-20261228.md. The random-matrix events, asymptotic estimates, entropy threshold, stochastic hitting law, and prior minimum-distance theorem are not claimed formalized.

## Actual scope
For a finite indexed family v of vectors over a field, rank is the finrank of the column span. Support is the finite set where the dual functional is nonzero. Over a finite field of size q, the minimum-support hypothesis means every nonzero linear functional has support at least d. With full column span and an actual min-support functional, the zero-support complement spans a hyperplane. For two independent dual forms the q+1 projective-line supports have exact summed cardinal q times the common-kernel complement cardinal; consequently a side of codimension at least two has complement cardinal at least (q+1)d/q. A proper side has at least d columns outside its span.

The source vertical separator convention is j>0, both side ranks at least j, and rank sum +1 ≤ dim+j. The actual minimum-support separator has order ≤d. Exact separator order d is established under explicit deterministic realization hypotheses DeficitFree R L, NearHyperplaneIndependent U, and an exclusion of higher-codimension small separators, with arithmetic constraints from the paper. No random probability assumptions are smuggled into these hypotheses; their source asymptotic verification is prose. Finally actual partition-rank VerticalOn and deletion-preserving-total-rank imply a positive separator order no larger than before deletion.

## Files and reproducibility
Save PASS as GMNSeparator.lean, Check as Check.lean, build as build.sh.
Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. With that exact compiler and prebuilt dependency checkout, run LEAN_BIN=/path/to/lean GMN_DEPS=/path/to/mathlib/.lake/packages bash build.sh (mathlib itself must be included among these dependency roots, e.g. symlink). This is local pinned replay, not public CI.

Author fresh separate-object build EXIT0; standalone importer EXIT0; 70 axiom reports (35 distinct, 34 standard classical/propext/Quot.sound, 1 propext/Quot.sound). No warnings, errors, sorry/admit or custom axioms in output. Author log SHA256 e91100a2957b1831b02365c28b082346fbfb3598e60bc9547781fc3108428f83.
Source 24344 bytes SHA256 f212f9bcfd0cfd571c914a35836b26530ba0e1399bea28c2db5f4d8e1111f678.
Check 2976 bytes SHA256 4ae6e2d56b7cec227bc6b1b706bb99e7969f9c0b7d44378a85fe32a1b64f98a1.
Build 1629 bytes SHA256 b85e04357bcf01a6345d8bf8136e13957ea4f58a9e73b86fe8dc64691043e962.

Independent root separate-object replay also EXIT0, exact input SHA256s matched, 70 reports / 35 unique (34 standard full, one propext/Quot.sound), no warning, error, sorry/admit or nonstandard axiom. Independent replay log SHA256 c1f75c32ad4f42184a966196bbc3ef6899253ba397da3a113d06d74d20d6dc3c. No universal stochastic formal claim.
