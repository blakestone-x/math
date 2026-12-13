# Two-way confocal accounting for Euclidean distance records

A comparison of two noncongruent triangles defines a conic in the plane of the first test point and a confocal conic through the three first anchors. If a local part contains many anchors on the second conic, the usual bound on the multiplicity of the first conic degrades. The opposite direction of the confocal map instead lets us charge that comparison to the local conic. The resulting estimate works on **the entire incidence layer**, with no selection against locally rich conics.

## 1. A reverse uniqueness lemma in any dimension

Use ordered nondegenerate simplices in $\mathbb R^d$, $d\ge2$, with shapes up to all Euclidean isometries, including reflection. For first anchors $p_j$ and an opposing shape represented by $q_j$ ($0\le j\le d$), equating the differences of the squared distances relative to anchor zero determines the second test as an invertible affine function $y=Lx+t$ of the first. This is because the $d$ linear parts on either side are a basis. Put
$$
 F(x)=|x-p_j|^2-|Lx+t-q_j|^2.
$$
This does not depend on $j$ or on the representative for the opposing shape. Assume the shapes differ and the homogeneous matrix of $F$ is invertible. Write $F=\lambda Q$, $\lambda\ne0$, where
$$
 Q(x)=x^TDx-2b^Tx+c,\qquad
 H=\begin{pmatrix}D&-b\\-b^T&c\end{pmatrix},\qquad
 J=[I_d\ \ 0],\qquad E=J^TJ .
$$
Here $H$ is real symmetric and $D\ne0$; indeed $I-L^TL$ cannot vanish for differing shapes, since the difference equations then force congruence. Use the original physical coordinates, not conics up to affine equivalence.

From [the confocal simplex lemma, §§2–3](../confocal-simplex-fiber-multiplicity-1769/theorem.md), $M_\lambda=I-\lambda D=L^TL\succ0$ and the first anchors lie on the quadric
$$
 Q_\lambda(p)=Q(p)+\lambda(Dp-b)^TM_\lambda^{-1}(Dp-b).
$$
Its homogeneous matrix $H_\lambda=H+\lambda HJ^TM_\lambda^{-1}JH$ is invertible, with quadratic block $D M_\lambda^{-1}\ne0$. A fixed $Q$ and one first anchor determine at most one admissible $\lambda$. Indeed the derivative at a fixed point $p$ is $|M_\lambda^{-1}(Dp-b)|^2$ on the positivity interval. If $Dp=b$, then $Q(p)\ne0$ by invertibility of $H$ and there is no root. The ordered opposing shape is then fixed by the first placement and $\lambda,Q$, since its edge Gram entries are
$$
 (p_j-p_0)^TM_\lambda^{-1}(p_k-p_0).
$$
These statements include singular $D$. The projective matrix of $H_\lambda$ is intrinsic to the comparison: replacing $H$ by $aH$ replaces $\lambda$ by $\lambda/a$ and scales $H_\lambda$ by $a$.

**Reverse uniqueness.** Fix a first simplex, a test $x$, and a projective local quadric through the first anchors. Among different opposing shapes giving this quadric as $Q_\lambda=0$, **at most one** gives an equal record at $x$.

To prove this, direct multiplication gives the inverse identity
$$
 H_\lambda^{-1}=H^{-1}-\lambda E.
 \tag{1}
$$
For instance, the product of $H^{-1}-\lambda E$ with $H_\lambda$ is the identity by $(I-\lambda D)M_\lambda^{-1}=I$. Fix any representative $G$ of the local quadric and write $G=a H_\lambda$, $a\ne0$. Its quadratic block is $D_G=aD M_\lambda^{-1}$. Set $v=\lambda/a$. Then
$$
 I+vD_G=M_\lambda^{-1}\succ0,\qquad
 (G^{-1}+vE)^{-1}=aH .
 \tag{2}
$$
Thus the confocal operation on $G$ with parameter $-v$ is admissible and gives $aH$. A coinciding record requires the test $x$ to lie on that quadric, so the same derivative argument, now starting at $G$, fixes $-v$ uniquely. Consequently both the matrix $aH$ and the comparison polynomial $F=v(aQ)$ are fixed, independently of any choice of scale. The Gram formula fixes the opposing ordered shape. This proves the lemma. It bounds shapes, not the number of their placements or test points.

## 2. A two-way layer estimate in the plane

Take $m$ distinct planar sites and disjoint parts of size at most $2s$ for $s\ge1$; they need not cover the sites. Use $M\ge1$ distinct ordered noncollinear triples within parts as placements. An incidence consists of a placement and one of the $m$ sites as a test; its record is the ordered triple of squared distances. A layer is an arbitrary nonempty subset of these incidences. Suppose:

* each ordered shape represented in the layer occurs on at least $R$ placements in the full family, $1\le R\le M$;
* for any one shape and one record together, there are at most $D_*$ incidences in the layer.

Put
$$
 b=M/R,\quad b_0=\min(b,ms^{4/3}/R),\qquad H_w=\min(M,mw^2).
$$
Here $w\ge4$ is an integer threshold, not a bound on conic occupancies. For $0<\varepsilon<2/21$ set
$$
 A=\frac{10}{2-21\varepsilon},\qquad B=\frac{21}{2-21\varepsilon}.
$$

**Theorem.** The number $Q_*$ of ordered pairs of incidences in the layer with identical record, counting the diagonal, satisfies for every such $w$
$$
\begin{aligned}
 Q_*\ll_\varepsilon D_*\big[&
 M\{m+b+(m b_0)^{2/3}\}\\
 &+m^{2/3}(Mb)^{2/3}H_w^{1/3}
 +m^{10/21}(Mb)^{19/21+\varepsilon}H_w^{2/21}\\
 &+m^2\{s^2+s^{A-1}w^{3-B}\}\big].
