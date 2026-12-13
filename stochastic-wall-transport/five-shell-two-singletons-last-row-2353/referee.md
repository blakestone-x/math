# Independent internal referee report: batch 2353

**PASS**, 2026-12-13, for excluding the exact singleton set {32,2467} in the stated eight-coordinate five-shell problem. Both branches were reconstructed separately, including the lower-real-span case. This is neither an unrestricted rank bound nor a construction, formal verification, priority finding or external peer review.

## Exact input

Both copies of theorem.md agree byte for byte. Recomputed SHA-256 hashes follow, using the exact UTF-8 file contents concatenated in sorted bare filename order, with theorem.md counted once in the merged set:
~~~
63df90d7388d7f3db6d72face57819638c60cee984d815f478559fa52a293ea4  merged
186417bc7768cc2d78c2bacbe3823a8a382f57686b5a9e229f9d34f6292d407e  unit packet
fc503d143c334ca26b1a6623af4b966800ba9954ce95fc974dd34c4df8204e6e  nonunit packet
9271431d098c14ae42188e033f89ef24f78557be37bacb54618acbecb5e6b46a  nonunit.md
3d8fa3644da042ec1c7b8f2118e0b0347146bb8226a0ef5306e1847be87be659  nonunit_replay.txt
99dec3e83b63e7f4d7f6a1ceec910a2c500d61078fde27dd13b8815bbd46d6f0  nonunit_verify.py
b5c40b1d6b3be1f340612068cc729c84e63c97a74b92a4d9e5335f3b83b51680  theorem.md
b3cfe88726f19144987bd5a3cc27f2a70b4be11bbf2a2eef45d97e06a32463e7  unit.md
ca587eed50059b10c000dd6e734858ae5bdae9bfa1d89a05c722680b614289ea  unit_replay.txt
4b8e055e9387d868561df3728f81c6690f1bf19345f2c44a682d01ad5310b1af  unit_verify.py
~~~
Both original Python replays were independently run with assertions enabled and matched byte for byte. The additional diagnostics below are not substitutes for the proof.

## Common reduction

A unit singleton is a circular motion. Different singleton frequencies give distinct signed cross sums, hence mutually perpendicular real planes. The projected term on such a plane has the form u JP; applying the Laplacian and splitting its two plane components gives both the shell difference and the transverse derivative condition. Thus the high plane is unavailable to any of the three lower columns, and the scalar-plus-four-space reduction is exact. Isotropy of a residual coefficient at twice its frequency follows from strict convexity and the smaller scalar shell. For the three-real-dimensional lemma, every alternate summand at the largest generic height plus the j-th height lies strictly above the j-th height, unless the pair was the original. Induction puts their isotropic coefficients in one line. Any intermediate antipodal pair would put conjugates there as well, contradicting positive Hermitian norm. All of this also works on the doubled torus.

## Unit branch

1. At a longest nonzero sum with nonvanishing pairing, cancellation forces two distinct nondegenerate diagonals. Other cross sums have the same projection and a nonzero perpendicular part, hence are longer. The two off-diagonal Gram blocks are invertible; all new frequencies must lie in the open signed strip or pair trivially with a basis. Half-sums and half-differences give perpendicular nonzero axes, not necessarily integral. In the rank-one determinant model, conjugation is J followed by coordinatewise conjugation on each line; J composed with conjugation squares to minus identity, so there are no fixed lines. The four label patterns follow by incidence, independent of ordering the diagonals. A valid cut splits into conjugate complementary isotropic planes. Shifting by the opposite phases on those planes leaves a circle. A nonzero sum on that circle fixes its chord; the four already forced frequencies exhaust the real dimension and cannot cancel across complementary planes.

2. The geometric prefilter is sound because any extra coefficient pairs nontrivially with some member of the face basis. Subsequent deletions are necessary for maximality and cancellation; two wildcards are never forced to agree or to disagree. Negating a frequency and its two labels preserves every constraint. A hypothetical extension must violate every available cut. After the first violation is fixed it may itself also be a second violation.

