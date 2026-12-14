# An exact-mass pressure bridge for three eight-chamber incidences

In the open unit square, let $L$ count interior interfaces once and omit the walls. For the eight chamber areas $A_i$ set
$$
 a=\tfrac18,\qquad e=\tfrac12\sum_i|A_i-a|,\qquad
 B(e)=\frac{4.026}{1+\sqrt{\max(1-8e,0)}} .
$$
Thus $e$ is both the sum of deficits and the sum of surpluses. For arbitrary nonnegative areas summing to one, $0\le e\le7/8$. The estimates below require no lower bound on positive areas.

**Theorem (computer-assisted).** In any of the three incidences in §1, suppose
$$
 L+B(e)e\le3.598 .
$$
For a pressure-balanced network the pressure span $\max_i p_i-\min_i p_i$ is strictly below $2.116$. In the three cases respectively it is at most $2.039366$, $2.104421$, $2.115234$.

**Exact penalty corollary.** Suppose the edges are regular $C^{1,1}$ arcs with the prescribed angles, not assumed circular. Let $\lambda$ be a constant. At the network in question assume
$$
 L+\lambda e\le3.598,\qquad \lambda\ge\max(2.116,B(e)).
$$
If $L+\lambda e$ has a local minimum against smooth compactly supported ambient flows in the open square, then all masses are exact and the network is pressure-balanced. It suffices to test flows away from the vertices. With a closed additional constraint $e\le\tau$ this applies at any **interior** minimizer $e<\tau$. The result covers $\lambda=8.5$ for every $e$, or $\lambda=2.116$ for $e\le .0225$ since $\sqrt{.82}>.905$ and $2.116(1+.905)>4.026$.

The coefficient $8.5$ on $e$ means $4.25$ on the full $\ell^1$ error. This is a conditional statement about three prescribed topologies. It does not force a general minimizer into any of them.

## 1. The three networks

Use the [Cox tree incidence](../eight-equal-area-square-cox-tree-uniqueness-2443/equations.md) and [one- and two-fork incidences](../eight-equal-area-square-forked-wheel-exclusions-2458/theorem.md), allowing isometries of the square and relabeling. The tree geometry is credited to [Cox and Flikkema, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf). All edges are embedded, of positive length, meeting only as follows. The networks have no contact with the wall except at distinct open-side tips. Triples have $120^\circ$ sectors, and tips meet the wall orthogonally. The eight faces are Jordan domains, one per label.

Number the $k$ tips counterclockwise from the leftmost bottom tip. Face $i$ for $0\le i<k$ has the wall interval from tip $i$ to tip $i+1$, indices modulo $k$. Write $c_i$ for the number of square corners in this interval. Orient arms inward from the tips, with left and right labels $(i-1,i)$.

* **Case 0**, $k=8$, $c=(0,1,0,1,0,1,0,1)$. Arms at $2j+1,2j+2$ meet at $B_j$, $0\le j<4$. Vertices $B_0,B_1$ connect to one middle vertex, $B_2,B_3$ to the other. Use the eight arms, then four links toward $B_j$ with labels $(2j+2,2j)$, then the central edge from the middle vertex at the $B_2,B_3$ pair to the one at the $B_0,B_1$ pair, with labels $(4,0)$.
* **Cases 1, 2**, $k=7$, $c=(0,1,0,1,0,1,1)$. Put $J=\{1\}$ or $\{1,3\}$ respectively. A positive simple cycle surrounds face 7, its vertices indexed in order by $i\notin J$. For $j\in J$ arms $j,j+1$ meet in a fork joined by a stem to cycle vertex $j+1$; every remaining arm $i$ joins cycle vertex $i$. Use the seven arms, then cycle edges from $i$ to the next vertex with labels $(7,i)$, then stems from the forks to the cycle with labels $(j-1,j+1)$, each block in increasing index order.

Pressure balance means circular arcs or straight segments whose signed curvatures equal **left pressure minus right pressure**. Pressures have a common additive ambiguity only; fix $p_7=0$.

## 2. Signed support tests at varying masses

The [checker](verify.py) uses eight integer polygon lists for case 0 and 28 per fork case, imported and hash-checked from 2443 and 2458. It rechecks these point lists from scratch. No prior equal-area box is assumed to hold at unequal masses.

Each test gives an edge $i$, sign $s=\pm1$, integer $b\ge D=10^6$ and nonempty integer point lists with convex hulls $P_j$. With $x_i$ the length of edge $i$, use capacity $b+sD$ on it, $b$ on every other edge. All distances between vertices of the two incident hulls are at most that edge's capacity. Thus the opposite support payments at every shared unit normal sum to at most the capacity. For each unit wall, take $Z_n$ to be the largest support in its outward normal $n$ among the bodies of faces meeting it. Wall payment is at most $Z_n$ even if negative since all wall intervals together cover length one.

