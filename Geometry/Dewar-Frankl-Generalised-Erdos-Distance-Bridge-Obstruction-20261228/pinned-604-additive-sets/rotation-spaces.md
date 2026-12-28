# A small list of frequent rotations forces a low-degree number field

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Rotation lists](chord-lists.md) · [Angle cells](angle-cells.md) · [Consecutive chords](arcs.md) · [Checks](check_rotation_spaces.py) · [Output](rotation-spaces-results.txt)

## 1. A cardinality obstruction for arbitrary planar sets

Let $P\subset\mathbb C$ consist of $n\ge3$ distinct labeled sites. Write $L=\log(2n)$, and let $D_x$ be the number of positive distances from $x$ to $P$. Put
$$
              \rho=n^{-2}\sum_xD_x,\qquad B=\{x:D_x\le n/10\}.
$$
Assume $\rho$ is smaller than an absolute constant. Thus $|P\setminus B|\le10\rho n$. With any distinct $p,q\in B$ define
$$
          w_a=(a-p)/(q-p),\qquad
          K_B=\mathbb Q(w_a,\overline{w_a}:a\in B),\qquad
          d_B=[K_B:\mathbb Q] .
$$
The field is independent of the normalizing pair, and $d_B$ may be infinite.

Draw a uniform ordered pair of distinct sites $x,y$. Take $z$ uniformly from the sites on the circle centered at $x$ through $y$, or take the next site counterclockwise after $y$, returning $y$ on a singleton. Consider the rotation
$$
                             u=\frac{z-x}{y-x} .
$$
Fix one list $\mathcal U$ of $m\ge1$ possible rotations for this entire experiment. The list may depend arbitrarily on the configuration. A hit means $u\in\mathcal U$.

**Claim.** For every fixed $\delta>0$ there are $c_\delta,C_\delta>0$ such that if $\rho\le c_\delta$ and the list hits with probability at least $\delta$ in either experiment, then
$$
                \boxed{\quad \log(2m)\ge c_\delta\min\{\sqrt L,d_B\}.\quad}       \tag{1}
$$
In particular, for $\log(2m)\le c'_\delta\sqrt L$ with a sufficiently small $c'_\delta$, the normalized sites of $B$ and their conjugates lie in **one number field of degree at most $C_\delta\log(2m)$**. No algebraicity or height hypothesis on the list or sites is needed.

