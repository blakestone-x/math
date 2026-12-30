# Verification

Frozen complete proof: 13,293 bytes, December 30 2026. Root and prior-art mathematical reviews HARD. Checked leaf-only surgery and balancing with arbitrarily many initially informed vertices, optimum-flow face partition, high-count vector feasibility, initial versus noninitial eligibility classes, filtering noninitial zero deadlines, subtraction of expired initial origins, exact capacitated matching of extra independent originator calls to newly activated classes, state recurrence and labeled protocol reconstruction. The complexity is XP in the number of independent-side originators of a supplied split partition; no FPT or unrestricted multiple-originator polynomial claim.

Antecedents: Jansen–Müller (1995), multi-originator split hardness at deadline two, distinguished from their single-originator question; Hovhannisyan thesis Lemma3.2.4 when the entire clique is initially informed; Bringolf et al. arXiv:2510.20026v2 1.76 approximation covering multiple originators; the immutable accompanying single-originator theorem linked in README. Current focused prior review found no matching exact bound on independent-side originator count. No first star-matching or mincost-flow paradigm claim.

Run: python verify.py

The checker imports a copy of the single-originator diagnostic (single_reference.py) for the graph generation and elementary mincost-flow implementation. Its independent brute oracle computes exact optimum broadcast time for each nonempty initial set via all attainable one-round informed masks. The proposed algorithm checks the complete min-square optimum face by enumeration of group leaf assignments, then uses actual eligibility-count dynamic programming and direct matching enumeration. It matched every originator set on all 801 connected split presentations through n=6, in 91,521 optimum and one-below-optimum deadline comparisons. No discrepancies. The diagnostic illustrates, not replaces, the proof.

PDF: two clean TeX compilation passes and rendered visual inspection.