\end{aligned}
\tag{3}
$$
The last line can be omitted if $w\ge2s$. There is no line or proper-conic occupancy hypothesis on the parts. In particular for $M\asymp ms^2$ the new last line, relative to the cost $M m$, is $O_\varepsilon(1+s^{A-3}w^{3-B})$.

**Proof.** A proper conic means a nonempty real degree-two locus with an invertible homogeneous matrix. Its polynomial is irreducible even over $\mathbb C$, since a product of linear forms has matrix of rank at most two. Two distinct such conics meet at most four times by Bézout; equal ones have proportional equations. The claim about equal conics uses that a real point is nonsingular, giving infinitely many real points on the locus.

Fix a first placement and an opposing represented shape. Each first test contributes at most $D_*$ comparisons to that shape, since the record is fixed. By [the global comparison argument, §§2–3](../planar-trimmed-weighted-comparison-1770/theorem.md), the same-shape case, singletons, empty loci and comparisons containing a line have total cost at most the first line of (3) times $O(D_*)$. These steps do not use the proper-conic hypothesis of that earlier theorem. In particular any line component forces some corresponding side to have equal length, yielding the $b_0$ bound, and a fixed line for a fixed first placement gives at most three different opposing shapes. The other comparisons giving an equal record have a proper test conic.

Associate to each remaining pair (first placement, opposing shape) its proper test conic and its proper local conic $Q_\lambda=0$ from §1. The latter contains the three first anchors, so is nonempty. The total number of pairs is at most $Mb$ since there are at most $b$ represented shapes. Split **pairs** according to the number of sites of the first placement's own part on the local conic. No placement is discarded, and its different comparisons may be on different sides of the split.

**At most $w$ local sites.** Give each distinct physical test conic weight equal to the number of these pairs producing it. For a fixed test conic, the first anchor fixes at most one local conic by the forward direction of §1, and also fixes its part. There are at most $(w-1)(w-2)$ choices of the other two anchors if a pair on this side exists, and the opposing shape is then determined. Also each first placement gives at most one opposing shape at this fixed test conic. Hence its weight is at most $H_w$.

Apply [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=5) in the fixed projective coefficient space of conics of dimension five, with no common irreducible components between distinct conics. The unweighted estimate for $m$ points and $v$ conics is
$$
 O_\varepsilon\left((mv)^{2/3}+m^{10/21}v^{19/21+\varepsilon}+m+v\right).
 \tag{4}
$$
For integer weight levels $j\le H_w$ let $v_j$ count conics of weight at least $j$. Summing (4), use $\sum_j v_j\le Mb$, $\sum_j v_j^c\le H_w^{1-c}(Mb)^c$ for $0<c<1$, and $v_j^\varepsilon\le(Mb)^\varepsilon$. This gives the second line of (3) times $O_\varepsilon(D_*)$, plus $O_\varepsilon(D_*[mH_w+Mb])$ already covered.

**More than $w$ local sites.** Now fix instead the first placement and a local conic containing its anchors. Every test allows at most **one** opposing shape with this particular local conic, by reverse uniqueness. Thus each such (placement, local conic) costs at most $mD_*$, even if it produces many different test conics as the test varies.

In a part of $t$ sites, let $b_r$ count proper conics carrying at least $r\ge5$ sites. There are finitely many, since any five sites lie together on at most one. Using $r b_r$ as a lower bound in (4) gives
$$
 b_r\ll_\varepsilon t^2/r^3+t/r+t^A r^{-B}.
 \tag{5}
$$
Indeed for sufficiently large $r$ absorb the $O_\varepsilon(b_r)$ term and invert the three remaining bounds separately. For bounded $r\ge5$ use $b_r\le\binom t5$ and $A\ge5$.

Use dyadic lower endpoints $r=2^j(w+1)\le t$. Each conic in that range contributes fewer than $(2r)^3$ ordered triples. Summing (5) against this quantity bounds the number of (placement, local conic) pairs in the part by
$$
 O_\varepsilon(t^2\log(2t)+t^3+t^A w^{3-B})
 =O_\varepsilon(t^3+t^A w^{3-B}),
$$
since $B>3$. Summing over parts using $t\le2s$ and total size at most $m$ gives $O_\varepsilon(m[s^2+s^{A-1}w^{3-B}])$. Multiplying by $mD_*$ proves the last line of (3). For $w\ge2s$ this case is empty. This completes the proof.

**Scope and sources.** The confocal geometry is related to classical Ivory theory; see [Izmestiev and Tabachnikov](https://arxiv.org/abs/1610.01384). The quantitative inputs above are [1769](../confocal-simplex-fiber-multiplicity-1769/theorem.md) (theorem SHA-256 `d34ed4acbeb0db0b795a6c1a516d2ca0a3a6858ecfae43215b301d59cbeb05a1`), [1770](../planar-trimmed-weighted-comparison-1770/theorem.md) (theorem SHA-256 `0e68aa372ce813f279409b931998d5a635a1e7b8e66d557911858aeb4c1f702d`) and the cited incidence theorem. This is a comparison estimate, not by itself a rare-distance exponent. No priority, external review or formal verification claim is made.

**Diagnostics.** Run `python3 -B verify.py` with assertions enabled and compare to [replay.txt](replay.txt). The finite checks test the two directions of the confocal map and the layer split; they do not establish the general incidence theorem.
