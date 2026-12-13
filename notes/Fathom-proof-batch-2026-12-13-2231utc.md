# Fathom proof batch 2231

This [proof](../Erdos-132-convex-lattice/regular-path-forests-three-or-more-vertices-2231/theorem.md) extends the spaced-deletion result to gaps of four diameter-traversal steps, so the retained diameter path components may have three vertices. Other sites are arbitrary subject to the given diameter-endpoint set. The proof uses the published 2227 argument where stated and handles both branches of the actual second distance. It does not cover arbitrary diameter path forests.

## Independent audit

# Independent internal mathematical audit: three-or-more-vertex regular path forests (2231)

**Verdict: PASS on these exact files.** Nonauthor internal audit by the rank-matching referee. This is not formal verification or external peer review.

```
8a4a16defec0cb8e0a873e356dcc14c4399d8ebd30ee28aed199ebb7b0d35399  replay.txt
faae8d5cd08feddd5b58e8a5c60e687b4f52cd3599537daa851b9853b4341c3b  theorem.md
4cdfb0004cb699e90e556e5e0dd601cc1c8a54c38fa0373b778295186a0a05f8  verify.py
```

SHA-256 of raw contents concatenated in that order: ae4a818d396a33be290a0f7a742963c6acf9ba80a9249c77e3cc049f20501abe. The public theorem of 2227 was checked byte-for-byte against its earlier audited text (5adf741bb1a6483d88beab4434b1f900e60dcc70b59a8b2cacd1ee9de66a94e2). Its theorem is not invoked outside spacing five.

## Independent reconstruction

1. Multiplication by −2 inverts the longest-chord traversal. Gaps of at least four prohibit deleted pairs at strides 1, 2 and 3 but not 4. Thus H≥17, all survivors have a diameter mate, and k₄ measures precisely the supports between two long gaps. The distinct occupied-seam argument of 2227 still supplies at least H−4h+i+1≥i+1 seams. The stronger reserve from spacing five is not presumed.
2. In the higher-second branch, M-cuts on each occupied pair of gaps form a monotone chain on its participants. An active endpoint of an opposite gap can meet only the nearest participating endpoint by inversion. With k≤4 active incidences, at least ceil(k/2) participating endpoints have two M-partners. Thus the contribution ≤c₀−1+k is ≤c₀+ceil(k/2)+1. Off the cuts, an extra has at most two outer supports. The resulting z≥A+i+1−q≥2h+i+1 includes inactive witnesses and counts each participating site in just one block.
3. At d≤M−3m/4, the radial cosine bound holds for **every** M-witness, since M²>2R₀² makes the radial lower bound decreasing. A minimum edge within B differing in any partner would require the normals to differ by more than asin(.75), despite the .83-radian upper bound. Two shared partners cannot fit the diameter. Hence the reserve z is isolated on B. The sibling exception to the supported-forest test is handled because its absolute threshold is less than 2(D−M)/√3 by the derivative bound and this is strictly below 2 sin a. In the component orientation on I the 1.22 normal-chord bound puts the half-width below asin(.61); adding acos(.75) is still below a right angle. The 3i charge and strict minimum count follow, including equality at the branch boundary.
4. For d>M−3m/4 the cut and the two-corner principle give W+r≥M, since exceptional pairs are at most WJ<L. The revised 2.14 and 2.66 guards give d>L, d>rD and M²−d²<D²−M². The original-set 2171 accounting explicitly permits three-vertex forks with no windows. The other H−4h windows have neither a diagonal charge nor an inner tie, so the slot-only correction to the base from 2227 is valid, without any extra fork or seam assumption.
5. At M=L, with two long gaps the new middle pieces have aligned endpoints of indices P±1 when P±2 are holes. Those endpoints are never at, or two traversal steps from, any hole: such a hole at P±1 or P±3 would contradict one of the known holes. Thus even against exceptional doubles their bound is strictly below E using the offset-4a guard. The two-step interpolation at E works for arc against arc, including the same arc, because the endpoint disk comparison is strict on relative interiors. The full long-side comparison at B keeps the exceptional same-hole case separate. In particular no global E-bound for entire lobes is needed.
6. For d<B, regular doubles need the two missing stride-three directions and thus a six-step deletion gap. Since at most k₆−1 exceptional doubles are absent, at least one start of a six-step gap retains its exceptional site, with a surviving offset-four contact. This forces d>J; 2h−2k₄ available exceptional contacts and at most 2k₄ flexible-single contacts give the stated margin. For B<d<G the two-long-gap positions contribute only on the lobes, with the shared exceptional site paid once. At d=B no same-hole exceptional pair survives; 2k≥H+v+2 forces a farthest ordinary pair. Even at F=E, open middle sites have no extra-extra contacts there, and the radial tie and second-nearest outer tests are strictly below E. Each such site consequently uses at most one outer F-pair. The final bound k+2i+2y+v≤n−1 follows.

The supplied replay reproduced exactly (23,545 words, 38,026 flexible supports). Supplementary independent checks passed on 13,456 ordered cut chains with arm masks, 10,127 scale samples and 10,127 flexible-arc samples at 80-digit precision. The finite tests do not substitute for the analytic all-H proof. Scope is the stated regular deletion geometry with h≥4 and traversal gaps at least four, not general path forests.

