# A pressure bound on three nine-chamber incidences, with unequal areas

## Scope

In the unit square let $L$ count interfaces once, with the walls free. Let $a=1/9$ and $e=\tfrac12\sum_{i=0}^{8}\big||F_i|-a\big|$. Allow unequal areas.

Number eight distinct open-side tips $T_i$ counterclockwise from the leftmost bottom tip, two per side. Peripheral face $i$ occupies the interval $T_i$ to $T_{i+1}$, with $i$ modulo eight. Face 8 is central. Take $J=\{1,3\}$, $\{1,5\}$ or $\{1,3,5\}$, up to square symmetries and relabeling. These are the adjacent, opposite and triple corner-fork cases. Put $I=\{0,\ldots,7\}\setminus J$, $S=\{j+1:j\in J\}$. Arms $A_i$ lead inward from $T_i$ to $V_i$. At a fork $j\in J$, $V_j=V_{j+1}$ has one stem $R_{j+1}$ to $U_{j+1}$. Put $U_i=V_i$ for $i\in I\setminus S$. The positive central cycle has edges $C_i$ from $U_i$ to the successor in cyclic order on $I$. There are no other edges, contacts, coincidences or intersections. These nine chambers are the Jordan faces of the embedded network. Edges are simple positive-length circular arcs or segments, with $120^\circ$ triple junctions and perpendicular wall incidence.

Orient the edges as above. Require a list of pressures $p_i$ so that signed turning curvature is $p_{\rm left}-p_{\rm right}$. No symmetry or bend choices are assumed.

**Pressure theorem (computer-assisted).** If
$$
 0\le e\le .04,\qquad L+\tfrac{11}{5}e\le 3.901,
$$
then the pressure span $\max_i p_i-\min_i p_i$ is strictly less than, respectively,
$$
 2.58419,\qquad 2.23650,\qquad 2.38586 .
$$
In particular the span is less than $2.585$ in all three cases.

**Interior-penalty corollary.** Under these hypotheses, if $L+P e$ is locally minimal against all sufficiently small smooth interior flow variations of the partition, for $P\ge 2.585$, then $e=0$. The flow competitors need not be pressure balanced. A tube constraint may only be ignored here when it is inactive for those variations.

The result does not supply topology, regularity, or strict interiority of a tube minimizer. It does not cover repeated labels. Its only external numerical inputs are the six signed-body lists of [2498](../nine-equal-area-square-stationary-forks-2498/theorem.md), rechecked below without invoking that theorem.

## 1. Recovering the same length box despite mass errors

Index the 16 edges by arms in increasing index, cycles in increasing index, then stems $R_{j+1}$ in increasing order of $j\in J$. The left and right chamber pairs are
$$
 A_i:(i-1,i),\qquad C_i:(8,i),\qquad R_i:(i-2,i).
$$
For a tested edge $i$ and $s\in\{1,-1\}$, take $D=10^6$ and an integer $b\ge D$. Give edge $i$ capacity $b+sD$, all others capacity $b$. The data prescribe nine bodies $K_j$, each the convex hull of an integer point list. The checker verifies that for every edge all vertex cross-distances of its two bodies are at most its capacity. Write $Z$ for the sum over the four walls of the largest support in the outward normal direction among the bodies of that wall's incident faces. For side $n$, numbered from 0 at the bottom counterclockwise, those faces are $2n-1,2n,2n+1$ modulo eight.

Let $x_i$ be the length of the tested edge. Applying the planar anisotropic isoperimetric inequality to the full boundary of each face gives
$$
 b L+sD x_i\ge 2\sum_{j=0}^8 \sqrt{|K_j||F_j|}-Z .
