# A half-path pin threshold for long connected diameter trees (2956)

Let \(S\) consist of \(n\) distinct planar sites. Scale its largest and second largest distinct distances to \(D>1\) and one, let \(m\) be the minimum and set \(\sigma=D-1\). A realized distance is rare if its unordered-pair multiplicity \(\mu\) is at most \(n\). The original diameter graph consists of **one tree apart from isolates**. The vertices of the tree are active. Among the isolates, a pin has no unit partner, a supported site has a unit partner anywhere, and a cut is a unit pair of isolates. Write \(P,B\) for the pins and supported sites, \(i=|P|,\ b=|B|\).

Suppress the true degree-one vertices strictly intermediate in original diameter fans, retaining both extreme mates of every pivot [1964, §1][1964]. Write \(r\) for the number of vertices of the retained path, \(u\) for the number suppressed. All multiplicities and contacts are on the original sites, including those \(u\) leaves.

**Theorem.** Suppose \(r\ge7\). Then there are two distinct rare distances under either condition:
\[
 \begin{array}{ll}
 m<\sigma   &\text{and }2i\le r,\\
 m=\sigma   &\text{and }2i+2\le r .
 \end{array}                                                     \tag{1}
\]
Both statements allow arbitrary cuts. There is no palette or order bound. In the strict case \(m\) itself is rare. In the equality case \(m\) is rare if the unit is rich.

**Corollary.** Write \(k=1\) if any cut exists and \(k=0\) otherwise. Without a pin-count assumption, \(2u\ge r-4-2k\) suffices when \(m<\sigma\); \(2u\ge r-2-2k\) suffices when \(m=\sigma\).

For comparison, [2900] proves no-cut strict results including \(i\le3\) at \(r\ge8\), and \(i\le2\) at \(r=7\) with \(i=3\) there under an extra angular bound. The strict result [2905] includes \(r\ge3i-1\) at \(r\ge8\) with cuts allowed; [2910] treats the equality regime including \(r\ge3i+1\) at \(r\ge8\), and in particular \(i\le2\) at \(r=7\). We use their original angle and boundary arguments. The improvement concerns the number of **pin-incident isolate pairs**, using component orientations [2948] with a unit-curvature correction and a separated-endpoint argument at the first two orders. Nothing here addresses \(m>\sigma\).

## 1. The angular scale

Use the original connected rolling order [2265, §§1–3][2265] before any special minimum assumption, as in [2849, §1][2849] and [2910, §1][2910]. The retained path has \(r-2\) successive full turns \(x_j\) of the alternating oriented diameter vectors. These are original fan angles including the suppressed steps. Write
\[
      \psi=\arccos(1/D),\qquad \tau=\arccos((D+1)/(2D)).
\]
The turn sum plus \(2\psi\) is at most \(\pi\): the two nondiameter wrap legs of length at most one give this closing gap by exchanging heads. Each adjacent turn pair has product at least \(\tau^2\). Indeed Ptolemy on the actual three-edge subpath gives \(\sin(x_j/2)\sin(x_{j+1}/2)\ge (1-1/D)/4=\sin^2(\tau/2)\) since the outer diameters cross and the endpoint chord is at most one. Concavity of \(\log\sin(e^t)\) on this range gives the product assertion.

For \(s=r-2\) this yields
\[
           2\sqrt{\lfloor s/2\rfloor\lceil s/2\rceil}\ \tau+2\psi\le\pi.        \tag{2}
\]
For even \(s\) take disjoint adjacent pairs; for \(s=2h+1\) weight the consecutive product inequalities at indices \(2j-1,2j\) by \((h-j+1)/(h+1),j/(h+1)\) for \(1\le j\le h\). The odd and even geometric means have product at least \(\tau^2\); apply AM–GM to their contributions as in [2870, §2][2870].

