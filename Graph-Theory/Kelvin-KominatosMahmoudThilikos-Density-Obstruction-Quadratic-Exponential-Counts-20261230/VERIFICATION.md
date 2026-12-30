# Verification

Both separate internal analytic reviews passed, including the exact leading logarithmic constant of the K4-minor-free and maximum-order subfamilies.

Review 1 directly reconstructed the connectivity argument, K5 exception and Amini–Fomin–Saurabh Theorem 10 unlabelled count, checked source D.4/D.5/D.10, verified wedge multiset injection and treewidth, confirmed Jin–Stufler Eq. (5.10) and the vertex/hedron indexing shift, and checked block-cut attachment counting and all asymptotic constants.

Review 2 independently reconstructed the same bounds, including the full strict/non-strict threshold quantifiers, proper-minor exception, maximum-order witness, surjectivity of block assembly, lack of a hidden vertex-label factor, and the exact 2 log λ₂ limit. Both are analytic only.

## Primary source and prior art
- Kominatos–Mahmoud–Thilikos, arXiv:2612.45977v1, submitted 29 Dec 2026 05:45:25 UTC. Section 7 asks the growth rate and gives exp(O(j² log j)); Theorem D.4 and Corollaries D.5/D.10 supply source structural results.
- Amini–Fomin–Saurabh, DOI 10.1137/100789403, Theorem 10 p. 708, verified directly in author PDF: unlabelled fixed-minor-free exponential bound. Not a new counting theorem.
- Fowler–Gessel–Labelle–Leroux, DOI 10.1006/aama.2001.0771, and Drmota–Jin Theorem 3; Jin–Stufler arXiv:1801.10097 §5.4 Eq. (5.10) directly verified: positive constant times n^(-5/2)ρ₂^(-n) counting triangles, so vertices shift by two.

Rolling 90-day and earlier searches did not find the matching growth-order bound for these obstruction families. Current canonical main f324028db32f9a2dfbb46907a1f050a15ec0a61c had zero exact source ID, full title, and Kominatos density search matches. External priority remains provisional.

Scope: no exact unrestricted constant, no K4-containing block classification, no claim at/above density two. Two internal analytic audits; no Lean or finite numerical verification claimed.
