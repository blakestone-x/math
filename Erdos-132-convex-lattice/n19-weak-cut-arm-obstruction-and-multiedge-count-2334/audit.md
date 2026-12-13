# Independent review of the cut-arm obstruction and multiedge budget

**Pass on the exact 2334 source.** This is an internal nonauthor audit. I did not develop 2334. The author confirmed that their grid, rank and capacity implementation developed from their own independent 2309 checker and subsequent 2322 adaptation, with no private code or proof input from me. We share the public local methods. My numerical check adapts my prior independent engine for the 2309 local obstruction; it reconstructs the new geometry directly and checks **both** support choices rather than using their symmetry to halve the domain. This is not external peer review or a proof-assistant check.

Original SHA-256 values in alphabetic concatenation order:

    arms.cpp   1f161e833a9cb05dca592ad344e5d3b8a7a3d640bc44f98bac3fcc0dddf8123b
    ledger.txt ef93fe32bbd5fa18d24e3b7675e09abbfc627a7d9dac01c67dc022435732c6d4
    replay.txt 24ecfd8dcf2b6a24738e91b0094474efd10b5aaf0675a046778c4e0bfb4dc4f5
    theorem.md 2cb622c401feec02aff9f493d5bd47f77cd53e3a9a9ae488afc301f46d56d6ab
    verify.py  f7106b6468a8e96f3c90a2e44e22ef136f5ae9171857999b25beeadee4efddd4
    aggregate  06e40fad7fc1c50c08ca16c1d8752e3950e0e4bff1087368c7f8a3bee55a6775

I checked the interfaces at 4ba43d218ab959f451637c7467a541904fa6ef4a. Both supplied outputs matched, including a build of the interval checker with undefined-behavior sanitization.

## Scale and local contacts

* A nonstar tree has two disjoint edges. The matching with two further components gives four distinct projective directions, also distinct from the cut by crossing. The one pair of chosen edges from the same tree contributes at most one projective gap, even if one is at the wrap. Reversing a vector when necessary does not alter the endpoint bounds. Thus the five gaps total at least $2\chi+4\psi+2\tau$; the weak pair uses the forest exclusion of a four-cycle. The three cosines decrease with $D$. At $p=.159$, the radical term in $4D^2\cos(\chi+\tau)$ has squared factors $p(8-p)$ and $(D-1)(3D+1)$. My rational integer square-root enclosure gives $4D^2(\sin(2\psi)-\cos(\chi+\tau))>.0024472$, proving strict failure of the gap inequality at that endpoint. This uses no minimum bound.
* Swapping $W,N,T,R,S,Z$ with $R,S,Z,W,N,T$ preserves both diameters, the five units including $ZT$, and all low pairs; it exchanges the two possible supports of $X$. In the direct coordinates, the determinant sign at $W$ is positive for $R,Z$ and negative for $Z,T$. The projection of the unit direction of $WZ$ onto the vector $WR$ is $(z^2+p)/(2z)$. Its perpendicular coefficient before division by $D^2$ is $\sqrt{D^2-(z+p/z)^2/4}=F(z-p/z)$. The unit intersections from $W,Z$ then give the negative quarter-turn for $T$ and the stated $RT^2$. The minimum test gives $p/z\le z+\sqrt3$, **not** $p/z\le1$. The alternative expression for $Z$ follows by squaring $zF(z-p/z)$. The twelve low slots are precisely the remaining pairs of the seven sites.
* At an occupied neighbor of the single edge, the actual last-last cut and its two actual final arms give $ZT=RZ=WT=1$. Neither arm to a different gap can be present; in particular the measured $N,S$ are in the third component, not the other side of that occupied jump. The other orientation uses first-first. The intervening cut positions in the chain order give $W,N,T,R,S,Z$. A true double has exactly the two stated active contacts and is low to both cut endpoints. The other twelve sites may use both upper ranks, also at mutual pairs.

## Interval arithmetic and capacity

The submitted intervals round lower products by signed floor and upper products by negation, use outward reciprocal division at positive denominators and integer-corrected square roots. Endpoints bounded by $2^{61}$ make sums and differences safe in signed 64 bits and products safe in signed 128 bits; the run asserts its domain guards. Negative lower radicands are clipped to zero only for a nonnegative square root, and the two-circle test retains tangencies. The octree uses closed children sharing all dividing faces. The initial cube follows from the upward rich ratios of 1319 and padding the palette below the realized lows.

