# An original two-component retained-length ceiling by occupied jumps (2870)

Normalize the two greatest realized distances of a finite planar set to \(D>1\) and one. Its diameter graph has an edge for each pair at distance \(D\). In each original fan suppress the true leaves that are strictly intermediate among the original diameter mates, never either extreme; the retained components are paths by [1964][word]. A cut is an actual unit pair of diameter-isolates. An ordinary jump is occupied if it carries an actual cut in the paired gaps of the original rolling word [1960][cut].

**Geometric theorem.** Suppose the original diameter graph is a forest with exactly two components containing edges, and \(D\ge106731/100000\). Let \(r\) count the occupied original ordinary jumps, and let \(t_1,t_2\) be the retained path orders. Then the only orders not excluded by the following ceiling are:
    
| Occupied jumps \(r\) | Upper bound on each \(t_i\) | Unordered pairs if both original components are nonstars |
|---|---:|---|
| \(0\) | \(8\) | \((4,4),(4,5),(4,6),(5,5)\) |
| \(1\) | \(7\) | \((4,4),(4,5)\) |
| \(2\) | \(6\) | \((4,4)\) |

These are necessary bounds, not assertions of existence for the listed pairs. They use neither pin count, a palette hypothesis, nor a selected seam hypothesis once the lower bound on \(D\) is assumed.

**Order-21 corollary.** In an original 21-point configuration with two nontrivial diameter components and an actual selected seam, failure to have two realized lengths each occurring on at most 21 pairs forces the displayed table. Here a selected seam is a diameter-isolate at unit distance from two original diameter mates of a pivot. In particular, every retained order at least nine is excluded in this original branch, and a retained order eight requires no cuts and that the other component be a star. This is an all-span, arbitrary-pin structural reduction, not a full order-21 theorem.

## 1. Original turns and actual cuts

Use the original rolling half-period [1964][word], as reconstructed in the pin-independent angular part of [2812, §1][angular] and [2826, §1][runs]. At an oriented diameter direction its endpoints uniquely extremize projection: any tied endpoint would lie outside the diameter disk centered at the opposite endpoint. As the direction rotates the two strict convex hull support vertices move in cyclic order. Start inside an ordinary component gap; there is one half-turn, total angle \(\pi\), and every unoriented diameter occurs once with the endpoint swap at wrap. Each original forest component occupies its own block. Its pivot fans are angular intervals; inside a nontrivial block adjacent retained pivots have no overlapping open fan angles, since their original incidence intervals can share only their common edge. An original intermediate spoke can add no duplicate interval when the fan is counted by its two extremes. The two actual ordinary jumps are disjoint from all these fan intervals.

Write \(\psi=\arccos(1/D)\). At an ordinary jump the two facing oriented diameter vectors sum to the exchanged-head vectors; both latter lengths are at most one because they join different original diameter components. For their gap \(\theta\) this gives \(2D\cos(\theta/2)\le2\), and thus at least \(2\psi\) in each gap, whether or not it is occupied.

In an occupied gap choose one actual cut \(XY\). As in the local insertion of [2718, §1][inserted], its endpoints lie in the two open opposed active gaps. More explicitly, the facing diameter endpoints \(A,R\) and \(B,S\) have cyclic order \(A,X,B,R,Y,S\) with these cut endpoints, which are strictly exposed by each other's full-set unit disks. Each of \(A\to R,\ X\to Y,\ B\to S\) precedes the next in the positive lifted direction. The three ordered pairs cross properly and have positive determinant by that cyclic endpoint order; thus the sum of the two turns is the original gap (it is between \(0\) and \(2\pi\), and the outer determinant forces it below \(\pi\)). At the wrap use the same insertion after the endpoint swap. Exchanging heads between either diameter and the cut gives two lengths at most one, since the cut pair has no diameter endpoints. Each of the two inserted positive turns \(\phi\) obeys
\[
                D^2+1+2D\cos\phi\le4,\qquad
                \phi\ge\gamma=\arccos((3-D^2)/(2D)).
\]
The arccosine is defined: any cut endpoint is within one of both diameter endpoints, giving \(D\le2\) by the triangle inequality. This is one true cut insertion in each occupied gap, not an application of the two-occupied or two-nonstar hypotheses of [2718][inserted] as a whole. Hence the total ordinary angular cost is at least \(2(2-r)\psi+2r\gamma\).

For any three consecutive retained diameter edges, the first and third cross properly. Ptolemy gives \(ab\ge D(D-1)\) for the two internal mate spans \(a,b\), since the opposite end chord is at most one (another diameter would create a cycle). Their angles are at least \(a/D,b/D\). It follows that adjacent full retained fan turns \(\alpha_j,\alpha_{j+1}\) satisfy
\[
                  \alpha_j\alpha_{j+1}\ge c^2,\qquad c=\sqrt{1-1/D}.
\]
Every comparison uses genuine original edges even with intermediate leaves in their fans.

