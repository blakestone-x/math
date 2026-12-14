# A single selected junction cannot sustain a connected seven-path failure (3132)

**Abstract.** An original seven-vertex retained path with just one actual internal selection has very little room in its unit ledger. The only pin-bearing case forces two ordinary junctions and a saturated two-row configuration. Its large minimum bounds the number of supported sites by the perimeter of their convex hull. The resulting small population cannot support the distinct lengths already forced by ten of the sites.

Let \(S\) be a finite planar set of \(n\) distinct sites. Normalize the greatest two distinct distances to \(D>1\) and one. Write \(m\) for the least positive distance, \(\sigma=D-1\), and \(\mu(l)\) for the number of unordered pairs realizing length \(l\). A length is **rare** if \(1\le\mu(l)\le n\). A failure has fewer than two distinct rare lengths.

Suppose the diameter graph is one tree apart from isolates. Suppress only the true leaves strictly intermediate among the mates of a pivot, retaining its two extreme mates. Suppose the resulting path is \(P_0,\ldots,P_6\) in path order. An **actual selection** at a pivot \(U\) means an original diameter-isolate \(Y\) unit from two distinct original diameter mates of \(U\). Denote the number of selected pivots by \(b\); this does not count ordinary junctions.

**Theorem.** If \(b=1\), there are at least two rare distances. Consequently \(b\le1\) suffices: the zero-selection case is the order-free result of [3054, §1][3054] for one tree of retained order at least six. There is no assumption on the number of sites or distances, on the minimum, or on unit pairs between isolates. This does not settle multiple selections or other diameter graphs.

## 1. Counting on the original sites

Assume a failure with \(b=1\). Let \(u\) count suppressed true leaves and \(a=7+u\) active (nonisolated) sites. A pin is an isolate without any unit partner; let \(i\) count pins. All other isolates are supported. A cut is a unit pair of isolates. The diameter occurs \(a-1\) times and is rare; every nondiameter length has at least \(n+1\) pairs.

Use [2265, §§1–2][2265] before its separate minimum premise and the original ledger of [2946, §1][2946]. A selecting unit disk covers the whole fan, so the tight mates are exactly the two original extremes \(P_{j-1},P_{j+1}\) at \(U=P_j\). The selector \(Y\) is unique, as only the near intersection is within unit distance of \(P_j\). Isolates have at most two active supports. We have
\[
         u+i\le1,\qquad u+i=0\quad\text{if a cut exists}.              \tag{1}
\]
Indeed with a cut the original occupied-jump count gives \(b\ge u+i+1\), counting even cut-only unit supports correctly. Without a cut let \(e\) count active unit pairs, \(J\) isolates with two active unit supports, and \(N=n-a-i\) supported isolates. Then
\[
      n+1\le\mu(1)=e+N+J,\qquad e\le6,\qquad J\le b+2=3.             \tag{2}
\]
The six active candidates are four switches and two same-row closing legs. The extra two possible double supports are the ordinary junctions, with support pairs \(\{P_0,P_5\},\{P_6,P_1\}\) at retained order seven. These are not the closing legs.

Since \(i\le1\), both cases of [2956, Theorem (1)][2956] apply at retained order seven when \(m<\sigma\) or \(m=\sigma\), respectively. They contradict failure, so
\[
                           m>\sigma.                                \tag{3}
\]

## 2. The selected displacement is the minimum

Put \(q=P_jY\), \(x=P_{j-1}P_{j+1}\). The strict seam bound \(0<x<1\) of [2265, §1][2265] and the near intersection give
\[
          \sigma<q=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}
          <w=\sqrt{D^2-1/4}-\sqrt3/2<2\sigma/\sqrt3<\sqrt2m .
\]
The penultimate comparison uses \(w^2+\sqrt3w=D^2-1=\sigma^2+2\sigma\).

For clarity we give the short-pair transfer from [2946, §§3–4][2946] in the low-surplus case here. It requires no numerical lower guard on \(q\). Count all pairs of length at most \(q\).

* Active pairs join original true sibling leaves by [2787, Theorem A][2787]. Each fan has at most one retained true leaf. Since \(u\le1\), there are at most \(u\) such pairs.
* Put \(I=n-a\). The short isolate-pair graph is straight-line planar. A crossing gives a quadrilateral with one angle at least a right angle, forcing a diagonal of length at least \(\sqrt2m\); a vertex inside an edge would force length at least \(2m\). All supported isolates are strictly exposed among isolates by a unit disk about an actual unit partner, since every isolate lies in that disk. This holds even if the partner is an isolate. Triangulating gives at most \(3I-3-(I-i)=2I-3+i\) short isolate pairs. In the collinear case \(I-1\) suffices: \(I\ge2\) by a cut or by (2), which implies \(J\ge2\).
* From an active and any one of its diameter mate rays, all short directions to isolates are within \(\arcsin(1/(2D))<\pi/6\). In fact for radial distance \(z\in[m,q]\) the directional cosine is at least \((D^2-1+z^2)/(2Dz)\), decreasing up to \(w<\sqrt{D^2-1}\), and at \(w\) this expression equals \(\sqrt{1-1/(4D^2)}\). Two such rays have mutual cosine at most \(1-m^2/(2q^2)<3/4\): the cosine-rule upper bound \((z^2+z'^2-m^2)/(2zz')\) increases in each radius on this square since \(q<\sqrt2m\). Thus their separation exceeds \(\pi/6\); there are at most two such partners per active.

In all there are at most \(u+2I-3+i+2a=2n-3+u+i\le2n-2\) short pairs. If \(m<q\), the two lengths alone give at least \(2n+2\) pairs. Hence \(q=m\).

