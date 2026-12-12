# Transverse anchors: a power-law lower bound for rare planar distances

**Theorem.** For every integer $K\ge1$, any $n\ge 2^{6326000}K^{168000}$ distinct points in the Euclidean plane determine more than $K$ positive distances each realized on at most $n$ unordered pairs. Thus the minimum number of such distances is $\Omega(n^{1/168000})$.

**Scope.** This is a classical argument extending [Mehta's divergence theorem](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md), not a Lean verification of the new result. It uses [batch 1199's explicit witnesses](../effective-mehta-threshold-1199/theorem.md) and [batch 1204's mixed rigidity argument](../effective-mixed-rigidity-1204/theorem.md). The new step is to control even **two** core neighbors via a transverse anchor. We will bound the total deep core incidence over the largest distances without iterating layers. This is not a solution of the all-sizes question in [Erdős–Pach #132](https://www.erdosproblems.com/132); the specialized two-distance cutoff in batch 1201 is smaller. No priority claim is made.

## 1. Setup

Assume $A$ is a set of $n$ points with at most $K$ rare distances. A rich distance occurs on more than $n$ unordered pairs. Let $B_i$ be the union of the first $i$ extreme-vertex peeling layers. Use
$$
L=6(K+2),\quad \alpha=1/L,\quad C_0=136048897,\quad
W=L(54C_0+4),\quad J=W^3 .
$$
Then $W\le 2^{37}K$, $K<J\le2^{111}K^3$, so
$$
n\ge2^{110000}J^{56000}.
$$
Let $\Lambda$ consist of the largest $J$ distinct distances. For $d\in\Lambda$ write $H_d$ for the 2-core of the distance-$d$ graph. We recall the inputs of [batch 1204, §1](../effective-mixed-rigidity-1204/theorem.md), valid already for $n\ge 2^{51000}J^{27000}$:

* There are more than $J$ distances. All edges at the top $J$ lengths are in $B_J$, and all core degrees are less than $8J$. The remainder satisfies $n-|B_J|>\tfrac32\alpha n$.
* At most $(9C_0J^{2/3}+1/2)n$ unordered pairs at lengths in $\Lambda$ lie in $B_3$.
* Every $S\subseteq B_J$ contains a chain of $m$ points with $|S|\le6Jm+2J$. For $0<c\le1$ and $B\le10J^2$, [sparse anchors](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Anchors.lean#L16-L25) exclude $m\ge cn$ at $n\ge 2^{5000}J^{600}c^{-610}$ if each chain point has a partner in $A$ at a common distance $s>0$ and every subchain of length at most $s$ has at most $B$ points.

We also use a list $\mathcal R$ of at most $64J^{15}$ positive lengths, depending only on $\Lambda$ (discard zero among the algebraic candidates). Suppose distinct $p,u,v$ have a pool of at least five points $q$ at distances in $\Lambda$ from all three. Unless the pool lies on a line perpendicular to both $u-p$ and $v-p$, **both** $|p-u|$ and $|p-v|$ lie in $\mathcal R$. Here are the details of this small upgrade of [batch 1204, §2](../effective-mixed-rigidity-1204/theorem.md):

* For a pool with no collinear triple, take the first base length from every ordered [Mehta configuration class](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/K35Classes.lean#L86-L99). Swapping the two supports is allowed; $42J^{15}$ values suffice.
* For three collinear $q_i$ on which $\Delta_a(q)=|q-a|^2-|q-p|^2$ varies for some $a=u,v$, the affine differences fix the ratio of spacings. The three squared distances to $p$ then fix their scale by quadratic interpolation as in batch 1204. Placing the triple fixes each of $p,u,v$ up to reflection, hence at most four lengths for the two requested bases per nine recorded distances. Include these values even if the pool consists of **only this triple**.
* If both differences are constant there and a fourth point is off the row, the ratio of changes of the two differences determines $\lambda$ in $v-p=\lambda(u-p)$. Then $\Delta_v-\lambda\Delta_u=(\lambda^2-\lambda)|u-p|^2$ fixes both lengths. This adds at most $2J^{12}$ values. Thus $42J^{15}+4J^9+2J^{12}\le64J^{15}$ suffices.

## 2. Transverse separation

Here and below angles are in radians. Consider an ordered triple $p,a,x$ with $s=|p-a|>0$, $|x-p|>0$ and
$$
|(a-p)\cdot(x-p)|\le \tfrac1{10}s|x-p| .
$$
Call it transverse. Suppose a direct isometry $g$ of rotation angle of absolute value $\theta\le0.01$ maps it to $p',a',x'$ with $p\ne p'$, and
$$
|x-p'|,\ |x'-p|<|x-p|.
$$
First, $a'\ne a$. In fact the displacement $p'-p$ has positive projection on $x-p$ and negative projection on $x'-p'$ by expanding squared distances. Its absolute cosine with $x-p$ is therefore at most $\theta$, since the corresponding unit directions differ by at most $\theta$. If $a'=a$, the displacement is a chord of a rotation about $a$ and makes angle at most $\theta/2$ with a perpendicular to $a-p$. Its absolute cosine with $x-p$ would be at least $\sqrt{1-1/100}-\theta/2>\theta$.

Suppose additionally
$$
|x-a'|,\ |x'-a|<|x-a|.
$$
Then $|p'-p|\ge s/4$. To see this, a translation is impossible by the first two strict inequalities (or the opposite projection signs). Let $o$ be the rotation center. None of $p,a,x$ equals $o$ by the strict inequalities. For $z=p,a$ the two inequalities $|x-gz|,|gx-z|<|x-z|$ put $z-o$ within angle $\theta/2$ of the direction opposite $x-o$. Indeed, for the oriented angle $\phi$ from $x-o$ to $z-o$ they say $\cos(\phi\pm\theta)>\cos\phi$, equivalent to $\cos\phi<0$ and $|\sin\phi|<-\cos\phi\tan(\theta/2)$. Hence the direction $x-p$, a sum of $x-o$ and $o-p$, is within $\theta/2$ of $x-o$. Project $a-p$ perpendicular to $x-p$: each of $a-o,p-o$ has perpendicular component at most $\theta$ times its norm, giving
$$
0.9s\le\theta(|a-o|+|p-o|)\le\theta(2|p-o|+s).
$$
Consequently $|p'-p|=2\sin(\theta/2)|p-o|\ge(2/\pi)\theta|p-o|\ge(0.9-0.01)s/\pi>s/4$.

## 3. Sparse witnesses for a fixed $d\in\Lambda$

For each vertex $p$ in $H_d$, consider the following three kinds of witnesses, where $x$ is always a neighbor of $p$ in $H_d$ and $y$, when present, is a second distinct neighbor:

1. **Wide:** the angle $xpy$ is at least $0.1$.
2. **Pinned pair:** some $a\in A$ has $|p-a|\in\mathcal R$ and both $|x-a|,|y-a|$ in $\Lambda$.
3. **Transverse:** some $a\in A$ has $|p-a|\in\mathcal R$, $|x-a|\in\Lambda$ and $p,a,x$ transverse.

Write $Z_d$ for the set admitting any witness, including shallow sites. We show
$$
|Z_d|\le\eta n,\qquad \eta=(2^{12}LJ^2)^{-1}.
$$
Choose one witness per site and partition into at most $P=2^{18}J^{17}$ classes:

* In case 1, bucket the angular bisector into 64 equal intervals. Any site closer than $d$ to both $x,y$ lies in a wedge from $p$ of width at most $\pi-0.1$ centered on that bisector, by positive projection onto both rays. If the rays are opposite the wedge is empty; use any bucket.
* In case 2, there are at most $4|\mathcal R|J^2$ direct-isometry classes of ordered triples $p,x,y$ by normalizing $p,a$ and using circle intersections. In case 3, at most $2|\mathcal R|J$ classes of $p,a,x$ suffice by the same method. In each class, divide rotations from a representative into 630 intervals of angular span at most $0.01$. The sum of all counts is at most $P$.

Take a largest class $S$. To obtain independence, put a conflict between distinct $p,q\in S$ when $x_p$ (or $y_p$ when used) is at a length in $\Lambda$ from $q$, or conversely. Each map $p\mapsto x_p$ or $p\mapsto y_p$ has fibers of size at most $8J$ by core degree. There are at most $2J(4J+1)n$ ordered pairs at lengths in $\Lambda$ by [Layers, Lemma 4.1(b)](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Layers.lean#L148-L155). Thus at most $160J^3 n$ undirected conflicts occur, and an independent subset has size at least $|S|^2/(2^9J^3n)$: take the vertices preceding all their neighbors in a random order and apply Cauchy–Schwarz to the expected size. Every unconflicted cross distance in these tests is below $d$.

In case 3 the first part of §2 now makes $p\mapsto a_p$ injective on this subset. Run the same independence step again, this time forbidding $|x_p-a_q|\in\Lambda$ in either direction for distinct sites. The identical edge bound applies by injectivity of the second coordinate map. The new cross distances are below $|x_p-a_p|$ since that length is in $\Lambda$.

In all cases the final subset $S'$ satisfies $|S'|\ge|S|^4/(2^{27}J^9n^3)$, using the weaker two-step bound even for cases 1 and 2. If $|Z_d|>\eta n$, then $|S|>\eta n/P$ and
$$
|S'|>\rho n,\qquad \rho=2^{-167}J^{-89},
$$
since $\eta^{-1}\le2^{17}J^3$. In case 1, two sites are impossible: their opposite displacement directions would differ by at most $\pi-0.1+2\pi/64<\pi$. In case 2, [Mehta's separation of copies](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/DeepAuxSep.lean#L78-L109) separates the $x_p$ by at least $0.4s$ with fixed anchor length $s=|x_p-y_p|$. In case 3, §2 separates the $p$ by at least $s/4$ with fixed anchor length $s=|p-a_p|$. In both latter cases the separated points are distinct and in $B_J$ by the core condition. Chain selection yields $m>\rho n/(12J)$ since $n\ge4J/\rho$. A subchain of length at most $s$ has at most five points. Sparse anchors contradict this: $c=\rho/(12J)$ has $c^{-1}\le2^{171}J^{90}$, so its threshold is at most $2^{109310}J^{55500}$. This proves the bound on $Z_d$.

Enlarge $Z_d$ to $Z_d^+$ by including all its neighbors in $H_d$. Then $|Z_d^+|\le(1+8J)\eta n$.

## 4. Shared and split supports

Fix $p\in A\setminus B_3$. Choose a fixed set $U_p$ of at most nine supports as in [batch 1204, §3](../effective-mixed-rigidity-1204/theorem.md): at most three extreme vertices from each of the first three disjoint layers suffice to contain $p$ in their convex hull separately on each layer, by Carathéodory. Thus for every $q$ at least three supports $u$ satisfy
$$
(u-p)\cdot(q-p)\le0,
$$
which implies $|u-q|>|p-q|$.

Consider $d\in\Lambda$ for which $p$ is in $H_d$ but not in $Z_d^+$. Its degree is at least two. Since it is not wide, its neighbor rays fit in an arc of width below $0.1$ (lift all within $0.1$ of one ray). Its degree is at most eight: otherwise three supports have nonpositive projection on a median ray, and each of these supports has nonpositive projection on the whole left or the whole right half from that ray, because its closed semicircle has width $\pi$. Two supports cover a common half of at least five neighbors, which have no collinear triple as they lie on a circle. Their distances to the two supports are in $\Lambda$, giving a pinned pair via §1.

Choose two neighbors $x_d,y_d$. If two distinct supports are at distances at least $d$ from **both** neighbors, assign such an unordered pair to $d$ (shared case). Otherwise at least two supports $u,v$ have nonpositive projection on $x_d-p$ but have distance strictly below $d$ to $y_d$. Similarly choose two supports for $y_d$ failing at $x_d$. Assign these two unordered pairs in order (split case). In the split case each $x$-support $u$ satisfies
$$
(u-p)\cdot(x_d-p)\le0,\qquad (u-p)\cdot(y_d-p)>0,
$$
so $p,u,x_d$ is transverse: the two unit neighbor directions differ by less than $0.1$. The symmetric statement holds on the $y$ side.

We prove that each assignment occurs for at most eight different lengths of the indicated kind. Suppose nine such lengths are given.

**Shared case.** All eighteen neighbors have distances in $\Lambda$ to $p,u,v$. If §1 pins a base, any of the pairs is a pinned witness. Otherwise all eighteen lie on a row perpendicular to $u-p$ and $v-p$.

**Split case.** Apply §1 to the nine $x_d$ and the two fixed $x$-supports $u,v$. If it pins the bases, $p,u,x_d$ is a transverse witness, impossible. Otherwise the nine lie on a row perpendicular to both support vectors. The same applies independently on the $y$ side.

The following argument handles each remaining row, using that every chosen neighbor is in its respective core. Pick a middle point $x$ on the row in its linear order, with at least four chosen points on each side. Write $d=|p-x|$. There is another neighbor $p'\ne p$ of $x$ in $H_d$. The squared distance from $p'$ along the row is a convex quadratic increasing away from its minimum; thus on at least one side of $x$ all four points have distances greater than $d$ to $p'$. These distances too are in $\Lambda$. If $p'-p$ is not perpendicular to the row then $\Delta_{p'}$ varies on it, so the collinear-triple calculation in §1 for $p,u,p'$ pins $|p-u|$ (here $p'\ne u$ since $u-p$ is perpendicular). This gives the forbidden pinned pair or transverse witness respectively. Therefore $p'$ must be the reflection of $p$ across this row: the two have the same orthogonal projection and the same distance to $x$. In particular $p$ is off the row.

In the shared case let $y$ be the chosen partner of this middle $x$ at $d$. The line through $x,y$ is the row, and $\angle pxp'=\pi-\angle xpy$ by reflection and the isosceles triangle. Thus $x$ is wide in $H_d$, contrary to $p\notin Z_d^+$.

In the split case write $p_x,p_y$ for the two reflections supplied by the respective rows. Each $x$-support vector is perpendicular to the $x$-row and points away from it by nonpositive projection. As its projection onto every $y_d-p$ is positive, every $y_d$ lies strictly on the other side of the parallel line through $p$ from the $x$-row. Consequently
$$
|p_x-x_d|=d,\qquad |p_x-y_d|>d
$$
for all nine lengths. Similarly $|p_y-y_d|=d$ and $|p_y-x_d|>d$. In particular $p_x\ne p_y$. The combined pool is not collinear, since the $y_d$ are off the $x$-row. All distances from $p,p_x,p_y$ to the pool lie in $\Lambda$. Section 1 pins a base and supplies a pinned pair, again impossible.

There are at most $36$ shared and $36^2$ ordered split assignments. Each $p$ outside $B_3$ therefore lies in at most $8(36+36^2)$ of the nonexceptional cores (meaning $p\in H_d\setminus Z_d^+$), always with degree at most eight.

## 5. Summation

For each rich $d\in\Lambda$ let $e_d$ be the edge count of $H_d$. The graph on $B_J$ has more than $n$ edges and peeling cannot decrease edges minus vertices. Hence
$$
e_d>n-|B_J|>\tfrac32\alpha n .
$$
Let $a_d$ count all $d$-pairs within $B_3$, and $b_d$ sum core degrees outside $B_3$ and outside $Z_d^+$. Every other core edge is charged to at least one endpoint outside $B_3$, so
$$
e_d\le a_d+b_d+8J(1+8J)\eta n.
$$
The last term is below $\alpha n/8$. Also $\sum b_d\le 64(36+36^2)n$ by §4. Since $J-K\ge12\cdot64(36+36^2)L$ (already $W\ge 1000L$), the mean of $b_d$ over the at least $J-K$ rich lengths is at most $\alpha n/12$. By §1 the mean of $a_d$ is at most $\alpha n/6$, because
$$
J-K-6L(9C_0J^{2/3}+1/2)=4LW^2-K-3L>0.
$$
Thus the mean core edge count is below $(1/8+1/12+1/6)\alpha n=3\alpha n/8$, a contradiction.

Taking $K=\lfloor(n/2^{6326000})^{1/168000}\rfloor$ when this is positive gives the claimed power law.

**Replay.** Run **python3 verify.py** to check the numerical envelopes. The verifier checks arithmetic, not the geometric arguments, source transcription or Lean proofs.
