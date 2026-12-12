# Seven frequent root colors are impossible with a deeper diameter

**Reduction.** There is no split dyadic real-quartic Erdős–Pach #132 counterexample on 17 points with all seven frequent colors at the root and the diameter the lone deeper color. This note excludes the matching case left by the [nonmatching diameter theorem](rare-distance-f16-seven-frequent-nonmatching-17.md). It does not address the separate seven-root-color case in which the diameter is at root and one frequent color is deeper.

## 1. Restrictions on a doubled site

The earlier results give 5–7 active root residues spanning the full binary field and not lying on a trace-one hyperplane. The diameter's multiplicity is between four and ten. Digit sites are singleton or doubled; a doubled site is isolated in both original axes. Now the diameter graph is a matching.

Fix a doubled site with diameter endpoints \(A,B\). For any given outside point, its root residue to both endpoints is the same. If that residue is monochromatic of squared color \(s^2\), there is at most one outside point in it from this doubled site. Indeed two outside points \(C,D\) in that residue would be the two equal-radius circle intersections on the perpendicular bisector of \(A B\), with
\[
               C D^2=4s^2-\Delta^2.
\]
In the normalized squared metric the right side has positive valuation: the root color has valuation zero and the deeper diameter positive. Thus \(CD\) is itself a diameter. The equal length, perpendicular, common-midpoint chords give a square, impossible in the [split unramified setting](rare-distance-f16-six-root-with-diameter-17.md). This argument counts physical outside points, not just distinct sites. A two-color residue has at most eight outside points from a doubled site because each of the two center radii has two choices and the centers are distinct, giving at most eight circle intersections in total.

With seven active residues all are monochromatic, and with six active residues the only possibility is five mono residues and one two-color residue. Their radial capacities are at most seven or \(5+8=13\), respectively, less than the necessary 15. Thus in these two cases every site is singleton. If there are at least two doubled sites in the five-residue case, their root residue must carry at least two actual colors, by the mono argument applied from either doubled site to the two points of the other one.

## 2. Normalizations for the finite matching test

Enumerate residue palettes containing 1 up to Frobenius and retain those of full binary span with no trace-one functional. The normalized palette remains in the required class: product residues are changed by one common nonzero scalar under separate rescaling of the two digit coordinates, and the trace restrictions are invariant under that multiplication and Frobenius. There are three branches.

- **All singleton sites.** Choose one of the at least four diameters. Its endpoints share exactly one axis; swap axes, orient their common digit row as the first coordinate, and take them to \((0,0),(0,a)\). Choose any other point and independently normalize the axes so it is at \((1,1)\). Every other point is root to both endpoints by the matching condition, so \(a\ne0,1\) and the normalized palette contains \(1\) and \(1+a\). All yet unchosen sites have \(x\ne0,\ y\notin\{0,a\}\). All weights are one.
- **Exactly one doubled site.** Only five residues are possible. Take that site to \((0,0)\) and any outside point to \((1,1)\). Their product makes 1 active. Both fixed weights are two and one, respectively; all remaining weights are one.
- **At least two doubled sites.** Again there are five residues. Take a doubled site to \((0,0)\) and another to \((1,1)\), a root pair because their axes are isolated. Both fixed weights are two and the product residue 1 must carry at least two frequent colors. Each other site can have weight one or two, with the same nonmono constraint on the product of any two doubled sites.

Each normalization is possible in a board satisfying the hypothesis and makes no assertions about whether a normalized necessary board corresponds to a real configuration.

## 3. Exact matching and frequency scan

The [standalone checker](verify_f16_seven_frequent_matching_17.js) uses the bit labels of \(\mathbb F_2[Z]/(Z^4+Z+1)\), and validates the multiplication table. For each of the initial seed choices above, enumerate all compatible weighted supports. A nonzero product is allowed only if present in the palette. Zero products, including internal pairs in a double site, are allowed only when the resulting diameter graph remains a matching. More explicitly, a new singleton shares at most one occupied axis with a previous singleton that has no existing deeper incidence. A new double shares no occupied axis with any previous point, and neither of its axes can be reused later. The code tracks the unique previous site when it can add a zero product, and restores these axis labels and incidences on backtracking. It maintains the exact weighted edge count of each residue and the exact current number \(D\) of deeper pairs. The recursion prunes only upper bounds and a remaining axis population overestimate, summing along either axis the lesser of its still available capacity and the loosely estimated candidate populations on that axis. The matching condition implies an axis population cap two. Completion requires total population 17 and \(4\le D\le10\).

There is one integer allocation \(f_r\ge1\) per active residue for each proposed assignment of the seven frequent colors. Partial edge counts must obey \(E_r\le18f_r+10-D\), a necessary monotone upper bound since the other root colors eventually use at least \(18(7-f_r)\) edges and the final diameter count is at least the current one. The two-double residue rule above is also applied when applicable. Complete assignments must additionally satisfy \(E_r\ge18f_r\) in every residue. No further geometric compatibility tests are applied to the completed boards.

| Doubled sites | Active residues | Palettes | Seed choices | Largest candidate pool | Recursion nodes | Complete boards passing partial upper tests | Full frequency window pass |
|---|---:|---:|---:|---:|---:|---:|---:|
| None | 5 | 158 | 632 | 16 | 646 | 0 | 0 |
| None | 6 | 454 | 2,270 | 25 | 5,703 | 0 | 0 |
| None | 7 | 744 | 4,464 | 35 | 56,984 | 0 | 0 |
| Exactly one | 5 | 158 | 158 | 46 | 4,586 | 0 | 0 |
| At least two | 5 | 158 | 158 | 38 | 668,907 | 184 | 0 |

The descendant counts are of necessary normalized descriptions, not of geometric realizations. No full frequency assignment survives. This closes the matching case and, with the preceding nonmatching theorem, the entire seven-frequent-root/deeper-diameter branch.

Replay with Node.js 18 or later, no inputs or packages:

    node verify_f16_seven_frequent_matching_17.js
