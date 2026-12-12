# A support budget for the shortest distance in two planar layers

**Scope.** For an arbitrary finite planar set of size \(N\) we give a sufficient test that the *shortest* positive distance has at most \(N\) pairs. This does not settle Erdős–Pach #132 for arbitrary sets. It is an all-size extension of the local witness and comparable-support method of batches 1247 and 1249. [Clemen–Dumitrescu–Liu](https://arxiv.org/abs/2505.04283) already obtain a second rare distance in convex and other regimes; their Proposition 1.5 illustrates why the minimum is not always rare. [Mehta](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2) proves divergence and an eventual bound, with explicit witness bounds extracted in the repository's effective-threshold notes. Our test has neither a large-\(N\) cutoff nor a claim that many hull vertices alone imply its assumptions. No literature-priority claim.

### Geometry required

Scale the global diameter to 1. Let \(H\) be the \(h\ge3\) strict hull vertices, each incident to a diameter; \(I\) is the nonempty remainder. Let \(1>d>R>0\) be the three largest distances, with \(R=\operatorname{diam}(I)\), and \(\mu\) the global minimum. Diameter endpoints are strict extreme points (strict convexity of squared distance); thus all hull-inner distances are at most \(d\) and every hull-inner distance other than \(d\) is at most \(R\). A spoke is a hull-inner pair of length \(d\).

Assume the intersection of the closed radius-\(d\) disks about \(H\) has nonempty interior and its boundary consists, in cyclic order, of \(h\) positive connected circular arcs, one per center, each of angle less than \(\pi\); their endpoints are \(h\) distinct junctions of consecutive arcs. Each center has at least one spoke and each site of \(I\) is on at most two of the circles. Its spoke neighbors lie on that center's closed boundary arc; a two-center contact is at their unique common junction. These properties may simply be checked or assumed; the theorem does not assume them for arbitrary two-layer sets. In particular the two intersections of a pair of unrestricted full circles are **not** identified as one. In this cyclic boundary with \(h\ge3\), distinct centers share at most one contact; conversely the two boundary arcs incident to an occupied junction both contact its site.

Let \(j\) count occupied junctions and \(q=h-j\). Let \(t\) be the number of unsupported inner sites, and \(a\) the number of those \(t\) incident to an inner pair of length \(R\). The following two integers come directly from the ordered contact lists:

* \(B\): number of consecutive-contact slots *within arcs* whose two endpoints are both double (junction) sites;
* \(L\): number of distinct occupied junctions incident to at least one center with just one spoke. Count the junction, **not** each singleton incidence.

### Metric test and witness

It suffices to have
\[
 d^2-R^2>\mu,\qquad 1-R>\mu,\qquad
 \frac{1+\mu^2-d^2}{2\mu}>\frac{\sqrt3}{2}.                 \tag{1}
\]
A sufficient incidence substitute for (1) is: a hull site \(P\) has two distinct diameter neighbors \(A,F\) with \(AF<1\). There is an inner site \(X\) with \(AX=FX=d\) and an inner \(Y\) with \(XY=R\), \(AY,FY\le R\). In particular \(PY=d\) is **not assumed**. To see this, put \(P=0,\ A,F=(\cos v,\pm\sin v)\); \(0<v<\pi/6\). The diameter pair and the presence of at least two distinct inner sites imply \(d>1/2\) by the triangle inequality (equality would force all sites to be its midpoint). Since \(AF<1\) we also have \(AF\le d\), or \(\sin v\le d/2\). The intersection near \(P\) is \(X=(w,0)\) with
\[
 w=\cos v-\sqrt{d^2-\sin^2v}=\frac{1-d^2}{\cos v+\sqrt{d^2-\sin^2v}}.
\]
The plus root exceeds \(d\), since the denominator above exceeds \((\sqrt3/2)(1+d)>d\). We have \(0<\mu\le w<\sqrt{1-d^2}\): the product of the two roots is \(1-d^2\), and they are positive and distinct. If \(y\) is the horizontal coordinate of \(Y\), averaging \(AY^2,FY^2\le XY^2\) gives \(2y(\cos v-w)\ge1-w^2\); hence \(2y>1+w\). Thus \(PY^2-R^2=w(2y-w)>w\), forcing \(PY=d\). Also \(1-R^2>2w\cos v-w^2+w>2w-w^2\), so \(1-R>w\). Finally \((1+x^2-d^2)/(2x)\) decreases on \(0<x<\sqrt{1-d^2}\); its value at \(w\) is \(\cos v>\sqrt3/2\). This proves (1).

### The bound

Under these hypotheses the number \(M_\mu\) of unordered minimum pairs satisfies
\[
 \boxed{M_\mu\ \le\ N-q-B+L+5t-3a.}                         \tag{2}
\]
In particular \(q+B\ge L+5t-3a\) certifies two rare distances (minimum and diameter, the latter by the classical planar diameter bound). For full support, \(t=0\), the test is just \(L\le q+B\).

