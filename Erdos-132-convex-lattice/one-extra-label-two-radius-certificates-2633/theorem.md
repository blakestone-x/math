# One extra squared distance: sharp multiplicity tests and a fourteen-site reduction

A set of seven squared distances from one of four planar models can be enlarged by **one arbitrary positive number** without making two of its tested radii simultaneously frequent. The delicate model is the regular fifteen-gon: two of its chord graphs can branch, but then every part in which either branches is a subset of an explicit seven-site or four-site configuration. We give finite-field certificates for the exclusions, real constructions for the exceptions, and an application to separating partitions in Erdős–Pach #132.

## 1. Statement

Consider any finite family of finite sets of distinct planar points, called parts. Only unordered pairs **inside** each part are counted here. Write \(n\) for the sum of the part sizes. A label means a squared distance. Put
\[
 c_{m,k}=|1-\exp(2\pi i k/m)|^2,\qquad
 C_m=\{c_{m,k}:1\le k\le \lfloor m/2\rfloor\}.
\]

| Model | Allowed base labels \(\Lambda\) | Tested labels \(H\) |
|:---|:---|:---|
| Lattice | \(\{1,3,4,7,9,12,13\}\) | \(\{9,12\}\) |
| Centered 13 | \(C_{13}\cup\{1\}\) | \(C_{13}\) |
| 14 | \(C_{14}\) | \(C_{14}\) |
| 15 | \(C_{15}\) | \(C_{15}\) |

Each base has seven distinct labels: chords increase strictly up to the antipode, and the unit chord of a unit circle requires an angle \(\pi/3\), absent from the regular thirteen-gon.

**Theorem 1 (one extra label).** Suppose all within-part labels lie in
\(\lambda(\Lambda\cup\{z\})\) with the **same** \(\lambda>0,z>0\) for every part. For all but at most one \(R\in H\), every part of size \(u\) contains at most \(u\) pairs of length \(\sqrt{\lambda R}\). Thus at most one tested length can occur on more than \(n\) internal pairs. This last bound is sharp even for a separating partition realizing all eight labels.

Call \(R\) **branching** if some site has at least three neighbors in its own part at this tested length. In the first three rows at most one tested label branches. For the last row write \(c_k=c_{15,k}\). At most two branch, and the only possible simultaneous pairs, indexed by \(i,j\), are:
* the edges of the triangles on \(\{1,4,6\}\) and \(\{2,3,7\}\), each requiring \(z=c_i c_j\);
* the edge \(3,6\), requiring \(z=5\).

All seven exceptional values are distinct. Each triangle pair can occur within a single part; the edge \(3,6\) occurs across the family but requires **different parts** for the two branches. The rigidity statement and its proof are in §4.

No label is required to occur. A missing tested length contributes zero pairs but is not a realized rare length. A repeated \(z\in\Lambda\), or an extra label unused throughout, gives no branching at any tested label. Divide coordinates by \(\sqrt{\lambda}\) for the proof, so all subsequent labels are normalized.

## 2. Detecting branches by one-variable polynomials

Three distinct neighbors at squared radius \(R\) give three planar vectors. For their mutual squared distances \(x,y,w\) put \(T=2R\) and
\[
 G_R(x,y,w)=T^3+2(T-x)(T-y)(T-w)
             -T\big((T-x)^2+(T-y)^2+(T-w)^2\big).
\]
This is the determinant of twice their Gram matrix, hence must vanish. The determinant is symmetric in the three labels. We keep **all** unordered triples with repetition, without imposing angle bounds. For each of the \(2+6+7+7=22\) tests, none of the \(\binom{9}{3}=84\) triples from the base alone gives zero (§3).

The remaining triples involve a single common indeterminate \(Z\) in one, two or three positions. Direct expansion gives
\[
\begin{aligned}
G_R(x,y,Z)&=-T(x-y)^2+2[T^2-(T-x)(T-y)]Z-TZ^2,\\
G_R(x,Z,Z)&=-Tx^2+4TxZ-2xZ^2,\\
G_R(Z,Z,Z)&=Z^2(3T-2Z).
\end{aligned}
\]
Use the 28 unordered base pairs with repetition in the first row, the seven base labels in the second and one triple in the third. Strip a factor \(Z\) in each of the seven cases \(x=y\) in the first row, and \(Z^2\) in the last row. This loses no positive value. Every remaining factor has nonzero constant and leading coefficients, as checked in §3. Let \(F_R\) be the product of these 36 factors; its degree is \(21\cdot2+7+7\cdot2+1=64\). Repeated factors do not matter. Branching implies \(F_R(z)=0\), even when distinct parts cause distinct branches.

