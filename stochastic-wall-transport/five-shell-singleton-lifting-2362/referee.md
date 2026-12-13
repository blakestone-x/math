# Independent internal referee report: singleton lifting, batch 2362

**PASS**, 2026-12-13. Confirmed the lifting theorem with its scalar-frequency-span hypothesis in arbitrary dimension, the counting consequence on the three-torus, and the separate conditional rank restriction in eight real coordinates. No unrestricted lower bound, exclusion of the one-singleton stratum, existence, formal verification, priority or external review is asserted.

**Input.** I recomputed the SHA-256 hashes of the exact UTF-8 files, concatenated in sorted bare filename order for the aggregate:
~~~
6fd6d42c4613f5edc78d5651ec65ff3cf1991b89721d98b779c1bfbd130726f0  combined
350d3b997c599255e7b61cd090b071e8d0c0ee4454bfaecd772b942c87e6cd63  application.md
94573ed367c934f62f38492762566d5d548464e4e4261a48cea5da1c371051ed  theorem.md
~~~
The author's two files have no executable prerequisite for the analytic lifting theorem.

## Analytic reconstruction

1. Projection onto a singleton plane gives a scalar times the quarter-turn. Splitting the Laplace equation yields both the shifted shell and the transverse derivative condition. In particular the frequency span condition is automatic in dimension three. A residual of rank at most three has isotropic coefficients by comparing at twice each frequency, because the scalar shell is strictly smaller if present. The additive ordering by primary height and generic secondary functional gives a unique top point a. At a+q with primary height of q greater than the bottom, every alternative to the original pair uses strictly earlier terms. Induction gives proportionality to the top coefficient using the bilinear Witt index one. An interior point would force its conjugate onto the same isotropic line. The surviving top line and its opposite yield a fixed real plane. Thus g zero already makes the original column a singleton, and a vanishing residual instead is impossible by the real scalar obstruction.

2. At 2v for an occupied frequency of the real scalar g one must have outer squared radius R at least the inner r. If greater and the span is one-dimensional, the only outer sum lengths are zero and twice the outer radius, impossible. In a plane, the outer chord is unique and its two endpoint coefficients have nonzero pairing. Any occupied intervening point would have both endpoint sums outside the smaller doubled ball, forcing its coefficient to be perpendicular to both and proportional to both. For a nonparallel inner w the unique inner sum v+w contributes nontrivially. Its outer chord has angular positions α±β, with cos β = cos α cos θ. Because 0<α,θ<π/2 and cos(α+θ)<cos α cos θ<cos α, we have −θ<α−β<0. This forces an endpoint strictly in the forbidden arc. This is a two-dimensional argument in a real frequency plane; no rationality of the plane is required.

3. The residual cannot have all frequencies in the span U of g, by the strict radius discrepancy. Within U's perpendicular, avoid the finite union of hyperplanes from nonzero differences of the projected support. The two extreme layers then have one projection each, b and −b, even if the ambient frequency dimension exceeds three. In the complex coordinate retaining the top layer, rotation by −b puts the real and imaginary components on a sphere of squared radius t−|b|² in U. Finite real-frequency identities can be compared on a generic line, so the preceding obstruction applies before integrality of b. It gives |b|²=s. The real triple is now a unit pure-shell singleton; its frequency v is integral from g. The nonzero doubled scalar term forces both ±v in the complex coordinate. Thus b+v is an original integral frequency and b is integral as well.

4. For each remaining column use the same horizontal projection l onto the perpendicular of v for the two conjugate signed groups and the real scalar group. The squared degrees, up to the common |v|², are m−s−|l|² plus the three corrections −2b·l, +2b·l, 0. Both multiplier ends are present, so their extreme absolute degrees rise by one even at initial degree zero. When the corrections are distinct there is a unique largest present group with an uncanceled outer term. When b·l vanishes, the sphere constraint already gives exactly the required support with no separation imposed. The rotated triple W is on m−s, transverse to b. Its projection onto the plane of the unit triple V has multiplier f on m−t, perpendicular to v and to b. Its fixed normal multiplier R remains on m−s perpendicular to b. Negative shifts are absent, including the case W=0.