If \(i=0\), every isolate is supported and no pivot has more than two original true leaf mates, since \(u\le1\). We then have a selection of displacement \(m\) and [2942, first hypothesis][2942] gives \(\mu(m)\le n\), a contradiction. This covers every cut case in (1).

## 3. Saturation leaves one scalar root

Now \(i=1\), so \(u=0\) and there is no cut. Equation (2) gives \(e+J\ge9\), hence \(e=6,\ J=3\). The original tree is the bare path, all four three-edge chords are unit, both \(P_0P_6\) and \(P_1P_5\) are unit, and **both** ordinary junctions are actual sites.

The rotating rows argument of [2265, §3][2265] after the four three-edge equalities applies directly. In detail, the successive turns of the alternating diameter vectors are in \((0,\pi/3)\) and have a common sense. The squared three-edge chord for adjacent turns \(\alpha,\gamma\) is
\[
        D^2-8D^2\sin(\alpha/2)\sin(\gamma/2)\cos((\alpha+\gamma)/2),
\]
strictly decreasing in either angle on this range. Thus the turns alternate, and the rotation sending each \(P_k\) to \(P_{k+2}\) has angle \(2\theta\), the sum of consecutive turns. In polar coordinates about its center we have
\[
 P_k=(-1)^k r_k(\cos k\theta,\sin k\theta),\qquad
 r_{2j}=r=\frac1{2\sin3\theta},\quad
 r_{2j+1}=R=\frac1{2\sin2\theta}.
\]
Indeed the two row radii use the closing legs. The negative sign for the odd row follows from the first bisector and \(P_0P_3<P_0P_1\). Since \(P_0P_4<1\) by the active candidate list and inducedness, \(\sin2\theta<\sin3\theta\), hence \(\theta<\pi/5\). Now
\[
         r^2+R^2+2rR\cos3\theta=1,\qquad
         D^2=r^2+R^2+2rR\cos\theta.                                 \tag{4}
\]
On \([\pi/6,\pi/5)\) the left side of the first equation is at most \(1/(4\sin^2(3\pi/5))+1/(4\sin^2(\pi/3))<1\). On \((0,\pi/6)\) it decreases strictly. The [exact interval certificate](verify.py) brackets this unique root in the cosine coordinate:
\[
       .917769770570<\cos\theta<.917769770571,\qquad 1.19<D<1.20 .
\]
In particular **(3) gives \(m>.19\)**, independently of any count of distinct distances.

## 4. Perimeter forces small population

The \(N=n-8\) supported isolates are each strictly exposed among all isolates, as in §2. If there are at most two, the required bound \(N\le16\) is immediate. Three or more cannot be collinear, since a strictly intermediate point on a segment is not exposed. Thus when \(N\ge3\) they are exactly the vertices of their own convex hull. Every side has length at least \(m\), whereas the width in every direction is at most one because isolate pairs are nondiameters.

For completeness, project the polygonal boundary onto a line with unit direction \(v(\phi)=(\cos\phi,\sin\phi)\). Its two convex chains between extreme support lines each traverse the projection interval monotonically, so for the edge vectors \(e_k\) we have \(\sum_k|v(\phi)\cdot e_k|=2\,\mathrm{width}(\phi)\). Edge ties do not affect this identity, also obtained by continuity. Integration from 0 to \(\pi\) contributes \(2|e_k|\) for each edge on the left. Hence
\[
                 Nm\le\mathrm{perimeter}
                     =\int_0^\pi\mathrm{width}(\phi)\,d\phi\le\pi.
\]
Since \(17(.19)>\pi\), this proves \(N\le16\) and \(n\le24\). Only now, in the assumed failure, the original set must have at most eleven distinct lengths. Otherwise its six diameters and eleven rich nondiameter lengths require \(6+11(n+1)>\binom n2\) original pairs.

## 5. The mandatory sites already exceed eleven lengths

The two ordinary junctions are unit from the pairs \(P_0,P_5\) and \(P_6,P_1\) respectively. At the selected \(j\) the other mandatory isolate is unit from \(P_{j-1},P_{j+1}\). For each of these pairs \(p,q'\), put \(v=p-q'\), and write \(J_0\) for a quarter-turn. The only candidates are
\[
              (p+q')/2\ \pm\sqrt{1/|v|^2-1/4}\ J_0v .
\]
An actual isolate lies within unit distance of **every** active site. The certificate rejects a sign only when some such squared distance has strict lower bound above one. For each pair just one sign survives. The ten sites comprising the path, the two ordinary junctions and the selected site give the following certified lower bounds on the number of distinct distances:

| Selected pivot | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|
| Disjoint positive squared-distance intervals | 18 | 17 | 15 | 17 | 18 |

Each exceeds eleven. This contradiction proves the theorem. \(\square\)

**Reproduction.** The checker evaluates (4) at the two cosine endpoints by the double- and triple-angle polynomials, using positive square roots for the sines. The coordinates then use repeated rotation. Intervals have integer endpoints in units of \(10^{-70}\); products and reciprocals round outward, square roots use integer floor and an extra upper unit, and no sign-indefinite interval is inverted. The squared-distance intervals are sorted by upper endpoint; a positive interval is accepted only if its lower endpoint strictly exceeds the last accepted upper endpoint, initially zero. This proves a lower bound without inferring equality from overlap.

Run `python3 -IB verify.py | cmp - replay.txt` against the [transcript](replay.txt). The [antecedents](antecedents.tsv) give immutable links and hashes.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2942]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/original-pinfree-retained-seven-2942/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3054]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