**Proof.** Call each site's set of opposite-class spoke neighbors its support. A minimum pair in either class has comparable supports under inclusion: otherwise take two exclusive contacts \(U,V\) of its endpoints \(X,Y\). The crossed lengths are at most \(R\). Thus
\[
 2(d^2-R^2)\le UX^2+VY^2-UY^2-VX^2
 =2(U-V)\cdot(Y-X)\le2\mu,
\]
contradicting (1). If two hull sites form a minimum pair, their nonempty supports intersect, and the common contact is at their unique junction. The smaller support must be a singleton. A junction identifies only one pair of centers, so there are at most \(L\) hull-hull pairs.

Any two supported inner sites at minimum distance share a center and must be consecutive contacts along its short arc: an intervening site gives a strictly shorter chord. Two distinct double contacts on the same arc have distinct two-center supports, since \(h\ge3\) and the other neighbors around the cyclic arc boundary are distinct. Such a slot is impossible. There are \(N-h-t+j\) total contacts (one per supported site plus an extra per double) and \(h\) nonempty lists, so at most \(N-h-t+j-h-B\) supported inner minimum pairs; counting slots is an upper bound even without requiring a unique slot.

For a mixed minimum \(UZ=\mu\), choose a diameter neighbor \(V\) of \(U\). Then \(VZ\ge1-\mu>R\), so \(VZ=d\). All candidates \(Z\) therefore make angles \(\pm\theta\) from \(UV\) at \(U\), with cosine the last ratio in (1). If this exceeds one there are no candidates. Otherwise \(\theta<\pi/6\), so two distinct candidates would be separated by \(2\mu\sin\theta<\mu\). At most \(h\) mixed pairs occur, and the inner endpoint is supported.

Finally a minimum neighbor of an unsupported site is necessarily inner. Its incident directions are separated by at least \(60^\circ\), so at most six occur. At an \(R\)-active unsupported site take the direction toward any inner point at distance \(R\). Every minimum neighbor direction \(p\) has dot product at least \(\mu/(2R)>0\) with that unit direction, since the neighbor is also at most \(R\) from the remote point. They all lie in an open semicircle, so at most three occur. Hence all inner pairs incident to an unsupported site contribute at most \(6t-3a\) (double counting their shared pairs is safe). Adding proves (2).

### Two full-support criteria

1. If each center has at least two contacts, \(L=0\); the bound improves to \(M_\mu\le N-q-B\).
2. Say a contact is smooth when flanked by other contacts on both sides of its own short arc. If no contact is smooth then \(M_\mu\le N\), **even with singleton centers**. If \(q=0\) all arcs have two distinct occupied endpoints, so \(L=0\). If \(j=0\), again \(L=0\). Otherwise break the occupied junctions into cyclic runs separated by empty junctions. Each run of length \(k\) contributes at most \(\min(k,2)\) to \(L\) (a singleton center bordering an occupied junction must have its opposite end empty), while each of its \(k-1\) arcs between consecutive occupied junctions contributes a slot to \(B\), because there is no smooth intermediate contact. Thus \(L-B\le\#\text{runs}\le q\).

### Nonvacuity at arbitrary sizes

In unscaled units take \(H=\{P=(0,0),A=(221,60),F=(221,-60)\}\), \(X=(46,0)\) and \(Z=185(255,32)/257\). For every \(N\ge6\), include \(X,Z,(185,0)\) and \(N-6\) more distinct inner sites on the radius-185 arc. Rational coordinates are available by taking rational \(0<t<1/16\) in \(185(1-t^2,2t)/(1+t^2)\). All arc sites \((x,y)\) have \(183<x\le185,\ 0\le y<24\), hence lie strictly in the outer triangle and are within 100 of \(A,F\); the inner arc has chord diameter below 25. The three largest distances are \(229=PA=PF,\ 185=AX=FX=PZ,\ |X-Z|>139\): squared distances from \(X\) to the arc are \(46^2+185^2-92x\), largest at \(Z\), while \(AF=120\). Only \(X\) is a shared contact, so \(q=2,L=1,B=0\). The three disks each supply a positive boundary arc: \(X\) is the transverse \(A,F\) crossing strictly inside \(P\)'s disk; \((185,0)\) is strictly inside the other two disks and on \(P\)'s circle. On each circle the other disks cut arcs of angle less than \(\pi\), giving one closed short boundary arc, and there is no triple intersection (the other \(A,F\) crossing is outside \(P\)'s disk). This illustrates arbitrarily many smooth sites under the support budget; it does not claim earlier results overlooked these example sets.

The checker exhausts small cyclic contact words to verify the combinatorial budget bookkeeping, and checks the explicit family's endpoint inequalities exactly. The geometric theorem itself is not inferred from a finite enumeration.