5. Both displayed bases really are orthonormal bases of the same four-space: the image of the isometric three-space insertion is the perpendicular of P inside that four-space. The basis change is one orthogonal map for all columns, with identity on every unused coordinate. The shifted terms of f and R stay on shell m because their squared shifts are t and s and the respective cross terms vanish. The untouched K remains an arbitrary vector projection on shell m. An additional existing singleton has no component in A and its projection onto L can have at most one signed mode, since every surviving mode there has strictly positive b-height s. Its squared modulus would be a constant equal to the sum of real scalar squares on distinct nonzero shifts. This constant must vanish. Thus the additional plane is wholly outside the transformation and indeed fixed.

6. In dimension at most 2N−1, N−1 singleton planes leave at most one real coordinate. The distinct scalar-square obstruction excludes that count. With N−2 such planes the complement has dimension at most three; a remaining column cannot have zero projections or just one, by the pure-shell lemma or the common lifting, respectively. This argument uses the automatic three-torus span hypothesis.

## Separate application and public inputs

I read each quoted theorem at its exact public revision and checked its stated hypotheses and implication; the lines below give SHA-256 of each theorem.md, not of the whole earlier packet. The application uses these results as prior inputs; this review is not a new proof of every earlier paper.

* [2335](https://github.com/blakestone-x/math/blob/58ad14304f9716c169d412134e6a117be560f26e/stochastic-wall-transport/five-shell-two-singletons-eight-2335/theorem.md): `a278445667ee0e2204e1096ac580816ea2fef10b9b77b0b2494b30b5bcb45794`.
* [2340](https://github.com/blakestone-x/math/blob/7d4a22c00bd0fcf4616f6e57e5b4e91c5f3e8ed1/stochastic-wall-transport/five-shell-rank-four-rigidity-2340/theorem.md): `6db5ea675382488610fe83a56151143169ddd132056e5e5a45441c36e1c9d5b9`.
* [2345](https://github.com/blakestone-x/math/blob/c2ca1f8a79aa5574a5be4260d399a5f47955b217/stochastic-wall-transport/five-shell-common-carrier-2345/theorem.md): `f87fbb66dcf39f77db3c942f08331b679ddff535e6895c8d41093c864c0fac48`.
* [2350](https://github.com/blakestone-x/math/blob/8adbe4bd568067d88e451a38f747c9cf1cdbe076/stochastic-wall-transport/five-shell-rectangular-2467-2350/theorem.md): `9dc81403e7a0b67a59f52b4aeef01ec9b5b5b5b84f13d825b0e0cd45fc7817e5`.
* [2353](https://github.com/blakestone-x/math/blob/d82f4ff4ebe9ed86672ad9ed96e176e2512a1327/stochastic-wall-transport/five-shell-two-singletons-last-row-2353/theorem.md): `b5c40b1d6b3be1f340612068cc729c84e63c97a74b92a4d9e5335f3b83b51680`.

2335 allows at most two singletons in real dimension eight. At exactly two, 2340 requires shell 32. The alternatives paired with it are 441 and 2466 (excluded by 2345), 33 (2350) and 2467 (2353). This exhausts the two-element sets. With one original singleton, applying the new theorem to **any one** of the four other residuals of rank at most three would give two singletons, possibly in a new frame but with the same labels and dimension. Thus each of the four ranks must be 4, 5 or 6. No constraint on the zero-singleton case follows here.

## Supplementary exact checks

The planar diagnostic uses integer planar lattice points of Euclidean length at most 40. For 119,136 first-chord and nonparallel-inner-pair choices, 7,096 also admit the second outer chord. In every such case at least one second endpoint satisfies the strict inner-arc dot inequality and both distance tests. The moving-basis checks use exact Gaussian-rational Laurent coefficients. They verify the author's example padded by an untouched singleton and a four-variable variant with nonzero f and R and nonzero components outside the active four-space at the same time. Each common map preserves the full Gram identity and all four labeled shells. The support-pattern enumeration checks only the logical coverage of the quoted exclusions.

~~~bash
set -eo pipefail
python3 -IB referee-check.py | cmp - referee-replay.txt
~~~

Internal nonauthor audit signed by the independent permutation-dynamics lane.
