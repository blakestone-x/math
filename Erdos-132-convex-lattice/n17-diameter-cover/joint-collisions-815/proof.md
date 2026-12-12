# The remaining asymmetric multiple-collision shapes are impossible

**Scope.** In the 17-point, 15-strict-hull, one-ten-edge-diameter-tree isolated-second-distance-path case, an unequal-turn anchor chain with **at most five** distinct distances cannot occur. This is not a statement about arbitrary seventeen-point sets. The programs for the exactly-six or exactly-seven branches alone would not cover this multiple-collision stratum.

## Algebraic list of necessary candidates

Use the [angular-cap notation](../seven-label-812/angle-facet.md): \(p=u+v\), \(0<p<2\pi/5\) (strict for unequal turns); reverse the chain if necessary to put \(r>s>0\) for the concentric even/odd radii. Let \(x=2\cos(p/2)\), \(q=s/r\); then \((1+\sqrt5)/2<x<2,\ 0<q<1\). Let \(a>b\) be the two-step lengths and \(A=xa,\ B=xb\) the four-step lengths. The endpoint chord \(C\) is fourth-largest globally, \(t\) is third, \(d=1\) second and \(D>d\) is the diameter. In particular the only permissible non-diameter lengths greater than \(C\) are \(t,d\).

Write \(H=4-x^2\), and \(c_1=x,\ c_3=x^3-3x,\ c_5=x^5-5x^3+5x\). In the order \(d,a,b,t,A,B,C\), the seven squared distances divided by \(r^2\) are
\[
   1+q^2+qc_1,\quad H,\quad q^2 H,\quad 1+q^2+qc_3,\quad
   x^2H,\quad q^2x^2H,\quad 1+q^2+qc_5 .
\]
This comes from the two concentric three-site arcs, not a numerical fit.

The **only** possible equalities between distinct entries are the following nine:
\[
  d=A,\ t=A,\ t=B,\ t=a,\ a=B,\quad
  C=a,\ C=b,\ C=A,\ C=B .
\]
Indeed \(d>t>C>0\), \(a>b>0\), \(A>a,\ A>B>b\), \(A,B\le d\); the possibilities \(a=d,\ B=d\) would force \(A>d\). If \(b=t\), then \(A>a>b=t\) would require two different nondiametral lengths above \(t\), impossible. The remaining omitted comparisons are strictly ordered directly. To have five or fewer distinct values among seven requires at least two different equalities from the list.

Each of the nine equalities is represented by a single primitive polynomial on our domain: for \(a=B\) use \(qx-1\), as \(H>0,\ qx+1>0\); for each other equality exact factorization gives one irreducible factor to the first power. For every one of the \(\binom92=36\) pairs, take the resultant in \(q\). Each is nonzero. Any solution is on a root of a primitive irreducible factor \(h(x)\) of that resultant, without assuming the specialized polynomials still have full degree. The checker isolates every real root in \([8/5,2]\) with rational endpoints, excluding \(x=2\) and the golden-ratio boundary, and tests \(x^2-x-1>0\) exactly. This leaves 33 factor-root fibers, with repetitions across pairs. Reduce each coefficient of the two parent polynomials modulo \(h\), retaining all degrees, and divide out exact powers of \(q,q-1\) from the resulting polynomials (the actual domain is open at both). Neither reduced polynomial is zero. This handles proportional polynomials, common components after specialization, leading-coefficient drops, and endpoint roots without applying an unsafe formula for a specialized GCD or dividing by a possibly zero leading coefficient.

For every retained \(x\) enclosure start with the whole \(q\)-interval \([0,1]\) and bisect it. Drop a box only if either polynomial's enclosure omits zero, or the global rank order cannot hold: each of \(a,b,A,B\) is at most \(d\) and is at most \(C\) or equal to \(t\) or \(d\). No assumption that a surviving interval contains a real common root is needed. All enclosures below have integer endpoints in units of \(2^{-60}\); the exact isolators and \(q\)-box hulls are in the replay. There are just four retained boxes, organized here by their \(x\)-polynomial. Entries in different displayed groups have disjoint interval enclosures.

| \(x\)-polynomial | Potential equality groups besides singletons |
| --- | --- |
| \(x^4-3x^2-1\) | \(d,A\); \(a,B,C\) |
| \(x^4-4x^2+2\) | \(t,A\); \(B,C\) |
| \(x^6-3x^4-2x^2+1\) | \(a,B\); \(t,A\) |
| \(2x^4-7x^2-1\) | \(a,B\); \(A,C\) |