3. Independently I enumerated all 68,454 rectangles, testing the full 3,124 sorted-normal faces times four label patterns. I omitted the geometric prefilter, propagated bit-mask domains synchronously on both signs, and imposed the two violations simultaneously over their full Cartesian product. The initial partition is exactly 6,351 contradictions, 2,722 core-only, 2,373 automatic, 1,050 two-witness. Among 144,611 counterpairs, 54 demand incompatible labels at the same point. All 144,557 consistent pairs fail, including 2,909 where the same labeled frequency witnesses both failures. There is no independence assumption between the witnesses.

4. The arithmetic check used doubled vectors on all 41,598 signed long faces. Opposite corners pin the translation norm and make the translation perpendicular to both offsets. I checked integrality after translation. For offset r in doubled coordinates and unit vector q the correction to its squared length on adding 2q is 4 + 4q·r. The signed projection tests implement both possible incidences and the closed ball bound. The only in-plane survivors are (9792,72), (9802,62) and (9826,38), 48 occurrences each before symmetry and two each after normalizing the sum. Every such unit vector is an actual half-axis up to sign.

5. If the long face is isotropic, the strict projection of the complex product rules out cancellation with its conjugate; D is the scalar Z times the Hermitian perpendicular frame. For zero d a monomial gives a forbidden translate. Otherwise support widths and the integral differences of exponents of Z leave only the two endpoints k±q and possibly k. The Minkowski sum with the centered rectangle has all eight vertices in the out-of-plane case. Equality of their squared lengths forces both mixed axis pairings with q to vanish, contrary to the test. In the in-plane case the two transverse rows cannot mix; strict convexity excludes every interior frequency. The offsets ±q first force the middle scalar coefficient to vanish. At zero offset the ratio of the two nonzero endpoint coefficients is the same in both rows. The resulting common two-term factor cannot divide a unit vector polynomial because the positive directional width of its squared modulus cannot be canceled by multiplication.

6. In the nonisotropic case the long face still has full rank by the two diagonal identity, independently of whether it was the original maximal face. The unique sum across it forces one transverse isotropic cut. The two complex equations for the four nonzero coefficients force u=0 after multiplying by the two conjugate amplitudes and subtracting. Separating the long-axis projection then gives the shifted two-row representation with all matrix entries nonzero. A frequency with missing negative would survive with both signs in both rows, a forbidden translate. With symmetric support the farthest frequency contributes a unique doubled term. If d is nonzero this frequency is the signed unit mode of d; invertibility requires a surviving row at each sign, exactly the forbidden signed test.

7. In the two-pair case the common long carrier exceeds both lower radii. Complex orthogonality forces both scalar companions to multiply the same unit frame. One vanishing scalar projection gives a real multiplier on shell 408 or a negative shell, impossible by the scalar norm condition. Otherwise the shell-409 coefficient forces h±q. For 0 < |2v|² < 128 the prime 409 has odd valuation in the squared integral cross product and cannot divide the primitive normal's squared length. I also tested actual short doubled high differences and every admissible integral doubled midpoint directly. At equality 128 both real triples become pure on distinct positive shells; the three-dimensional lemma excludes them.

## Nonunit branch

1. Choose an **occupied** scalar frequency h. There is exactly one unordered high-shell chord at 2h. Its two isotropic endpoint coefficients X,Y satisfy 2X·Y = −c_h², so neither vanishes. The contact test allows both alternative decompositions and scalar products. In particular at h±e the two specified endpoint terms and the unique scalar term are exactly all the contributions. In a projected real plane the two opposite polarizations t and its conjugate pair to one and have zero squares. The two equalities at h±e give orthogonality of both coefficients of the real three-vector U to the same nonzero isotropic vector. This forces real span at most one.

