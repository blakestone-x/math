# A strict power improvement below the 11/12 convex-subset threshold

Let $P$ be a set of $n\ge2$ distinct points in the Euclidean plane. Let $D$ count distinct **positive** distances, $\mathcal R$ the number of them occurring on at most $n$ unordered pairs, and $H$ the maximum population of a positive-radius circle. Put
$$
 \eta=10^{-8},\qquad a=\frac{11}{12}-\eta .
$$

**Theorem A (entire set).** Fix $C\ge1$. Suppose $D\le Cn$ and $P$ has at least $n^a$ points in strictly convex position (vertices of their own convex hull). For all sufficiently large $n$ depending on $C$,
$$
 H\ \ge\ n^{3/4+\eta/4}.
$$
Consequently, apart from a possible point at their common center, all of $P$ lies on $k=O_C(1)$ concentric circles. Moreover
$$
 D-\mathcal R=O_C(n^{2/3}),\qquad
 \mathcal R\ge (k+1)(n-1)/4-O_C(n^{2/3}).
$$
Under the convex-subset condition alone, eventually $\mathcal R\ge n/2-2$.

**Theorem B (one center for a large subcollection).** There are absolute constants $c>0$ and $C_*>0$ such that if $M$ specified points of $P$ are in strictly convex position and $M\ge C_*D^{8/9}$, then at least $cM$ of the **specified points** lie on a family of at most $C_*(D/M)^2$ concentric positive-radius circles, each carrying at least $cM^3/D^2$ specified points. This is not a claim that all specified points, or any of the other sites, are on these circles.

The exponent gain in Theorem A is tiny but fixed: this includes the exponent $11/12$ itself, not just exponents strictly above it. The onset is not estimated. This is not an unrestricted inverse theorem or an all-orders solution of Erdős #132.