Sorting by right endpoint preserves the order of disjoint intervals. A jump by a factor exceeding $4^j$ in squared length needs more than $j$ rank steps. The extra step to the unit is required even when an interval enclosure reaches one. The separated greedy intervals have distinct actual values in any realization. Seven such lows exhaust the palette, while with six there is at most one further low rank. The added full unit and diameter intervals leave twelve outside sites to place.

For fixed actual ranks, each ordered pair of anchor radii and sign gives at most one position. With six lows the cyclic anchor pairs cover every two-known case, and an equal unknown pair with the third known is covered by projection to the perpendicular bisector. All three unknown allows at most a circumcenter, with no solution for distinct collinear anchors. All compulsory missing distances at one point must agree, whereas any interval also meeting a known label can harmlessly be retained as ambiguous. A merged rectangle of diameter strictly below $1/128$ holds at most one distinct site by the palette lower bound. Small denominators defer rather than exclude. These rules prove a capacity upper bound, not a realizability test.

## Structural scope

1. On the original 1960 ledger the number of multiedge blocks is $\beta$, not $h$. A block with $t$ edges on its longest path has $t-1$ runs and $t-2$ switches. Interior leaves omitted from the 2255 arc description are restored for all pair counts. No seam can be occupied even at $m=w_*$, and both support edges of a double outside the cut graph must cross every cut. Substitution of $a=2f+3\beta+L+u$ and $J\le19-a-c-i$ gives precisely (4), including the extra $u$ and $i$ penalties. Four multiedge blocks cannot fit.
2. For $f=1$ every vacancy has a neighboring multiedge block, so a full vacancy with both selections gives the original five letters and two actual doubles of 2302 Theorem 1; $ZN,ZS$ need only be within one. This yields $j_s-b_s\le1$ at each vacancy. As there are exactly $\beta+1-r$ vacancies, (3) forces equality throughout and only the two stated types. With no remaining repeats, an $F_1$ beside a path of at least three edges supplies the actual switch, the two unit legs and the actual single selected ordinary junction of 2309 §1. The strict diagonal sums in both quadrilaterals and the same-chain comparisons exclude every other high pair there.
3. The six outer/single letters at two vacancies induce the three stated diameters. Their four outer pairs are low: nonadjacent components for $h>3$, the occupied wrap for $h=3$. With at least three selections, 2291 Theorem 1 actually excludes **each** of the two marks, not just their simultaneous presence. Of the ten remaining sites at most two are further mates of the six; all remaining ones are low to the three doubles. This supplies more than the required six auxiliaries with no constraint on their mutual distances. For two $F_1$ neighbors the separate TWO chart of 2322 §3 allows the two left modes, all eleven auxiliaries, and $p\le.255$. Its $ZT$ is a diameter, unlike the new Cut-F case. Its extra FF inequality is not used.
4. For $\beta=3$ the all-star/hinge result 2157 removes the case without a block costing at least two in $L+2u$. Thus $f=2$ cannot fit, and at $f=1$ the surviving long path must cost at least two. Its two ends each cost at least one occupancy or missing leg. The space bound forces exactly one four-edge path, two two-edge paths, and no cost at either of the other jumps. At most one edge of the cyclic adjacency at the single component can meet that long path. Its other neighbor is $F_1$, contrary to the local exclusions. The $f=1,\beta=2$ result is structural only.

## Separate reproduction

Run

    g++ -O3 -std=c++20 -Wall independent.cpp -o independent
    ./independent
    python3 -IB independent.py

and compare the concatenation to [independent.txt](independent.txt). The interval check uses a midpoint origin, $2^{-40}$ arithmetic, direct projection coefficient $(z^2+p)/(2zD^2)$ and perpendicular component $\sqrt{1/D^2-\mathrm{projection}^2}$ in the $WR,\mathcal J(WR)$ basis. It uses the rationalized minimum, direct squared norms, rank propagation by left endpoint and a reverse separated-interval scan. It uses anchors $X,T,Z$ in that order and for missing-rank tests merges only when both dimensions are at most $1/192$. Both support modes together take 3,435,842 visits through depth fourteen with zero unresolved leaves. The discrete check starts from raw slot counts, verifies the two-sided triple substitutions, tests 4,372 cut-word readings with both orientations and support choices, and retains all four placements of the single edge. Its 36 terminal masks reproduce the nine stated masks before rotations.