For \(r=7\) one obtains \(D<1.194\), and for \(r\ge8\), \(D<1.143\). In fact at those two respective endpoints \((\tau,\psi)\) exceeds \((.4058,.578)\) and \((.3555,.5055)\) coordinatewise, violating (2). These are the rational bounds in [2910]. For \(r\ge9\), the elementary estimates \(\tau\ge\sqrt{\sigma/D}\) and \(\psi\ge\sqrt{2\sigma/D}\) give
\[
                 \sigma<\frac{10}{(r+2/3)^2-10}.                          \tag{3}
\]
Indeed the coefficient of \(\sqrt{\sigma/D}\) is at least \(\sqrt{s^2-1}+2\sqrt2>r+2/3\), using \(s\ge7\) and \(\sqrt{s^2-1}>s-1/7\). Use \(\pi^2<10\).

## 2. Orientations with a margin from unit disks

In §§2–4 take \(m\le\sigma\). Call pairs at distance \(m\) contacts. For \(Z\in B\), choose one actual unit partner \(R_Z\), possibly an isolate, and take \(N_Z=Z-R_Z\). Every isolate lies in the unit disk about \(R_Z\). Thus for other isolates \(W\),
\[
      N_Z\cdot(Z-W)\ge |Z-W|^2/2,
\]
strict if \(W\) is a pin. In particular \(N_Z\) strictly exposes \(Z\) among isolates. For distinct \(Z,W\in B\), adding the two inequalities and using Cauchy gives the first half of
\[
       |Z-W|\le |N_Z-N_W|\le |Z-W|+D.                                \tag{4}
\]
Write \(\beta=2\arcsin(m/2)\). The angles in this section and §3 are expressed in degrees (thus \(\beta\) is converted when compared to degree constants). Two distinct such normals have angular distance at least \(\beta\).

Let \(Q\subseteq P\), and count the contacts inside \(Q\) and those from \(Q\) to \(B\), with no charge for edges from \(Q\) to other pins. Theorem A of [2948] bounds this count by \(3|Q|\) if the normals of all supported neighbors of \(Q\) fit in a closed \(120^\circ\) arc. It suffices to have this for the separate connected components of the pin contact graph on \(Q\).

**Margin lemma.** The same conclusion holds on a component with a common arc of width **strictly less** than \(120^\circ+\beta\).

Choose angle zero at its midpoint and orient contacts between pins lexicographically forward in the frame along that direction and its positive perpendicular. At each pin take the outgoing directions in \((-90,90]\) together with all directions to supported contacts, suppressing the degree symbol in calculations. For the latter a normal angle \(\alpha\) satisfies \(|\alpha|<60+\beta/2\); its ray \(d\) is within \(90-\beta/2\) of \(\alpha\) by strict disk exposure against the pin. Hence all these rays lift to \((-150,150)\). They have successive gaps at least 60.

Suppose \(s'\ge4\) rays occur, in order \(d_1<\cdots<d_{s'}\). An outgoing first ray gives \(d_2>-30\). If the first ray reaches a supported contact, use its disk inequality against the **second** contact. Put \(z=(d_1+d_2)/2\), \(g=d_2-d_1\). The inequality reads
\[
            2m\sin(g/2)\sin(z-\alpha)\ \ge\ 2m^2\sin^2(g/2).
\]
Since \(g\in[60,300)\), \(\sin(z-\alpha)\ge m/2\). Here \(z-\alpha>-90\) by \(d_1-\alpha>-90\), and \(z<0\) since two later rays force \(d_2<30\) and \(d_1\le d_2-60\); hence \(z-\alpha<60+\beta/2<90\). Therefore \(z-\alpha\ge\beta/2\) and \(d_2\ge z+30>-30\). Reflection at the other end gives \(d_{s'-1}<30\) for a supported last ray and \(d_{s'-1}\le30\) for an outgoing last ray. This contradicts their separation and proves the lemma. Components with no supported contacts allow any reference direction.

## 3. Exact contact bound on the pins

