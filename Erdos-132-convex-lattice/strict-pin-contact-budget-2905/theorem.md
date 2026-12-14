# A strict contact budget at exposed planar sites and a diameter-forest consequence (2905)

Let \(P,B\) be disjoint finite sets of planar sites with all mutual distances in \(P\cup B\) at least \(m>0\). Write \(i=|P|\), \(b=|B|\). Call a pair at distance \(m\) a **contact**, and call its endpoints adjacent. Suppose for each \(Z\in B\) we are given a unit vector \(N_Z\) strictly exposing \(Z\) on \(P\cup B\), that is
\[
 N_Z\cdot(Z-W)>0\qquad(W\in(P\cup B)\setminus\{Z\}).
\]
For \(Z,Z'\in B\) with \(|Z-Z'|\le3m\), assume the smaller angle between \(N_Z,N_{Z'}\) is strictly below \(120^\circ\).

**Contact theorem.** The contact count inside \(B\) is at most \(b\). The number \(L\) of contacts in \(P\cup B\) incident with at least one pin (a member of \(P\)) satisfies
\[
                         L\le 4i-1\qquad(i\ge1).
\]
Each pin–pin contact is counted once. For \(i=0\), \(L=0\). No assumption on the contact graph's connectivity is needed.

**Diameter-forest corollary.** Let \(S\) have \(n\) distinct planar sites with its two largest distances normalized to \(D>1\) and one, minimum \(m<D-1\), and original diameter graph a forest. Let \(a\) be the number of active sites (diameter endpoints), \(i\) the number of diameter-isolates with no unit partner, and \(f_v\) the number of true degree-one neighbors in the original diameter graph at each vertex \(v\). Put
\[
                         F=\sum_v (f_v-1)_+ .
\]
If \(D+3m<\sqrt3\), then
\[
 \mu(m)\le F+(n-a-i)+
 \begin{cases}
  4i-1,&i\ge1,\\
  0,&i=0,
 \end{cases}
\]
where \(\mu\) counts unordered pairs in the original \(S\). Call any realized distance rare if its count is at most \(n\), rich otherwise. In particular, \(a-F\ge 3i-1\) suffices for two distinct distances (the minimum and diameter) each occurring at most \(n\) times. This permits unit pairs between diameter-isolates (cuts). The statements remain valid with \(i\) replaced by the number \(i_A\) of isolates without an **active** unit partner, even when some such isolates have an isolate unit partner. Indeed either convention applies: moving cut-only supported sites out of the pin class gives the smaller count \(i\).

The angular scale \(D+3m<\sqrt3\) is automatic if the diameter forest has a matching of size four or at least three nontrivial components. Thus, for one nontrivial tree with an extreme-mate path of \(r\ge8\) vertices, the sufficient condition \(r\ge3i-1\) needs no other restriction besides \(m<D-1\). In this connected case, if there are no unit pairs between isolates, then \(3u\ge 2r-7\) also suffices for two rare distances, where \(u\) counts the true leaves omitted from the extreme-mate path. In this last version the second rare distance may instead be the unit.

## 1. Angular cells and the baseline counts

Rescale so that \(m=1\) in the contact theorem. All angular numbers below are in degrees. A collection of normals pairwise at smaller angles below \(120\) fits in one arc of length strictly below \(120\): lift about one of them to obtain spread below \(240\); the two extremes then force spread below \(120\). In particular this applies to the normals of any subset of \(B\) of diameter at most three.

Here are the baseline local arguments of [2249 §2][local], in the present abstract notation. All sites of \(B\) are strictly exposed on their own convex hull. If a contact between them were not consecutive, there would be a further \(B\)-vertex on each side of its line. The angle subtended by this shortest chord at either such vertex is at most \(60\). The separation of the endpoint normals through that side is strictly larger than the sum of the other two triangle angles: with the chord horizontal, an upper vertex forces the left normal past the upward normal by more than the left base angle and the right normal before it by more than the right base angle, by strict exposure. The lower vertex gives the complementary separation. Both arcs would exceed \(120\), impossible. Thus there are at most \(b\) contacts within \(B\), with \(b\le2\) immediate.

At each pin \(Y\) put
\[
 d_Y=\#\{\text{pin contacts of }Y\},\qquad
 k_Y=\#\{B\text{ contacts of }Y\}.
\]
Distinct contact rays from \(Y\) have smaller angle at least \(60\), so \(d_Y+k_Y\le6\). If a contact is in \(B\), its normal strictly prefers its own ray in dot product over every other contact ray at \(Y\). For two or more rays this puts it in the open angular cell bounded by the midpoints of the two neighboring angular gaps. These cells occur in the order of the rays and each has width at least \(60\). Four \(B\)-contact normals in one arc shorter than \(120\) would traverse at least two whole intervening cells. Thus \(k_Y\le3\).

Two pins with \(k=3\) cannot be adjacent. Otherwise all their \(B\)-contact normals are on a common arc shorter than \(120\), by the triangle inequality through the two pins. Write \(v\) for the midpoint direction of this arc. At the first pin no further contact ray (including that to the other pin) can intervene in the order of the three occupied \(B\)-cells along the arc: this would again require two whole cells. Lift the three \(B\)-rays to \(0,\alpha,\lambda\) in increasing order along the cells, after rotation. The arc contains the two inner bisectors, whence
\[
  (\alpha+\lambda)/2-60 < v < \alpha/2+60 .
\]
Since \(\alpha,\lambda-\alpha\ge60\), this puts \(v\) strictly within \(30\) of \(\lambda/2\). The other pin's ray lies in \([\lambda+60,360-60]\), so is at angular distance at least \(\lambda/2+60\ge120\) from \(\lambda/2\). That ray is obtuse to \(v\). Reversal at the other pin would make the opposite ray obtuse to the *same* \(v\), a contradiction.

## 2. Geometry at full contact

A pin with \(d+k=6\) is **full**. Its neighbors form a regular hexagon; a \(B\)-neighbor's normal lies strictly within \(30\) of its ray, by the open cells. The \(B\)-rays therefore fit in an arc shorter than \(180\). With three they occupy consecutive positions. With two they differ by \(60\) or \(120\) in smaller angle. Write \(e_t=(\cos t,\sin t)\) in degree notation and take the full pin at the origin.

**Rear comparison.** Suppose \(e_{-60},e_{60}\in B\), and \(e_{120},e_{180},e_{240}\in P\); the position \(e_0\) may have either type. Then the rear pin \(R=e_{180}\) has \(k_R=0\). Indeed \(R\) already has pin contacts on rays \(-60,0,60\) pointing, respectively, to the flank \(e_{240}\), the origin, and the flank \(e_{120}\). Any \(B\)-contact of \(R\) must have its ray in \([120,240]\), and its normal strictly between \(90\) and \(270\), by comparison with the two occupied flank rays. Yet the normals at \(e_{-60},e_{60}\) lie in \((-90,-30),(30,90)\), respectively. All three \(B\)-sites would be pairwise at most three apart. Their common arc shorter than \(120\) would place the third normal strictly in \((-90,90)\), impossible. These inequalities use the unique short lift between the first two normals.

**Flank comparison.** If \(e_{-60},e_0,e_{60}\in B\), neither of the flanking pins \(e_{\pm120}\) is full. If \(Z=e_{120}\) were full, its regular hexagon has the same directions because one ray points back to the origin. It would have a contact at \(Z+e_{60}\). But \(e_{60}\) is the midpoint of \(e_0\) and \(Z+e_{60}\), contrary to strict exposure. Reflect for the other flank. Each flank has at least one \(B\)-contact, namely the adjacent \(e_{\pm60}\), and is adjacent to the rear pin.

**Adjacent-pair comparison.** Suppose instead the full pin has exactly two \(B\)-neighbors and they are \(e_0,e_{60}\). The rear pin \(R=e_{180}\) has the same three occupied pin rays \(-60,0,60\) as above. If \(R\) is full, it cannot have two \(B\)-contacts. Indeed their possible rays at \(R\) are \(120,180,240\), each with an open normal cell of radius \(30\). All such \(B\)-sites together with \(e_0,e_{60}\) have diameter at most three. The normals at \(e_0,e_{60}\) lie in \((-30,30),(30,90)\). Hence every additional normal must lie strictly in \((-90,150)\) modulo \(360\) to fit the short common arc. Among the three candidate cells only the one at \(120\) meets this interval. Endpoint ties cannot occur by strict exposure.

## 3. The half-charge and its strictness

Use the integer slack
\[
 \omega_Y=8-d_Y-2k_Y,\qquad \sum_{Y\in P}\omega_Y=8i-2L.
\]
The only negative type is \(d=k=3\), with slack \(-1\). Each such pin has the three consecutive \(B\)-neighbors of the flank comparison, after rotation. Charge half a unit to each of its two distinct flanking pins.

Any recipient \(Z\) is not full, has \(k_Z\ge1\) by the flank comparison and \(k_Z\le2\) by nonadjacency of triples. It can receive at most one half-unit from each adjacent negative pin. If \(k_Z=1\), then \(d_Z\le4\) and \(\omega_Z\ge2\), enough even if all neighbors charge. If \(k_Z=2\), then \(d_Z\le3\) and \(\omega_Z\ge1\); at least one neighboring pin is the rear pin of a charging center, and that rear pin has \(k=0\). Thus at most two neighboring pins can charge \(Z\). This covers repeated use of a flank without assuming disjoint neighborhoods.

If any negative pin exists, its rear pin has \(k=0\), slack at least two and receives no charge. Thus the total slack is strictly positive after covering every deficit. If no negative pin exists, equality at zero would require every pin to have type \((d,k)=(2,3)\) or \((4,2)\). The first type alone is impossible for \(i>0\) since such pins have neighbors but cannot be adjacent to one another. Take a pin of the second type; it is full. If the two \(B\)-rays differ by \(120\), rotate them to \(-60,60\); the rear comparison gives a pin with \(k=0\). If they differ by \(60\), rotate them to \(0,60\); the rear pin has at least three pin contacts, so equality forces it to be full with \(k=2\), contradicting the adjacent-pair comparison. This excludes equality. The positive total slack is even, proving \(L\le4i-1\).

## 4. Apply the contact theorem to original diameter-isolates

Return to the original scale. Take \(P\) to be the diameter-isolates without a unit partner, and \(B\) all other diameter-isolates. If \(Z\in B\), choose any actual unit partner \(T_Z\), possibly another isolate. Every other isolate \(W\) satisfies \(|W-T_Z|\le1\), since \(W\) has no diameter mate. Thus \(N_Z=Z-T_Z\) satisfies
\[
 N_Z\cdot(Z-W)\ge |Z-W|^2/2,\qquad |N_Z-N_{Z'}|\le D+|Z-Z'|.
\]
The condition \(D+3m<\sqrt3\) now supplies the required strict normal angles. Alternatively take all \(i_A\) isolates without an active unit partner as pins and only the active-supported isolates as \(B\); the same proof works since every \(Z\in B\) still has an actual unit partner. There is no change in the sites or their distances under this regrouping.

For any minimum pair with one active endpoint, a diameter mate of that endpoint is at distance at least \(D-m>1\) from the other, hence is a diameter mate of both. Reversing shows the mate sets are identical, and two common mates would make a cycle. Thus the pair consists of two true leaves sharing their unique mate. The leaves at each pivot lie on a common arc of angular width at most \(60\) on its radius-\(D\) circle, by the diameter bound and lifting about one leaf. The chord increases strictly along that short arc, so a minimum pair cannot skip a leaf. There are at most \(F\) such pairs and no mixed active–isolate minimum. Combining the three counts gives the stated inequality. The diameter is rare by the forest edge count, the minimum is distinct, and \(F\le a\) since every true leaf is counted at just one mate.

If there are four disjoint diameters, two of their directions modulo \(180\) are within \(45\). Orient the corresponding vectors that close, including the case of parallel directions. Their sum has length at least \(2D\cos(22.5)\); exchanging heads gives the same sum and at most one exchanged length can be \(D\), since otherwise there is a four-cycle. Thus \(2D\cos(22.5)\le D+1\), giving
\[
     D\le \frac1{\sqrt{2+\sqrt2}-1}<\frac{59}{50}.
\]
For three diameters in distinct components the analogous angle is at most \(60\) and both exchanged lengths are at most one, so \(\sqrt3 D\le2\). In either case \(D+3m<4D-3<1.72<\sqrt3\).

In the connected extreme-mate reduction of [2265 §§1–2][path], the strictly intermediate mates omitted from the path are true leaves. For \(r\ge8\) at most one retained true leaf belongs to any pivot. Thus \(F\le u\), \(a=r+u\) and \(a-F\ge r\); four disjoint diameters occur on the path itself. If there is no unit pair between isolates and the unit is rich, [2900 equation (1)][previous] gives \(u+i\le r-2\). Then \(3u\ge2r-7\) implies \(3i-1\le r\). If the unit was rare instead, use it together with the diameter.

The nonadjacent-triples argument is a local input from [2249][local], not its nineteen-site conclusion. The strict count uses the full-contact comparisons and the distribution of half-charges instead of the vertex-cover estimate in [2900][previous]. The accompanying exact checks test the discrete local counts and scale constants; the continuous proof is above. No sharpness, priority, or unrestricted Erdős–Pach resolution is claimed.

    sha256sum -c 2905.sha256
    python3 -IB verify.py | diff -u replay.txt -

[local]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[path]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[previous]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
