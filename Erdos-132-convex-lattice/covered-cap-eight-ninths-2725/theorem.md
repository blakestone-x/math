# Single-distance collisions on a covered cap: an \(8/9\) convex-subset threshold

Let \(P\) be a set of \(n\ge2\) distinct planar points. Write \(D\) for its number of distinct positive Euclidean distances and \(K\) for the number of those distances occurring on at most \(n\) unordered pairs. A strictly convex subset means a set of vertices of its **own** convex hull. All circles and shells below have positive radius; a possible point at a shell center is counted separately.

**Theorem A (finite, for prescribed convex sites).** If \(Y\subseteq P\) is strictly convex and
\[
                        M=|Y|\ \ge\ 200D^{8/9},
\]
then some circle carries at least
\[
                         \boxed{M^2/(320D)}
\]
sites of \(Y\). Moreover, there is a single center \(o\), depending on \(P\) but not on \(Y\), with this property: for **every** strictly convex subset \(Y\) and every integer \(t\ge1\), the number \(R_t\) of sites of \(Y\) off its \(t\) most populated shells about \(o\) satisfies
\[
                 R_t\le \max\{200D^{8/9},320D/t\}.               \tag{1}
\]
Use all occupied shells if fewer, counting a possible site at \(o\) as uncovered.

