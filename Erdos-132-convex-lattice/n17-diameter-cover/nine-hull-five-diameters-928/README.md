# Five diameter pairs at nine hull vertices: all boundary, at most six double supports

Let a hypothetical counterexample to Erdős–Pach #132 consist of 17 planar sites, nine of them strict hull vertices, with exactly five diameter pairs. Write $D>d>t$ for its three largest distinct distances and $K$ for the intersection of the nine closed disks of radius $d$ centered at the hull vertices.

Then all eight nonextreme points lie on the boundary of $K$, and at most six have two hull neighbors at distance $d$. In particular, at least two nonextreme points each have exactly one hull neighbor at distance $d$. The five-diameter case is not yet excluded.

1. The pinned [boundary alternative](https://github.com/blakestone-x/math/blob/97b50c1c5668262b5a561ae5534d6aa26e8ce547/notes/Fathom-proof-batch-2026-12-10-896utc.md) forces at least seven boundary points. The [seven-boundary exclusion](five-diameters-all-eight.md) eliminates the remaining single-off-boundary possibility.
2. The [seven-double exclusion](seven-doubles.md) rules out exactly seven double supports among eight boundary points. The [separate eight-double certificate](https://github.com/blakestone-x/math/blob/370f3c9888a0d92ba1a7ca108f886c8c25352b0c/notes/Fathom-proof-batch-2026-12-10-925utc.md) rules out eight.
3. Membership in $\partial K$ requires at least one active hull disk at each point; the pinned multi-ear bound permits at most two d-neighbors. Hence two or more points have exactly one.

The two new standalone finite certificates use Node.js. Run `node verify-m5-seven.cjs` and `node verify-seven.cjs` from this directory. Cases and verification logs are kept separate.
