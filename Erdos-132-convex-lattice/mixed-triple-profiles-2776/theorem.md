# Three consecutive mixed anchors and a supported circle at 1,500,000 sites

Let $P$ consist of $n$ distinct points of the Euclidean plane. Suppose there are $L$ distinct positive distances. Normalize the largest to $D>1$ and the second to one. Use the following notation:
$$
 A=\{\text{diameter endpoints}\},\qquad
 B=\{\text{endpoints of unit pairs}\}\setminus A,\qquad
 U=A\cup B,\quad u=|U|,\quad x=u/n .
$$
Write $H$ for the largest population of **all** of $U$ on a circle of positive radius.

Mark the following sites of $U$, using the **original** set:
* In the full fan of $d\ge5$ diameter mates of any site, ordered on their short arc, mark the mates in positions $3$ through $d-2$, one-based.
* In $B$ mark the sites having just one unit neighbor.

Put $C=(\#\text{ unmarked sites of }U)/n$, before any further trimming. This is the retained fraction of [2759][b2759].

**Theorem 2776.** Suppose $n\ge N=1{,}500{,}000$, $L\le n/2$ and the second distance occurs on more than $n$ unordered pairs. Then
$$
            C\ge .625 \quad\Longrightarrow\quad H/n>.0125 .
$$
Also, in **each** row of the following table,
$$
            C\le c_0 \quad\Longrightarrow\quad H/n>h .
$$

| $c_0$ | $h$ | $k$ | $R$ |
|---:|---:|---:|---:|
| .54 | .0275 | 6 | .066 |
| .55 | .025 | 6 | .066 |
| .56 | .0215 | 6 | .067 |
| .57 | .020 | 6 | .067 |
| .58 | .019 | 6 | .068 |
| .59 | .0181 | 6 | .067 |
| .60 | .0173 | 7 | .0656 |
| .606 | .0162 | 7 | .0635 |
| .61 | .0157 | 7 | .0635 |
| .615 | .0142 | 7 | .0578 |
| .625 | .0125 | 7 | .0547 |

All decimals are exact, and the last two columns are proof parameters. In particular $H/n>.0125$ for every $C$. This is a concentration theorem motivated by [Erdős–Pach #132](https://www.erdosproblems.com/132), **not** an unconditional rarity threshold.

**Method.** For a large retained pool, we use triples from two full cyclic orders. Their profiles give two affine difference equations, so noncongruent triples can be charged without a lag cutoff. The two orders are not independent: we count ordinary triples by their *geometric union*, and charge the other congruent triples to a single family of directed two-site blocks. A per-class version of the frame estimate in [2758][b2758] controls both families. It also improves the one-polygon argument there when the retained pool is small.

## 1. Background and a per-class frame inequality

A witness of $X$ is any diameter mate for $X\in A$ and any unit neighbor for $X\in B$. Each of $A,B$ is separately in strictly convex position: the disk at a witness through a given site contains its class and its tangent strictly exposes that site. Thus any line meets $U$ in at most four points. In a subset the diameter occurs at most its size times, and the unit distance at most $3/2$ times its size, since if present it is its largest or second largest distance (see [2737 §1][b2737] and [Vesztergombi](https://doi.org/10.1016/0012-365X(87)90027-6)). Hence $x>2/3$.

We will use $v$ as a normalizing anchor count, different in the two applications. Consider a family of distinct ordered pairs or distinct ordered triples of anchors in $U$, of fixed arity, each tuple having distinct entries. A class consists of $t$ tuples directly congruent to an ordered template. Write $g_i$ for the direct isometry taking tuple $i$ to the template. Suppose at most $d$ frames have the same rotation angle, including angle zero. We count directed matches with pins $z,z'\in U$ satisfying $z'=g_j^{-1}g_i z$, counting a given $i,j,z$ at most once. Put
$$
 \begin{aligned}
 a&=t/v,\qquad q=H/v,\qquad
 F(a)=a^{3/2}/\sqrt v+\sqrt{2/u}\,a^2,\\
 D_*(a)&=\min\{q,\sqrt{F(a)},\sqrt{q^2/4+2F(a)}-q/2\},\\
 f_d(a)&=\min\left\{a,\sqrt{d a/v+3a^{3/2}/\sqrt v+
           \sqrt{a^3/v+8a^4/u}+q(q+D_*(a))}\right\}.
 \end{aligned}                                                     \tag{1}
$$
The contribution of the class divided by $uv^2$ is at most $a f_d(a)$.

Here is the calculation, detailing the changes to [2758 §3][b2758]. The trivial contribution before division is $ut^2$. Within this one class let $N_{zk}$ count $i$ with $g_k^{-1}g_i z\in U$. We apply Cauchy–Schwarz over just $ut$ choices of $z,k$. In $\sum N_{zk}^2$ the terms for $i,j$ with the same frame angle, including the diagonal, cost at most $udt^2$. This includes every relative translation, without assuming any restriction on its vector.

For other ordered $i,j$, the map $g_i g_j^{-1}$ rotates about some $w$ by a nonzero angle $\theta$ modulo $2\pi$. At each such $w$ put
$$
 r_y=\#\{k:g_k^{-1}w=y\},\quad f_w=\max_y r_y,\quad
 E_w=\sum_y r_y(r_y-1),\quad J_w=\sum_y(r_y-\sqrt t)_+.
$$
The frames are distinct, so two different ones agreeing on an inverse image here cannot have the same angle. Thus $E_w$ counts precisely those ordered pairs at $w$. The number $m_\theta$ of pairs at a given $w,\theta$ is at most $t$: $j,w,\theta$ determine $i$. In each fiber a template endpoint different from $w$ has distinct inverse images on a positive-radius circle about $y$, so $f_w\le H$. Any two different fibers indexed by $(w,y)$ share at most one frame, by uniqueness of a direct isometry on two points. In particular, as in [2758 (9)][b2758],
$$
       \sum_w E_w\le t^2,\qquad E_w\le t^{3/2}+HJ_w,\qquad
                         \sum_w J_w\le t .
$$
For the last bound, if $k'$ fibers above $\sqrt t$ have total size $M$, the frame loads give $M^2/t\le M+(k')^2$, hence $M\le t+k'\sqrt t$.

Let $A_w$ bound the contribution at $w$ by counting, with weights $m_\theta r_y$, inputs in $U$ whose rotation about $y$ through $\theta$ is again in $U$. This works by taking the input $g_k^{-1}g_j z$ for each $i,j,k$. The two translation-intersection bounds [2758 (6)–(8)][b2758] apply:
$$
 \begin{aligned}
 D_w:=A_w/(uE_w)&\le G(f_w),\qquad G(s)=s+\sqrt{s^2+8t^2/u},\\
 D_w&\le f_w/2+\sqrt{f_w^2/4+t^2(2t/E_w+2\sqrt{2/u})}.
 \end{aligned}
$$
Indeed their only geometric inputs are the two strictly convex output classes and the fact that for $y\ne y'$ the vectors $(I-R_{0,\theta})(y'-y)$ are distinct at distinct angles; $R_{0,\theta}$ denotes rotation about zero. The second bound allows repeated relative angles with $m_\theta\le t$; neither needs different frame angles once translations are billed separately.

Since $G$ has slope at most two, $D_w-G(\sqrt t)\le 2J_w$ and also $\le 2H$. For $E_w>t^{3/2}$ the second bound gives
$$
          D_w\le H/2+\sqrt{H^2/4+2v^2F(a)} .
$$
Thus the difference is at most $H+vD_*(a)$ on that range; for $\sqrt{F(a)}\le q$ one may also bound the last display by $H+v\sqrt{F(a)}$ by squaring. Use $2J_w$ on the first $\min(E_w,t^{3/2})$ units of weight and $H+vD_*(a)$ on the remainder. Summing gives
$$
 \frac{\sum N_{zk}^2}{u}
   \le d t^2+3t^{5/2}+\sqrt{t^5+8t^6/u}+Ht(H+vD_*(a)).
$$
Multiply by $t/v^4$ and take the square root to obtain (1) with the trivial cap.

The function $f_d(a)$ is nondecreasing in $a,1/u,1/v,q$ as independent variables. For the only non-obvious term use
$$
 q(\sqrt{q^2/4+2F}-q/2)
   =2F/(\sqrt{1/4+2F/q^2}+1/2)
$$
for $q>0$, with continuity at zero.

## 2. Triple occurrences when $C\ge .625$

Use the unmarked sites as anchors, omitting a remaining class of size below three if necessary. Denote the resulting count by $v$, so $v\ge Cn-4\ge .62499n$. Use **all** $U$ as pins. Choose a fixed witness $P_X$ at each pin $X$. Each $A$ anchor uses a fixed diameter mate, and each $B$ anchor uses the two extreme witnesses among its original unit neighbors as in [2737 §2][b2737]. The latter exist because such an anchor has at least two unit neighbors, and the witness normals lie in an open semicircle by strict exposure against another $B$ anchor.

For each pin $X$ discard an anchor $Y$ if, for **any** chosen witness $w$ of $Y$, one of the following holds (juxtaposition denotes distance):
$$
 \begin{array}{ll}
 X=Y\ \text{or}\ XY\ge1;\\
 P_Xw=D & \text{and }(X\in B\text{ or }Y\in B);\\
 P_XY=D & \text{and }X\in B;\\
 Xw=D & \text{and }Y\in B .
 \end{array}                                                     \tag{2}
$$
There are at most $27u$ discarded incidences, by the count in [2759 §2][b2759] with the first row counted on $U$. Indeed that row costs at most $6u$ by the subset bounds. In each full diameter fan at most four anchors survive marking; among $B$ sites with a common unit witness at most two have another unit neighbor. Only extreme diameter mates of $T$ can witness a site other than $T$ ([2737 §1][b2737]). Consequently the second row costs at most $1+2(4+2)=13$ per pin, allowing $Y=P_X$. The third costs at most four. The fourth costs at most another four, since $Y=X$ has already been counted.

### Two full orders and the sign of a twin chord

We use the mixed-order construction of [2737 §2][b2737], with exactly (2) as its usability test. We recall its content to specify the orientation and the dependencies. No numerical shell threshold or center is needed. The comparison uses just the witness disk of each $A$ anchor (no unit-degree condition there), and both extreme witnesses of each $B$ anchor.

There is a cyclic counterclockwise order of singleton blocks and disjoint two-site blocks called twins, by representative outward normals. In orientation-preserving coordinates for a twin, the two end witnesses, inner anchor and outer anchor are
$$
 T_1=(-s,0),\quad T_2=(s,0),\quad
 Y=(0,b),\quad Z=(0,c),\qquad
 b=\sqrt{1-s^2}>0,\quad c=\sqrt{D^2-s^2}>b,\quad s>0 .
$$
Here $Y\in B,\ Z\in A$, and $ZT_1=ZT_2=D$. The block normal is upward, the normalized sum direction of the two diameter normals at $Z$. At a pin $X$ the usable anchors split according to the open angular half-circles on the two sides of $P_X-X$. Reading the normals counterclockwise on each gives one strictly increasing distance list on the clockwise side and one strictly decreasing list on the counterclockwise side. At non-twin pairs **within such a list** the rays from $X$ have the same order on their open half-circle, so the determinant of the two rays in forward order is positive. This is the protected comparison there: a non-twin $B$ anchor has a protecting end against the other anchor, and its insertion relative to that anchor agrees with using the protecting normal. A twinned $A$ normal is the direction of a positive combination of its diameter normals. If only one member of a twin is usable, its block normal is still on its proper side. If both are usable, they are on the same side and $XY<XZ$. Thus the increasing list reads $Y,Z$ and the decreasing list $Z,Y$ when both occur. These properties concern angular order, not a claim of joint convexity.

For this argument we also need the **negative** determinant for two usable twins in either forward order. Write $X=(a,y)$, $P_X=(p,z)$, and $R=XP_X\in\{1,D\}$. We have
$$
 c-1<y\le b,\qquad P_XY,\ P_XT_i\le R .
$$
Indeed $XZ<1$ and $XT_i\le1$ by (2); the other inequalities follow from (2) or the diameter bound. Suppose $a\ge0$ and $p\ge a$. Since $(P_X-X)\cdot(Y-X)\ge XY^2/2>0$, we must have $z>y$. Therefore
$$
 \begin{aligned}
 y&\le\sqrt{R^2-(p+s)^2}-\sqrt{R^2-(p-a)^2}\\
  &\le\sqrt{R^2-s^2}-R\le c-D<c-1 .
 \end{aligned}
$$
The second inequality uses concavity of the square root profile $t\mapsto\sqrt{R^2-t^2}$ on $[0,R]$, with a step at least $s$; the third uses monotonicity in $R$. This is impossible. Reflection gives the counterpart for $a\le0$, so $a\ne0$ and $p-a$ has opposite sign to $a$. For $a>0$ the upward normal is on the clockwise side of $P_X-X$. The order is $Y,Z$ and $\det(Y-X,Z-X)=-a(c-b)<0$. For $a<0$ both signs reverse before taking the determinant in list order, giving the same negative result.

### Lower bound

Let the two **full cycles** be the above block order with every twin expanded as $Y,Z$ in the $+$ cycle and as $Z,Y$ in the $-$ cycle. Only the increasing list uses $+$, and only the decreasing one uses $-$. Take each ordered triple of consecutive positions, including wrap, as an occurrence at $X$ if it appears in forward order in a single corresponding list. Each list is a linear restriction of its full cycle, not a cycle obtained by closing the list.

If $d_X$ entries are discarded, there are at least $v-5d_X-4$ occurrences. Before checking full adjacency the two lists give at least $v-d_X-4$ consecutive triples. Between consecutive usable entries on a side any skipped position in that cycle is discarded, since usable blocks on the other side lie in the opposite open half-circle. Each discarded position can interrupt at most two triple starts per side. Hence the total number is at least $uv\phi$, for
$$
                         \phi=1-160/v .
$$
A profile is the ordered triple of distance ranks among the original $L$ lengths. It determines the sign of the list. The sum over occurrences at a pin of the absolute rank span $j$ from first to last is at most $4L$ by telescoping: each single step is used at most twice on each of two monotone lists. Weight each occurrence by $(5-j)_+$. The sum of squared weights over possible profiles is at most
$$
             2L\sum_{j=2}^4 (j-1)(5-j)^2\le 20n.
$$
Indeed there are at most $j-1$ choices of the intermediate rank for a given first rank, span and sign. For $E$ the number of ordered pairs of occurrences with equal profiles, including self-pairs, Cauchy–Schwarz now gives
$$
          \nu:=\frac{E}{uv^2}\ \ge\
             x\,\frac{(5\phi-2n/v)^2}{20}.                      \tag{3}
$$
The total weight is at least $5uv\phi-4Lu$, positive throughout this range.

## 3. Comparing two geometric triples

For the rest of the mixed proof suppose $H/n\le h=.0125$. Put $\alpha=4$ and $b_4=\alpha/(\alpha^2-4)$. We have $\alpha\sqrt u>8$ and $\alpha\sqrt u\le hn$.

Use **ordered geometric tuples** for comparisons, identifying identical tuples if they occur in both cycles. A pin gives at most one occurrence of any fixed ordered tuple even across both signs: its middle site, if usable, has just one side at the pin. The first and third sites cannot be twins, since they are two steps apart in a cycle of size at least four. Thus their determinant about the pin is positive.

For directly congruent triples, equal profiles force the direct pin correspondence in §1. Indeed the first and last distance equations permit only the two mirror choices about the line of those anchors, and their determinant fixes the choice. If a congruence is possible only indirectly, then the triples are noncollinear, their three distance equations determine the target pin uniquely for each source pin, and such a congruence would reverse that determinant, impossible. In particular, in every congruent match the twin slots agree: a negative adjacent determinant marks precisely the presence of a twin in that slot.

We prove the following bound on the other matches:
* after charging at most $16\alpha^2 b_4^2 u^2$ ordered matches globally, each remaining ordered pair of noncongruent geometric triples has at most $hn$ matches, **summed over both signs**.

Write the triples as $a_i,b_i$ and the source and target pins as $X,Y$. Subtract the first squared-distance equation from the others. For $i=2,3$,
$$
  (a_i-a_1)\cdot X-(b_i-b_1)\cdot Y
       =(|a_i|^2-|a_1|^2-|b_i|^2+|b_1|^2)/2 .                 \tag{4}
$$
When just one triple is collinear, the pin on the noncollinear side is determined affinely by the line projection on the other side. It lies on a line (or at a point), giving at most four sites of $U$. At most two pins on the other side satisfy the endpoint distances for each such choice. When both triples are collinear, use coordinates on the two lines with origins $a_1,b_1$ and signed coordinates $s_i,t_i$ for the other anchors. Rank two fixes the two projections, **not** necessarily the two pins; again there are at most four sites of $U$ on the first projection line and at most two opposite pins per choice. Rank one requires $s_i=\lambda t_i$ for both indices. The right sides in these coordinates are $(\lambda^2-1)t_i^2/2$, so consistency forces $\lambda^2=1$ since $t_2,t_3$ are nonzero and distinct. This gives congruence, already treated.

Otherwise both triples are noncollinear and (4) gives an invertible affine map $Y=\Psi(X)=KX+t$. The three polynomials in $z$
$$
                  |z-a_i|^2-|\Psi(z)-b_i|^2
$$
are identical. An identically zero polynomial would give an isometry carrying the triples to each other. If $K^{\mathsf T}K$ is scalar, the common zero set is a circle, a point, a line or empty; thus at most $hn$ matches are possible by the pin uniqueness and line and circle bounds. All pairs with at most $\alpha\sqrt u$ matches already obey the desired bound.

### Nonscalar maps with more than $\alpha\sqrt u$ matches

We spell out the modification to [2752 §3][b2752], since **either determinant sign** is possible for the affine map here. Both pin conics are heavy, meaning they contain more than $\alpha\sqrt u$ sites of $U$, since the pins on each side are distinct. A heavy conic is nonsingular: the degenerate real loci of nonzero quadratics lie in at most two lines and thus contain at most eight sites. Distinct heavy conics intersect in at most four points, as five points of a nonsingular conic determine it up to equation scale (products of two lines through paired points isolate the five evaluations). Writing $N_4$ for their number and $J$ for total incidences on $U$,
$$
 J^2/u\le J+4N_4^2,\qquad
             N_4\le b_4\sqrt u,\quad J\le\alpha b_4 u
$$
by Cauchy–Schwarz and $N_4\le J/(\alpha\sqrt u)$.

Normalize the common polynomial to $\lambda Q(z)$, where $Q(z)=z^{\mathsf T}Vz+2w^{\mathsf T}z+q_0$ has homogeneous matrix of determinant one (real cube root). Comparing coefficients gives the identity in independent variables
$$
 \begin{aligned}
 \Phi(a)&=t+K^{-\mathsf T}(a+\lambda w),\\
 |z-a|^2-|\Psi(z)-\Phi(a)|^2&=\lambda Q(z)+R(a),\\
 R(a)&=|a|^2-|K^{-\mathsf T}(a+\lambda w)|^2-\lambda q_0.
 \end{aligned}                                                     \tag{5}
$$
Thus $\Phi(a_i)=b_i$ and the $a_i$ lie on $R=0$. Write $Q',R'$ for the image conics of $Q,R$ under $\Psi,\Phi$, respectively. Call the two maps and two polynomial summands a package.

For given $Q,Q'$ there are at most **four** packages. The eigenvalues $v_1<v_2$ of $V$ give $d_i=1-\lambda v_i>0$, the eigenvalues on the same axes of $K^{\mathsf T}K$. The normalized $Q'$ is
$$
               |\det K|^{2/3} Q(K^{-1}(y-t)).
$$
Its quadratic eigenvalues are $(d_1d_2)^{1/3}v_i/d_i$ in the same order because the difference of the two quotients is $(v_2-v_1)/(d_1d_2)$. If both $v_i$ are nonzero their transformed ratio determines $\lambda$ by a nonconstant fractional linear function. If one is zero, the other becomes $v_i(1-\lambda v_i)^{-2/3}$, again injective. Thus $K^{\mathsf T}K$ is fixed. Two choices of $\Psi$ now differ on the output side by an isometry preserving the normalized $Q'$. Its orthogonal part preserves the two distinct eigenlines, giving at most four choices; each admits at most one translation, since translation symmetry of the polynomial would put a nonzero vector with last coordinate zero in the kernel of its homogeneous matrix. Then (5) fixes the rest.

When $R,R'$ are both heavy there are likewise at most four packages for that ordered pair. Interchange the variables and maps in (5) and normalize the other summand and its image instead; the new linear part $K^{-\mathsf T}$ still has nonscalar Gram matrix. This recovers the other map and summand in the same way.

Let $m_Q$ be the smaller of the two populations on $Q,Q'$ and define $m_R$ analogously. In each sign a package costs at most $m_Qm_R$ matches: both maps are injective, and a source pin and first anchor determine their images and the triples in that sign's full cycle. For $m_R\le\alpha\sqrt u$ the sum of these products is at most $4\alpha\sqrt u\, JN_4$ by the pin-pair count. Otherwise it is at most $4J^2$ by Cauchy–Schwarz, bounding $m_Q^2$ by the product of the two pin populations and $m_R^2$ by the product of the two anchor populations. Including both signs gives the claimed $16\alpha^2 b_4^2 u^2$ global charge. The heavy test here was made **after** taking both signs together.

## 4. Charging the two orders jointly

In (1) we may use $d=12$ for a direct class of distinct ordered triples. At any one frame angle the vectors between corresponding slots are fixed. At least two of the three sites are in the same class $A$ or $B$. Choose that class and a pair of slots, in at most six ways. A fixed nonzero translation maps at most two sites of one strictly convex class to sites of the same class ([2758 §3][b2758]: three equal parallel sections would violate strict exposure at the middle one). That pair and the frame angle fix the whole tuple.

Write $r=hn/u$ and use $q=hn/v$ as an upper bound in (1). For $0\le p\le s\le1$ define
$$
 J_\ell(s,p)=s\left[\ell r s+
                \max_{0\le a\le p}\{f_{12}(a)-\ell r a\}\right].
$$
If the direct classes have sizes $a_i v$ with $\sum a_i\le s$ and $a_i\le p$, then
$$
   \sum_i a_i f_{12}(a_i)+\ell r\left((\sum_i a_i)^2-\sum_i a_i^2\right)
                     \le J_\ell(s,p).                             \tag{6}
$$
Indeed the maximum is nonnegative by $a=0$. Thus we can charge within-class frames plus $\ell hn$ per ordered pair of tuples from different classes, normalized by $uv^2$. This function is nondecreasing in $s,p,r$ on the stated domain, for $r$ by $s-a\ge0$.

Let $T$ be the number of physical twin blocks, $\tau=T/v$, and $A_0=1-2\tau$. In **each** sign there are $T$ consecutive triples with a twin in the first slot pair, $T$ with one in the last, and $A_0v$ with neither. The last are exactly those with singleton middle. Outside the global charge of §3:

1. **Different slot types.** The two signs cannot match across signs by strict monotonicity. Within one sign, matches between different types are noncongruent by the determinant test. Over both signs the normalized charge is at most $2r(1-A_0^2-2\tau^2)$.

2. **Singleton middles on both sides.** Applying (6) separately gives $2J_1(A_0,A_0)$. Alternatively take the geometric union of the two lists of such ordered triples. There are at most
$$
                       Mv,\qquad M=\min(1,2A_0)
$$
distinct tuples. Indeed, a singleton middle has just one tuple per sign, and a change of tuple across signs needs an adjacent twin block, affecting at most $2T$ middles. Also one direct class contains at most $(1-\tau)v$ tuples: two different tuples through the same middle in one class require **both** adjacent blocks to be twins. Otherwise a direct isometry between them fixes that middle and an unchanged neighbor, so is the identity. The exceptional middles inject into preceding twin blocks, giving at most $(v-2T)+T$ tuples. A fixed ordered tuple has at most one occurrence at a given pin even in this union. Therefore §1 applies to the union without any extra multiplicity, and §3 gave the different-class charge across the union. This gives the alternative $J_1(M,\min(M,1-\tau))$.

3. **The same twin slot on both sides.** Use one family of $T$ physical chords, directed from inner to outer, grouped by length. At a fixed frame angle at most one such chord in a length class occurs, since its direction is the strictly exposing normal at the outer anchor; $d=12$ is ample. In each sign both occurrences use the same inner/outer order. For equal-length chords the profile restricted to the two slots forces the direct correspondence of pins, by the negative determinant in list order. Reversing both chords, if required, leaves this direct isometry unchanged. For a fixed ordered pair of chords and source pin there are at most **two** matches over both signs, one per slot: a usable twin pair at the pin has only one side and hence only one sign, and the target pin is forced. For unequal lengths the triples are noncongruent and the charge is at most $4hn$ per ordered pair of physical chords, from two slots times two signs. Thus the normalized bound is $2J_2(\tau,\tau)$, by factoring out two in (6).

Combining, we obtain
$$
 \begin{aligned}
 \nu\le {}&
 \min\{2J_1(A_0,A_0),J_1(M,\min(M,1-\tau))\}\\
 &+2J_2(\tau,\tau)+2r(1-A_0^2-2\tau^2)
          +16\alpha^2b_4^2 u/v^2.                                \tag{7}
 \end{aligned}
$$
No Cauchy–Schwarz bound over a single cycle is assumed for two distinct systems of frames.

### Exact mixed comparison

Use the worst parameters $b=.62499$, $x=2/3$, $v=Nb$, $u=Nx$, $r=h/x$, $q=h/b$ in (1), (3), (6), (7), except use $u/v^2\le 1/(Nb^2)$ in the global charge. These worsen the bounds by monotonicity and $n\ge N$; $n/v$ in (3) is bounded above by $1/b$. The checker uses a $1/4096$ grid in $a$ and $\tau$. For the maxima in (6) use right endpoints in $f_{12}$ and left endpoints in the negative term, taking prefix maxima. In a $\tau$ box use the largest $A_0,M,1-\tau$ in the first line of (7), the largest $\tau$ in $J_2$, and the smallest $A_0,\tau$ in the cross term. All 2,048 boxes give the right side of (3) greater than that of (7) by more than $1/1000$, contradicting the supposition.

## 5. The one-polygon comparison for the table

Fix a row $(c_0,h,k,R)$ and assume $C\le c_0$. In this section $v=|B|$ counts **all original** $B$ sites, and $b=v/n$. We use the structural inequalities of [2758 §§1, 2, 4][b2758], not its numerical theorem or its final comparisons. Here are the hypotheses and scalings.

* By [2758 (1)–(2)][b2758], $x>1-C/2$ and $b\ge1-C-2/n$. In fact, deleting $i$ marked diameter mates with no unit neighbor and $\ell$ marked unit leaves gives $n<\ell+3Cn/2$, hence $x>1-C/2+i/n$. For $C\le.65$ this ensures $\ell>.025n\ge2$. When only two active sites occur, $v=u-2$ suffices. Otherwise the active sites remaining after deletion number at least three and all retain a diameter. Restore $r_0\le2$ deleted members of $B$ to have at least two inactive sites. The count there by the active/inactive unit bound gives $n-\ell+r_0<Cn+r_0+(v-\ell+r_0)$, as required. These uses do not need $n\ge2{,}000{,}000$.

* Use all $u$ pins against the $v>.34n$ counterclockwise directed consecutive edges of the full $B$ polygon. Take a single witness at each site and the exclusions [2758 (3)][b2758]. Occurrences use both ends in forward order in one of the two monotone lists at the pin. The ordered profile is the pair of ranks. Again normalize the number of ordered equal-profile matches by $uv^2$, calling the result $\nu$ in this section. The occurrence count there loses at most $76u+2H(3u-2n)$ edges using the fan deletion and cyclic-block bounds. The absolute rank gaps sum to at most $2L$ per pin. Thus [2758 (4)][b2758], weighting gaps $j$ by $(k-j)_+$, gives
$$
 \frac{\nu}{x}\ge
 \frac{(k\phi-1/b)^2}{S_k},\qquad
 S_k=\sum_{j=1}^{k-1}j^2,\qquad
 \phi=1-\frac{76}{v}-\frac{2(H/n)}{b}(3-2/x),                   \tag{8}
$$
when the parenthesis is positive.

* Group these directed edges by length. Write $a_i v$ for their class sizes, so $\sum a_i=1$, and $W=\sum a_i^2$. A match within a class forces the direct pin correspondence by the positive orientations. Frame angles are distinct in each class by strict convexity of the polygon. Hence (1) gives at most $\sum a_i f_1(a_i)$ in normalized units, with $q=H/v$.

* For the different-class charge use [2758 (10)][b2758] with the same
$$
 \begin{aligned}
 \alpha&=12/5,\qquad T=450,\qquad b_p=\alpha/(\alpha^2-p)\quad(p=2,4),\\
 c&=\frac{x}{b}(1/T+1/v),\qquad
 \beta=\frac{1+T/v}{b}\left(\alpha\sqrt{x/n}+\frac{4T}{3n}\right),\\
 R_0&=\alpha b_2^2\sqrt{x/n}\left(\frac{2}{b}+
             \frac{b_2^2 x}{b^2}\right)+\frac{4\alpha^2b_4^2x}{nb^2}.
 \end{aligned}
$$
That proof uses $\alpha>2$, $\alpha\sqrt u>8$, the two convex classes on $U$ and one **full** polygon of anchors. All hold here. It deletes matches starting popular transitions with cost at most $(1-W)H/u+R_0$ by the conic and bisector counts, and bounds the remaining normalized mass $m$ by $m^2\le2cm+\beta(1-W)$ by the unwrapped interval argument. Neither step uses the former cutoff. Thus
$$
 \nu\le \sum a_i f_1(a_i)+c+\sqrt{c^2+\beta(1-W)}
                   +(1-W)H/u+R_0 .                              \tag{9}
$$

### Exact single-polygon comparison

Suppose $H/n\le h$. Use $b_0=1-c_0-2/N$ and $x_0=1-c_0/2$. Replace $b$ by $b_0$, $H/n$ by $h$ and $n$ by $N$ throughout, with $u=nx,\ v=nb$. These replacements decrease the lower parenthesis in (8) and increase (9) weakly, by (1), $x>2/3$ and the positive terms displayed. We compare (8) to (9) **divided by $x$**.

On $[x_0,1]$ the lower parenthesis decreases. The upper expression divided by $x$ is nonincreasing too, for fixed normalized class sizes. Indeed $f_1$ decreases weakly as $u=Nx$ increases, $c/x$ is constant, $\beta/x^2$ decreases, and the nonconstant part of $R_0/x$ is proportional to
$$
                \frac2{b\sqrt x}+\frac{b_2^2\sqrt x}{b^2},
$$
decreasing since $b_2^2 x<2b$. Use 64 equal closed subintervals with right endpoint for (8) and left endpoint for the upper expression. In particular the monotonicity is used **before** taking a square-root tangent.

At the upper-bound evaluation point, use $\sqrt y\le R/2+y/(2R)$ on the square root in (9). Since $W=\sum a_i\cdot a_i$ and $\sum a_i=1$, the resulting bound on $\nu$ is at most
$$
 c+R_0+R/2+\max_{0\le a\le1}
   \left\{f_1(a)+(1-a)h/x+
                   \frac{c^2+\beta(1-a)}{2R}\right\}.             \tag{10}
$$
The checker bisects $[0,1]$ in $a$, using the right endpoint for $f_1$ and the left for $1-a$. It checks positivity of the parenthesis in (8) and verifies that its squared value divided by $S_k$ exceeds (10) divided by $x$ by more than $1/10000$ on every box. The 5,022 terminal boxes cover the eleven rows. This contradiction completes the proof.

**Reproduction.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). Only rational arithmetic and integer square root are used. Each square root in an upper estimate is rounded strictly upward to the next multiple of $10^{-12}$; the negative $q/2$ inside (1) is exact. All boxes must pass; the program fails on unresolved subdivisions. [Antecedent hashes](antecedents.sha256) are for the following pinned files.

[b2759]: https://github.com/blakestone-x/math/blob/96455501efe13d3b652d894279d28e8b2d69e7b9/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md
[b2752]: https://github.com/blakestone-x/math/blob/96455501efe13d3b652d894279d28e8b2d69e7b9/Erdos-132-convex-lattice/all-pairs-lag-seed-2752/theorem.md
[b2758]: https://github.com/blakestone-x/math/blob/96455501efe13d3b652d894279d28e8b2d69e7b9/Erdos-132-convex-lattice/b-cycle-angle-energy-2758/theorem.md
[b2737]: https://github.com/blakestone-x/math/blob/96455501efe13d3b652d894279d28e8b2d69e7b9/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md
