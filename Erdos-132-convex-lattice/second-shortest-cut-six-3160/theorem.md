# The second shortest length at an occupied six-path, and the bare one-pin case (3160)

Let \(n\ge19\) distinct planar sites have greatest two distances \(D>1\) and one, after scaling. Write \(\mu(r)\) for unordered multiplicity; a realized distance is **rare** when \(\mu(r)\le n\). Let the two shortest distances be \(m<\lambda\). The active sites \(A\) have diameter mates. Of the remaining sites, called isolates, \(B\) consists of those with a unit partner anywhere in the set, and \(I\) of the others, called pins. A cut is a unit pair of isolates.

Suppose the diameter graph apart from isolates is one tree retaining a path \(P_0,\ldots,P_5\) after suppression of only the strictly intermediate diameter mates in their fans. Write \(u\) for the number of these true leaves, \(a=|A|=6+u,\ i=|I|\). A bare path has \(u=0\). Assume there is **at least one cut**.

**Theorem.** For a bare path with exactly one pin there are two distinct rare distances. There is no bound on the number of lengths or cuts.

**Structural conclusion.** More generally, under the indicated retained path and cut hypotheses, if two rare distances fail to exist, then
\[
          D<1.172,\qquad D-1<m<.182,\qquad \lambda\le\sqrt3\,m.     \tag{1}
\]
At that second-shortest length:

* at most five pairs within \(B\) are not sides of its convex polygon;
* each active site has at most two partners in \(B\);
* each pin has at most five partners in \(B\).

These statements also allow omitted mates and multiple pins. We do not claim the latter configurations all impossible. The argument is analytic and counts the original distances throughout. The skipped-side idea is related to [1917, §2][1917], but we will not assume a matching or the critical minimum identity used there.

## 1. What the cut and selections give

Assume a failure. The diameter is rare, and every other length occurs at least \(n+1\) times. By [3136][3136] only \(n\ge25\) needs consideration. At a selected pivot \(P_j,\ 1\le j\le4\), an actual isolate is unit from \(P_{j-1},P_{j+1}\). By [3145][3145] its displacement from \(P_j\) is \(m>D-1\). Use [1960][1960] and [3136, §2, (2)][3136] for the original unit ledger:
\[
                 u+i+g+e\le b\le4,                              \tag{2}
\]
where \(g\ge1\) counts components of the cut graph on its endpoints, \(e\ge0\) counts missing switch and outer-arm units, and \(b\) counts selected pivots. Indeed the unique jump is occupied, and each double-supported isolate off the cuts uses a selected seam. Thus \(u+i\le3,\ |B|\ge16,\ b\ge1\).

Put \(\sigma=D-1,\ p=D^2-1\). All selections have the same span \(z\) between their supports, and the same turn \(t\), since the near displacement
\[
          m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},\qquad
          z=2D\sin(t/2)<1
\]
increases strictly with \(z\). In particular
\[
             p=m^2+2m\sqrt{1-z^2/4}>m^2+\sqrt3\,m,\qquad
             m<w:=\sqrt{D^2-1/4}-\sqrt3/2<2\sigma/\sqrt3.         \tag{3}
\]
We use the local path formulas of [2265, §§1–3][2265] and [2267, §2][2267]. The alternating diameter vectors \((-1)^j(P_{j+1}-P_j)\) turn successively through positive angles \(t_1,\ldots,t_4\) in one sense. The retained spans \(z_j=2D\sin(t_j/2)\) are strictly below one by the same-side cut lens, so \(t_j<\pi/3\). The four turns, with one selected cut vector inserted after the terminal vector and before the reversed first vector, fit in a half-turn. This uses only crossing of each diameter with the cut and the two ordered chains separated by it; the six retained sites and two cut ends suffice for these angular comparisons even when other mates are present. Exchanging heads at either end gives a vector sum of norm at most two, since a cut endpoint is within one of all sites. Consequently, with \(U=\sum t_j\),
\[
   U+2\gamma\le\pi,\qquad \gamma=\arccos((3-D^2)/(2D)).
\]
Ptolemy on three consecutive diameter edges gives \(z_jz_{j+1}\ge D\sigma\). Hence each adjacent pair of turns sums to at least \(2\tau\), where
\[
             \tau=2\arcsin\sqrt{\sigma/(4D)}
                  =\arccos((1+1/D)/2),
\]
using \(\sin v\sin w\le\sin^2((v+w)/2)\). Thus \(4\tau+2\gamma\le\pi\). Both terms increase with \(D\), and at \(D=1.172\) we have \(\cos^2\gamma<4\cos^2\tau(1-\cos^2\tau)\), with \(\gamma,2\tau\) acute there. This proves \(D<1.172\). In particular \(m<.2\).