**Method and comparisons (checked December 14, 2026).** The inverse problem and the consecutive-anchor approach come from [Cinna Davis, *The regular-polygon threshold for intervertex distances*](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/) ([fixed text](https://github.com/1337isnot1337/solved-conjectures/blob/c548654fbeefcdf0e001074cb21c7148f48c0cec/results/fishburn-polygon-rigidity/proof.md)), with sufficient exponent $1-1/4096$. Compare [1989](https://github.com/blakestone-x/math/blob/a05c562a3eaa03f7df8155e5a9db53392ef1361a/Erdos-132-convex-lattice/weighted-frames-fifteen-sixteenths-1989/theorem.md) at $15/16+\epsilon$ and [1997](https://github.com/blakestone-x/math/blob/a05c562a3eaa03f7df8155e5a9db53392ef1361a/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md) at $11/12+\epsilon$. We use the finite circle inequality and profile lower bound of 1997, including its [next-match method](https://github.com/blakestone-x/math/blob/a05c562a3eaa03f7df8155e5a9db53392ef1361a/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/bundles.md). The new argument here uses a partition of the pins into circles, separates their centers from heavy anchor fibers, then recuts inside a single center to force high angular additive energy. Low-dimensional angular pieces and a uniform unit-equation bound give enough nearly disjoint distance lists. This comparison concerns sufficient exponents in the cited works, not an assertion of historical priority.

## 1. Cap profiles with prescribed covering circles

We prove Theorem B first, independently of Theorem A. We may argue along an arbitrary sequence with $M/D^{8/9}\to\infty$: the proof gives fixed absolute constants in the occupancy and count conclusions, so if no absolute threshold sufficed for these constants we could take counterexamples with ratio tending to infinity. At the end enlarge $C_*$ to cover both the hypothesis and the count bound.

A cap will mean an ordered list with increasing horizontal coordinates and strictly decreasing successive slopes, all in $(-1,1)$ after a fixed isometry. Every subsequence is again a cap, since each new slope is a weighted average over its own block of old slopes. All forward chord vectors have positive mutual dot product, so within any increasing triple the outer distance strictly exceeds either inner one. Edge lines are nonparallel, and all other cap sites lie strictly on the same side of each ordered edge by strict concavity. Put
$$
 m=\lfloor M/100\rfloor,\qquad h=m^3/D^2,\qquad
 h/m^{3/4}=(m/D^{8/9})^{9/4}\to\infty.
$$
By [1997 §1](https://github.com/blakestone-x/math/blob/a05c562a3eaa03f7df8155e5a9db53392ef1361a/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md) the specified points supply a cap of at least $6m$ sites. Indeed, one quadrant contains strictly exposing normals at at least a quarter of the convex vertices. Rotate it to point upward; chord slopes lie strictly between the two supporting slopes at the endpoints.

We will use subcaps of $2t+1$ sites, with $t\asymp m$ (only fixed absolute proportions are needed). Write the first $t+1$ as anchors $A_1,\ldots,A_{t+1}$ and the rest as pins $X$. Count quadruples $(i,j,x,y)$ with $1\le i,j\le t$ and $x,y\in X$ such that
$$
 (|A_i-x|,|A_{i+1}-x|)=(|A_j-y|,|A_{j+1}-y|).
 \tag{1}
$$
Their count is at least $4t^5/(9D^2)\gg m^2 h$ by (5) of 1997. In fact the rank gaps of each pin's profiles telescope to at most $D$, and the triangular weight $(1-s/(3D/t))_+$ on gap $s$ has total occurrence weight at least $2t^2/3$ and total squared weight over distinct profiles at most $D^2/t$.

Suppose $X$ is covered by $s=O(m/h)$ distinct positive-radius circles, not necessarily concentric. Since $s=O(m/h)=o(m^{1/4})$, we have the following useful refinement.

**Matched-circle rule.** Except for $O(m^{11/4}+m^2s^2)=o(m^2h)$ of the quadruples (1), there are covering circles $(c,\rho),(c',\rho')$ carrying $x,y$, respectively, with the following properties. For some direct rotation matrix $R$,
$$
 y-c'=qR(x-c),\qquad A_j-c'=q^{-1}R(A_i-c),\qquad q=\rho'/\rho.
 \tag{2}
$$
When $q=1$ the two anchor radii are equal, possibly zero. When $q\ne1$,
$$
                 |A_i-c|=\rho',\qquad |A_j-c'|=\rho .
 \tag{3}
$$

**Proof.** For equal-length anchor edges the direct isometry carrying the first ordered edge to the second sends $x$ to $y$: the reflection alternative lies on the wrong side of the edge because all pins are strictly on the same side of each ordered supporting line. For each $i,j$ and each ordered pair of covering circles, either the isometry carries one circle to the other or the circles after mapping intersect in at most two sites. This accounts for at most $2t^2s^2$ exceptions and proves (2) in this case.

For unequal-length edges use the following version of [1997, bundles §§1–3 and 5](https://github.com/blakestone-x/math/blob/a05c562a3eaa03f7df8155e5a9db53392ef1361a/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/bundles.md). For fixed $x,y$ the unequal-edge matches $(i,j)$ are increasing in both indices by monotonicity of distances along the anchors. Discard the last and those with next match $(k,l)$ more than $L=\lfloor t^{1/4}\rfloor$ ahead in either index. This costs $O(t^2(1+t/L))$ by telescoping. There are at most $t^2 L^2$ possible $(i,j,k,l)$. For one such quadruple consider **all** pin pairs satisfying both matches. Those index quadruples with at most two common pin pairs cost at most $2t^2L^2$.

For at least three common pairs, at least three distinct anchor correspondences are present among $i,i+1,k,k+1$ and $j,j+1,l,l+1$; repetitions occur on both sides together by distance monotonicity. Subtracting one squared-distance equality from the others yields $y=T(x)=Kx+b$ with $K$ invertible since each anchor triple is noncollinear. The common pin pairs occur in the same order on the two sides (use the first anchor), so $\det K>0$ by strict concavity of the pin sequence. For every anchor correspondence $A\mapsto B$ the polynomial
$$
                    |z-A|^2-|T(z)-B|^2
 \tag{4}
$$
is the same: differences are affine and vanish at three noncollinear source pins. Its linear coefficients give an affine map with linear part $K^{-\mathsf T}$ on the anchors taking them to their matches.

For fixed $i,j,k$ this implies at most one possible $l$. In the repeated case $l=j+1$. Otherwise the nonparallel source supporting lines meet at a particular affine parameter on the first edge, and hence the image intersection is fixed on the line of the $j$th edge. This point is exterior to the anchor hull since the image edges are disjoint exposing faces. There are just two supporting lines through it (the extreme rays to the hull), one known. Thus the other edge is fixed. Consequently the index quadruples with between three and $4s$ common pairs cost at most $4s t^2L=O(m^{11/4})$.

In every remaining index quadruple, (4) is nonzero: otherwise $K$ is orthogonal and $T(A)=B$ for the matched anchors, inconsistent with unequal edge lengths. The polynomial vanishes at more than $4s$ pins, at least five on one covering circle. Hence it is a nonzero scalar multiple of that circle's equation: restriction to a circle is a trigonometric polynomial of degree at most two, and vanishing identically makes the quadratic part scalar and the translated linear part zero. Thus all the common source pins lie on that circle $(c,\rho)$ and $K=qR$ with $q>0$, $q\ne1$. Their images lie on the circle centered at $c'=T(c)$ of radius $\rho'=q\rho$. This too must be a covering circle, since otherwise it meets their union in at most $2s$ points. Expanding (4) at $c$ now gives $A-c=qR^{\mathsf T}(B-c')$ and
$|A-c|^2-|B-c'|^2=(q^2-1)\rho^2$, proving (2)–(3). This proves the rule.

## 2. Many pins at one center

Call the first $3m$ sites of this cap the initial anchors and the next $3m$ the initial pins. Greedily remove a circle's sites from the remaining pins until fewer than $m$ remain. At each step we can remove at least $c h$ sites for an absolute constant $c>0$. Indeed [1997, finite inequality (1)](https://github.com/blakestone-x/math/blob/a05c562a3eaa03f7df8155e5a9db53392ef1361a/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md) applied to the remaining set with $v=\lfloor(m-1)/2\rfloor$ gives maximum circle population $H'$ there satisfying
$$
             (7/3)H'+16v^{3/4}\ \ge\ 4v^3/(9 D^2)
                   \gg h,\qquad m^{3/4}=o(h).
$$
In particular the cap and the distance budget in this application are those of a subset of $P$, not estimates for unrelated sites on the same circle. We obtain $s=O(m/h)$ different circles with disjoint **assigned** pin sets totaling at least $2m$ sites.

Suppose every center accounts for fewer than $m/2$ assigned sites. Split the centers into two blocks, each accounting for at least $m/2$: take centers up to the first time that threshold is reached, using fewer than $m$ assigned sites in that block.

For the initial anchors, call a circle around any of these centers heavy if it contains at least $B=20\sqrt m$ of them. Let $J$ be the sum of their anchor counts and $b$ their number. By Cauchy–Schwarz on the $3m$ anchors and at most two common points per pair of circles,
$$
 J^2/(3m)\le J+2b^2\le J+2J^2/B^2 .
$$
Thus $J\le 4m$ and at most $2\binom b2\le 16m^2/B^2=m/25$ anchors are on multiple heavy circles. Some block has at most $3m/2+m/25$ anchors on its heavy circles. Choose $t+1$ anchors outside these circles and $t$ assigned pins from this block, $t=\lfloor m/4\rfloor$, in their original order. Every radial fiber of the chosen anchors about any chosen center has size at most $B$, including a possible singleton at radius zero.

Apply the matched-circle rule with the covering circles in the block. The sum of the numbers of chosen pins physically on these circles is at most $t+2\binom s2=O(m)$, even with intersections. For a fixed pair of covering circles with equal radii, each $i$ admits at most $B$ choices of $j$ by (2); for unequal radii at most $B^2$ choices of $(i,j)$ occur by (3). Given $i,j,x$, there is at most one $y$ by strict monotonicity of anchor–pin distances. Summing first over source pins on the source circle and then over the circles, the nonexceptional quadruples number
$$
               O\big(m s(tB+B^2)\big)=o(m^2h)
$$
since $sB/h=O(m^{3/2}/h^2)=o(1)$ and $B=o(m)$. This contradicts (1). Therefore **one center $o$ accounts for at least $m/2$ assigned pins**. All are distinct specified sites. The family has $O(m/h)=O((D/M)^2)$ circles, each carrying $\gg h\gg M^3/D^2$ assigned pins. This proves Theorem B.

## 3. Recapping gives angular structure on many shells

Now impose the hypotheses of Theorem A, using exactly $M=\lceil n^a\rceil$ specified convex sites. Since $D\le Cn$ and $a>8/9$, the preceding argument applies, with
$$
 m\asymp n^a,\quad h\gg_C n^{3/4-3\eta},\quad
 s=O_C(n^{1/6+2\eta}).
$$
Assume for contradiction $H<U=n^{3/4+\eta/4}$. Keep only the assigned pins of that center. Denote their positive-radius circles by shells, with populations $N_i$ of assigned sites, each between $c h$ and $U$, and with angle sets $T_i\subset[0,2\pi)$ about $o$. For an additive group $G$ write
$$
 E_G(A,B)=\#\{(u,v,u',v')\in(A\times B)^2:u-v=u'-v'\},\qquad
 E_G(A)=E_G(A,A).
$$
We use both $G=\mathbb R$ and $\mathbb T=\mathbb R/(2\pi\mathbb Z)$. One has
$E_G(A,B)\le \sqrt{E_G(A)E_G(B)}$ by equating $u-u'=v-v'$ and applying Cauchy–Schwarz. Also $E_\mathbb T(T_i)\le 2E_\mathbb R(T_i)$ since each residue has at most two real lifts among the differences.

Set $J_0=n^{7\eta/2}$. Call a shell structured if
$$
                    E_\mathbb R(T_i)\ge N_i^3/J_0 .
$$
If unstructured shells account for at least $m/4$ assigned sites, take $2t+1$ of those sites in cap order with $t=\lfloor m/10\rfloor$, using the first $t+1$ as anchors and the rest as pins. All sites in this new cap are on the indicated shells. In (2), the centers now agree. Thus for nonexceptional matches the directed angular difference of $A_i$ and $x$ agrees with that of $A_j$ and $y$ modulo $2\pi$. Moreover the two shell labels for the first pair are either preserved or swapped on the second pair, by (2)–(3).

For a fixed ordered shell pair $(u,v)$ with multiplicity function $r_{uv}$ of directed angle differences, these two possibilities cost at most
$\sum_\theta (r_{uv}(\theta)^2+r_{uv}(\theta)r_{vu}(\theta))$.
This counts actual quadruples since their first anchors and pins determine the indices and angular coordinates identify sites on a given shell. Summing over the unstructured shells bounds the nonexceptional cost by
$$
 2\sum_{u,v} E_\mathbb T(T_u,T_v)
 \ \le\ 2\left(\sum_i\sqrt{E_\mathbb T(T_i)}\right)^2
 \ \le\ 4\left(\sum_i N_i\right)^2 U/J_0
 =o(m^2h),
$$
where the sum of the populations is at most $3m$ and $U/J_0=n^{3/4-13\eta/4}=o(h)$. This again contradicts (1). Hence there are $p$ structured shells with
$$
       p\ge m/(4U)\gg n^{1/6-5\eta/4},\qquad
       p\le s=O_C(n^{1/6+2\eta}).
 \tag{5}
$$

## 4. Extracting low-dimensional angular pieces

Here is the Balog–Szemerédi–Gowers step explicitly. Suppose a finite set $A\subset\mathbb R$ of size $N$ has $E_\mathbb R(A)\ge N^3/J_0$. Put $\delta=1/(2J_0)$. Join two copies of $A$ at $(x,y)$ if $x-y$ is in the set $V$ of differences with at least $\delta N$ representations. Then $|V|\le N/\delta$ and there are at least $\delta N^2$ edges: unpopular differences cost at most $\delta N^3$ in the energy and each surviving edge accounts for at most $N$.

For a uniformly random right vertex take its left neighborhood $F$. Call an ordered pair of left vertices bad if they have fewer than $\delta^2N/64$ common neighbors. If $b$ is the number of bad ordered pairs in $F^2$, then $\mathbb E b\le\delta^2N^2/64$ while $\mathbb E|F|^2\ge\delta^2N^2$. Choose $F$ with $|F|^2-16 b\ge 3\delta^2N^2/4$. Discard the vertices with more than $|F|/4$ bad partners in $F$, leaving $W$ of size at least $3|F|/4\ge\delta N/4$.

Any $x,x'\in W$ have at least $|F|/2$ choices of $z\in F$ good with both. Choosing common neighbors $y,y'$ of $(x,z),(z,x')$ gives at least $\delta^5N^3/2^{14}$ representations
$$
       x-x'=(x-y)-(z-y)+(z-y')-(x'-y')
$$
as signed sums from $V^4$. For fixed $x,x'$ the tuple recovers $y,z,y'$; fix one pair $x,x'$ per difference. Thus
$$
 |W-W|\le 2^{14}\delta^{-9}N\le2^{16}\delta^{-10}|W|,
 \qquad |W+W|\le 2^{52}J_0^{20}|W|.
$$
The second bound uses [Plünnecke–Ruzsa, Petridis Theorem 1.2](https://arxiv.org/pdf/1101.3507#page=2) with $W,-W$ and two copies of $-W$. In particular $|W+W|\le K|W|$ with $K=n^{72\eta}$ for sufficiently large $n$.

Use [Gowers–Green–Manners–Tao, Theorem 1.3 and footnote 2](https://arxiv.org/pdf/2311.05762v2#page=2): a finite subset of $\mathbb Z^d$ with sum doubling at most $K$ has a subset of size at least $K^{-110}$ times its size and affine dimension at most $40\log_2 K$, independently of $d$. The finitely generated subgroup of $\mathbb R$ spanned by $W$ is torsion-free, hence isomorphic to such a lattice; use its integer coordinates. The real dimension of the span of integer differences equals their rational rank. Consequently for each structured shell we obtain $T_i'\subseteq T_i$ such that
$$
 |T_i'|\ge \frac{N_i}{8J_0}K^{-110}\gg_C n^{3/4-8000\eta},
 \qquad
 \operatorname{rank}\langle T_i'-T_i'\rangle\le40\log_2 K .
 \tag{6}
$$
For any fixed angle $\phi$, the group generated by $\{e^{\mathrm i(u-\phi)}:u\in T_i'\}$ in $\mathbb C^\times$ has rank at most $40\log_2 K+1$. Indeed use the images of the differences and one extra generator. Torsion from reduction modulo a turn does not increase the rank.

## 5. Uniform overlap for different radial pairs

For each unordered pair of **different** structured shells take one shell as source, and pin at one site on the other. Form a list of distinct squared distances from the source subset (6) to that pin. The list is positive and has at least $|T_i'|/2$ entries: at most two source sites per distance by the cosine rule.

For two such lists, let their ordered radii be $(R,S),(R',S')$ and let $z,w$ be unit complex numbers given by the corresponding angle differences from the pins. A common entry requires
$$
 z+z^{-1}-\lambda(w+w^{-1})=\beta,\qquad
 \lambda=\frac{R'S'}{RS}>0,\qquad
 \beta=\frac{R^2+S^2-R'^2-S'^2}{RS}.
 \tag{7}
$$
We have $(\lambda,\beta)\ne(1,0)$, since the product and sum of squares identify an unordered positive pair. Choose one witnessing $(z,w)$ per common entry. By (6) all these pairs lie in a subgroup of $(\mathbb C^\times)^2$ of rank at most
$$
                         r=80\log_2 K+2.
$$

Use [Amoroso–Viada, *Small points on subvarieties of a torus*, Theorem 6.2, p. 26](https://iris.unito.it/retrieve/handle/2318/1944876/1212223/Duke5.pdf#page=27). For a subgroup of $(\mathbb C^\times)^d$ of rank at most $r$ and nonzero coefficients, a linear equation with right side one has at most $(8d)^{4d^4(d+r+1)}$ nondegenerate solutions (no nonempty vanishing subsum on the left). All monomial images used below have rank at most $r$, not $d$ times that bound.

* If $\beta\ne0$, divide (7) by $\beta$ and use the injective image $(z,z^{-1},w,w^{-1})$. In a vanishing proper subsum, a mixed pair requires $\lambda=1$ by absolute values, then the other two terms cancel as well, impossible. A same-side pair fixes its cosine as zero and therefore the common squared distance. A vanishing triple fixes the remaining term, again fixing the distance. Singles cannot vanish. So at most six common values need be added.
* If $\beta=0$, then $\lambda\ne1$. Rewrite (7) as
  $-z^2+\lambda zw+\lambda zw^{-1}=1$.
  The monomial image has at most two lifts by the first coordinate and then the second. A vanishing proper subsum must be a pair; a mixed one is impossible by $\lambda\ne1$, and the remaining possibility fixes the cosine of the second pair at zero.

Thus the intersection size is at most
$$
  6+2\cdot32^{1024(5+r)}
   =O\big(n^{5\cdot1024\cdot80\cdot72\eta}\big)
   =O(n^{0.294912}).
 \tag{8}
$$
The coefficient values need not be algebraic or uniformly separated. For comparison, using only the older [Evertse–Schlickewei–Schmidt, Theorem 1.1](https://arxiv.org/pdf/math/0409604v1#page=2), with bound $\exp((6d)^{3d}(r+1))$, the same proof works with $\eta=10^{-25}$ instead: the exponent in (8) is then at most $24^{12}\cdot80\cdot72\eta/\log 2<0.001$.

## 6. Contradiction and transfer

By (5)–(6), summing the $\binom p2$ list sizes gives
$$
                \gg_C n^{13/12-(8000+5/2)\eta}.
$$
By (5) and (8) the sum of their pairwise intersections is at most
$$
                O_C(n^{2/3+8\eta+0.294912})=o(n).
$$
Subtracting intersections lower-bounds the union; its size would be superlinear, impossible for $D\le Cn$. This proves $H\ge U$. The bounded-shell and rarity conclusions now follow from [1799](https://github.com/blakestone-x/math/blob/a05c562a3eaa03f7df8155e5a9db53392ef1361a/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) at the fixed positive exponent addition $\eta/4$. For the claim without a distance budget, if $D>n$ fewer than $n/2$ lengths are rich by counting pairs. Otherwise apply the theorem at $C=1$; two or more shells give the result by the leading term. On a single positive shell of at least $n-1$ sites any noncentral pin sees at least $(n-2)/2$ different chords, all rare by degree at most two except possibly the radius if the center is present.

**Diagnostics.** Run **python3 -IB verify.py** and compare with [replay.txt](replay.txt). The exact inequalities, angular examples and small graph checks test conventions and constants, not the asymptotic implications in place of the proof.
