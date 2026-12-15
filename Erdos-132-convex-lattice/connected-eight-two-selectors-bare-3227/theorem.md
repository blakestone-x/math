# Bare connected eight-paths with exactly two common-minimum selectors (3227)

For \(n=25\) or \(26\), let \(S\) be \(n\) distinct planar sites. A length is rare if at most \(n\) original unordered pairs realize it. Normalize the two largest lengths to \(D>1\) and one. Suppose the original diameter graph has exactly one edge-bearing component, retaining a path \(P_0,\ldots,P_7\) when only strictly intermediate original true leaves are suppressed in its description. Assume there are no such suppressed leaves in this component. An actual selector at a pivot is an original diameter isolate unit from both true extreme diameter mates. Suppose exactly two pivots are selected, and some actual selected displacement equals the original minimum \(m\).

**Theorem.** \(S\) has two distinct rare distances. The new case is an off-center interior missing switch, counted on original sites. The previous bare cases are disjoint from this final case. The theorem does not cover paths with an omitted leaf or with a different number of selectors.

## 1. Original roster

Assume failure. The original anchored reduction [3218][3218], using only actual path features, gives twelve original lengths and common displacement \(m\) at every selector. Its higher-band chain and the local [3217][3217] band give \(m>1/10\), while [3103 §1][3103] gives \(m<2/13\) and \(D<1.143\). By [3220][3220] there is no cut and there is exactly one pin. Write \(e\) for actual active unit pairs and \(J\) for actual double-supported isolates. The original unit ledger [2946 §1][2946] is \(\mu(1)=e+(n-9)+J\), with \(J\le4\), so \(e+J\ge10\). Thus \(e\ge6\) out of the five active three-step switches \(P_iP_{i+3}\) and two wraps \(P_0P_6,P_1P_7\) in the original word. [3222][3222] excludes all five switches present and excludes a terminal missing switch. [3223][3223] excludes a central missing switch. Up to reversal it remains that \(P_1P_4\) is the missing switch, \(P_0P_3\) and \(P_2P_5,P_3P_6,P_4P_7\) are actual units, and both wraps are actual units. Here \(e=6,J=4\). The two ordinary junctions are real isolated sites at unit distance from the two actual pairs \(\{P_0,P_7\}\) and \(\{P_6,P_1\}\), respectively. These are the two ordinary advancing gaps after the first diameter cell is exchanged at the half-period, as in [2265 §§1–2][2265] and [3222][3222]; the gaps are not the two wrapping legs.

## 2. Original path in a two-parameter frame

The six positive full turns are the successive turns \(t_1,\ldots,t_6\) of the oriented diameter directions after alternating their signs. Put \(\rho=\sqrt{1-D^{-1}}\), \(\psi=\arccos(1/D)\). By the original closing-gap and adjacent-turn inequalities [2946 §2][2946], \(\sum t_i+2\psi\le\pi\), and \(t_i t_{i+1}\ge\rho^2\). The near-selector formula has \(m<w<2(D-1)/\sqrt3\) as in [2946][2946], hence \(m>1/10\) gives \(D-1>\sqrt3/20>49/576\) and \(\rho>7/25\).

The four turns \(t_3,\ldots,t_6\) in the real core \(P_2,\ldots,P_7\) alternate \(\alpha,\beta,\alpha,\beta\). Indeed the three present unit switches in that core have equal successive subtracted terms \(8D^2\sin(t_i/2)\sin(t_{i+1}/2)\cos((t_i+t_{i+1})/2)\); strict increase in each true turn on \((0,\pi/3)\) proves alternation. Let \(x=(\alpha+\beta)/2\). Then \(x\ge\rho>7/25\) and, from \(t_1+t_2\ge2\rho\) and \(2\psi=4\arcsin(\rho/\sqrt2)>2.828\rho\),
\[
   4x+(2+2.828)\rho<\pi,\qquad x<56/125 .
\]
Consequently \(c=\cos x\) satisfies \(899/1000<c<962/1000\). The lower comparison uses \(1-(56/125)^2/2>899/1000\); the upper uses \(1-(7/25)^2/2+(7/25)^4/24<962/1000\). Also \(\sin x>\sin(7/25)>1/4\).

