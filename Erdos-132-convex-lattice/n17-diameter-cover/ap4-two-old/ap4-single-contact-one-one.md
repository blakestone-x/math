# AP4 one-contact crossings: one old nonunit hit at each endpoint

**Proposition.** In the seventeen-point AP4 degree-four residual, there is no true crossing with exactly one contacting endpoint and exactly one old nonunit anchor hit at each endpoint. This is the final one-contact old-hit pattern; both-contact patterns and noncontact patterns are covered by separate packets.

Normalize diameter one and anchor angles \(-3u,-u,u,3u\). Let \(Q\) be the contacting endpoint and \(P\) the noncontact endpoint. Besides Q's terminal unit contact and its one old nonunit hit, it has two different novel values. P has one old nonunit and three different novel values. Since there are at most four novel values globally, the two lists share a novel value. Use the [six contact old-hit choices and the nine noncontact old-hit choices](five-old-hit-profiles.md). Select one of Q's two novel slots and one of P's three novel slots for their shared value. If the old assigned values coincide, the old value and selected novel value must have the same order in the two lists and their slot gaps must differ by the [reflection restrictions](../ap4-reflected/ap4-double-shift.md). Do not discard placements merely because a second novel equality is possible. The exact necessary assignment ledger has 241 rows.

## Phase computation and ordinary tests

As in [the noncontact one-two proof](ap4-noncontact-one-two.md), reflect \(Q\) into the same near-to-far orientation \(Q'\), reconstruct \(Q'\) from its two known squared anchor incidences (old nonunit and unit), then use the selected novel value computed from \(Q'\) and the old nonunit value to reconstruct \(P\). The physical two-circle midpoint formulas use the negative square-root sign. Before selecting signs, the first radical \(z^2=H(t)\) and second radical \(w^2=G(t,z)\) give two successive norms of the proposed unit-crossing equation, of the form
\[
 a+bw=0\quad\Longrightarrow\quad
 a^2-Gb^2=c+dz=0\quad\Longrightarrow\quad
 c^2-Hd^2=0.
\]
Here \(t=\tan(u/2)\), and the coefficients are rational in \(t\) after the indicated pair arithmetic. All 241 resulting numerator polynomials are nonzero. Clear only denominators known nonzero on the physical interval and discard only trivial factors with no roots in \(0<t<9/100\). Real root isolation gives 488 phase rows.

The checker recomputes the two physical negative-root branches using outward \(2^{-150}\)-grid interval arithmetic with rational isolators. It tests the necessary short arc, both real radicands, radii below one, correct outer rays, diameter bounds, the selected near-to-far order, the unit crossing, and the eight-value palette bound. For the last check, disjoint merged groups of enclosing reference-distance intervals require distinct exact values. The ordinary tests leave thirty candidate descriptions.

## Exact boundary and old-label tests

Interval overestimation alone cannot separate a equality case from a strict inequality. For the remaining rows, the checker first tests exact short-arc equality: the root of the branch eliminant in the isolating interval is a root of the rational numerator of \(2\sin3u-1\) if their polynomial gcd has a root in that same interval. This certifies the forbidden boundary \(\sin(3u)=1/2\).

It similarly certifies exact equalities involving \(Q'\) in the first quadratic phase algebra only. In particular a proposed center radius one or an additional old nonunit hit has the form \(a(t)+b(t)z=0\). Compute the gcd of the phase eliminant with the numerator of its norm \(a^2-Hb^2\). A root of that gcd in the isolating interval certifies that one conjugate expression is zero. Let \(K(t)\) be the rational prefactor in the known Q midpoint radical, so \(K(t)^2H(t)\) is its radicand; the physical root uses \(z=\operatorname{sign}(K)\sqrt H\). Outward intervals certify the sign of \(K\) and exclude zero for the opposite-sign conjugate whenever that is how the equality is proved. The checker also handles equality of both conjugates directly: \(a=0\) and \(b=0\) or \(H=0\), tested by exact phase gcds. Thus a reported equality is for the actual physical Q branch, not just for an unspecified conjugate.

These tests reject 12 exact short-arc boundary rows, 10 exact radius-one rows for the contact endpoint, and 4 exact extra-old rows inconsistent with its designated sole old nonunit hit. Four support rows remain, each with eight disjoint known palette groups. For each, the four-anchor angular consistency identity reconstructs at most one point per exact four-label tuple over the complete palette. Test the radial value and its distances to both crossing endpoints as well. The exact interval check admits at most one extra point in three of these rows and none in the fourth. Thus these supports have at most eight points, not seventeen.

| Outcome across phase rows | Rows |
|---|---:|
| Arc violated strictly or by exact equality | 14 |
| Center radius at least one, including exact equality | 100 |
| Diameter bound violated | 46 |
| Selected old/novel order impossible | 130 |
| Negative endpoint radicand | 38 |
| Incorrect outer rays | 82 |
| Too many support palette groups | 24 |
| Physical branches not at unit crossing distance | 46 |
| Contact endpoint has an extra exact old hit | 4 |
| Full-palette support rows, all with at most one extra point | 4 |
| **Total** | **488** |

This closes the one-contact one-one case. Combined with the other one-contact, two-contact, and noncontact packets, all equally spaced AP4 degree-four stars are excluded in the seventeen-point residual. This does not settle the remaining four-chord angular regimes or the whole seventeen-point problem.

**Replay.** `python ap4-single-contact-one-one.py | diff -u ap4-single-contact-one-one-replay.txt -`, Python 3 with SymPy 1.14. Optional argument \(0,\dots,5\) runs one contact old-hit profile. The combined replay may take several minutes.