For any \(Y\in B\) choose a unit partner \(W\) and put \(N_Y=Y-W\). The partner may be another isolate. For every other isolate \(Z\) we have
\[
 N_Y\cdot(Y-Z)\ge |Y-Z|^2/2,\qquad
 |N_Y-N_Z|\le D+|Y-Z|\quad (Z\in B).                            \tag{4}
\]
In particular these are strictly exposing unit normals among the isolates. A minimum pair in \(B\) is a boundary side even on the hull of all isolates, by the local argument of [3136, §2][3136]. Indeed a site on either open side sees the minimum chord at angle at most \(60^\circ\), so the normal arc on that side exceeds \(120^\circ\) by the two base angles and strict exposure. Skips on both sides violate \(D+m<\sqrt3\); another isolate on the line outside the chord would contradict exposure, or on the chord contradict separation.

By [2787, Theorem A][2787] active minimum pairs join consecutive true leaves of a common mate, at most \(u\) pairs. At any active site with a fixed diameter mate the rays to isolate minimum partners make angle at most \(t/2\) with the mate ray: the cosine is at least
\((p+m^2)/(2Dm)=\cos(t/2)\). Hence there is at most one such partner, including pins. If \(b=1\), (2) gives \(u=i=0\), so the minimum count is at most \(|B|+a=n\). Thus \(b\ge2\).

**Tightening the scale.** If \(m\ge.182\), (3) gives \(D>1.161\). Consequently \(\sigma/D>.138\) and
\(\gamma\ge\sqrt{(D+3)\sigma/D}>.75\). Also
\[
    z^2=4-((p-m^2)/m)^2
        \ge 4-\big((1.172^2-1-.182^2)/.182\big)^2>.7^2,
\]
so \(t>z/D>.59\). In the two adjacent pairs of turns \(12,34\), either there is a pair of selected turns, giving \(U\ge 2t+2\sqrt{\sigma/D}\), or one selected turn in each, giving \(U\ge2(t+.138/t)\) by the span products and \(z_j\le Dt_j\). Since \(v+.138/v\) increases for \(v\ge.59\), in both cases \(U+2\gamma>22/7\). This proves \(m<.182\).

## 2. Contact rays at a pin

Write \(\beta=2\arcsin(m/2)\). The normals of any group of minimum contacts in \(B\) at one pin lie in an arc shorter than \(90^\circ+\beta<120^\circ\). Indeed their mutual chords by (4) are at most
\[
            D+2m<2\sin(45^\circ+\beta/2)
             =\sqrt2(\sqrt{1-m^2/4}+m/2).                      \tag{5}
\]
It suffices to test \(D=1.172,\ m=.182\), since the right side has derivative below one in \(m\); there use \(\sqrt{1-.182^2/4}>.9958,\ \sqrt2>1.414\). For pairwise smaller angular distances below a bound less than \(120^\circ\), lift about one direction: any larger spread in the lift would also violate the pairwise bound by taking its complement.

We will also use the following estimate when \(m\le\rho\le\sqrt3m\). The normals of the \(B\)-targets at distance \(\rho\) from one pin lie in an arc shorter than \(130^\circ\). In fact \(\rho<.316\), so mutual chords are at most \(D+2\rho<1.804<2\sin65^\circ\). If a lift within \(130^\circ\) of a fixed normal has spread at least \(180^\circ\), its two extremes and the fixed normal surround the origin, with three cyclic gaps below \(130^\circ\) (equality to \(180^\circ\) is impossible). Their perimeter is at least \(2(2\sin65^\circ+\sin50^\circ)>5.1\) by concavity of the chord, since \((130,130,100)\) is the most spread triple allowed. But the three unit partners have perimeter at most \(2D+1\) since there is no diameter triangle. The three target positions have perimeter at most \(3\sqrt3\,\rho\) by concavity on their circle. Subtracting the partner vectors from the target vectors gives a normal triangle of perimeter at most \(2D+1+3\sqrt3\,\rho<5\), impossible. Hence all lifted differences are smaller angles, proving the assertion. The numerical sine bounds follow from \(\cos v\ge1-v^2/2\) in radians with \(\pi<22/7\).

