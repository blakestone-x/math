# Scope and verification

Actual primary source arXiv:2607.03260v1, Section 3 equations (1)–(3), feasibility through the final auxiliary time boundary, and Section 7.1 after Observation 11 Q1; also ESA 2026.10. The authors' no-battery FPT theorem and their equal-job/one-step-recharge tractable case are not contradicted. Standard Multicolored Clique digit encoding is made explicit. No W[1] membership, strong NP-hardness, or hardness for lossless unlimited-rate storage claimed.

Run `python verify.py`. It constructs the literal forecasts and job release/latest-start/duration/demand tuples for both variants on small grouped-sum and multicolored-clique instances. It enumerates start choices, directly replays every battery boundary using exact rational arithmetic, and compares to exact target sums and clique existence. These finite calculations complement the general reductions.

Root independently reconstructed both reductions, verified the actual source efficiency-before-rate equation and all time-boundary conventions, and replayed the exact diagnostic (byte-identical output). Final focused current and historical searches plus the direct WRS source/title/author index search found the original work and hardness for different parameters, but no matching job-count W[1]-hardness theorem in these restrictions.
