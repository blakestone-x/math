# A support-sensitive starting circle at five million sites

Let \(S\) consist of \(n\) distinct sites in the Euclidean plane. Write \(L\) for the number of distinct positive distances. Let \(U\) consist of sites incident to a pair realizing either of the two largest distances, and \(H\) be the largest number of members of \(U\) on a positive-radius circle.

**Theorem.** Suppose
\[
 n\ge 5\,000\,000,\qquad L\le n/2,
 \qquad\text{the second-largest distance occurs on more than }n
        \text{ unordered pairs}.
\]
Then \(|U|>2n/3\), and
\[
 \boxed{\displaystyle
 \frac{H}{n}>\min\left\{.024,\quad .009+.1125\left(\frac{|U|}{n}-\frac23\right)\right\}.}       \tag{1}
\]
In particular the following lower bounds are strict. The support thresholds refer to the original \(U\), before any thinning in the proof.

| Support fraction at least | \(2/3\) | \(.68\) | \(.70\) | \(.72\) | \(.80\) |
|---|---:|---:|---:|---:|---:|
| \(H/n\) greater than | \(.009\) | \(.0105\) | \(.01275\) | \(.015\) | \(.024\) |

The multiplicities at all smaller ranks are unrestricted. The theorem applies to hypothetical counterexamples to [Erdős–Pach #132](https://www.erdosproblems.com/132) in the size range: the diameter occurs at most \(n\) times, and if all other distances occur more than \(n\) times, then \((L-1)(n+1)+1\le n(n-1)/2\). It is a **starting circle** theorem, not by itself the rarity conclusion at this threshold. Terminating decimals are exact rationals.

We refine [2728][b2728]. The changes are to count contiguous witness blocks instead of individual missing edges, to charge actual diameter degrees back to the assigned diameter fans, and to keep two different powers of the edge-length square mass in the frame bound. The latter offsets losses for incongruent edges. We specify the earlier estimates used below, independently of the size threshold in that theorem.

## 1. Witnesses and contiguous blocks

Scale the two largest lengths to \(D>1\) and one. Write \(A\) for the diameter endpoints and \(B=U\setminus A\). As in [2728 §1][b2728], on any subset of \(m\) sites the unit count is at most \(3m/2\): a unit distance there, when present, is the diameter or the second-largest distance. This uses the planar diameter bound and [Vesztergombi's inequality](https://doi.org/10.1016/0012-365X(87)90027-6); for \(m\le4\) pair counting suffices for the unit bound. All unit pairs are on \(U\), so \(|U|>2n/3\).

Choose for each \(X\in U\) a witness \(P_X\) at distance \(D\) if \(X\in A\), and at distance one otherwise. Keep the assignment unchanged throughout. Each of \(A,B\) separately is strictly convex: the closed disk about the chosen witness through a site contains its whole class and the tangent strictly exposes that site. Remove any class of size below three, leaving \(Z\), \(u=|Z|\). At most two sites are lost. Put
\[
         x=u/n,\qquad x_0=.666,\qquad x>x_0,\qquad
         u\ge U_0=3330000>1824^2.
\]

Let \(f_A(T), f_B(T)\) count assignments to \(T\) from \(Z\) in the two classes. Each is at most \(H\). Write
\[
 \begin{aligned}
  e_A(T)&=(f_A(T)-4)_+,& E_A&=\sum_T e_A(T),\\
  e_B(T)&=(f_B(T)-2)_+,& E_B&=\sum_T e_B(T),
 \end{aligned}
\]
where \(s_+=\max(s,0)\). Use \(T\sim V\) for a diameter pair and \(d_T\) for the diameter degree, in the original set.

### Fan facts

On the circle centered at \(T\) through an assigned fan of a fixed class, all mutual distances are at most its radius. The fan thus lies on a short arc of angular width at most \(\pi/3\): relative to one member all directions are within \(\pm\pi/3\), and the extremes there are themselves at separation at most \(\pi/3\). The same holds for the full diameter neighborhood of \(T\). A disk of radius at most the circle radius, with different center and containing two such members, strictly contains their open minor arc. Indeed its intersection with the circle is a closed arc shorter than a semicircle with strict containment away from its endpoints.

Consequently **all assigned sites of either one class at a given witness are a cyclic block** in that class. For a group of at least two, all its sites between the extremes lie on the short arc. Take the extreme assigned sites on the short arc. Any other site of the class on the minor-arc side of the chord lies in the circular segment, since this whole class is in the witness disk. The witness disk of the other site contains both extremes. If centered elsewhere it would strictly contain that site: the entire segment except the two endpoints lies strictly inside, by the arc observation and strict convexity of the disk. The other site must therefore have the same witness. The sites between the two extremes on this side in the polygon order are exactly the sites on this side of the chord, since the class is strictly convex. If there are none the endpoints are adjacent. This proves the block assertion, including wrap. It also applies to the **full** diameter neighborhood in \(A\), by choosing its extremes and using the same test even if not all its members were assigned there.

An intermediate diameter neighbor of \(T\) in the full arc order is a diameter leaf: any other diameter witness would give a different diameter disk through that neighbor and containing the extremes. Nor can it receive an assignment from \(B\), since the unit disk of such a site would contain both extremes. Thus
\[
     d_T\le f_A(T)+2 .                                         \tag{2}
\]
Indeed every intermediate neighbor is forced to choose \(T\); if \(A\) was removed there is only one diameter. Also among diameter neighbors of \(T\), at most two receive assignments from \(B\), and at most three from \(A\): only \(T\) itself could choose any of the intermediate neighbors as a diameter witness.

The deletion budget from [2728, (1)][b2728] here reads
\[
               E_A+E_B/3 < |U|-2n/3\le u-x_0 n .                \tag{3}
\]
For clarity, remove from \(U\) all assigned \(B\)-sites strictly between their fan extremes and the assigned \(A\)-sites with at least two assigned fan members on each side. These sites are disjoint by the assignment rule, totaling \(E_B+E_A\). Here the counts use only assignments from \(Z\), including when one class was discarded. A removed \(B\)-site has only its witness as unit neighbor by the open-arc observation. A removed \(A\)-site has none: given any other site \(V\) than its witness \(T\), at most one fan member is a diameter neighbor of \(V\), since the two possible intersections of the \(D\)-circles about \(T,V\) are separated by \(\sqrt{4D^2-|T-V|^2}>D\). Hence the unit disk about \(V\) contains a predecessor and a successor and strictly contains the removed \(A\)-site. The witness \(T\) itself is at distance \(D\). The unit count thus gives \(n<E_B+3(|U|-E_A-E_B)/2\), proving (3) with the rounding \(|U|\le u+2\).

## 2. From unusable blocks to the lower moment

At a pin \(X\in Z\), exclude an anchor \(Y\in Z\) by any of the tests of [2710 §1][b2710]:
\[
\begin{array}{ll}
 X=Y\text{ or }|X-Y|\ge1;\\
 P_X\sim P_Y &\text{and }(X\in B\text{ or }Y\in B);\\
 P_X\sim Y &\text{and }X\in B;\\
 X\sim P_Y &\text{and }Y\in B .
\end{array}                                                       \tag{4}
\]
In the second row the diameter test is required in either case.

The first row costs at most \(6u\) ordered pairs by the diameter and unit bounds on \(Z\). For the next row, by the extreme-neighbor facts,
\[
 \begin{aligned}
  \sum_{T\sim V} f_A(T)&\le9+\sum_{T\sim V}e_A(T),\\
  \sum_{T\sim V} f_B(T)&\le\min\{2H,4+\sum_{T\sim V}e_B(T)\}
 \end{aligned}
\]
at fixed \(V\); the 9 allows \(4+4\) and the single assignment by \(V\). Multiplying by \(f_B(V)\), summing over \(V\), and interchanging the order in the excess terms bounds the second row by
\[
             2(9u+2H E_A)+(4u+2H E_B).
\]
In particular the sum involving \(e_A(T)\) after interchange is at most \(\sum_T e_A(T)\cdot 2H\), and similarly for \(e_B\). The factor two is for mixed-class orders. By (2) the last two rows together cost at most
\[
             2\sum_T f_B(T)d_T \le 12u+2H E_A .
\]

Indeed \(d_T\le6+e_A(T)\), and \(f_B(T)\le H\).

Use the \(u\) directed consecutive edges in the counterclockwise cycles of the retained classes. By the monotone-list lemma of [2710 §1][b2710] the usable anchors of a class form at most two linear lists in the induced cyclic order at each pin, one increasing and one decreasing strictly in distance. The lemma uses just the assigned witnesses and (4), not a size threshold. Retain edges with both endpoints usable and consecutive in one such list in forward order. Their pins are strictly on the left.

The first row loses at most \(12u\) edge occurrences. In the other rows, count **one** start per excluded anchor plus at most one extra per block: a cyclic block of \(j\) vertices touches at most \(j+1\) edges. At each pin row two uses at most five blocks (at most three receiving \(A\)-assignments and two receiving \(B\)-assignments among the diameter neighbors of \(P_X\), each group contiguous). Row three uses at most one, the full diameter neighborhood in \(A\). Row four uses at most two, by the extreme-neighbor fact at \(X\). Overlap between any of these blocks can only reduce the loss. At most four further starts per pin are lost at list ends. The total loss is at most
\[
         (12+22+12+8+4)u+6HE_A+2HE_B
             \le76u+6H(u-x_0 n)
\]
by (3), with spare linear terms.

For a retained edge at a pin take the ordered pair of its two distance ranks among the \(L\) lengths. Let \(E\) count ordered equalities of these profiles, including self-pairs. As in [2728 §2][b2728], set
\[
 \phi=1-76/u-6H(u-x_0n)/u^2 .
\]
There are at least \(\phi u^2\) occurrences. Their positive absolute rank gaps \(j\) sum to at most \(4L\) per pin by telescoping in at most four lists. Weight profiles by \((8-j)_+\); the total occurrence weight is at least \(8\phi u^2-4Lu\), whereas the sum of squared weights over distinct profiles is at most \(2L\sum_{j=1}^7(8-j)^2=280L\). Thus whenever \(8\phi-2/x>0\), Cauchy–Schwarz and \(L\le n/2\) give
\[
                      E/u^3\ge x(8\phi-2/x)^2/140 .             \tag{5}
\]

## 3. A nonlinear upper moment

Partition the \(u\) directed edges by length. Write \(t_i\) for the sizes of the classes of equal length and \(P=\sum_i(t_i/u)^2\). Put
\[
 T=100,\quad \alpha=13/5,\quad b_p=\alpha/(\alpha^2-p)\quad(p=2,4).
\]
We claim
\[
\begin{aligned}
 E/u^3 \le{}&
 \sqrt{\,2/u+2(H/u)^2+
                  (4P^{5/4}+2\sqrt2\,P^{3/2})/\sqrt u\,}\\
 &+(1-P)\left(H/u+2T^2/(3u)+\alpha T/(4\sqrt u)\right)\\
 &+8/u+4/T+
         4\alpha\big(b_4^2+b_2^2(1+b_2^2)\big)/\sqrt u .       \tag{6}
\end{aligned}
\]

Here are the exact inputs from [2728 §§3–4][b2728]. They are the estimates before its §5 substitution of constants, and **do not use** its lower bound (4) or its assumption \(H\le .013n\).

* For equal-length edges, the frame proof there (compare [2703 §2][b2703]) bounds the square of their normalized contribution by
\[
 \frac{2u^3+\sum_i(4u t_i^{5/2}+2uH^2t_i+2\sqrt{2u}\,t_i^3)}{u^4}.
\]
Indeed each directed edge angle occurs at most twice in a length class, using the two strictly convex cycles. A matched pin has a specified side, and inverse images of an endpoint of a common template, when on a circle, are distinct sites of \(Z\) so number at most \(H\). These are the geometric hypotheses of that frame count here. Instead of bounding both powers by \(P\), use
\[
 \sum_i (t_i/u)^{2r}\le P^r\qquad(r\ge1)
\]
with \(r=5/4,3/2\), giving the radical in (6).
* For unequal-length edges use [2728, (6), (8), (10), (11)][b2728] with the indicated \(T,\alpha\). There are exactly \((1-P)u^2\) initial ordered edge pairs of different lengths. As in that proof, pair lists of the same monotonicity, at most eight list pairs and each list used at most twice. With successive equal profiles in such a pair, positive forward gaps \(j,k\) in the cycles carry weight \((1-(j+k)/T)_+\), losing at most \(8/u+4/T\) by list ends and telescoping. The total lag weights for two unrestricted gaps and a partial bijection of gaps are bounded by \(T^2/6,T/4\) respectively for every \(T>0\) by [2710 §1][b2710]. The partial bijection in [2728 §3][b2728] uses only that each cycle is strictly convex, no line meets \(Z\) in more than four sites, and matches stay within the two ordered lists: more than four pin pairs force the affine map of anchors whose action on two supporting lines fixes the second gap given the first. Thus transitions with at most \(\alpha\sqrt u\) pin pairs cost at most \((1-P)(2T^2/(3u)+\alpha T/(4\sqrt u))\). In the remaining transitions the conics through more than \(\alpha\sqrt u>8\) sites are nonsingular. The bounds for nonscalar conics and primary/secondary circle centers of [2728 §4][b2728] thereupon give at most \((1-P)H/u+4\alpha(b_4^2+b_2^2(1+b_2^2))/\sqrt u\). Those bounds require \(\alpha>2\), a population bound \(H\) on circles in \(Z\), and at most four edges of any one unoriented direction, all as here. Changing the lag scale from 120 to 100 imposes no new restriction: the last counts use only a weight at most one and a single successor per current match.

Together these give (6).

## 4. Uniform rational comparison

Suppose (1) fails. Put
\[
      z=\min\{x,.8\},\quad h=.009+.1125(z-x_0),\quad q=h/z .
\]
Then \(H/n\le h\), since \(x-x_0\ge |U|/n-2/3\) if \(x\le .8\), while \(h=.024075>.024\) if \(x\ge .8\). We have \(H/u\le q\), \(q\ge .009/.666\) by monotonicity in \(z\), and \(h<.025\).

### Upper bound

With \(U_0=3330000,\ R_0=1824\), we have \(u\ge U_0>R_0^2\) and
\[
 \begin{aligned}
  2T^2/(3U_0)+\alpha T/(4R_0)&<.0377,\\
  8/U_0+4/T+4\alpha\big(b_4^2+b_2^2(1+b_2^2)\big)/R_0&<.0473 .
 \end{aligned}
\]
For the square root in (6), put \(a=4/R_0,\ b=2.829/R_0,\ \theta=.79\), noting \(2\sqrt2<2.829\). Weighted arithmetic-geometric mean gives
\[
 \begin{aligned}
 P^{5/4}&\le 3\theta P/4+P^2/(4\theta^3),\\
 P^{3/2}&\le \theta^2 P/2+P^2/(2\theta^2).
 \end{aligned}
\]
The following three rational inequalities hold already at \(q=.009/.666\), and their right sides increase relative to the left sides thereafter:
\[
 \begin{aligned}
  2/U_0+2q^2&\le(1.416 q)^2,\\
  3a\theta/4+b\theta^2/2&\le 2(1.416 q)(q+.0377),\\
  a/(4\theta^3)+b/(2\theta^2)&\le(q+.0377)^2 .
 \end{aligned}
\]
Thus the radical is at most \(1.416 q+(q+.0377)P\). In (6) the linear terms in \(P\) cancel, giving
\[
                           E/u^3 < .085+2.416q.                \tag{7}
\]

### Lower bound and the overlap of the ranges

Since \(608/u<.0002\), we have
\[
 \sqrt x(8\phi-2/x)\ge F_h(x),
 \qquad F_h(v)=\sqrt v\left(7.9998-\frac2v-48h\frac{v-x_0}{v^2}\right).
\]
For fixed \(h\) as above, \(F_h\) is positive and increasing on \([x_0,1]\): it starts positive, and
\[
 2v^{5/2}F_h'(v)=7.9998v^2+(2+48h)v-144h x_0
\]
is positive already at \(v=x_0\), using \(h<.025\). Hence (5) holds and yields \(E/u^3\ge F_h(z)^2/140\), which covers also \(x\ge .8\).

To compare with (7) write \(y=z-x_0\in[0,.134]\) and \(h=.009+.1125y\). Then
\[
\begin{aligned}
 140z^3\big(F_h(z)^2/140-.085-2.416q\big)
     &=(7.9998z^2-2z-48hy)^2-140z^2(.085z+2.416h)\\
     &>.046-.315y+1.64y^2-7.2y^3>0 .
\end{aligned}
\]
The first inequality is coefficientwise after expansion (the quartic coefficient is positive); for the second use \(.046>.315\cdot.134\) and \(1.64>7.2\cdot.134\). This contradicts (7), proving (1).

**Reproduction.** Run `python3 -IB verify.py` and compare with [the recorded output](replay.txt). The checker verifies the rational comparisons and finite controls of the block count, not the geometric theorem by enumeration. [Antecedent hashes](antecedents.sha256) refer to [this repository revision](https://github.com/blakestone-x/math/tree/d019f216e70a42478e449460eea8127833918531).

[b2728]: https://github.com/blakestone-x/math/blob/d019f216e70a42478e449460eea8127833918531/Erdos-132-convex-lattice/weighted-bisector-seed-2728/theorem.md
[b2703]: https://github.com/blakestone-x/math/blob/d019f216e70a42478e449460eea8127833918531/Erdos-132-convex-lattice/shell-collision-cutoff-2703/theorem.md
[b2710]: https://github.com/blakestone-x/math/blob/d019f216e70a42478e449460eea8127833918531/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md