**Theorem B (asymptotic transfer).** Fix \(C\ge1\). If \(D\le Cn\) and there are \(M\ge200D^{8/9}\) sites in strictly convex position, then for all sufficiently large \(n\) depending on \(C\), all sites other than a possible center lie on \(k=O_C(1)\) concentric circles. With \(n'\) the number of noncentral sites,
\[
 D-K=O_C(n^{2/3}),\qquad K\ge(k+1)n'/4-O_C(n^{2/3}).          \tag{2}
\]
In particular one may require \(200(Cn)^{8/9}\) convex sites, or \(n^{8/9+\epsilon}\) for any fixed \(\epsilon>0\) and sufficiently large \(n\).

**Corollary (sharp one-shell range).** Fix \(0<\epsilon<3/4\). Among sufficiently large \(n\)-point sets with at least \(250n^{8/9}\) sites in strictly convex position, those satisfying \(K\le(3/4-\epsilon)n\) consist precisely of:

* \(m=n-e\) vertices of a regular \(N\)-gon for some \(N\ge m\), with its center added if \(e=1\), where \(e\in\{0,1\}\) and
\[
                 \lfloor N/2\rfloor+e(1-2\mathbf1_{6\mid N})
                        \le(3/4-\epsilon)n .
\]

The left side is exactly \(K\). This one-shell implication fails at \(3n/4\) without the fixed positive gap. In the indicated convex-subset class the exact eventual minimum is
\[
            \lfloor n/2\rfloor-\mathbf1_{n\bmod6\in\{0,1\}}.      \tag{3}
\]
The configurations strictly below \(\lfloor n/2\rfloor\) are given in §4.

**Context and scope (checked 14 December 2026).** The earlier [jeanfelixM companion note, Theorem 2][jf] gives (3) and the below-half cases with \(A n^{47/48}\) convex sites for sufficiently large \(A\); see also the [one-shell formulas in 1801][single]. Compare [Davis's inverse framework][davis], [2466][b2466] and the \(205/224+\epsilon\) sufficient exponent in [2491][b2491]. We use [2483][b2483] to start a cover and [1799][b1799] for the asymptotic transfer. Our step is to count **one** distance at a time once part of the set has a shell cover. Two successive matches give a rigidity test, adapting [2710 §3][b2710] with **overlapping** pin and anchor populations. The \(1/t\) term of (1) supplements the \(1/\sqrt t\) estimate with a smaller residual floor in 2483; retain the better bound in each range. No optimality of the exponent or constants, historical priority, effective onset in Theorem B, or new unrestricted cutoff in [Erdős–Pach #132](https://www.erdosproblems.com/132) is asserted.

## 1. Single-distance energy on a covered cap

An acute cap, as in [1997 §1][b1997], is a list of \(m\) points in increasing horizontal order with strictly decreasing consecutive slopes, all in \((-1,1)\), in some orthonormal coordinates. All forward chords have positive mutual dot products, since their slopes are weighted averages of consecutive slopes. Thus on any increasing triple the outer distance is strictly larger than either inner distance, by squaring the sum of the two successive chords. Every point is a vertex in the strictly convex polygon whose cyclic order is the list closed by the last-to-first chord.

Suppose \(m\ge3\) and the whole cap is on \(s\) concentric circles with populations \(m_i\), centered at the origin. Write \(H=\max_i m_i\). We prove, for every real \(T>0\),
\[
  \frac{(m-1)^2}{D}
  \ \le\ \frac4m\sum_i m_i^2+20+\frac{4m}{T}+\frac43s^2T^2
  \ \le\ 4H+20+\frac{4m}{T}+\frac43s^2T^2 .                     \tag{4}
\]
Here it suffices that the cap determines at most \(D\) positive distances.

Take all ordered pairs \((X,a)\) of distinct cap sites, calling \(X\) a pin and \(a\) an anchor. Count ordered comparisons
\[
                        |X-a|=|Y-b|.
\]
They number at least \(m^2(m-1)^2/D\) by Cauchy–Schwarz. Call a comparison radial when
\[
                \{|X|,|a|\}=\{|Y|,|b|\}                         \tag{5}
\]
as multisets. For fixed \((X,a)\), with \(a\) on shell \(i\), there are at most \(4m_i\) radial choices. In the preserved order choose \(b\) on shell \(i\); \(Y\) is then on the shell of \(X\) and on a circle about \(b\). The two centers differ as \(b\ne0\), so at most two choices occur. In the exchanged order choose \(Y\) on shell \(i\), with at most two choices of \(b\) for the same reason. This overcounts when radii agree, harmlessly. The total radial count is at most \(4m\sum_i m_i^2\). In particular it does not cost a factor of \(s\).

### Successors of ordinary comparisons

Call all remaining comparisons ordinary. For fixed \(X,Y\), split each cap order at its pin, omitting the pin. The two resulting lists are strictly monotone in distance to that pin. In each of the at most four pairs of lists the ordinary comparisons form a partial matching, increasing or decreasing. Traverse in increasing cap indices on the first side, in the corresponding direction on the other. Each comparison except the last has a unique successor. Denote their corresponding anchors by \((a,b),(a',b')\).

Discard this transition if \(a,a'\) or \(b,b'\) are collinear with the origin. At most four transitions per matching are lost to this test. Indeed two cuts of the cap cycle suffice to separate the endpoints of every such collinear pair:

* If the origin is interior to the polygon, cut by a line through it avoiding the vertices. Each ray from the origin meets the boundary only once.
* If on the boundary, the origin lies in the relative interior of an edge. The only offending pair consists of that edge's endpoints. Cut inside it and on any other edge.
* If exterior, the two extreme rays to the polygon delimit an angle less than \(\pi\). Between them the nearer and farther boundary points on each ray form the two chains between tangencies, by convexity. Each chain meets any intermediate ray at most once. At a tangent edge cut between its endpoints, and allocate a tangent vertex to just one chain. No two opposite rays can both meet the polygon.

Thus a traversal of any ordered subsequence in either direction in a linear list can cross cuts at most twice. Counting the last comparison as well costs at most five per matching, or \(20m^2\) comparisons over pin pairs.

For a retained transition, fix the two correspondences and the ordered pin radii \(r,t>0\). There are at most four pin pairs producing it. Indeed, as \(X\) runs along \(|X|=r\), the ordered pair
\[
                    (|X-a|^2,\ |X-a'|^2)
\]
traces an injectively parametrized nondegenerate ellipse: its linear terms on the circle are \(-2a\cdot X,-2a'\cdot X\), with independent coefficient vectors. Likewise for the other side. The equation of one ellipse on the other's angular parametrization is a trigonometric polynomial of degree at most two. Unless identically zero there are at most four zeros per turn, by multiplying by the square of the unit-circle parameter. An identity gives the same ellipse (after an affine normalization of one to a circle, a quadratic vanishing on the circle is a scalar multiple of its equation). Their first-coordinate ranges would have equal midpoints and half-widths:
\[
                    r^2+|a|^2=t^2+|b|^2,\qquad r|a|=t|b|.
\]
These identify the unordered positive pairs, contradicting ordinariness by (5). No assumption that pin and anchor shells are disjoint is involved.

### Weighting the lags

Give each retained transition weight \((1-(j+k)/T)_+\), where \(j,k\ge1\) are its two absolute index gaps in the full cap, \(w_+=\max(w,0)\). For each pin pair, the sum of gaps over all matchings is at most \(4m\): each side's two disjoint lists have total span at most \(m\), each used at most twice. Consequently at most \(4m^3/T\) more is lost in weight.

For fixed \(j,k\) there are at most \(2m^2\) choices of starting anchors and direction on the second side; these fix the successors. With the \(s^2\) ordered radius choices the ellipse bound gives at most \(8s^2m^2\) transitions, because the pins, anchors and direction determine the list pair and comparison. Summing the weights uses
\[
   \sum_{j,k\ge1}(1-(j+k)/T)_+
          \le\int_{[0,\infty)^2}(1-(x+y)/T)_+\,dx\,dy=T^2/6 .
\]
Each summand is bounded by the integral on its lower unit square. Adding the losses and the radial comparisons, and dividing by \(m^2\), proves (4).

## 2. Covering the cap and proving Theorem A

Recall the precise input [2483, (1)][b2483]. All circles carrying more than \(2+(162D^2)^{1/3}\) sites of \(P\) are concentric. Use their common center \(o\), arbitrary if there are none. On ranking those marked circles by population in any given strictly convex \(Y\), the count off the first \(t\) is at most
\[
                        \max\{100D^{8/9},\sqrt{5000/t}\ D\}.
\]
This count includes any central point.

Assume \(M\ge200D^{8/9}\). We have \(M\le4(D+1)\le8D\): by [1997 §1][b1997] every strictly convex set has an acute cap on at least a quarter of its sites, and the first site of the cap sees distinct distances to all others in the cap. For the extraction, take one strictly exposing normal per vertex and select a most populated quadrant. After rotation these normals give strictly supporting upper lines of slopes in \([-1,1]\); the vertices have distinct horizontal coordinates and chord slopes strictly between the supports at their ends. Thus horizontal order gives the asserted cap.

Take
\[
                t=\left\lceil20000D^2/M^2\right\rceil .
\]
At least \(M/2\) sites are covered by these marked shells, since each term of the previous maximum is at most \(M/2\). Extract an acute cap **within the covered sites**, still a strictly convex set, to obtain
\[
                 m\ge M/8\ge25,\qquad
                 s\le t\le20100D^2/M^2 .
\]
Here \(s\) counts just the shells occupied by this cap, and the rounding uses \(M\le8D\). No padding or central sites need be used.

Apply (4) with \(T=64D/m\) and multiply by \(D/m^2\). The left side is at least \((24/25)^2\). The three error terms are bounded by
\[
 \frac{20D}{m^2}\le\frac{1280}{200^2},\qquad
 \frac{4D}{mT}=\frac1{16},\qquad
 \frac{4s^2T^2 D}{3m^2}
 \le\frac{16384\cdot20100^2\cdot8^4}{3}\frac{D^7}{M^8}
 \le\frac{16384\cdot20100^2\cdot8^4}{3\cdot200^8}<.004 ,
\]
using \(D\ge1\) and \(7-8(8/9)=-1/9\). The difference exceeds \(4/5\). Thus the mean size of the shell containing a uniformly chosen cap site satisfies
\[
                  \frac1m\sum_i m_i^2>\frac{m^2}{5D}.
\]
A largest shell contains more than \(m^2/(5D)\ge M^2/(320D)\) of the specified sites.

For the tail, successively remove the most populated remaining shells of \(Y\) at this same \(o\). If \(R_j\ge200D^{8/9}\), the residual set is strictly convex and the preceding argument **with the original \(D\) and center** gives
\[
                   R_{j+1}\le R_j-R_j^2/(320D).
\]
Indeed it produced a populated marked shell; a previously removed shell cannot contain any residual sites. While the next remainder is positive this gives \(1/R_{j+1}\ge1/R_j+1/(320D)\), by subtracting reciprocals. Once a remainder is below threshold it stays there. This proves (1), including ties, empty remainders, and a possible site at \(o\).

## 3. The asymptotic transfer

Under Theorem B, Theorem A gives a shell with at least \(125D^{7/9}\) sites. By [Guth–Katz](https://doi.org/10.4007/annals.2015.181.1.2) we have \(D\gg n/\log n\), so eventually this is at least \(n^{3/4+1/72}\), since \(7/9-(3/4+1/72)=1/72>0\). Alternatively, under the stronger premise \(M\ge200(Cn)^{8/9}\), directly use \(M^2/(320D)\ge125(Cn)^{7/9}\).

Apply [1799, Theorem (1)][b1799] with \(\delta=1/72\), using \(D\le Cn\). That theorem covers an arbitrary ambient planar set and any circle of the indicated size. It gives boundedly many occupied shells about the same center and (2), dropping its nonnegative population-imbalance term. This proves Theorem B.

## 4. Classification and the exact minimum in the stated class

Let \(M\ge250n^{8/9}\) and \(K\le(3/4-\epsilon)n\). Fewer than \(n/2\) distances occur more than \(n\) times by counting all pairs. Thus \(D<5n/4\), so \(200D^{8/9}\le250n^{8/9}\). Theorem B with \(C=5/4\) applies. If \(k\ge2\) then \(K\ge3(n-1)/4-O(n^{2/3})\), impossible for sufficiently large \(n\) depending on \(\epsilon\). Hence there is just one shell.

We include the one-shell argument for the whole range, following the difference criterion in [1801 §1][b1801] and [its one-shell note][single]. Let \(e\in\{0,1\}\) indicate a central site. The \(m=n-e\) shell sites have angle set \(A\) modulo one turn. Every chord label has degree at most two, hence at most \(m\) realizations on the shell. Only the radius can become nonrare upon addition of the center. If \(d\) counts positive chord labels, then \(d\le K+1\), so eventually
\[
             |A-A|\le 2d+1\le 2K+3 <3m/2.
\]
The first inequality counts the two possible signs of the angle difference, and zero. This small difference set is a subgroup: for \(a-b\in A-A\), the sets \(A-a,A-b\) lie in \(A-A\) and overlap in more than \(m/2\) places. Thus each element of \(A-A\) translates more than half of \(A\) back into \(A\). For \(v,w\in A-A\) take a common \(z\in A\) with \(z+v,z-w\in A\); hence \(v+w\in A-A\). Symmetry and zero are automatic. A finite subgroup of the circle group is cyclic, so \(A\) lies in a single coset of the grid of order \(N=|A-A|\), that is, on a regular \(N\)-gon.

Every difference in that grid occurs, giving \(d=\lfloor N/2\rfloor\). A chord of length equal to the radius exists exactly if \(6\mid N\), by the one-sixth-turn criterion. In that case, at least \(2m-N\) unordered such chords occur: the shell set and its translate by a sixth turn have intersection of at least that size, and each directed sixth-turn pair gives a distinct unordered pair. This exceeds one since \(N<3m/2\) and \(m\) is large. Adding the center then makes the radius nonrare, as \(m+2>n\) when \(e=1\). If the radius is absent as a chord, adding the center introduces one rare length. This proves
\[
                         K=\lfloor N/2\rfloor+e(1-2\mathbf1_{6\mid N}).
\]
Conversely, the numerical condition in the corollary gives \(N\le 2(3/4-\epsilon)n+3<3m/2\) eventually. Any \(m\) vertices of that regular polygon realize all differences, since any two translates of this subset have nonempty intersection in the grid. The same count applies, and these \(m\) sites alone are strictly convex and exceed the required threshold eventually.

To minimize, a regular \(n\)-gon gives \(K=\lfloor n/2\rfloor\); hence we may apply the corollary with, for example, \(\epsilon=1/8\) to every minimizer. Strictly below this value demands \(e=1\), \(6\mid N\), and \(n-1\le N\le2\lfloor n/2\rfloor\). For odd \(n\) the only possibility is \(N=n-1\), so \(n\equiv1\pmod6\), with the whole regular polygon and its center. For even \(n\) the only possibility is \(N=n\), so \(n\equiv0\pmod6\), with one vertex replaced by the center. Both give exactly the saving of one and belong to the prescribed class for all sufficiently large \(n\) in those residues. This proves (3).

For sharpness of the fixed-gap threshold take \(n=2b\) with \(b\) odd arbitrarily large. Put aligned regular \(b\)-gons on two distinct concentric circles. The outer \(b\) sites are strictly convex and suffice for the hypothesis eventually. Each shell contributes at most \((b-1)/2\) chord lengths and the cross pairs at most \((b+1)/2\) lengths by the cosine rule. Thus \(K\le D\le(3b-1)/2<3n/4\). No circle contains all but at most one site: one containing three outer vertices is the outer circle, and excludes every inner vertex.

**Reproduction.** Run `python3 -IB verify.py` and compare with [the recorded output](replay.txt). It checks the rational margins, finite successor bookkeeping and small cyclic controls, not the asymptotic theorems by enumeration. The listed repository antecedents are pinned to the same revision in the [hash list](antecedents.sha256).

[jf]: https://github.com/jeanfelixM/open-math-agents/blob/21a60438428c648c1628e4da329c0d1feb13df8c/research/erdos-132/sharp/extremal.md
[davis]: https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/
[b1799]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md
[b1801]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/theorem.md
[single]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/one-shell.md
[b1997]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md
[b2466]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/convex-subset-inverse-threshold-2466/theorem.md
[b2483]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
[b2491]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/angular-alignment-convex-inverse-threshold-2491/theorem.md
[b2710]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md