For any two tested labels in a row we check that their polynomials have no common complex root, except for the seven pairs specified in §1. For those pairs the real constructions in §4 directly give a branch at each radius for the listed \(z_0\), so \(Z-z_0\) divides **both** polynomials. Removing it once from each gives two polynomials with no common root. This proves the stated necessity without requiring the different parts to share any sites. The distinctness of the seven values rules out a triple of branches.

## 3. Exact arithmetic certificate

All coefficients are in \(\mathbb Z\) for the lattice or \(\mathbb Z[\zeta_m]\) with \(\zeta_m=\exp(2\pi i/m)\), since \(c_{m,k}=2-\zeta_m^k-\zeta_m^{m-k}\). So are the exceptional values, and division by their monic linear factors stays in the ring.

Use \(p=2730001\), prime by trial division through \(\lfloor\sqrt p\rfloor\). Reduce integers modulo \(p\), and in each circular row send \(\zeta_m\) to the indicated element \(v\) of \(\mathbb F_p\). The checker verifies \(v\) has exact order \(m\). Thus it annihilates \(\Phi_m\): in \(X^m-1=\prod_{d\mid m}\Phi_d(X)\), no factor of proper divisor order can vanish there. Since \(\Phi_m\) is the minimal polynomial, this defines the required ring homomorphism. All seven labels stay nonzero and distinct in each row.

| Model | \(v\) | Product of all base tests in the row mod \(p\) | Polynomial pairs | Pairs with a factor removed |
|:---|---:|---:|---:|---:|
| Lattice | — | 1465884 | 1 | 0 |
| Centered 13 | 2242308 | 1088687 | 15 | 0 |
| 14 | 28383 | 252951 | 21 | 0 |
| 15 | 1284398 | 233678 | 21 | 7 |

Products in the third column are over every tested radius and its 84 base triples. Nonzero images certify nonzero factors in characteristic zero. The checker also tests each stripped factor's two end coefficients and verifies its formula after restoring powers of \(Z\) at \(0,1,2,3\), enough for degree at most three. For the exceptional pairs \(14,16,46,23,27,37,36\) (two indices written together), the extra-label residues are respectively
\[
95762,\ 2072003,\ 562245,\ 2506445,\ 2634242,\ 319324,\ 5.
\]
They are distinct, nonzero and outside the base residues. In particular the constructions below have a genuine new label.

Each of the 58 polynomial pairs, after the indicated removals if any, retains both degrees modulo \(p\) and has constant gcd there by Euclidean division. Therefore its Sylvester determinant reduces to a nonzero value, so was nonzero in characteristic zero. This is a one-sided nonvanishing certificate: no CRT, bound on integer coefficients or reduction of an arbitrary real \(z\) is needed. The real existence arguments below do not infer existence from modular vanishing.

## 4. Exact rigidity at the fifteen-gon exceptions

**Theorem 2.** At each triangle exception, any part branching at either specified radius is, up to a Euclidean isometry allowing reflection after normalization, a subset of the following seven-site model. Both radii branch in the full model. At the bridge exception each part branching at one specified radius is exactly its four-site model, in which the other radius does not branch.

### The triangle model

Write \(\zeta=\zeta_{15}\). The triples
\[
 \zeta\{1,\zeta^5,\zeta^{10}\},\qquad
 \zeta^2\{1,\zeta^5,\zeta^{10}\}
\]
have unsigned chord indices \(\{1,6,4\}\) and \(\{2,7,3\}\), respectively. In the appropriate triple let \(s,t\) be the two roots with \(|1-s|^2=c_i,\ |1-t|^2=c_j\), and \(r\) the remaining root. Then \(s+t+r=0\), \(s^2=rt,\ t^2=rs,\ r^2=st\), and \(t/s\) is a primitive cube root.

In the complex plane put
\[
 X=0,\quad Y=(1-s)(1-t),\quad W=Y/r,\quad
 P_s=1-s,\quad B_s=(1-s)(1+t/s),
\]
and define \(P_t,B_t\) by swapping \(s,t\). Write \(L(q)=|1-q|^2\). Here are all unordered pair labels; the middle four rows also apply with \(s,t\) interchanged.

| Pairs | Squared distance |
|:---|:---|
| \(XY,XW\) | \(L(s)L(t)\) |
| \(YW\) | \(L(s^3)\) |
| \(XP_s,XB_s,P_sB_s\) | \(L(s)\) |
| \(YP_s,WB_s\) | \(L(s)\) |
| \(YB_s\) | \(L(s^2)\) |
| \(WP_s\) | \(L(s^2)\) |
| \(P_sP_t,B_sB_t\) | \(3=c_5\) |
| \(P_sB_t,B_sP_t\) | \(L(r)\) |