$$
See [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Translation of a body does not change its total support integral by constant flux; a point or segment can be translated to contain zero for the trivial bound. The two supports at an interface sum to at most its capacity by convexity and the distance test. A unit wall's total charge is at most the specified maximum even for a negative wall price.

Sort the twice-areas $H_j=2|K_j|$ decreasingly, indexed here by $j=1,\ldots,9$ only in the numerical sum. A valid lower bound for the last right side is
$$
 B(e)=\sum_{j=1}^9\sqrt{2H_j u_j(e)}-Z,\qquad
 u(e)=(a-e,a,a,a,a,a,a,a,a+e).
$$
To see this, the area-error vector is in the convex hull of $e(\mathbf e_v-\mathbf e_w)$ over ordered pairs: couple the positive and negative errors of total mass $e$ and divide the transfer weights by $e$, taking $e=0$ separately. All these extreme transfers have nonnegative final areas. By concavity it suffices to take the least value over the transfers; this places the deficit on the largest body and the surplus on the smallest, by swapping two entries. No spatial relabeling of bodies is made.

For $t=0,40$ the integer scores are
$$
 C_t=\sum_{j=1}^9\left\lfloor\sqrt{2H_j m_j/9000}\right\rfloor-Z,
\qquad m=(1000-9t,1000,\ldots,1000,1000+9t).
$$
Thus $C_0\le B(0)$ and $C_{40}\le B(.04)$. For every signed test
$$
 \frac{25(C_0-C_{40})}{b}<\frac{11}{5}.
$$
The measured maxima over the lists, rounded **up** to multiples of $10^{-6}$, are $2.192527,2.146629,1.901401$ in the stated order. The exact ratios are given in [the transcript](verify.txt). Since $B$ is concave,
$$
 B(e)\ge C_0-25(C_0-C_{40})e\ge C_0-\tfrac{11}5 b e .
$$

Subtracting $bL$ and using the hypothesis now gives
$$
 1000s x_i\ge\left\lfloor(1000C_0-3901 b)/D\right\rfloor.
$$
For $s=1$ this is a lower length bound; for $s=-1$ negate the floored integer to obtain the upper bound in the same units. The loss is paid with the **plus** sign in $L+(11/5)e$, and $e$ is half the mass-vector $\ell^1$ distance.

There are 18, 10, 18 tested lists. On the peripheral interval indices the maps $f(j)=r\pm j\bmod8$ with even $r$ realize the eight square symmetries (quarter turn shifts by two, vertical reflection sends $j$ to $-j$). Fix 8. For the subgroup preserving $J$, each edge goes to the unique edge with its transported unordered chamber pair. Transport both signs of the length bounds by these symmetries: the entire solution class is invariant, not necessarily an individual solution or its area vector. The checker requires both bounds for every edge, each resulting interval lying in $(0,1/2)$.

## 2. Exact span on the full box

Write $q_i=p_8-p_i$ and $q_8=0$. Let $B_0$ have columns $\mathbf e_b-\mathbf e_a$ for ordered chamber pairs $(a,b)$, omitting row 8. With $w$ the signed turns,
$$
 w=\operatorname{diag}(x)B_0^Tq,\qquad
 B_0w=(\pi/6)\lambda,\qquad
 \lambda_i=\begin{cases}
 -1&i\in J,\\
 -2+3(i\bmod2)+2(\mathbf1_{i\in S}+\mathbf1_{i+1\in J})&i\notin J .
 \end{cases}
$$
Indeed $-(B_0w)_i$ is the integrated signed curvature in the positive traversal of face $i$. Add two tip turns totaling $\pi$, the corner contribution $(i\bmod2)\pi/2$ and a turn $\pi/3$ per triple point. A fork face has one triple; the others have two plus the indicated extras. Total turning is $2\pi$ since these are Jordan boundaries. The calculation needs no area equality or short-arc assumption.

The grounded matrix $M=B_0\operatorname{diag}(x)B_0^T$ is positive definite on the whole closed length box because all lengths are positive and all labels connect to 8 in the dual. For each ordered pair of pressure indices write $v=\mathbf e_i-\mathbf e_j$ after grounding row 8. Then
$$
 (q_i-q_j)\det M=-\det\begin{pmatrix}M&(\pi/6)\lambda\\v^T&0\end{pmatrix}.
$$
Both determinants are affine in each length separately, since changing one length adds a rank-one matrix times its increment. By multilinear interpolation the ratio is a weighted average of the ratios at all box corners, with weights proportional to the interpolation weights times $\det M>0$. This applies to each signed difference, including differences from the central pressure. Taking their maximum bounds the entire span by the maximum corner span.

At each of the $2^{16}$ corners per incidence write $Y=1000x$. The checker solves
$$
 B_0\operatorname{diag}(Y)B_0^T u=1000\lambda,\qquad u_8=0 ,
$$
by fraction-free elimination and independently checks exact substitution in this equation. Thus $q=(\pi/6)u$. It includes the zero component when taking the span of $u$ and compares rational spans by cross multiplication. The maximum coefficients of $\pi/6$ are, respectively,
$$
 \frac{30593107609750}{6198679285249},\qquad
 \frac{182221944941401791875}{42661092305829211578},\qquad
 \frac{202834929766210710025}{44514188085312709076}.
$$
Multiplying by $355/(113\cdot6)$ gives a strict upper bound, smaller than each corresponding claimed number. The checker verifies $\pi<355/113$ by 12 terms in each arctangent of $16\arctan(1/5)-4\arctan(1/239)$ and next-term error bounds. Since the span of $q$ is the span of $p$, this proves the theorem.

## 3. Penalty consequence and overlap with the graph threshold

For every smooth vector field supported in the open square, let $b$ be the vector of area derivatives along its flow. All sum-zero $b$ occur: a field localized on a regular open subarc transfers first-order area between just its two incident labels, and such transfers span by connectedness of the dual. Use only fields supported away from junctions. For these fields the length derivative is $\sum p_i b_i$ by first variation on the arcs: signed turning curvature multiplies the outward normal speed of the left chamber.

If $e>0$, choose $i$ in strict excess and $j$ in strict deficit, and take $b=\mathbf e_i-\mathbf e_j$. The derivative of $e$ is one. Indeed both chosen absolute errors increase to first order; all labels at exact mass have zero area derivative and hence contribute only $o(|s|)$ in flow time $s$. Both signs of flow are allowed, so local minimality forces $p_i-p_j=-P$. This contradicts the proved absolute span bound and proves the corollary.

For the separate application to [2504](../nine-equal-area-square-connected-chamber-topology-2504/theorem.md), suppose its finite-network and one-connected-face-per-label hypotheses hold with $e\le .04$, and
$$
 L+Pe\le3.901,\qquad P\ge6 .
$$
Then $L+6e\le3.901<3.9011$, giving one of the three incidences by that theorem. Also $L+(11/5)e\le3.901$. The interfaces in these incidences bound Jordan faces by the simple cycle, disjoint branches and ordered distinct tips. If pressure balance and the stated local minimality against interior variations hold as well, the pressure theorem and corollary apply. This implication uses 2504 with manifest SHA-256 `2b31d72b05d2ba1e50a92e740cf3aa95617a5d3e13fbe189902c71e1826ef6c9`. The weaker coefficient $11/5$ alone is not a topology reduction.

## Replay

The six `lengths-h-part.json` files ($h=2,3,4$, part 0 or 1) from 2498 must be present. Their hashes are checked against [2498.sha256](2498.sha256), itself pinned to SHA-256 `44009b18ea75e02c7345cbe8f223a217a14d1182ea324c7bb83734ff265beb69`. Use the sibling directory `nine-equal-area-square-stationary-forks-2498` or the same directory under the parallel `freeze_2498` tree. Neither 2498's solver nor its proof of injectivity enters this calculation. Run with Python 3.10 or later, standard library only and assertions enabled:

```sh
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
```
