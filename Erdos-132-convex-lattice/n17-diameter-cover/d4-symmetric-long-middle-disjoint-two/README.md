# Long-middle b>a: two disjoint novel labels cannot occur on a crossing

**Theorem.** In the degree-four symmetric short-arc chamber with gaps (a,b,a), 0<a<b and δ=2a+b<π/3, it is impossible for a true crossing to reveal exactly two distinct novel lengths, once each in the two opposed near-to-far anchor lists. This is a contradiction in the seven-point support itself, not an extension count. The other exactly-two-novel distributions (one shared label or both shared) are outside this result.

Use the independently replayed [long-middle label ledger](../d4-symmetric-long-middle/README.md) and its exact rational verifier. An endpoint cannot be all-old, so disjoint means exactly one novel on each list. Restrict that already necessary ledger to rows with exactly two total novel occurrences. There are seven radius-tagged rows: none with zero or one contact and seven with two contacts. Dropping the radius distinction leaves the four label pairs below, with unit U and N1<N2:
    0: P=(a,b,N1,U), Q=(a+b,N2,δ,U);
    1: P=(a,b,N2,U), Q=(b,N1,δ,U);
    2: P=(a,b,N2,U), Q=(a+b,N1,δ,U);
    3: P=(a,b,N2,U), Q=(N1,a+b,δ,U).
Take angles counterclockwise O=0, A0=(1,0), A1,A2,A3 at a,a+b,δ. The Q list reads back from A3. The verified ordering here neither identifies the two different novel lengths nor conditions on any unobserved eighth length.

## Denominator-cleared support geometry

For P the three known anchors are A0,A1,A3. For Q the same holds in rows 0–2; in row 3 its third known anchor is A2 instead of A3. For endpoints T with squared distances r0,r1,rj to A0,A1,Aj, define u=A1−A0, v=Aj−A0, Δ=2 det(u,v). Subtracting squared equations (all anchors are unit) gives
    ΔT = ((r0−r1)v_y−(r0−rj)u_y, u_x(r0−rj)−v_x(r0−r1)).
Here Δ>0 in the genuine star sector, but no division by it on an interval is necessary. Test one originally known squared incidence of each endpoint, the unit PQ distance, and the novel squared-order inequality. In row 3 use the product of the two denominators to compare both endpoints and both novel incidences. All used norm identities have matching denominator squares, so none can exclude a genuine support by degeneracy.

In every row b<2a by contraction in the first P gap from a to b. Contact gives 1≤PA0+A0A3=ell_a+ell_δ< a+δ<4δ/3, so δ>3/4 and a>δ/4>3/16. Also a<π/9<.35 and b<.70. These inequalities give the uniform phase rectangle [3/16,.35]×[3/16,.70]; they do not presume any distance from b=a or δ=π/3. The checker discards only necessary domain or triangle violations, followed by the residuals described above, and splits the longest interval otherwise. In particular all boundary limits in this rectangle are covered by closed boxes, without a short/long gate or a comparison involving a possibly unbounded reconstruction division.

## Exact arithmetic and receipt

Use the standalone BigInt JavaScript checker with fixed point denominator 10^15. At a point angle the odd/even Taylor partial sums bound sine and cosine below/above, with all evaluation rounding outward. The full rectangle has positive angles ≤1.4<π/2, so monotone endpoint bounds apply. Child boxes meet at their split and any unresolved limit is a hard error.

| pair | visited nodes | maximum depth |
|---:|---:|---:|
| 0 | 609 | 16 |
| 1 | 703 | 16 |
| 2 | 793 | 16 |
| 3 | 1299 | 23 |

All four root boxes close. No claim is made about the remaining one-shared or both-shared exactly-two-novel profiles.