On either normal arc use lifts centered on its midpoint, and lift each target direction from the pin to within \(90^\circ\) of its own normal, using (4). Put the resulting directions in increasing order \(d_1,\ldots,d_k\) with corresponding normal angles \(\xi_j\). For \(k\ge2\),
\[
            \xi_k-\xi_1\ge
           (d_k+d_{k-1}-d_1-d_2)/2+\beta .                    \tag{6}
\]
Indeed (4) applied at the first target against the second yields
\[
 \sin((d_1+d_2)/2-\xi_1)
       \ge \rho\sin((d_2-d_1)/2)\ge m/2 .
\]
The argument lies between \(-90^\circ\) and \(270^\circ\), so it is at least \(\beta/2\); reflect at the last target. For \(\rho=m\), successive direction gaps are at least \(60^\circ\), so \(k\le3\) by (5). For \(\rho\le\sqrt3m\), the gaps exceed \(33^\circ\), since \(2\sin(16.5^\circ)<1/\sqrt3\) by \(\sin v\le v\) and \(\pi<22/7\). Thus \(k\le5\) by the \(130^\circ\) bound. These are counts of actual targets, not unit supports counted with multiplicity.

## 3. The gap after the minimum

Suppose \(\lambda>\sqrt3\,m\). The smaller angle of two distinct minimum rays is then \(60^\circ\) or strictly above \(120^\circ\), including the possibility \(180^\circ\). Indeed the opposite chord must equal \(m\) or be at least \(\lambda\). Thus at most three minimum edges meet at any site, and each degree-three site belongs to an equilateral minimum triangle. To check this, cyclic gaps are at least \(60^\circ\); consecutive \(60^\circ\) gaps are forbidden by their \(120^\circ\) sum. Four rays are impossible since at most two gaps could be \(60^\circ\) and all others would exceed \(120^\circ\). With three rays at least one gap must be \(60^\circ\). Distinct minimum triangles are vertex-disjoint: sharing just one vertex would require degree four, and sharing an edge would give consecutive \(60^\circ\) gaps.

No such triangle meets \(A\). Three active vertices would all be leaves of one pivot by the sibling classification, impossible since the triangle's circumradius is \(m/\sqrt3\), not \(D\). One active and two isolates violate the mate cone. For two active siblings, an equilateral third vertex is at least
\[
           \sqrt{D^2-m^2/4}-\sqrt3\,m/2>1
\]
from the pivot by (3), so is not an isolate. No triangle lies in \(B\), since its minimum pairs are sides of a polygon with at least 16 vertices. Hence each triangle uses a pin.

Write \(J\) for the number of triangles. The sum of minimum degrees on \(A\) is at most \(a+2u\), while the remaining vertices have degree at most two except for at most \(3J\) vertices of degree three. Thus
\[
  2n+2\le2\mu(m)\le a+2u+2(n-a)+3J,
       \qquad 8-u\le3J\le3i\le9-3u .
\]
Only \(u=0,\ i=J=3\) remains. All three triangles have one pin and two distinct supported ends each. A pin in such a triangle cannot have a third supported minimum neighbor: the three incident gaps would be \(60^\circ\) and two strictly above \(120^\circ\), so the lifted extreme directions span more than \(180^\circ\), contradicting (5), (6). Since the minimum degree at a pin is at most three, at most one pin–pin edge exists among these three pins.

At the two supported ends of any such triangle there is no further supported minimum edge. The pin lies on the interior side of the supported hull side by the all-isolate boundary assertion after (4). At a supported end, take the ray to the other end as angle zero and the pin at \(60^\circ\). A further supported minimum neighbor must lie strictly on this same side by convexity. Its ray would be strictly between \(120^\circ\) and \(180^\circ\) by the angle rule and distinctness, giving a forbidden angle strictly between \(60^\circ\) and \(120^\circ\) with the pin.

Consequently at least four supported hull sides are nonminimum. The three disjoint triangle sides are three blocks in cyclic order. Each gap between blocks contains at least one nonminimum side, and one gap contains another vertex since \(|B|>6\); there the sides incident to the two blocks are distinct. This counts a side shared between neighboring blocks just once. Now
\[
             \mu(m)\le |B|-4+6+1+6=|B|+9=n,
\]
counting supported, pin–supported, pin–pin and active-incident pairs respectively. This is impossible. Thus \(\lambda\le\sqrt3m\), and equality remains included in what follows.

## 4. Counting the second-shortest contacts