On the first box \(A>C,\ A\ne t\), hence \(A=d\) without having to identify the common root algebraically. It also satisfies \(4d^2-C^2>4t^2,\ B<t,\ 5/3<x<19/10\), all by strict interval inequalities. Apply the [circle-cap obstruction](../unequal-collisions-813/high-angle-d.md): the center \(P_4\) is at distance \(d\) from both \(P_0,P_5\), and all four intervening hull vertices must also be at distance \(d\), since they lie beyond the common chord on the side opposite the center and their distance from the center exceeds \(t\). These six points on an arc of angle less than \(\pi/3\) have exactly five positive angular differences (at most five lengths \(\le C\)); consequently their angles form an arithmetic progression. Indeed subtract the second-smallest angle from the five positive angles, measured from the first one: the increasing list must exhaust the five angles ending at the penultimate one. For step angle \(\theta<\pi/15\) their chord lengths \(\ell_j=2d\sin(j\theta/2)\), \(1\le j\le5\), have no ratio in \((5/3,19/10)\): if \(j/i\le5/3\) use concavity of sine; otherwise \(j\ge2i,\ i\le2\) and \(\ell_j/\ell_i\ge2\cos\theta>19/10\). The two labels \(b<B<t\) must be among these five but have ratio \(B/b=x\), a contradiction. This argument handles any number of actual equality classes in that box.

## Completion tests on the three other boxes

There are five disjoint groups in each and we assume at most five lengths, so each group represents exactly one old value. Take one enclosure from each. Divide by the scaled \(d^2\) to return to \(d=1\). There are at most two further nondiameter squared labels \(U,V\), which can be put in increasing order; unused slots may be padded. By the earlier ranked-gap theorem \(L_3\le 5L_2\le15L_1\) for the increasing list of globally occurring nondiameter lengths. Among the first three labels there must be an old one, so every squared distance is at least the minimum old squared length divided by 225. The code rounds this lower bound \(m>0\) downward. No assumption that \(U,V\) have predetermined ranks is used.

There are at least seven distinct safe outsiders to the six chain sites: the four middle sites are diameter-isolated, and each outer site has only two possible partners in the active star-order run. Their six distances are all nondiameter. Construct the normalized anchors using \(\tan(u/2)=\sqrt{4-x^2}/(2q+x)\), \(\tan(v/2)=q\sqrt{4-x^2}/(2+qx)\), and the five reflected edge vectors of the exact-six checker. The origin is an anchor, so a safe site lies in \([-1,1]^2\).

If a safe site has at least two old anchor distances, take the intersection of circles about those two anchors. For centers \(P,Q\), squared radii \(R,S\), and \(e=Q-P\), the two boxes are obtained from
\[
 P+g e\ \pm\sqrt{R/|e|^2-g^2}\,e^\perp,\qquad
 g=(R-S+|e|^2)/(2|e|^2).
\]
Enumerate all fifteen center pairs and \(5^2\) ordered radius choices, retaining both sheets. If fewer than two old distances occur, at least five slots use \(U,V\) and three are equal, putting the site at the circumcenter of one of twenty anchor triples. The interval Cramer determinant is tested to exclude zero on each box. All circle divisions likewise have strictly positive distance denominator. A square root is rejected only if its upper endpoint is negative; clip a partially negative lower endpoint at zero, so tangencies are retained.

For each generated point box intersect each anchor squared distance with \([m,1]\). Whenever its interval misses *all* old values, it must contain \(U\) or \(V\). Keep both possibilities by intersecting the appropriate unknown interval; discard an empty intersection or an impossible order \(U>V\). Old-compatible distances need not constrain either unknown, which only enlarges the retained collection. A vertex in the test graph is a geometric description (specified circle pair and sheet, or circumcenter) together with one of its possible \(U,V\) boxes. Do not merge different geometric descriptions even where their point boxes overlap. Identical unknown boxes from the same description can be collapsed safely as the underlying point is unique for fixed parameters and labels.

Two vertices can only represent two distinct actual sites jointly if their \(U\)-intervals overlap, their \(V\)-intervals overlap consistently with \(U\le V\), and their mutual squared distance reaches \(m\). That distance must be compatible with an old length, with a shared \(U\)- or \(V\)-interval, or possibly be the global diameter (strictly greater than 1). Testing these necessary conditions makes a supergraph of the actual pairwise possibilities. Seven distinct true sites give seven descriptions forming a clique: different true points cannot use the same specified circle sheet or circumcenter for fixed inputs. No packing by overlapping boxes or informal numerical deduplication is used.

The remaining boxes produce respectively **42, 170, 53** site/palette descriptions, **0, 468, 90** edges, and clique numbers **1, 3, 2**. None can supply seven sites. The checker uses exact SymPy integer polynomial operations and rational real-root isolation; interval arithmetic is integer-only with outward rounding after every operation, including integer square root. The output includes the resultant list reduction and graph counts separately.

[Exact resultant and clique checker](verify.py) · [Replay](replay.txt) · [Independent order audit of two extra candidate roots](verify_extra_roots.py).
