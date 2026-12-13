# Internal nonauthor audit: two concentric circles, all orders (2041)

**PASS** on SHA256s in this order:

- theorem.md 3a10702137e8b962cb63a12e9069420bff6c2e3b850680d3bbb129d843c7cc8a
- verify.py 0eb8501ab949858640a951e2665b07cc8bb0b43cb201a16a02a3c64cc689694a
- replay.txt 65eb435fa825ba7e4568c9fdf56be628f0d59a5d3a5c26e26517c41dd0a224ef
- concatenation 694745c5144cd32b1f9b33d7d02c4be4da1d0f6c4d239f8994397fab7eed9c46

Scope: n≥5, at most two positive radii around a common point, center optional and no angular/population condition. This is a synthesis audit on the stated inputs, not a re-verification of the source classifications or prior large certificates, and not external review.

1. For n≥19 a lone shell has at least 18 points, so even one point sees at least nine chord lengths. Degree two for any fixed chord gives multiplicity at most the population; only one length can acquire center pairs. For two positive radii, the hypotheses of 2036 and 2037 consequence 2 use the same normalization and permit arbitrary positive populations and optional center. The ratio, not a postulated short minimum, is sufficient in 2037. The overlap follows from 7>4√3, including both boundary choices.
2. Extreme projection ties at a diametrical endpoint contradict maximality by the Pythagorean theorem. The two extreme vertices change only on the hull-edge normal directions and their opposites, so at most 2n open angular sectors suffice for all ordered pairs. The unique case is covered by 1930. Otherwise the two-pair budget gives 2L≤n−2/(n+1), exactly the stated integral ceiling on L after rounding down. The 1937 finite bridge through 13 needs no hypothesis on the number of active endpoints once this budget is available.
3. With the cited Erdős–Fishburn classification at 2–4 lengths and Amit–Claude v3 Theorem 28 at 5–6 lengths (the latter checked against the source), 6/8/10 are impossible and the required numbers of classes for 5/7/9/11/12/13 are 1/2/4/4/1/3. Regular chords are strictly increasing through the half-turn; the center merges exactly at one-sixth turn when present here. Signed triangular radii give the cross-term −2rs on coincident rays and +rs on the others, so no absolute-value substitution is allowed. The triangular norm exceeds or equals three-quarters of either coordinate squared, sufficient for the bounded enumeration of H. Every model supplied has the prescribed order and spectrum, spectra distinguish the classes at each order, and at least two positive entries do not exceed n. Cold isolated replay with python3 -IB verify.py matched replay.txt byte for byte.
4. I checked the three pinned GitHub input statements at 0e2c84c957048a2ad0d3a991cae98ace2656c3d9 for 14–16, 17 and 18. All apply to arbitrary planar sets at exactly those sizes. No four-endpoint restriction or hidden shell assumption is used there. This signoff does not re-run the imported 17–18 searches.