Indeed \(|1+t/s|=1\), \(Y-P_s=-t(1-s)\), \(B_s-Y=(t/s)(1-s^2)\), \(W-P_s=(1-s^2)/r\), and \(W-B_s=(1-s)/r\). Also \((1-s)(1-t)(1-r)=1-s^3\), \(P_s-P_t=t-s\), \(B_s-B_t=t/s-s/t\), and \(P_s-B_t=t-s/t=t(1-1/r)\). These positive labels prove distinctness. All are in the base except \(XY,XW\), both realizing \(z=c_i c_j\).

In particular \(P_s\) sees \(X,Y,B_s\) at squared radius \(c_i\), and \(P_t\) likewise sees \(X,Y,B_t\) at \(c_j\). For \(c_i\) the full edge set is exactly the triangle \(X,P_s,B_s\) with a leaf \(Y\) at \(P_s\) and a leaf \(W\) at \(B_s\); the two remaining sites are isolated. To check no extra equality in the table, if the chosen exponents are \(a,b\), then \(a,b\) are nonmultiples of five with \(a-b\equiv\pm5\bmod 15\). Neither \(2a,3a,5\) nor \(2b\) is congruent to \(\pm a\bmod 15\) (for \(2b\) reduce first modulo five). The alternative \(L(r)\) has the third distinct unsigned index. The same description holds on swapping \(s,t\). Every induced subgraph at either radius consequently has at most as many edges as vertices.

### The bridge model

Here \(c_3,c_6=(5\mp\sqrt5)/2\) in increasing order, so their sum and product are both five. Take either as \(R\) and the other as \(x\). On a circle of radius \(\sqrt R\) centered at \(O\), place \(B\) at angle zero and \(X,Y\) at angles \(\pm\theta\), with \(2R(1-\cos\theta)=x\). This is possible with \(0<\theta<\pi\) because \(0<x<4R\). Then \(BX^2=BY^2=x\) and \(XY^2=4x-x^2/R=5\) by the sum and product identities. The other three pairs at \(O\) have label \(R\). Thus the four sites are distinct; only \(R\) branches. The two models can be separate translated parts of the same family.

### Exhausting all possible extensions

Fix one of the seven exceptions and one of its two indices \(k\). Set \(R=c_k\), and let the eighth label be its prescribed \(z_0\). If a site \(O\) has neighbors \(A,B,C\) at squared radius \(R\), their three mutual labels must, as a multiset, be
\[
 \{c_k,c_{2k},z_0\}\quad\text{for a triangle},\qquad
 \{c_{9-k},c_{9-k},5\}\quad\text{for the bridge}.
\]
Indeed among the \(\binom{10}{3}=120\) multisets from the eight labels only this one survives the \(G_R=0\) test even modulo \(p\), and our models realize it. Label the three edges \(AB,AC,BC\) in increasing **index** order, giving squared distances \(x,y,w\), where the extra label has index eight and indices above seven fold by \(c_k=c_{15-k}\). This reordering is always possible since vertex permutations realize all permutations of the three edges.

For an additional site \(V\), the tuple \(a,b,c,d\) of its squared distances to \(A,B,C,O\) lies among \(8^4\) choices. Set
\[
 Q(a,b,c;x,y,w)=8abc+2tuv-2(av^2+bu^2+ct^2),\quad
 t=a+b-x,\ u=a+c-y,\ v=b+c-w.
\]
This is the determinant of twice the Gram matrix of the vectors from \(V\) to \(A,B,C\). Testing all four triples of targets gives the necessary zeros
\[
 Q(a,b,c;x,y,w),\quad Q(a,b,d;x,R,R),\quad
 Q(a,c,d;y,R,R),\quad Q(b,c,d;w,R,R).
\]
Over the same residue field the number of surviving tuples is **three** in each of the twelve triangle cases, **zero** in both bridge cases. The checker examines \(14\cdot4096=57344\) tuples. Distinct labels stay distinct on reduction, so these are upper bounds for actual tuple counts.

The three distinct neighbors on the circle are noncollinear. Their mutual distances fix the labeled triangle up to isometry, and distances to all three determine a point uniquely by subtracting squared-distance equations. Thus the four anchors are congruent to the corresponding model anchors, and each additional tuple permits at most one point. In the triangle cases the three remaining model sites realize three different tuples, exhausting the bound and forcing any extension to be a subset of the same model. In the bridge cases no extension exists. This proves Theorem 2.

## 5. Counts and sharpness

At a nonbranching radius the degree bound two gives at most \(u\) edges in each part. If two tested radii branch somewhere, §2 places us at an exception and §4 gives the same edge bound in every part even for the two affected radii. This proves Theorem 1.

