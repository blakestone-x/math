# Independent review of 1858: four-edge diameter matching on nine hull vertices

**PASS for the precise theorem**, conditional on the previously checked local results. This is an internal adversarial review, not external peer review or a formal proof. The conclusion requires nineteen points, nine distances, nine strict hull vertices and the **entire** diameter graph to be four disjoint edges. No conclusion here for an extra diameter, a different distance count, or all nonagons.

```text
85cc99634aa530ce90ce33fc3756fcc483ab0569b3fb4e52631179b08ea09220  theorem.md
7700a76e0778fc2e9ea10417955256e21f81f6e3972eeacc5d7c08d412e30d72  turns.cpp
823decb829d9855991ca765cd3f0eab70c9bd916917add0a764f7e8ecff9dee9  masks.py
16c3bcb71346e9c076f76061fbe163b5f4ed6439b7a9a33e6d0d70f5a1d01142  replay.txt
20e408bb8e378321e2c1d608156ab622211654896ac42921dd26dcf8025eb82d  ledger.txt
```

## Geometry and counting

* The diameter is rare, so all eight other lengths must have at least 20 occurrences. The ratio bound above a rich length in 1319 applies at each low slot, giving the seven-rank palette through one and $m\ge2^{-7}$. All diameter endpoints are strict. Any two points outside the endpoints include one nonvertex, hence a nontrivial convex combination of hull vertices; the other point is within one of every vertex, so strict convexity gives mutual distance below one. This includes a point on an open hull side. In the induced matching the 1794 disk argument applies: all four lines are pairwise crossing, all eight disks active by inserting each sole partner, interior by a midpoint, and three active disks cannot tie. The mark and junction restrictions need no weak minimum bound. Two directions make projective angle at most $\pi/4$, giving $p\le3-2\sqrt2$ by the cross-length sum.
* 1756 applies to exactly these hull and diameter-endpoint counts. Thus at most seven unit pairs are internal to the hull, at least 13 meet the ten nonvertices, and at least three nonvertices have two contacts. The 1794 local theorem excludes six and seven marks among the diameter endpoints. The exact contact sum is $k+11-t+|V|$, since all pairs among the eleven are low. Consequently $1\le k\le5$ and $|V|\ge9-k+t$. For $k=5$ in the weak case, 1852 applies with eleven mutually low sites and at least four actual doubles. Neither the five-center application of 1803 nor a prescribed assignment of the inactive vertex is required.
* Strict gap: $D^2-1<.172$ gives $D<1.1$ and $m<.1$. The projection inequalities for an $m$-edge joining diameter endpoints follow by subtracting squared distances to the two different partners (neither partner is also a diameter neighbor of the other endpoint). They force separation at least $p/m>\sqrt3+m>D$. For a minimum neighbor $Z$ outside, $r=PZ\in(0,1]$ and $m^2+r^2-D^2<-\sqrt3m$ gives $\cos\angle iZP<-\sqrt3/2$. The angle at $i$ is then below $30^\circ$, or zero in the collinear case. Two neighbors on its radius-$m$ circle would subtend strictly less than $60^\circ$, impossible.
* If all eleven outside points are supported, a unit vector $X-i$ for a support $i$ strictly exposes $X$ among them: another point at displacement $u$ from $X$ satisfies $2u\cdot(X-i)\le-|u|^2$. Thus they form a strictly convex polygon. For any minimum edge $XY$ between them the two chosen unit normals differ in norm by at most $m+D<\sqrt3$. Their smaller angular interval has width below $120^\circ$ and endpoints in the interiors of the respective vertex normal cones. Traverse that chain of the normal fan; all intervening side directions are in a rotated sector of that same width. Nonempty consecutive vector sums stay nonzero in this convex sector. An intermediate vertex $Z$ would force $\angle XZY>60^\circ$ since the two directed chords differ by less than $120^\circ$, contrary to $XY$ being shortest. The minimum graph on these sites thus has at most eleven edges. Adding the preceding 0 and 8 gives 19, strictly below 20. The strict gap indeed forces $t\ge1$ and therefore $k\ge2$.

## Local charts and enumeration

I checked the requirements of 1832 and the modes 0–4 of 1841 in their local forms. All letters selected have precisely the stated three opposite diameters. In 1832 the additional support pairs BP, PK, FQ are actual, low, and BQ or PF unit suffices. In the other charts the induced mark restriction has no additional free high pair. In 3 and 4 the extra KY contact has only Y among the six, and precedes YF along the short active arc. Ten of the eleven sites can be chosen to contain the two or three used for each test; the unmeasured witnesses need not have contacts. All strict cases use only 1832 and widened 0. The earlier wide-0 proof with a weak floor is **not** being used in the strict case.

I independently generated the full six-letter subgraphs for every signed reading, and compared the recovered least valid reading on each of the **11,292** labeled selections to the supplied ledger. All agree, including the 216 uses of widened 0 across the two strict levels. No symmetry quotient is needed. The exact per-mode totals are in cross.txt.

## Widened 0 and replay

I diffed against the earlier 1841 source. The specialization drops the weak lower bound in full, checks $1000p\le172$, requires PR and KQ low and the actual QR site, and requires seven further sites. No old weak-gap comparison remains. The sole injected strict relation is $FX<b$ since $|u|\le1/(2\sqrt3)$ in the inherited frame. The signed chord from KW to KR ranges in $[-1,1]$ because $RW^2=(D-1)^2+D z^2<1$. The initial and extension distance constraints of the contact construction are compatible with the stated directed turns; the verification script here expands all twelve primary slots and the extension radius independently (26 exact polynomial identities modulo the radical equations). Every primary variable lies in $[1/128,1]$ and every division is guarded by a positive denominator. The right intersection for Q,R, clipping, low-rank propagation, seven known low intervals and enumeration from X,W permit all necessary completion witnesses, including tangencies and repeated radii. A wide surviving box or insufficient evidence for seven ordered ranks makes the test decline rejection. An extension closes a primary node only on failure of both halves throughout.

Optimized and nonrecovering UBSan builds both reproduced the exact frozen replay. A variant run at $2^{-35}$ with explicit signed division, integer Newton roots and direct relaxation (including the strict FX edge), retaining the original geometry and completion, gave zero open primary leaves. It checks arithmetic independently, not a completely independent derivation of every earlier interval exclusion.

```text
wide 0: open 0 bounds 282073 chain 1977366 gap 0 extension 54522
6be625529109a06633170f3c785527a47efd3e502d4338188425115d7869b9c4  cross.py
b080f0e04caca25b2a33a2c5f9f31d531b480a21c49a1af1888eb7b4526d10ae  cross.txt
95f0befa79ad54851f34c25f66baba53df864fa6ff5f1b7cd3240752cad105be  variant.py
417b024c68def2b9786f86696725d2d6618ee239f871829d777416c5c70beba4  variant.txt
```

## What scales

The strict-gap projection and normal-sector minimum count do not use a finite palette. The projection needs private partners across the candidate edge; shared diameter partners can obstruct it. The normal-sector bound for supported points needs $D+m<\sqrt3$ and works on any number of supported sites. In contrast the mark cap of 1756, the seven low levels, the eight-label classifications, and the exact supply of completion sites are finite hypotheses and cannot be exported to all cardinalities.
