# Reflected seven-cycle: two rational rectangle collision shards

**Proposition.** An exactly-four-deficit reflected \(\mathrm{ABCCBAD}\) seven-cycle diameter trunk in a planar set with at most eight distances cannot admit any additional point if either \(q_d=f(a,d)\) or \(f(a,d)=f(c,c)\). The first collision compares \(D\)-short to \(AD\)-skip-three; the second compares the \(AD\) and \(CC\) skip-three labels. The other reflected collision curves are not addressed here.

Use the [reflected rectangular coordinates](c7-four-deficits-2221-reflected-rectangle.md), including
\[
 q_d=4r^2,\qquad f(a,d)=1-2r(2C-1),\qquad f(c,c)=(2C-1)^2.
\]
Both displayed collisions are rational curves in this rectangle. Scaling by a positive factor depending on the phase preserves the distinct-distance count and makes the exact coordinate algebra polynomial in a single real parameter.

## The two polynomial radical models

**Shard \(D\)-short \(=AD\).** Solve
\[
 C=\frac{1+2r-4r^2}{4r},\qquad S=C+r-\tfrac12=\frac1{4r}.
\]
The physical range is \((\sqrt5-1)/4<r<1/2\). Put \(M=1+2r-4r^2\) and
\[
 T=\sqrt{1-r^2},\quad U=\sqrt{16r^2-1},\quad G=\sqrt{16r^2-M^2}.
\]
After scaling by \(4r\), the first vertices are \(P_0=(0,0)\), \(P_1=(-4r^2,-4rT)\), \(P_2=(1-4r^2,U-4rT)\), \(P_3=(-2r,U-4rT-G)\), followed by their reflections in reverse order. The squared diameter is \(16r^2\). The radicands have disjoint simple roots: in particular \(16r^2-M^2=-(4r^2-6r-1)(4r^2+2r-1)\). Thus their square classes are independent over \(\mathbb Q(r)\).

**Shard \(AD=CC\).** Let \(k=2C-1\). Then
\[
 r=\frac{1-k^2}{2k},\qquad C=\frac{1+k}{2},\qquad S=\frac1{2k},
 \qquad \frac{\sqrt5-1}{2}<k<1.
\]
With \(M=1-k^2\), put \(T=\sqrt{4k^2-M^2}\), \(U=\sqrt{4k^2-1}\), and \(G=\sqrt{4-(1+k)^2}\). After scaling by \(2k\), the first vertices are \(P_0=(0,0)\), \(P_1=(-M,-T)\), \(P_2=(k^2,U-T)\), \(P_3=(-k,U-T-kG)\), followed by their reflections in reverse order. The squared diameter is \(4k^2\). Again the three radicands have disjoint simple roots and independent square classes.

The eight basis monomials \(1,T,U,TU,G,TG,UG,TUG\) consequently form a degree-eight field over the rational parameter field for each shard. All coordinate numerators are polynomial in that basis; no rational denominator involving the parameter is introduced.

## Exact phase projections

Each of these two formal trunk spectra has eight labels. Take the nonzero norm of every pairwise label difference by successive radical flips, equivalently by replacing \(a+b\sqrt D\) with \(a^2-Db^2\) three times. Exact real-root isolation gives the palette-collision phase lists. The search intervals are \(0<r<1/2\), \(0<k<1\) respectively, and the sharper physical lower endpoint is applied exactly later.

For an extension with a complete palette, assign three old labels to the first three anchors. For each of \(8^3\) assignments solve by differences of squared distances with Cramer numerators. Intersect the norm projection of the first absolute equation with the union of the eight possible relative-equation norms at each further anchor. These are polynomial gcds and lcms over \(\mathbb Q\); identity trajectories that equal reference points are recognized exactly and identity incidence equations impose no spurious condition. Each nonreference assignment has a nonzero final restriction. For \(D\)-short \(=AD\) the 47 resulting projection polynomials yield three phase roots, all already in the thirteen palette-collision phases. For \(AD=CC\), six projection polynomials yield one phase root, already in the twenty palette-collision phases.

## Exact support caps

The sign of an expression in the real radical tower is evaluated recursively: for opposite nonzero signs of \(a,b\), the sign of \(a+b\sqrt D\) is \(\operatorname{sgn}(a)\operatorname{sgn}(a^2-Db^2)\). At the rational base use remainders modulo the isolated parameter's irreducible factor for equality, and outward interval evaluation on refined isolators for strict signs. Apply this to the physical lower endpoint, repeat-angle equations and palette grouping. In the \(D\)-short \(=AD\) shard there are four nonphysical phases, two repeated-deficit phases, four complete palettes with no extension projection, and three actual seven-label supports. In \(AD=CC\) the corresponding counts are thirteen, one, four, and two.

For each seven-label support, every additional point is recovered either from three old hits at an anchor triple, or as a triple circumcenter because it has at least five hits of the sole possible novel label. Check all 35 triples and their circumcenters. Outward interval arithmetic rejects impossible assignments and the exact sign routine verifies absolute distances, counts distinct novel values, and removes reference points and duplicates by cross-multiplied Cramer determinants. Every one of the five actual supports has zero extra points. This proves both closures.

**Replay.** With Python 3 and SymPy 1.14, compare each standalone program's stdout to its receipt:
```
python c7-four-deficits-2221-reflected-d-ad.py | diff -u c7-four-deficits-2221-reflected-d-ad-replay.txt -
python c7-four-deficits-2221-reflected-ad-cc.py | diff -u c7-four-deficits-2221-reflected-ad-cc-replay.txt -
```
The printed decimals identify exact algebraic phase rows only.