2. For real span of D at least three, if X·conj(Y) is nonzero then each triple of endpoint vectors has nonsingular Gram matrix. An isotropic coefficient cannot survive perpendicular to three of them. The two remaining coefficients on L are mutually perpendicular by the unique 2p decomposition and hence proportional inside the nondegenerate two-dimensional perpendicular of X and conj(Y). This is too small.

3. For independent orthogonal X and conj(Y), their maximal isotropic plane and its conjugate separate the six candidate frequencies. The thirty ordered differences are distinct; except for the L pair, all vector coefficients must be Hermitian-perpendicular. The two allowed extra lines are not perpendicular by X·Y nonzero. Thus at most one extra remains. Its perpendicular complex line contains the L coefficients and at least one entire endpoint polarization, preserving all products in the rank-one observation. A constant-length residual of rank one cannot oscillate on a single positive frequency, and absence of that residual would violate the span hypothesis. Hence form I, with two independent complex vectors.

4. For proportional X and conj(Y) the two polarizations each occur twice in the contact table, killing every projection outside ±L. The nonzero projection on L and the scalar are common multiples of one real sinusoid. The other plane has nonconstant squared modulus with width only along e. Its two frequencies are s±e, with carrier p or r after orienting the plane. For r neither the companion nor its conjugate is proportional to that sinusoid by the unit identity. This obtains precisely forms I and II.

5. Removing the two horizontal carriers acts by a common real isometry. The first column is a circle on ±e. No two candidate indices for the middle field differ by 2e. In the equal-carrier case the two independent coefficient vectors annihilate the unsigned-only alternatives. With different carriers, singletons and mixed pairs vanish by nonzero multipliers and independence from the real sinusoid. The survivors are on 409 with absolute first coordinate 11. The middle column therefore lies in the fixed three-space perpendicular to the first plane and is itself a circle on ±l. At h the high rotated coefficient is precisely (c_h, X+Y): the signed polarization shifts pick those two endpoints in form I, and h±r are absent in form II. It is isotropic by the chord equation, not by assuming the rotated field is pure. Absence of vertical coordinates of magnitude 14,18,6,38 kills contaminants at h±2e and h±2l. Orthogonality to both fixed real planes leaves only a complexified real line, inconsistent with a nonzero isotropic vector.

6. For real span at most two, d=0 would make the full shell-33 column a singleton. Otherwise the plane component has carrier p or r and both opposite vertical coefficients nonzero. For each horizontal frequency the extreme absolute degree grows by exactly one when multiplied by either of the two conjugate sinusoids. The occupied h rules out r since 29 differs from 17. For p all scalar modes are already transverse; homogeneous groups require equality of the two extremes, forcing transversality too. Separation at 2e and the nonzero c_h require the two sinusoidal multipliers to be independent, hence the same constant of proportionality for both remaining fields. The scalar-plus-plane parts reduce to one common unit direction. A zero shell-441 scalar in the resulting real triples gives incompatible scalar squares on 2025 and 2434. Otherwise the doubled 409 term pins midpoint ±p, width along p pins a common carrier, and the three-space lemma leaves one signed pair ±v on 409. Repeating the extreme argument along v uses only ordering of rational exponents, not their integrality. Separation at 2v then gives a final proportionality contradicting the scalar square identity.

7. Independently I generated signed shells by a table of sums of two squares. I formed full convolution lists including doubles (30,912 mixed 33+2466 sums and 214,827 high self-sums), then checked every one of the 48 signed (p,h) choices: both chord signs, all 48 low-frequency rows for every endpoint, all shifted middle layouts, vertical exclusions and both transverse transfers. The code encodes a layout by summing 2^j over the test labels in the proof.

## Replay

~~~bash
set -eo pipefail
python3 -IB referee-unit.py | cmp - referee-unit.txt
python3 -IB referee-nonunit.py | cmp - referee-nonunit.txt
~~~

Internal nonauthor audit signed by the independent permutation-dynamics lane.