The full outward support integral of a face is at least $2\sqrt{|P_j|A_j}$ by the planar anisotropic isoperimetric inequality; see [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Translation has zero total flux, and for point or segment bodies translate to contain zero for the trivial lower bound. Write $R_j=2|P_j|$ by shoelace and
$$
 C=\sum_j\lfloor\sqrt{R_j/4}\rfloor-\sum_n Z_n.
$$
A surplus can only improve the lower bound. For a deficit $v=a-A_j>0$ the loss from the unrounded equal-area expression is
$$
 2\sqrt{|P_j|}(\sqrt a-\sqrt{a-v})
 =\frac{4\sqrt{R_j}\,v}{1+\sqrt{1-8v}}
 \le b B(e)v .
$$
Indeed $v\le\min(e,a)$ and the checker verifies $4\sqrt{R_j}\le4.026 b$ for every body. Consequently
$$
 bL+sD x_i\ge C-b B(e)e,\qquad
 1000s x_i\ge\left\lfloor\frac{1000 C-3598 b}{D}\right\rfloor .
$$
The second inequality uses the energy hypothesis and is valid for **both** signs. In case 0 reflections of the whole class in the horizontal and vertical axes act on the edge indices with orbits $\{0,1,4,5\}$, $\{2,3,6,7\}$, $\{8,9,10,11\}$, $\{12\}$. They preserve $e$ regardless of which labels have larger masses. Hence the four pairs of tests cover all thirteen lengths without assuming a symmetric drawing. The fork cases check both signs for every length directly. The resulting [length boxes](verify.txt) have strictly positive lower endpoints.

## 3. Pressure span from all conductance corners

Let $D_0$ have one column $\mathbf e_{\rm left}-\mathbf e_{\rm right}$ per edge. For a pressure-balanced network the curvature vector is $D_0^T p$. Traverse each face with interior on the left. The total arc turning on that face is $2\pi$ minus the two tip turns, any corner turns (each $\pi/2$), and $\pi/3$ for each triple. The center in the fork cases has no tip or wall turn. Thus
$$
 D_0\operatorname{diag}(x)D_0^T p=(\pi/6)\ell,\quad
 \ell=
 \begin{cases}
 (-2,1,0,1,-2,1,0,1)&\text{case 0},\\
 (0,1,0,-1,2,-1,-1,0)&\text{case 1},\\
 (0,1,-2,1,0,-1,-1,2)&\text{case 2}.
 \end{cases}
$$
In particular a forked corner has one triple, and any other exterior fork-case face $i$ has $2+\mathbf1_{i-1\in J}+\mathbf1_{i+1\in J}$ triples. These are real turning identities, not congruences. The signs here use $p_i-p_7$, the negative of the fork packet's auxiliary potential $p_7-p_i$.

Ground label 7 by deleting its row and column. The resulting matrix is positive definite throughout the box by graph connectedness and positive lengths. Its determinant and each Cramer numerator are separately affine in every length: even after replacing one column by a constant load the coefficient of one length has rank at most one. Each pressure difference is therefore a ratio of two separately affine functions over a positive denominator. Multilinear interpolation makes it a weighted mean of its values at box corners. Taking the maximum of all ordered pressure differences proves the span bound from the largest corner span.

For each corner take $Y=1000x$ integral. Integer elimination proposes $q$ and $d>0$; the checker then verifies $q_7=0$ and
$$
 D_0\operatorname{diag}(Y)D_0^T q=1000d\,\ell
$$
in all eight rows. Thus $p=\pi q/(6d)$. Maxima are compared by cross multiplication. The checker uses $\pi<355/113$ by Machin's formula with alternating arctangent bounds, then rounds up to millionths. The 8,192, 16,384 and 16,384 corners give the three bounds stated above.

## 4. Why the penalty forces exact masses

For smooth fields supported off the vertices in the open square, let $v$ denote the first variation of the eight areas and $l$ that of length. The map to $v$ is onto the sum-zero subspace: normal flux on an open subarc generates a nonzero multiple of the corresponding incidence column, and the face adjacency graph is connected. On the kernel, the change of $e$ is $o(|t|)$ in flow time $t$, so testing both signs gives $l=0$. Linear factorization now yields $l=p\cdot v$ with $p_7=0$.

On a single directed edge use the outward normal of the left face, that is the right normal to the oriented tangent. Then $v_{\rm left}$ is the integral of that normal speed and $v_{\rm right}$ its negative. Integration by parts on the $C^{1,1}$ arc gives $l$ equal to the integral of signed curvature times that same speed. Local tests give curvature $p_{\rm left}-p_{\rm right}$ almost everywhere. Integrating the tangent equation gives a circular arc or segment, so the preceding pressure bound applies.

If $e>0$, choose a strict excess $i$ and strict deficit $j$ and realize $v=\mathbf e_i-\mathbf e_j$. Other first-order volume changes vanish, including those of labels with exact mass. Hence the two-sided derivative of $e$ along this flow is $1$, with no differentiability assumption on the mass norm in other directions. Minimality forces $p_i-p_j=-\lambda$. This contradicts the strict bound on the span. The conclusion follows.

## Reproduction

Place this directory beside the 2443 and 2458 directories under **Square-Partitions**. The included [2443 manifest](2443.sha256) and [2458 manifest](2458.sha256) pin the nine imported JSON point-list files. No preceding script is executed. Run in Bash with Python 3 and assertions enabled:

~~~
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
~~~

The point lists, exact incidence and elementary inequalities are the only computational inputs. No conclusion on the unrestricted eight-cell minimum is drawn here.