Thus on a sequence violating the sharp **maximum** bound of [Erdős 604](https://www.erdosproblems.com/604), eventually $B=P$. A list of size polynomial in $\log n$ accounting for a fixed positive probability forces $d_B=O(\log\log n)$. Conversely if $d_B\ge\sqrt L$, any list of $\exp(o(\sqrt L))$ rotations has vanishing success. This also applies to sets with a transcendental normalized coordinate. For a failure of the **sum** bound, the same conclusions apply with $|B|=(1-o(1))n$ and sampling on the whole set.

We prove more quantitatively that for absolute $c,C>0$ and every $K$ with
$$
          2\le K\le\exp(c\sqrt L),\qquad d_B>C\log(2K),
$$
the hit probability is
$$
                 \ll \sqrt\rho+\frac mK .              \tag{2}
$$
For any integer $1\le j\le1/\rho$, use only circles of size at least $2j$ and choose a uniform step in $[j,2j)$ after $y$, counting unused draws as misses. In (2) replace $\sqrt\rho$ by $(j\rho^2)^{1/4}$. This also gives (1) uniformly for these windows. Indeed, taking $K=\exp(c_2\min\{\sqrt L,d_B\})$ for a small absolute $c_2>0$ gives
$$
             \Pr(u\in\mathcal U)\ll
                \sqrt\rho+m\exp(-c_2\min\{\sqrt L,d_B\})                  \tag{2a}
$$
with the same replacement for windows. Bounded values of the minimum are covered trivially. This implies (1) on taking $\rho$ sufficiently small depending on $\delta$.

The proof uses additive structure only **after** finding many instances of the same linear relation $z=(1-u)x+uy$. Section 2 gives rational vector spaces assigned to finite sets by an entropy optimization. Section 3 finds such spaces which transform exactly under most of the hits. These spaces need not be identical. We use projective incidence bounds and repeated chords to handle that ambiguity in §§4–5.

## 2. An entropy calculation for rational subspaces

All vector spaces in this section are over $\mathbb Q$ inside $\mathbb C$. Regard a finite-valued random variable $X$ there as discrete, with Shannon entropy $H$ in natural units. For a finite-dimensional subspace $V$ define
$$
                  f_X(V)=H(X\mid X\bmod V)
                         =H(X)-H(X\bmod V).
$$
Here the quotient variable just records which coset contains $X$. For $s>0$ let $V_X(s)$ be the largest maximizer under inclusion of
$$
                             f_X(V)-s\dim V .                              \tag{3}
$$
It exists. Intersecting $V$ with the span of support differences lying in $V$ preserves all the coset equalities on the support, and proper reduction increases the objective. Hence only finitely many candidates are needed. Also
$$
                  f_X(U)+f_X(V)\le f_X(U+V)+f_X(U\cap V) .
$$
Indeed the two coset variables jointly give exactly the coset modulo $U\cap V$, and share the common function $X\bmod(U+V)$. Apply subadditivity of conditional entropy given this common function. The objective has the same inequality by the dimension identity, so sums of maximizers are maximizers. Scaling $X$ by a nonzero complex number scales $V_X(s)$ by that same number.

### Compatibility with addition

Let $X,Y$ be independent and put $Z=X+Y$. For $U\subseteq V$,
$$
      f_Z(V)-f_Z(U)=H(Z\bmod U\mid Z\bmod V)
                         \ge H(X\bmod U\mid X\bmod V)=f_X(V)-f_X(U).
$$
Condition additionally on $Y$ and subtract its known value. Consequently
$$
                 V_X(s),V_Y(s)\ \subseteq\ V_Z(s) .                       \tag{4}
$$
In fact put $U=V_X(s)$ and $V=V_Z(s)$. In the objective for $Z$, the change from $V$ to $U+V$ is at least the same change for $X$, which by the subspace inequality is at least the change for $X$ from $U\cap V$ to $U$. This is nonnegative. Maximality under inclusion of $V$ gives $U\subseteq V$, and the other inclusion follows by symmetry.

The maximum in (3) is continuous and piecewise linear in $s$, equals $H(X)$ at zero by extension and is eventually zero. Off its finitely many corners its slope is $-\dim V_X(s)$. Integration gives
$$
                        \int_0^\infty\dim V_X(s)\,ds=H(X).
$$
By (4), whenever $V_X(s)\ne V_Z(s)$ the dimensions differ by at least one. The set of parameters where $V_X(s)\ne V_Y(s)$ therefore has measure at most
$$
                               2H(Z)-H(X)-H(Y).                            \tag{5}
$$
In particular this costs $O(\log(2K))$ for independent uniform variables on sets of sizes at least $n/K^{O(1)}$ whose sumset has size at most $nK^{O(1)}$.

### A common interval with positive rank

Fix an absolute $C_0$ and suppose a set $A$ satisfies
$$
                      |A|\ge n/K^{C_0},\qquad
                      |A+A|\le K^{C_0}|A| .                              \tag{6}
$$
Write $V_A(s)$ for the space from the uniform variable on $A$, and set $k=\log(2K)$. For $K\le\exp(c\sqrt L)$ with $c$ sufficiently small depending on $C_0$, there is a **common** interval
$$
                       I=[c_1 L/k,2c_1 L/k]                               \tag{7}
$$
on which $1\le\dim V_A(s)\le k/c_1$ for every such $A\subseteq P$, where $c_1>0$ depends only on $C_0$.

To see this, apply the dimension theorem of Manners, stated in [Green–Manners–Tao, Theorem 1.8](https://arxiv.org/pdf/2306.13403#page=7). Embed the finite set in an integer lattice, using a rational basis of its span and clearing a common denominator. This preserves sums, and real affine dimension of a subset of that lattice equals rational affine dimension. There is $A'\subseteq A$ with
$$
                 |A'|\ge |A|\exp(-O_{C_0}(k^2)),\qquad
                 \dim_{\mathbb Q}\operatorname{span}(A'-A')\ll_{C_0} k .
$$
Let $V$ be this span. Choosing one representative of $A$ per coset and adding $A'$ gives disjoint translates inside $A+A$. Thus
$$
             |A\bmod V|\le |A+A|/|A'|\le\exp(O_{C_0}(k^2)).
$$
For uniform $X$ on $A$ we get $f_X(V)\ge\log n-O_{C_0}(k^2)\ge L/2$ for sufficiently small $c$ and large $n$. Choose $c_1$ so $s\dim V\le L/4$ throughout (7). The maximum in (3) is then positive, forcing positive dimension, and the upper bound follows from $s\dim V_A(s)\le H(X)\le L$.

## 3. Transporting subspaces along hits

We may assume $m\le K$ and $n$ large throughout. Discard $z=y$, at probability cost $O(\rho)$ in the first two experiments by summing over circles. Restrict the list to unit numbers other than one. Count all its hit triples on distinct sites for now, independent of the sampling rule. We first partition some of $P$ into disjoint pieces satisfying (6), so that all but $O(mn^2/K)$ hits have all their sites in the pieces.

Here are elementary details of the extraction. Start with residual set $R=P$. If some $u\in\mathcal U$ has at least $n^2/K$ triples
$$
                       z=(1-u)x+uy                                      \tag{8}
$$
with one specified role in $R$, use that role as the left vertex of a bipartite graph and a second role as right vertex. Each side is a copy of $P$, with isolated vertices permitted. The third site in $P$ is determined by the edge as $\alpha a+\beta b$ in the left and right vertices $a,b$, with both coefficients nonzero.

By the elementary four-edge walk count in [Rich motions §2](../pin-couplings/rich-motions.md), at density $\eta\ge1/K$ there are at least $\eta n/4$ left vertices forming a set $A$ in which every ordered pair is joined by $\gg\eta^7n^3$ walks of length four. In brief, call two left vertices bad together if they have fewer than $\eta^3 n/256$ common neighbors. A random right neighborhood has expected size $\eta n$ and expected number of ordered bad pairs at most $\eta^3 n^2/256$. Some neighborhood $U$ has size at least $\eta n/2$ and at most $|U|^2/16$ bad pairs, by subtracting $32/(\eta n)$ times that count from its size. Drop vertices with more than $|U|/4$ bad partners. Each remaining pair has at least $|U|/2$ possible middle vertices in $U$ good for both, with the two right vertices then chosen independently. In particular $A\subseteq R$.

The alternating sum of the four edge outputs recovers $\alpha$ times the difference of the endpoints. The first vertex and these outputs recover the walk. Fix one witness pair per difference. Hence
$$
                     |A-A|\ll n^4/(\eta^7 n^3)\ll K^8 |A|.
$$
By the [Plünnecke–Ruzsa inequality](https://ocw.mit.edu/courses/18-225-graph-theory-and-additive-combinatorics-fall-2023/mit18_225_f23_lec_full.pdf) this gives (6) with an absolute $C_0$. Remove $A$ from $R$ as a new piece and repeat. There are at most $4K$ pieces. At termination the discarded hits touching $R$ cost at most $3mn^2/K$.

### Popular combinations of pieces

Write $A,D,F$ for the respective pieces of $x,y,z$, allowing coincidences. Discard each combination $(u,A,D,F)$ with fewer than $n^2/K^4$ hits, costing another $O(mn^2/K)$ by the piece count. For any remaining combination put
$$
                      A_1=(1-u)A,\qquad A_2=uD,\qquad A_3=F .
$$
Then
$$
                              |A_1+A_2|,\ |A_1-A_3|\le nK^{O(1)} .       \tag{9}
$$
Indeed fixing one output with at least $n/K^4$ representations gives an intersection $J=A_1\cap(w-A_2)$ of that size. By the Ruzsa triangle inequality
$$
             |A_1-(w-A_2)|\le |A_1-J||J-(w-A_2)|/|J| .
$$
The numerators use the small difference sets of the two pieces. This inequality follows by choosing one witness pair per difference and inserting each element of $J$ in between. Similarly fix one second input with at least $n/K^4$ representations to see that a translate of $A_1$ has large intersection with $A_3$, giving the other bound.

For $s$ uniform on (7), apply (5) first to $A_1,A_2$, then to $A_1,-A_3$, using (9). Except with probability $O(k^2/L)$ this gives, writing $V_a$ for $V_{A(a)}(s)$ on the piece $A(a)$ of a site $a$,
$$
                         (1-u)V_x=uV_y=V_z .                              \tag{10}
$$
Indeed (3) commutes with nonzero scaling and negation fixes a subspace. Take $c$ small enough that this exceptional probability is at most $1/2$, uniformly in each remaining combination. Weight the hits according to **the experiment in question**. Each triple has probability at most $1/(n(n-1))$, so all discarded hits including diagonals have total probability $O(\rho+m/K)$. Averaging gives a single $s$ for which at least half the remaining probability satisfies (10). Fix this $s$ and call these last hits retained. Thus
$$
           \Pr(u\in\mathcal U)\le 2\Pr(\text{retained})+
                                         O(\rho+m/K).                     \tag{11}
$$
No entropy estimate for the weighted sample itself is needed.

## 4. Projective lines and a second field

Partition the sites in the pieces by the equivalence of their spaces under multiplication by nonzero complex scalars. Every retained triple lies in one class by (10). Within a class fix a representative space $V$ and write
$$
              V_a=v_a V,\qquad E=\{\lambda\in\mathbb C:\lambda V\subseteq V\}.
$$
Take $v_a\ne0$. The set $E$ is a number field of degree at most $\dim_{\mathbb Q} V\ll k$. Indeed it contains $\mathbb Q$, is closed under sums, differences and products, and multiplication by a nonzero element maps the finite-dimensional space $V$ **onto** itself. This gives closure under reciprocals. Evaluation at a fixed nonzero member of $V$ embeds $E$ linearly into $V$. Put $E_0=E\cap\overline E$, a conjugation-stable subfield of $E$.

View $\mathbb C^2$ as a vector space over $E$ and assign the site $a$ the projective point represented by
$$
                              P_a=(1,a)/v_a .
$$
Changing $v_a$ for the same space changes the representative by a nonzero element of $E$. Distinct sites give distinct projective points. By (8) and (10),
$$
                    P_z=\frac{(1-u)v_x}{v_z}P_x+\frac{uv_y}{v_z}P_y
$$
with both coefficients in $E$. Thus the three sites lie on one projective $E$-line.

On any such line containing two sites with the **same** space, all its sites have that same space. In fact choose the same scalar $v$ for those two. In their $E$-span every first coordinate belongs to $E/v$. Thus $v/v_a\in E^\times$ for each site on the line. Every line with different spaces therefore has at most one site per piece, hence at most $4K\le\sqrt n$ sites for large $n$.

For any retained triple on a line with constant space we have $u\in E$. Since $\bar u=1/u$, we have $u\in E_0$. Consequently this triple also lies on an **affine** $E_0$-line in $\mathbb C$, of the form $x+(y-x)E_0$. Count these lines on the whole equivalence class, without any restriction on its first projective line. Each retained triple thus belongs to at least one of these two families:

* projective $E$-lines having different spaces, each of population at most $\sqrt n$,
* affine $E_0$-lines.

In either family any two distinct labels are together on at most one line, also across the disjoint classes.

### What a large affine line would imply

Suppose such an affine line contains more than $8\rho n+2$ sites. Normalize two of them to $0,1$. Their whole line then has coordinates and conjugates in $E_0$. Every pin with $D_x\le4\rho n$ belongs to this field in these coordinates. Indeed there are three sites of the line on one of its positive circles, by pigeonholing even if the pin itself is on the line. These three noncollinear sites determine its circumcenter over $E_0$. Explicitly, subtracting squared distances to a reference site $b$ from those to two others $a$ gives two equations
$$
        (\bar a-\bar b)x+(a-b)\bar x=|a|^2-|b|^2 .
$$
The determinant is nonzero by noncollinearity.

At least $3n/4$ pins meet this first distance threshold. Repeating the argument on these sites for each pin in $B$ shows that the normalized sites of $B$ and their conjugates belong to $E_0$. Changing normalization within $B$ preserves that conclusion. Thus $d_B\le [E_0:\mathbb Q]\ll k$. Under the degree hypothesis of (2), with $C$ sufficiently large, every line of the second family has population at most $8\rho n+2$.

## 5. Counting the retained triples

For each family, the number of lines of population at least $h\ge2$ is
$$
                                O(n^2/h^3+n/h) .                          \tag{12}
$$
Indeed restrict to one class and take coordinates over the relevant field in the finite span of its representatives, using homogeneous representatives $(1,a)$ for the affine family. Dependence and independence of pairs and triples are preserved on extending scalars to $\mathbb C$ by the minor test. A generic linear projection to three complex coordinates preserves the same finite list of tests, and a projective chart avoids all the points at infinity. Apply the [complex point-line theorem of Tóth](https://arxiv.org/abs/math/0305283) in this chart, using pair counting at bounded $h$. This gives (12) with the class size in place of $n$. Sum over classes. The Euclidean radius and order tests are always in the original plane.

Assume the degree hypothesis of (2). Each family now has maximum population $O(\sqrt n+\rho n)$. For $H\ge2$ summing squares of populations above $H$ in dyadic ranges gives
$$
                   O\big(n^2/H+n(\sqrt n+\rho n)\big)
                        =O\big(n^2(H^{-1}+\rho)\big).                     \tag{13}
$$
Here $\rho\gg n^{-1/2}$ follows by choosing two pins with $D_x\le 2\rho n$ and intersecting their circles to cover all sites other than the pins. Thus (13) divided by $n(n-1)$ bounds the probability that the starting arm belongs to one of these lines.

**Uniform target.** Use (13) above $\sqrt n$. Within a line population of $h$ sites there are $O(h^{5/2})$ ordered nondiagonal equal-radius triples. Indeed in the original plane count each perpendicular bisector with weight the number of ordered pairs it reflects, at most $h$, with total weight at most $h^2$. The lines supporting just one pin cost at most $h^2$. The sum of squared pin populations on all remaining lines is $O(h^2)$ by counting pairs of pins. Cauchy–Schwarz gives the bound. Hence by (12) the dyadic ranges up to $\sqrt n$ cost $O(n^2\sum_{h\ {\rm dyadic}}h^{-1/2})=O(n^2)$ triples. The uniform-circle sampling weights have sum of squares
$$
                         \frac{\rho n^2}{n^2(n-1)^2}
$$
over all triples, since a circle with $g$ sites gives $g^2$ ordered draws of weight $1/(n(n-1)g)$ each. Cauchy–Schwarz bounds the probability on the small lines by $O(\sqrt\rho)$.

**Windows and consecutive targets.** For the window of §1 take $H=(j\rho^2)^{-1/4}$, at least two for small $\rho$. On the lines of population at most $H$ in each family, every ordered chord $y,z$ occurs at most $H$ times, since any witnessing pin must be on the unique line of that family through its endpoints. By [Consecutive chords (3)](arcs.md), the number of these triples per family is at most
$$
                 O\left(n^2j\left(H/n+(Hj\rho^2)^{1/3}\right)\right).
$$
This is the circular-arc crossing estimate applied to a subfamily with bounded ordered chord multiplicity. Divide by $n(n-1)j$ and add the large-line probability from (13). The result is $O((j\rho^2)^{1/4})$, since $H^2\ll n$ and $\rho\le 1/H$. The case $j=1$ covers the consecutive rule apart from singletons.

Combining these estimates with (11) proves (2) and its window version.

## 6. Scope and checks

[The exact diagnostic](check_rotation_spaces.py) and [saved output](rotation-spaces-results.txt) test the parameter intervals of (3), inclusion under convolution, the transport identities, and the distinction between the two kinds of lines. The finite examples do not establish the entropy or incidence estimates in general.

The list in (1) is global. The estimates in [Rotation lists](chord-lists.md) and [Chord quotients](chord-quotients.md) allow different predictions along different bisectors. The present field bound does not control heights, the additive doubling of the whole configuration, or the number of distinct distances in low-degree fields. One remaining question is whether the transport in (10) also restricts denominators on the pieces where the spaces agree. The unrestricted sharp pinned-distance estimate remains open.
