# A rare third distance on the bare four-edge diameter path

Let $S$ be $n\ge19$ distinct planar points. Assume its entire diameter graph, apart from isolated vertices, is one path $P,Q,T,R,V$ of four edges. There is no restriction on the other sites beyond their being diameter isolates. Write $\mu$ for unordered multiplicity.

**Theorem.** If the second largest distinct distance occurs more than $n$ times, then the third largest distinct distance occurs at most $n$ times.

**Corollary.** The same assertion holds if the diameter graph on its nonisolated vertices is any tree of graph diameter four. Indeed choose a longest path. The graph diameter forces all remaining vertices to be leaves at its internal vertices, except possibly for further two-edge branches at its middle vertex. Such branches cannot occur here. To check the latter point, let three neighbors $Q,R,U$ of the center each have another mate. On the short diameter arc of their common center, label $U$ between $Q,R$. The unit disk centered at the other mate of $U$ would contain $Q,R$ (neither can be an additional diameter mate without creating a cycle), hence would contain $U$ strictly, impossible. Here one has normalized the second distance to one; the short arc exists since pairwise distances of the neighbors are at most one. Now use [2219](../connected-four-edge-backbone-with-leaves-2219/theorem.md) if any leaves beyond the path are present. In particular there are two distinct rare lengths: the diameter, which has at most $n-1$ edges, and one of the next two lengths.

These are statements about a particular class of diameter graphs, not the unrestricted Erdős–Pach conjecture. We impose no further gap assumption. The purpose of the proof below is to handle the bare path, where deleting a leaf or invoking 2219 directly would not give the statement.

## Common geometry

Scale the second length to one, write $D>1>d$ for the three greatest lengths, and use
$$
 p=D^2-1,\quad \delta=1-d^2,\quad \sigma=D-1,\quad A=\arcsin(1/(2D)).
$$
The existence of $d$ follows also from the strict comparisons below. We assume $\mu(1)>n$. Call the five diameter endpoints active, the other sites isolates. A **cut** is a unit pair of isolates. A unit partner of an isolate on the active set is a support. A pin with no unit partner will mean an **isolate** with no such partner anywhere.

We use the elementary geometry of [2219 §§1–2](../connected-four-edge-backbone-with-leaves-2219/theorem.md) with no inner lists. To distinguish where the hypotheses change, here are the inputs. In complex coordinates, reflecting as needed,
$$
 T=0,\quad Q=D,\quad R=De^{i\beta},\qquad
 P=D(1-e^{-i\alpha}),\quad V=De^{i\beta}(1-e^{i\gamma}).
$$
The signs are forced by crossing disjoint diameters. The cyclic order is $P,T,V,Q,R$ up to reversal. With a pair name also denoting its distance,
$$
 x=PT,\quad y=QR,\quad z=TV,\quad h=PV
$$
have $x,y,z$ equal to $2D$ times the half-angle sines for $\alpha,\beta,\gamma\in(0,2A]$ respectively. In particular
$$
 h^2=x^2+z^2+2xz\cos(\beta+(\alpha+\gamma)/2)>\max(x^2,z^2),
$$
since $\beta+\alpha/2\le3A<\pi/2$ and symmetrically. The only active unit candidates are $h,y,PR,VQ$. The squared corner lengths $PR^2,VQ^2$ are $D^2-\Phi(\alpha,\beta),D^2-\Phi(\gamma,\beta)$, where
$$
 \Phi(a,b)=8D^2\sin(a/2)\sin(b/2)\cos((a+b)/2)
$$
is strictly increasing in each variable here. In contrast to 2219 the first inequality below need not be strict:
$$
 p\le D^2-(PR^2+VQ^2)/2=(P-V)\cdot(R-Q)\le hy\le1.       \tag{1}
$$
Thus $D\le\sqrt2$. When $PR=VQ=1$, $\alpha=\gamma$; reflection fixes $T$ and exchanges $P,V$ and $Q,R$, so $p=hy$.

Write $K_1$ for the intersection of the five active unit disks. All isolates lie in it. In boundary order the junctions and their support pairs are
$$
 X:PR,\qquad J:PT,\qquad L:TV,\qquad Y:VQ,\qquad W:QR.
$$
The first and fourth are ordinary junctions. The others are pivot junctions at $Q,R,T$ respectively, at the intersections of the support circles on the same side as the pivot. Selected means present as an actual isolate. We use the proof of [2219, fan §1](../connected-four-edge-backbone-with-leaves-2219/fan.md) up to the positive-arc and no-triple conclusions: it only needs the two crossing windows, the corners at most one and $D\le\sqrt2$. For example the pivot junction at mates separated by $t\le1$ is displaced inward from its pivot by
$$
 w_t=\sqrt{D^2-t^2/4}-\sqrt{1-t^2/4}
     =\frac p{\sqrt{D^2-t^2/4}+\sqrt{1-t^2/4}}.
$$
The denominator is still greater than $\sqrt3$, and $\sigma<w_t\le(\sqrt7-\sqrt3)/2<1/2$. For any isolate $Z$ the height comparison gives
$$
 JZ<QZ,\qquad LZ<RZ,\qquad WZ<TZ.
$$
The same comparison works for a point in the unit lens of the two supports. In particular $JV<QV,\ LP<RP$. For the additional diameter mates the crossing calculation (4) there gives
$$
 RJ<y,\quad QL<y,\quad WP<x,\quad WV<z .
$$
Thus the pivot junctions are strict at all other centers and are within one of every site even when unselected. They give unit-scale visibility witnesses for all five active sites.

The proof splits into [no cuts](vacancy.md) and [one or more cuts](cuts.md). The latter ends with an [alternating-strip obstruction](strip.md). This last obstruction is analytic; the accompanying rational and integer checks are supplementary only.
