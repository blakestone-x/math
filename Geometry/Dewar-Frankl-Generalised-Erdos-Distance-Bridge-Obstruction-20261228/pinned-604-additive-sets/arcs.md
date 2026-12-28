# What consecutive points on pinned circles force

28 December 2026 · AI-assisted research draft for independent review

Consider [Erdős 604](https://www.erdosproblems.com/604). If $\max_x D_x(P)=o(n/\sqrt{\log n})$, then **almost every consecutive pair**, counted across all pinned circles, has a perpendicular bisector containing far more than $\log n$ pins and reflecting far more than $(\log n)^2$ ordered pairs. Here $D_x(P)$ counts positive distances from $x$ to $P$. The very same ordered pair must recur consecutively at far more than $\log n$ pins, with a short chord at each one. Looking at several different separations in circular order yields a further logarithmic gain for a family of moment tests.

These are necessary conditions and sufficient tests, with no resolution of the unrestricted problem. The [earlier bisector note](bisectors.md) uses a second point drawn uniformly on the circle. Its bounds of order $\sqrt{\log n}$ and $(\log n)^{3/2}$ concern that different experiment. Our proof adapts the circular-arc crossing method of L. A. Székely, *Crossing numbers and hard Erdős problems in discrete geometry*, Combinatorics, Probability and Computing **6** (1997), 353–358. The other incidence input is the real Szemerédi–Trotter theorem.

## 1. Tests at the sharp scale

Allow sets $X,Y$ of at most $n$ points each in the Euclidean plane. They can coincide. Write $L=\log(2n)$. For each perpendicular bisector $\ell$ of a distinct pair in $Y$, put $h_\ell=|X\cap\ell|$. For $h_\ell>0$ put

$$
 w_\ell(t)=\frac1{h_\ell}\sum_{x\in X\cap\ell}
 \#\{(y,z)\in Y^2:y\ne z,\ \operatorname{bis}(y,z)=\ell,\ |y-z|\le t|x-y|\}.
$$

Write $w_\ell=w_\ell(2)$ for the full ordered reflection count. At fixed $x$, every pair in this definition is equidistant from $x$. The weights are independent of any subsequent selection of arms. We will use the finer count
$$
 s_{yz}(t)=\#\{x\in X: |x-y|=|x-z|,\quad |y-z|\le t|x-y|\},
 \qquad
 B_\ell(t)=\sum_{\operatorname{bis}(y,z)=\ell}s_{yz}(t)^2 .
$$
Here and below sums over bases use ordered distinct points of $Y$. Thus $B_\ell(t)$ counts two pins for a common short chord, allowing repeated pins. Since $s_{yz}(t)\le h_\ell$, we have $B_\ell(t)\le h_\ell^2 w_\ell(t)$, with equality at $t=2$.

Use just the lines in

$$
             \mathcal B=\{\ell:\sqrt L\le h_\ell\le \sqrt n/L^{1/4}\}.
$$

Each of the following conditions suffices for **every** set of at least $\delta n^2$ directed arms $(x,y)\in X\times Y$, $x\ne y$, to determine $\gg_\delta n^2/\sqrt L$ distinct pairs $(x,|x-y|)$. Constants can also depend on those in the hypotheses.

1. On lines in $\mathcal B$ with $h_\ell\ge L$, we have $w_\ell(1/\sqrt L)=O(L h_\ell)$. This includes the simpler hypothesis $\max_\ell w_\ell=O(L^2)$.
2. Fix $0\le a<1/2$, put $u_\ell=w_\ell(L^{-a})$, and suppose
   $$
        \sum_{\ell\in\mathcal B:\ u_\ell\ge L h_\ell} B_\ell(L^{-a})
                       =O\big(n^2 L\log(2L)\big).                       \tag{1}
   $$
   For $a=1/2$ the same test works with right side $O(n^2 L)$.
3. In particular any single one of
   $$
   \sum_{\ell\in\mathcal B} h_\ell^2 w_\ell\ll n^2 L\log(2L),\qquad
   \sum_{\ell\in\mathcal B} h_\ell w_\ell^2\ll n^2 L^2\log(2L),\qquad
   \sum_{\ell\in\mathcal B} w_\ell^3\ll n^2 L^3\log(2L)
   $$
   works. Indeed $B_\ell(L^{-a})\le h^2 u\le h u^2/L\le u^3/L^2$ on the restricted sum in (1). The cubic test allows an extra factor of order $\log L$ over applying Markov's inequality to the former power-tail criterion with third moment.

With $X=Y=P$ this proves the strong pinned order on these classes. Section 5 extends the tests to dense families of drawings of trees and, subject to the separate bridgeless theorem, arbitrary connected graphs.

## 2. A bound for several steps in circular order

Take any nonempty set of arms $\mathcal A\subset X\times Y$ of positive lengths. Let $D_x$ be the number of different lengths at $x$ among the selected arms, and write

$$
             m=\sum_x D_x=\rho n^2 .
$$

On each of these $m$ circles order the selected targets counterclockwise. For integer $j\ge1$, use circles with at least $2j$ selected targets. From every such target $y$ take the directed arcs to its $d$-th successors $z$ for all $j\le d<2j$. Call these the comparisons at $j$, counting a triple $(x,y,z)$ once. They number between $j(|\mathcal A|-2jm)$ and $j|\mathcal A|$.

**Claim.** For every fixed $\epsilon>0$ there exist $c,c_0>0$ and $C>0$ such that for sufficiently large $n$, $0<\rho\le c_0$ and $1\le j\le c_0/\rho$, all but at most $\epsilon n^2 j$ of the comparisons at $j$ have, with $\ell=\operatorname{bis}(y,z)$,

$$
 \frac{c}{j\rho^2}\le h_\ell\le C\sqrt{n\rho},\qquad
 |y-z|\le Cj\rho\,|x-y|,\qquad
 \frac{w_\ell(Cj\rho)}{h_\ell}\ge \frac{c}{\rho^2}.                  \tag{2}
$$

Moreover the comparisons satisfying (2) can be retained in groups of size at least $c/(j\rho^2)$ with the same **ordered** pair $(y,z)$ at distinct pins, still with total loss at most $\epsilon n^2 j$. In each group the step belongs to the same window at every pin. For $j=1$ the targets are consecutive in the indicated order at all these pins.

The constants are uniform over all choices of arms. No randomness of the selected targets is assumed.

### Few pins on the bisector

Let $E_H$ be the size of **any** subfamily of the comparisons at $j$ using each ordered pair $(y,z)$ at most $H$ times, $H\ge1$. This includes the set with $h_\ell\le H$. Then

$$
      E_H\ll n^2 j\left(\frac Hn+(Hj\rho^2)^{1/3}\right).           \tag{3}
$$

Keep each point of $Y$ independently with probability $p=1/(2j)$. Draw an arc counted in $E_H$ if both endpoints survive and none of the intervening selected targets on this circle survive. This happens with probability $p^2(1-p)^{d-1}\gg j^{-2}$. The drawing on the $v$ surviving targets has $e$ edges, parallel multiplicity at most $2H$ by the two directions of an unordered pair, and at most $O(m^2)$ crossings. Indeed the surviving arcs on one circle have disjoint interiors. Distinct circles meet at most twice. A surviving vertex might lie inside an arc of a circle on which it was never selected. In small disjoint disks around all contacts and vertices, keep the incident ends at their vertex and route each passing arc around the vertex. One can use a chord for each passing arc and radial segments for ends, moving boundary ports slightly in order to avoid degeneracies. Each pair of circles contributes only boundedly many crossings per meeting, and a vertex with no incident edges needs no crossings.

For clarity, if parallel multiplicity is bounded by an integer $M$ and there are $Z$ crossings then
$$
                   e\ll Mv+(M v^2 Z)^{1/3}.
$$
Give the edges of each unordered endpoint pair distinct uniformly random labels from $1,\ldots,M$, independently across pairs. The subdrawing of label 1 is simple with expected edge count $e/M$ and expected crossings at most $Z/M^2$. Use the simple crossing lemma and concavity. The simple bound follows by taking a crossing-minimizing drawing, where adjacent edges need never cross, sampling vertices at rate $6v/e$ when $e\ge6v>0$, and using planar deletion to bound sampled edges by three times sampled vertices plus sampled crossings.

Take expectations with $M=\lfloor 2H\rfloor$ and use $\mathbb E v\le n/(2j)$, $\mathbb E v^{2/3}\le(\mathbb E v)^{2/3}$. Comparing to $\mathbb E e\gg E_H/j^2$ gives (3). Thus $E_H$ costs an arbitrarily small multiple of $n^2j$ at
$$
                H=\min\{\sqrt n,\ c_1/(j\rho^2)\}
$$
by choosing $c_1$ sufficiently small, then $c_0$ small enough that $H\ge2$. We use this deletion at the end.

### Too many pins, or too few short reflections

The rich-line bounds we use are
$$
 \sum_{h_\ell\ge R}h_\ell\ll n^2/R^2+n\quad(R\ge2),\qquad
 \sum_{H<h_\ell\le\sqrt n}h_\ell^2\ll n^2/H\quad(H\ge2).
$$
Indeed Szemerédi–Trotter gives $O(n^2/R^3+n/R)$ lines above the threshold, then its incidence bound on this whole family gives the first estimate. The second follows by dyadic summation.

First discard all pins with $D_x>A\rho n$, losing at most $n^2j/A$ comparisons. For a fixed pin, circle, line through the pin and step $d$, at most **two** directed arcs have that bisector. In angular coordinates with the line at angles $0,\pi$, a source at angle $\theta$ must go to $-\theta$ modulo $2\pi$. Within each open half-circle the counterclockwise intervals from source to image are strictly nested. Two such reflected pairs cannot have the same number of selected targets in their open intervals. Points on the line itself cannot be sources.

Thus lines with $h_\ell\ge R=B\sqrt{n\rho}$ cost at most
$$
               O\big(A j\rho n(n^2/R^2+n)\big)
             = O\big(A j n^2(B^{-2}+\rho)\big)
$$
on the retained pins. If $A\rho n<1$ there are no retained comparisons. Otherwise choose $B$ large relative to $A,\epsilon$ so $R\ge2$, then $c_0$ small enough that $R\le\sqrt n$ and the displayed cost is small. Thus all remaining lines have $h_\ell<\sqrt n$.

For each step $d$ on one circle, the sum of all directed angles traversed from sources to successors is $2\pi d$, by counting circular gaps. The sum over the window and the $m$ circles is $O(mj^2)$. Since the chord divided by the radius is at most the traversed angle, the comparisons failing the chord bound in (2) cost $O(n^2j/C)$. Choose $C$ sufficiently large, also with $C\ge B$.

Among the remaining comparisons, consider only lines with $h_\ell>H$. These exist only if $H=c_1/(j\rho^2)$. On such lines the comparisons with $w_\ell(Cj\rho)<c_2 h_\ell/\rho^2$ cost at most
$$
 \sum_{\substack{H<h_\ell\le\sqrt n\\w_\ell(Cj\rho)<c_2h_\ell/\rho^2}}
      h_\ell w_\ell(Cj\rho)
 \ll \frac{c_2 n^2}{\rho^2 H}
 =\frac{c_2}{c_1} n^2j .
$$
Choose $c_2$ sufficiently small. Finally group all remaining comparisons by ordered $(y,z)$ and delete every group of size at most $H$. Taken together they cost at most the bound (3). This deletion also disposes of all lines with $h_\ell\le H$. In any surviving group $h_\ell>H$, so $H=c_1/(j\rho^2)$ and we may put $c=\min(c_1,c_2)$. This proves (2). For a check of the powers, if $|\mathcal A|\ge\delta n^2$ and $\rho$ is small, the lower and upper bounds for $h$ at $j=1$ already imply $\rho\gg_\delta n^{-1/5}$. Our use of crossing numbers is to obtain the restrictions on the bisectors.

## 3. Summing disjoint windows

Assume $|\mathcal A|\ge\delta n^2$. Choose $\epsilon=\delta/4$, reducing $c_0$ so $2c_0\le\delta/4$. For every $1\le j\le c_0/\rho$ at least $\delta n^2 j/2$ comparisons obey (2). In particular the first step forces
$$
              h_\ell\gg_\delta\rho^{-2},\quad
              w_\ell(C\rho)/h_\ell\gg_\delta\rho^{-2},\quad
              w_\ell(C\rho)\gg_\delta\rho^{-4}
$$
on that many comparisons. On a sequence with $\rho=o(L^{-1/2})$ this contradicts test 1. Taking $\epsilon$ arbitrarily small proves the claim about almost every consecutive pair, where a singleton contributes no comparison.

Use any integer $J$ between $1$ and $c_0/\rho$, and any $t\ge CJ\rho$. Put
$$
 \mathcal S(J,t)=
 \{\ell:c/(J\rho^2)\le h_\ell\le C\sqrt{n\rho},\
                    w_\ell(t)\ge c h_\ell/\rho^2\}.
$$
We obtain
$$
       \sum_{\ell\in\mathcal S(J,t)}B_\ell(t)
             \gg_\delta n^2\rho^{-2}\log(2J).                         \tag{4}
$$
Indeed take $j=1,2,4,\ldots\le J$ and give each retained comparison weight $s_{yz}(t)$. Its group gives $s_{yz}(t)\ge c/(j\rho^2)$. Each window contributes $\gg_\delta n^2/\rho^2$. A directed triple $(x,y,z)$ occurs in just one window because its circular step is uniquely determined on the original selected circle. For each ordered pair $(y,z)$, at most $s_{yz}(t)$ such triples are available across all windows, proving (4). In fact, writing $b_j(y,z)$ for the retained group sizes, the proof gives $\sum_j\sum_{y,z} b_j(y,z)^2\gg_\delta n^2\rho^{-2}\log(2J)$, counting only ordered pairs of pins in the same window.

To prove test 2 suppose along a subsequence that $\rho\sqrt L\to0$. Take $t=L^{-a}$ and $J=\lfloor b t/\rho\rfloor$ with $0<b\le\min(c_0,1/C)$. Eventually $J\ge1$, and $\mathcal S(J,t)$ is contained in the line set in (1). For $a<1/2$, $\log(2J)\gg_a\log(2L)$, so (4) contradicts (1). At $a=1/2$ using just $J=1$ gives the asserted variant. Test 3 follows as in §1.

## 4. What is counted

When $X=Y=P$ and the full reflection weight is used, $\sum h_\ell^2 w_\ell$ counts ordered bases $(y,z)$ with distinct endpoints and two pins, possibly equal, seeing equal radii to those endpoints at each pin. Ordinary Cauchy–Schwarz on all comparisons would give only $\gg n^2/\rho^2$ for a dense family. Formula (4) supplies a $\log(1/\rho)$ gain at fixed $t>0$, even after restrictions on the bisector. Counting the same comparisons at several scales would lose this gain.

For example a further consequence at $j=1$ is that a bound $\sum_{\ell\in\mathcal B} w_\ell(1/\sqrt L)^p=O(n^2 L^{2p-3})$ suffices for any fixed $p>3$. Indeed each good comparison contributes $w_\ell(1/\sqrt L)^{p-1}/h_\ell\gg_\delta\rho^{-(4p-6)}$ on a failing sequence, and a line supports at most $h_\ell w_\ell(1/\sqrt L)$ comparisons. For full weights $2p-3$ exceeds the former sufficient exponent $3(p-1)/2$ from the power tail. These comparisons of hypotheses do not establish the optimal moments for planar configurations.

## 5. Dense graph families

Under any test of §1, for every fixed $\eta>0$ we can delete at most $\eta n^2$ positive arms of $X\times Y$ and leave at most $K_\eta\sqrt L$ arms at **each** pin and radius. Otherwise the arms on fibers larger than $K_\eta\sqrt L$ give a dense family with at most $n^2/(K_\eta\sqrt L)$ pin–radius pairs, impossible for $K_\eta$ sufficiently large. Delete those whole fibers.

Let a fixed connected simple graph $G$ have $v$ vertices and $b$ bridges. Give each vertex its own set of $n$ allowed positions. Specify a root vertex, contract the components left after deleting bridges and direct the resulting tree away from the root. Assume a test of §1 on the two allowed sets of each bridge in this direction. Then every family of at least $\delta n^v$ injective drawings gives
$$
                \gg_{G,\delta} n^{v-1}/L^{b/2}
$$
distinct labeled edge-length records, with the same dependence on the tests as above. At least $\gg_{G,\delta}n$ root images each give that order within the family. **Trees require only §1.** For a nonsingleton component use [Theorem 1 of the dense bridgeless manuscript](../beyond-bridgeless/dense.tex), a separate proof candidate with its own inputs.

Indeed make the preceding arm deletions on each bridge. On each nonsingleton component use that theorem with the local root at the entering attachment, or the specified root in the first component. Apply it on the union of the allowed domains of its $s$ vertices, of size at most $sn$, choosing error $\eta/s^s$. At most $\eta n^s$ local injective assignments are lost, and a record with prescribed local root now leaves boundedly many retained assignments. Singletons have this property without any deletions. With $\eta$ small relative to $\delta,G$, at least $\delta n^v/2$ given drawings survive by a union bound. Fixing the root image and record leaves $O_{G,\delta}(L^{b/2})$ possibilities, by traversing the components and using the retained arm bound once per bridge. At least $\delta n/4$ root images support at least $\delta n^{v-1}/4$ surviving drawings each. This proves both claims.

## 6. Verification and gap

Run [check_arcs.py](check_arcs.py) with Python 3.10+ and assertions enabled. Compare against [arcs-results.txt](arcs-results.txt). It checks circular ordering, reflection multiplicity, thinning probabilities, disjoint windows and the two-pin count for short chords using integer and rational calculations. These are finite diagnostics. They do not verify the asymptotics or the external graph input.

The tests leave open configurations with many rich axes carrying many short reflected pairs. One question is whether, after trimming to positive density, the short reflections on those axes can be shown to concentrate on a structured subset where the [bounded-doubling approach](bounded-doubling.md) applies. The incidence estimates here do not establish such a structure theorem.