For sharpness choose any tested \(R\) and use the four vertices of two equilateral triangles of side \(\sqrt R\) sharing an edge and on opposite sides of it. Five pairs realize \(R\) as squared distance; the sixth has label \(z=3R\), not in the base since otherwise its branching would violate §2's base test. Take 13 such parts and six two-point parts realizing the remaining six base labels. The tested length occurs on 65 pairs among \(n=64\) sites. This is a separating partition: place one point of each part at consecutive multiples of \(4M\) on a line, with \(M\) the maximum within-part length. Across lengths are at least \(2M>M\), so none equals any internal length. The same translation rule works for the bridge examples or to supply missing labels with two-point parts.

The branching limits are sharp as well. For the untested lattice labels \(1,3,4,7,13\) the respective neighbor triples
\[
 (1,1,3),\ (3,3,9),\ (4,4,12),\ (1,3,7),\ (3,4,13)
\]
give degree-three stars using only the base. Indeed all three side squares are strictly between zero and \(4R\), and the determinant is zero by direct integer substitution; the positive two-by-two principal minors and zero determinant give a positive semidefinite Gram matrix of rank two by a Schur complement. In the centered 13 model the center sees all thirteen vertices at squared radius one. These extra stars can be separate parts, while the tested branching maxima are achieved by the diamonds above or the triangle models in §4.

## 6. Separating partitions and fourteen-site subsets

A partition of \(n\ge5\) distinct planar sites is **separating** if there are at least two nonempty parts, some part is nonsingleton, and no within-part length occurs across different parts. A **rare** length is realized by at least one and at most \(n\) unordered pairs of sites in the full set.

**Corollary.** If the union of realized internal labels contains a scaled base \(\lambda\Lambda\) and includes at most one further label, there are two distinct rare lengths. More particularly, for the three circular bases at least \(5,6,6\) of their respective tested chord lengths are rare. If the largest part size \(t\) is at most 17, a single fourteen-site subset of one part using at most seven lengths already guarantees two rare lengths.

**Proof.** Under the first hypothesis, separation makes the internal count the full count at every tested length, and all tested lengths occur. Theorem 1 gives the chord counts. In the lattice row at least one of the two tested lengths is rare, and both are below the realized length \(\sqrt{13\lambda}\), so the rare diameter provides another. Here and below the planar diameter bound follows from the graph description in [2199, §1][forest].

For the second claim assume failure with \(t\le17\). The diameter \(D\) is rare, so every other length costs at least \(n+1\) pairs. If \(D\) occurred across parts, the largest internal length would be distinct from \(D\) and diametral in every part realizing it, hence rare by summing the planar diameter bound over the parts. Therefore \(D\) is internal. At most eight internal lengths are possible: nine would require \(8(n+1)+1\) pairs but the total internal pair count is at most \((t-1)n/2\le8n\).

Now [Amit and Claude (Anthropic), v3, Theorems 28 and 22][ac] give \(g(6)=13\) (maximum planar size with at most six distances) and the exhaustive fourteen-site classification for at most seven distances. Thus such a subset uses precisely seven. Of the 84 similarity types, the 81 triangular-lattice types have squared distances proportional to the lattice base. The other three are a regular thirteen-gon with center, a regular fourteen-gon, and a regular fifteen-gon minus one vertex. Normalizing the respective circumradii to one gives precisely the other three bases; deleting one vertex of the fifteen-gon retains every chord type since each type had fifteen pairs and loses only two. Similarity multiplies all squared distances by a common positive factor. The union of internal labels therefore contains a scaled base and at most one additional label, contrary to the first claim.

**Necessary cover and matching bounds.** In a failure with \(14\le t\le17\), every fourteen-site subset inside any one part must realize all eight internal labels. Consequently, on each part of size \(u\ge14\) the graph of **each** internal label has vertex-cover number at least \(u-13\): deleting a cover of size at most \(u-14\) would leave fourteen sites missing it. This gives at least three for \(u=16\) and four for \(u=17\). For the diameter graph these are also matching lower bounds: under failure [2199][forest] makes it a forest. In a nonempty forest with an edge, choose a leaf and its neighbor; delete both, add the neighbor to a cover of the remainder and the leaf edge to a matching of the remainder. Induction gives equal-size cover and matching, necessarily optimal.

This is not an exclusion of all eight-label parts of size sixteen or seventeen, nor of nonseparating configurations, and not an unrestricted resolution of Erdős–Pach #132.

## Reproduction and scope

Run **`python3 -IB verify.py`** with Python 3.9 or later and compare [replay.txt](replay.txt). The standard-library checker supplies the finite calculations in §§2–5. The diameter theorem and the computer-assisted classifications cited in §6 are inputs, not re-proved by the checker. The polynomial tests extend the three-ray Gram obstruction of [2626, §1][prior]; no claim of priority or external peer review is made.

[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[prior]: https://github.com/blakestone-x/math/blob/6ca44cf4af64fac2ecc2b074767f1508a7121b51/Erdos-132-convex-lattice/all-order-separating-twelve-fifteen-2626/theorem.md