**Skipped sides.** For a \(\lambda\)-chord in \(B\), the endpoint normals by (4) have difference in norm at most \(D+\lambda<1.488\), so their smaller angular separation \(\Omega\) has \(\cos\Omega>-.2\). Follow the boundary chain between these endpoints on this shorter normal interval. The edge normals in the chain lie between the chosen exposing normals in cyclic order, by convexity. Its edge directions thus lie in an arc of width \(\Omega\). Projecting onto the mid-direction of that arc shows that three or more edges would give a chord at least \(3m\cos(\Omega/2)>3m\sqrt{.4}>\sqrt3 m\). If the chain has two edges, both have length \(m\): otherwise for lengths \(v\ge\lambda,\ w'\ge m\), the chord square would exceed
\[
             v^2+(w')^2-.4vw'\ge\lambda^2+m^2-.4\lambda m
                            >\lambda^2 .
\]
The quadratic is convex with positive partial derivatives at \((\lambda,m)\) in this quadrant's increasing directions. Therefore a nonside \(\lambda\)-pair uses the exterior turn \(2\arccos(\lambda/(2m))\ge60^\circ\) at its unique intervening vertex. Different skipped chords cannot share a middle vertex even if the two-edge paths share a side. All vertices have positive turn and there are more than six, so at most five turns can be charged.

**Active anchor.** Fix \(X=0\) in \(A\) with a diameter mate \(T=Dv\) for a unit direction \(v\). Each isolate target \(Y=\lambda r\) at the second length satisfies
\[
           v\cdot r\ge\frac{p+\lambda^2}{2D\lambda}
                 \ge\frac{\sqrt3 m+4m^2}{2D\sqrt3 m}>\tfrac12,
\]
since \(p>\lambda^2\) by (3), the middle fraction before substitution decreases up to \(\sqrt p\), and \(D<1+m\). Three supported targets would therefore have directions inside \(60^\circ\) of \(v\) with gaps above \(33^\circ\). Their middle direction \(r\) would make angle less than \(30^\circ\) with \(v\), and both adjacent gaps would be below \(90^\circ\).

For the middle target take any actual unit partner \(W\), and let \(N=Y-W\). By (4) this unit normal strictly prefers \(r\) in dot product to both other directions. Thus its angle with \(r\) is less than \(45^\circ\): the two bounding bisectors are at half the two adjacent gaps on opposite sides of \(r\). This does not require the partner to be active. Consequently \(N\cdot v>\cos75^\circ>1/4\), and
\[
   |W-T|^2-D^2=|\lambda r-N|^2+2D(N\cdot v-\lambda r\cdot v)
       >(1-.316)^2+2(1.172)(1/4-.316)>0 ,
\]
a contradiction. Thus each active has at most two supported targets. Together with §2 and §3 this proves the structural conclusion.

## 5. The original bare path with one pin

Now \(u=0,i=1\). Let \(H\) count nonminimum sides on \(B\). At most three supported minimum neighbors occur at the pin, and at most one isolate minimum partner at each active. There is no active minimum. Thus
\[
       |B|+8=n+1\le\mu(m)\le |B|-H+3+6,\qquad H\le1 .           \tag{7}
\]
If a pivot turn exceeds the selected turn, that pivot has no isolate minimum neighbor by its two mate cones. In that event (7) gives \(H=0\).

The three original switch candidates are \(P_jP_{j+3},\ 0\le j\le2\); call an actual unit a mark. We recall the turn classification in [2267, §3][2267] using just (2), (3) and the bare path. Put \(Z(r)=2D\sin(r/2)\). The three-step chord across adjacent turns \(r,s\) has square \(D^2-F(r,s)\), with
\[
      F(r,s)=2Z(r)Z(s)\cos((r+s)/2)\ge p.
\]
This follows by adding the three alternating vectors. The function increases strictly in either argument below \(\pi/3\), by differentiation using \(\cos(r+s/2)>0\) and the symmetric inequality. A mark means equality.

* For \(b=2\), all three marks occur by (2), so the turns alternate.
* For \(b=3\), at most one switch is unmarked. Three turns agree. At a terminal omission, orient the list as \((x,x,x,y)\); the two identical \(x,x\) switches must be marked, so \(y\ge x\). At an inner omission use \((x,y,x,x)\); the two \(x,y\) switches must be marked and \(y\le x\).
* For \(b=4\) all turns agree and at least one switch is marked by (2), hence all are.

We may therefore use the following exhaustive table, up to reversal. The angle letters are local to the table.

| Row | Turns | Required mark equation |
|---|---|---|
| A | \((x,y,x,y)\), including equality | \(F(x,y)=p\) |
| B | \((x,x,x,y),\ y>x\) | \(F(x,x)=p\) |
| C | \((x,y,x,x),\ y<x\) | \(F(x,y)=p\) |

We check that **no active pair has length \(\lambda\)**. All three-step chords and \(P_0P_5\) exceed or equal \(p>\sqrt3m\) by Ptolemy. In detail, for the outer three-step chords use crossing diameter pairs \(P_0P_1,P_3P_4\) and \(P_1P_2,P_4P_5\), respectively. The other three side lengths in each quadrilateral are at most one. For the middle chord \(P_1P_4\) and \(P_0P_5\) use \(P_0P_1,P_4P_5\), with the two leg lengths at most one.

For the even lags, each parity triple has two successive sides of lengths its two spans. Their advancing vectors differ in direction by
\[
          (t_j+2t_{j+1}+t_{j+2})/2,\qquad j=1,2,
\]
since a span is a difference of consecutive alternating diameter vectors. These deviations are at most \(U/2<\pi/2\) in each row of the table. Thus each lag-four leg is longer than both its spans. In B the shorter span has square \(p/(2\cos x)>p/2>3m^2\), using (3) and \(m<.182\).

In A and C put
\[
       \omega=(x+y)/2,\qquad h=\cos\omega,\qquad
                 l=Z(x),\quad r=Z(y),\quad p=2lrh.
\]
The repeated \(x\)-spans give \(P_0P_4=2lh<1\) by the cut. In A also \(P_1P_5=2rh<1\); in C we already have \(r<l\). Thus both spans are strictly above \(p\), as asserted.

**Active targets from the pin.** In B use at most three active targets at \(\lambda\), since two successive path sites are farther apart than \(2\lambda\). Here \(H=0\) because \(y>x\) and \(x\) is the selected turn.

In A and C we show there are at most **two** active targets. First \(\omega<.41\) radians. Indeed \(4\omega\le U<\pi\); at fixed product \(lr=p/(2h)\) and with both positive factors below \(1/(2h)\), we have \(l+r\le1/(2h)+p\) (expand the product of their two deficits). Thus
\[
                  \sin\omega\le(l+r)/(2D)
                          \le(1/(2h)+p)/(2D).
\]
The last expression increases with \(D\) for \(h>.70\). Starting from \(h>.70\), evaluation at \(D=1.172\) gives successively
\[
       \sin\omega<.465,\quad h>.885,\quad
       \sin\omega<.401,\quad h>.915,\quad
       \sin\omega<.393<\sin(.41).
\]
In C also \(2l\cos x<2lh<1\). With \(v=l/D<1\) this gives \(2v-v^3<1\), hence \(v^2+v<1\) and \(v<.62\). Thus \(x<.635\) since \(2\sin(.635/2)>.62\). Both sine checks use \(\sin s\ge s-s^3/6\).

The advancing deviations for the parity triples are \(2\omega\) in A and \(2\omega,\ x+\omega\) in C. All are below \(\pi/3\) since \(.635+.41<\pi/3\). A triple cannot lie on a circle of radius \(\lambda\): its middle interior angle exceeds \(120^\circ\), so by the sine law its long side on such a circle would be below \(\sqrt3\lambda\). But its two shorter sides are both above \(\lambda\), making the long side strictly above \(\sqrt3\lambda\) by the cosine law.

Finally all opposite-parity pairs except possibly \(P_0P_5\) are farther apart than \(2\lambda\). This is immediate for diameters and marked switches. The additional unmarked switch \(P_2P_5\) in C has length \(D(2\cos x-1)=D(1-v^2)>.6D\), while \(2\lambda/D<4\sigma/D<.6\) by (3). Hence three targets cannot mix parities either. This proves the claimed two-target bound.

Now add the second-shortest pairs in the five disjoint classes: supported sides, skipped supported chords, active–supported, pin–supported, and pin–active. There are no active–active or pin–pin pairs at this length. Thus
\[
 \begin{array}{ll}
 \text{A or C:}& \mu(\lambda)\le1+5+12+5+2=25,\\
 \text{B:}& \mu(\lambda)\le0+5+12+5+3=25 .
 \end{array}
\]
Since \(n\ge25\), this contradicts richness and proves the theorem. \(\square\)

**Verification.** The calculations are inequalities in the text, with terminating decimals interpreted as rational numbers. The [source roster](sources.tsv) pins all cited local arguments. No result at an earlier fixed order is used to transfer a multiplicity to a larger set.

[1917]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/supported-matchings-two-short-ranks-1917/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2267]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/n20-bare-six-vertex-diameter-path-all-cuts-2267/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