Write \(L\) for the number of isolate–isolate contacts incident to at least one pin, counting each pin–pin edge once. We prove that, whenever \(2i\le r\),
\[
      L\le3i \quad\text{except at }(r,i)=(7,3),
                  \qquad L\le10\quad\text{there}.                        \tag{5}
\]
For an individual pin \(Y\) put \(k_Y=\#\{Z\in B:YZ=m\}\).

### Orders at least nine

By (3), \(D+(i+1)m\le1+(i+2)\sigma<1.73<\sqrt3\). At \(r=9\) use \(i+2\le6\); for \(r\ge10\) use \(i+2\le r/2+2\) and
\[
             10(r/2+2)<.73((r+2/3)^2-10),
\]
true at 10 with increasing difference. In one connected pin component all supported neighbors are at distance at most \((i+1)m\) from one another by a simple pin path. By (4) the normals have pairwise angles below 120 and so lie on one arc shorter than 120: lift about one, and the spread below 240 forces spread below 120. This proves (5) by the component orientation. It uses only [2948, Theorem A][2948], so includes \(m=\sigma\).

### Order seven

For a single pin \(D+2m<1.582<\sqrt3\), hence \(k_Y\le3\). For two adjacent pins, every pair among their supported neighbors is at distance at most \(3m\). If \(m\le .17\), then \(D+3m<\sqrt3\) already. Otherwise, the normal angles by (4) are pairwise below 126 since \(D+3m<1.776<2\sin63^\circ\). These normals lie in one arc shorter than 126. Otherwise lift about one of them; a spread not below 126 must exceed 234. The two extremes and the reference normal then give three circular gaps all below 126 and hence all above 108. Their three pairwise normal chords exceed \(2\sin54^\circ>1.582>1+3m\). Thus all three partner distances exceed one, forming a diameter triangle, impossible.

Since \(\beta\ge m\) in radians, for \(m>.17\) we have \(\beta>6^\circ\), so the margin lemma applies to the two pins. In either case two pins with \(k_Y=3\) cannot be adjacent. For up to two pins this proves \(L\le3i\). For three pins, if they span zero or one edge, \(L\le10\) immediately; on a two-edge path the sum of the three \(k_Y\) is at most eight, on a triangle at most seven. This proves the exception bound.

### Order eight: the four-pin path

Now \(i\le4\) and \(D+4m<1.715<\sqrt3\). Every pin component of graph diameter at most two therefore has the \(3|Q|\) bound by (4) and the orientation. The same holds for any induced subgraph with such components. A remaining connected component must be exactly a four-vertex path \(Y_1Y_2Y_3Y_4\), with no other pin. Write \(k_s=k_{Y_s}\). We have \(k_s\le3\), consecutive sums at most five and consecutive triple sums at most seven. If \(L>12\), then \(\sum k_s\ge10\) since there are three pin edges. The only possibility is
\[
                            (k_1,k_2,k_3,k_4)=(3,2,2,3).
\]

Let \(C_s\) be the supported contacts of \(Y_s\). If \(m\le .11\), then \(D+5m<\sqrt3\) and orientation already gives the result. Otherwise \(\beta>6^\circ\). We claim that **all** the normals in these four groups lift together into an interval of width below 137. For indices differing by at most one the angle is below 104, for at most two it is below 119, and for at most three it is below 137. Indeed (4) bounds the respective normal chords by
\[
 D+3m<1.572<2\sin52^\circ,\quad
 D+4m<1.715<2\sin59.5^\circ,\quad
 D+5m<1.858<2\sin68.5^\circ.
\]
Lift about a normal from \(C_2\). Groups 1 through 3 lie within 104 of it, group 4 within 119. A pair with at least one member outside group 4 therefore has lifted difference below \(104+119=223\), so the smaller-angle test forces the difference below 137. For two members of group 4 use lifted difference below 238 and smaller angle below 104. This proves the claim.

A total spread at most 120 suffices by orientation, so suppose it is larger. Its extremes must then come from groups 1 and 4, since other pairs differ by less than 119. Their supporting sites have mutual distance greater than \(\sqrt3-D>4m\) by (4). Consequently \(Y_1Y_4>2m\). The two endpoint groups lie in disjoint radius-\(m\) disks about \(Y_1,Y_4\), so are strictly separated by a line. Their lifted intervals of normals, from minimum to maximum in each group, must be disjoint. Indeed their respective outer extremes bound the total spread, and an overlap would make the four distinct extreme normals alternate between the groups. Strictly exposing normals occur in vertex order on the supported convex hull; the chords joining the two extreme sites within each group would cross, contradicting linear separation. The gap between the intervals is at least \(\beta\) by (4).

Finally each endpoint group alone has width at least \(60+\beta\). To see this, center its own normal interval at zero (its width is below 104). Lift its three contact rays as \(d_1<d_2<d_3\) in \((-150,150)\). As in the margin lemma, the first normal is at most \((d_1+d_2)/2-\beta/2\), the third at least \((d_2+d_3)/2+\beta/2\). For the first comparison, \(z=(d_1+d_2)/2<60\) and \(|\alpha|<52\), so \(-90<z-\alpha<112\); \(\sin(z-\alpha)\ge m/2\) still implies \(z-\alpha\ge\beta/2\). Reflect for the third. Their difference is at least \((d_3-d_1)/2+\beta\ge60+\beta\). The total spread is now at least \(120+3\beta>138\), contradicting the lift. This proves (5).

## 4. The original pair counts

The original tree has \(a=r+u\) active vertices, so the diameter is rare. Its retained path has two true leaf endpoints with different pivot mates; all other true leaves are suppressed, making \(u+2\) true leaves altogether. Other original pivots keep both extreme mates. The supported–supported contacts are sides of the convex hull of \(B\), hence at most \(b\), since \(D+m<\sqrt3\) by §1 and the side argument of [2948, §2][2948] applies (it uses only exposure and (4)). With at most two supported sites use the trivial bound.

**Strict minimum.** If \(m<\sigma\), an active minimum pair must consist of true siblings: all diameter mates of either endpoint are also mates of the other by \(D-m>1\), and a second common mate would give a cycle. In particular there is no mixed minimum between an active and an isolate. Within a fan a minimum chord cannot skip a leaf on its short arc. Thus at most \(u\) active pairs occur since at most one leaf per pivot is retained. Under \(2i\le r\), (5) gives
\[
                     \mu(m)\le u+b+L=n-r-i+L\le n ,
\]
including \((7,3)\), where \(r+i=10\).

**Unit budget for the other statements.** Assume the unit is rich, since otherwise it already gives the second rare length. The original count [2910, §1][2910] gives
\[
                              u+i\le r-2-k .                         \tag{6}
\]
In the no-cut case [2900, §1][2900] uses at most \(r-1\) active unit pairs and at most \(b+r\) mixed unit pairs by the retained disk corners of [2265, §2][2265]. With cuts, [1960, (2)][1960] gives \(1+i\le a-2-2u\): there is one multiedge component, at least one cut component and nonnegative unused slots. The straight-step count there is exactly \(u\), since a degree-\(d\) fan for \(d\ge2\) contributes \(d-2\) repeats and its strict inner mates are true leaves unique to that fan. These counts use neither a no-cut restriction in the cut case nor any condition on \(m\).

**Equality.** Now \(m=\sigma\) and \(2i+2\le r\). We specify the radial charge from [2910, §§2–3][2910] to exhibit the precise pin dependence. By [2787, Theorems A–B][2787] all active minimum pairs join consecutive true siblings, and a mixed minimum consists of a true leaf \(X\) and its radial point \(T+(X-T)/D\) for its unique diameter mate \(T\). This point has just that one unit partner. Indeed equality in the triangle inequality gives the radial point, and the sole-support statement applies since \(D^2<D+1\). The mixed minima form a matching and none meets a pin.

Split each pivot's true leaves into runs joined by consecutive minimum chords, allowing singletons. In one run take successive leaves that have mixed minimum matches. Let \(t\ge1\) be the number of minimum steps between them. Then \(t\le u\): at most one leaf at this pivot is retained. In radians put
\[
        \delta=2\arcsin(m/(2D)),\qquad \beta=2\arcsin(m/2).
\]
The two radial partners span angle \(t\delta\) on the unit circle at \(T\), at most \(\pi/3\) by the diameter fan. We have the strict inequalities
\[
             (t-1)\beta<t\delta<t\beta.                             \tag{7}
\]
In fact \(0<\beta/\delta-1\le D/\sqrt{1-m^2/4}-1<21m/20\) by the arcsine integral; for the last comparison square it with \(D=1+m\), using
\[
 (1+21m/20)^2(1-m^2/4)-(1+m)^2
  =m(1/10-59m/400-21m^2/40-441m^3/1600)>0
\]
for \(0<m\le1/5\). From (6), \(t-1\le r-3\). For \(r=7,8\), \((r-3)(21/20)m<1\) by §1. At \(r\ge9\), use (3) and \(10.5(r-3)<(r+2/3)^2-10\), true at nine and increasingly so. This proves (7).

Every isolate lies in the intersection of the closed unit disks about **all** original sites. Both radial partners belong to this intersection on the circle at \(T\), so their entire minor unit arc belongs to the intersection: each other unit disk cuts out an arc shorter than a semicircle containing both. This is an actual boundary arc. With two distinct partners the intersection is strictly convex with interior (take their midpoint); the order of supported hull vertices agrees with boundary order, since all are boundary points and no third boundary point can be collinear with a chord. All intervening supported sites along this arc thus lie on that same unit circle. If every intervening supported side had length \(m\), their common angular step \(\beta\) would make \(t\delta\) an integer multiple of \(\beta\), contrary to (7). At least one such side is missing from the contact count.

No missing side is charged twice. The successive intervals for the same pivot have disjoint interiors, also between different runs at that pivot. Two different pivots could share a side only with two common unit-circle points, whose separation would be at least \(\sqrt{4-D^2}>1\), impossible for isolates. For just two supported sites there is only their one pair and, by the matching, at most one interval; for fewer there is none. Thus a run of \(f\) leaves with \(l\) mixed matches contributes \(f-1+l\) active-involved contacts, offset by at least \((l-1)_+\) missing supported sides. Its net cost is at most \(f\). Over all runs the supported and active-involved contacts cost at most \(b+u+2\). Now (5), with \((7,3)\) outside the equality hypothesis, gives
\[
               \mu(m)\le b+u+2+3i=n-r+2+2i\le n .
\]
This proves (1). The corollary follows by substituting (6) into the two respective pin thresholds when the unit is rich.

## Checks

The standard-library checker certifies the numerical angular and polynomial margins, and exhausts the finite pin-count alternatives used at seven and eight. It does not discretize the continuous orientation or boundary arguments. See [sources.md](sources.md) for exact pins and antecedent scopes.

~~~sh
sha256sum -c 2956.sha256
python3 -IB verify.py | diff -u replay.txt -
~~~

[1960]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2900]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
[2905]: https://github.com/blakestone-x/math/blob/03582f2d44945e8d4b5e1c09b7a3f0a6b43d2cc4/Erdos-132-convex-lattice/strict-pin-contact-budget-2905/theorem.md
[2910]: https://github.com/blakestone-x/math/blob/9266d4e518dac546977632b05ac8e9f9d6bfafc2/Erdos-132-convex-lattice/connected-equality-arc-debit-2910/theorem.md
[2948]: https://github.com/blakestone-x/math/blob/e613c212c5d0cda4c2af345c7e331d8106933d95/Erdos-132-convex-lattice/component-oriented-pin-contacts-2948/theorem.md