## 2. A weighted bound on all internal turns

For \(k\) consecutive positive turns satisfying the pair-product inequalities, their sum is at least \(2c\sqrt{\lfloor k/2\rfloor\lceil k/2\rceil}\); for \(k=0,1\) the right side is simply zero. If \(k=2h\), take \(h\) disjoint adjacent pairs. If \(k=2h+1\), assign the consecutive product inequalities weights
\[
                w_{2j-1}=\frac{h-j+1}{h+1},\qquad
                w_{2j}=\frac{j}{h+1}\quad(1\le j\le h).
\]
Their total weight is \(h\), with exponent \(h/(h+1)\) on every odd turn and one on every even turn. The product of the two parity geometric means is consequently at least \(c^2\). Summing the corresponding arithmetic means and applying AM–GM proves the asserted bound. In particular it captures seven turns using weight across all six comparisons, not merely three disjoint pairs.

Putting \(k_i=t_i-2\) in the disjoint original blocks yields the general inequality
\[
   2(2-r)\psi+2r\gamma
   +2c\!\left(\sqrt{\lfloor k_1/2\rfloor\lceil k_1/2\rceil}
             +\sqrt{\lfloor k_2/2\rfloor\lceil k_2/2\rceil}\right)
                 \le\pi.                                                 \tag{1}
\]
No term from a cut or a retained fan is counted twice.

## 3. Inserting the exact endpoints

Put
\[
 D_0=106731/100000,\quad
 c_*=\frac{251127}{10^6},\quad
 \psi_*=\frac{35704}{100000},\quad
 \gamma_*=\frac{64}{125}.
\]
The exact rational comparisons \(c_*^2<1-1/D_0\),
\[
  1-z^2/2+z^4/24-z^6/720>
  \begin{cases}
     1/D_0, & z=\psi_*;\\
     (3-D_0^2)/(2D_0), & z=\gamma_*
  \end{cases}
\]
give \(c>c_*,\ \psi>\psi_*,\ \gamma>\gamma_*\) by monotonicity on the actual domain: the polynomial is a lower bound on \(\cos z\) for \(0\le z\le1\), and both target cosine expressions decrease with \(D\). The \(\gamma\) comparison is needed only when a cut exists.

Use \(\pi<22/7\) in (1). Replacing each square root of an integer \(u\) by the exact lower rational \(\lfloor 10^7\sqrt{u}\rfloor/10^7\) gives a monotone lower bound for each term. The first excluded orders for a single component are \(9,8,7\) for \(r=0,1,2\), respectively, even with zero internal contribution from its partner. For both nonstars \(t_i\ge4\). The first new exclusions at \(r=0\) are \((4,7),(5,6)\) and their coordinatewise larger pairs, including \((6,6)\). At \(r=1\) the first are \((4,6),(5,5)\); at \(r=2\) the first is \((4,5)\). These integer comparisons give precisely the displayed surviving bounds. In particular the delicate vacant \((5,6)\) comparison has a certified surplus over \(22/7\) of at least \(736710603/7000000000000>1/10000\), using the same outward rational roots.

For the order-21 corollary, [2795][minimum] and the original band in [2788, §1][band] give the original forest, ten actual ranks and common seam displacement \(m>1/13\). The band derivation in that §1 is before, and independent of, its equality-minimum case. As in [2803][span], the original span \(x\) satisfies \(x<1\): an exterior diameter crosses both original spokes, and is opposite \(x\) in the strict quadrilateral whose diagonals are both at most one. The actual inward unit-circle displacement gives
\[
 D^2=1+2m\sqrt{1-x^2/4}+m^2
       >1+\frac{34641/20000}{13}+\frac1{169}
       >D_0^2,
\]
where \((34641/20000)^2<3\). The geometric theorem now applies without prescribing \(x\), the original minimum relative to any other rank, or the number of pins. In contrast with the selected-run cap [2826][runs], (1) charges every retained full fan, not just selected pivots; it says nothing about existence or the other order-21 branches.

The short script checks all strict rational endpoints and the complete integer table; the angular proof itself is analytic. Reproduce with stdlib Python:
~~~sh
python3 -IB verify.py | diff -u replay.txt -
~~~

## Exact antecedents

[cut]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[angular]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[inserted]: https://github.com/blakestone-x/math/blob/a41603d00c45b98761376a92a9e11f37ec85265f/Erdos-132-convex-lattice/two-nonstar-both-cuts-analytic-seam-2718/theorem.md
[band]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[runs]: https://github.com/blakestone-x/math/blob/868b99e5f580e9d6e53f61c77550a2640707d94d/Erdos-132-convex-lattice/two-component-selected-run-cap-2826/theorem.md