After rotation around a suitable center, the true core is
\[
 P_{2+i}=R e^{\mathrm{i}\,i x}\ (i\text{ even}),\qquad P_{2+i}=-r e^{\mathrm{i}\,i x}\ (i\text{ odd}).
\]
Here \(\mathrm{i}\) denotes the imaginary unit. To see this, the oriented diameter directions two apart rotate by \(2x\) throughout this core. The same affine rotation maps vertices two apart, so they share its fixed center and each parity has its own positive radius. \(P_3\) lies on the full perpendicular bisector of \(P_2P_4\) through their rotation center because its two distances are both \(D\); thus its two candidate phases differ by \(\pi\). The positive-ray phase would put original disjoint diameter segments \(P_2P_3\) and \(P_4P_5\) in disjoint narrow angular sectors and preclude their proper crossing. This is impossible for diameters. The negative phase is therefore the actual phase.

Put \(y=r/R\). The actual core same-row length \(2R\sin x\) and its counterpart \(2r\sin x\) are between \(m\) and \(1\), so \(1/10<y<10\) and \(R^{-2}\ge4\sin^2 x>1/4\). The actual unit \(P_2P_5\) and actual diameter \(P_2P_3\) set the scale:
\[
 R=(1+y^2+2y\cos 3x)^{-1/2},\qquad D^2=R^2(1+y^2+2yc).
\]
Therefore the entire true core appears in the closed rational parameter box \([899/1000,962/1000]\times[1/10,10]\). In the remaining original geometry, \(P_0\) is one intersection of the two unit circles about \(P_3\) and \(P_6\); \(P_1\) is an intersection of the diameter circle about \(P_2\) and the unit circle about \(P_7\). These are forced original marked and diameter roles, not assumptions that either intersection sign is admissible. The actual \(P_0P_1=D\) is retained as a necessary equality.

## 3. Exhaustive exact certificate

For two assigned centers \(A,B\), squared radii \(r_A^2,r_B^2\) and \(L=|B-A|^2\), let \(h=B-A\) and \(a=(r_A^2-r_B^2+L)/(2L)\). The two circle choices are \(A+ah\pm\sqrt{r_A^2/L-a^2}\,h^\perp\). The actual centers are distinct original sites, so \(L>1/100\); using this lower bound in the outward enclosure is safe even when wide boxes contain degenerate virtual centers. For any original pivot \(U\) with support midpoint \(B_0\) and true mate chord of length \(s\), the actual selector must be the near intersection
\[
 B_0+\frac{\sqrt{1-s^2/4}}{\sqrt{D^2-s^2/4}}\,(U-B_0).
\]
Its displacement is the difference of the two radicals. The two possible original pivot choices range over all unordered pairs of internal pivots. Their two outward displacement intervals must meet the same actual \(m\in(1/10,2/13)\). The interval cover additionally tries both signs for each actual ordinary junction from §1.

The unfused interval arithmetic uses exact dyadic endpoints with denominator \(2^{44}\) and enclosing integer square roots, including both closed children at every split. Nonpositive uncertain denominators keep the box live. An interval board may be rejected by an impossible exact required distance, a distance below the minimum, a non-diameter distance above one, or thirteen pairwise disjoint measured squared-length intervals. In the last case the corresponding thirteen actual unordered distances would all differ in the original twelve-rank set. The code preserves original vertices and imposes no equality from an optional candidate. At depth 25 or earlier, 71,211 interval nodes cover the entire initial rectangle and every original role choice, with zero live leaves. The deterministic [replay](replay.txt) records the board exits for common-displacement, geometry and distinct-rank exclusions. This contradiction rules out the last bare configuration and proves the theorem. \(\square\)

Reproduce with sha256sum -c 3227.sha256 and python3 -IB verify.py | tail -n 1 | diff -u replay.txt -. The checker prints interim progress; the exact final row confirms that the queue was exhausted.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3220]: https://github.com/blakestone-x/math/blob/9f5776ae28e5958ea1cfb1b77ecad9bb90661a41/Erdos-132-convex-lattice/connected-eight-common-minimum-one-pin-two-selectors-3220/theorem.md
[3222]: https://github.com/blakestone-x/math/blob/3dbdbbaa704314958735c8ad4082d48f8119034d/Erdos-132-convex-lattice/connected-eight-two-bare-rosters-3222/theorem.md
[3223]: https://github.com/blakestone-x/math/blob/77823e626c61b892e633b49099a26827683e8401/Erdos-132-convex-lattice/connected-eight-central-missing-switch-3223/theorem.md
