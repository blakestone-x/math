# Shared supports and a cube-root logarithmic lower bound for Erdős–Pach #132

**Theorem.** Let $K\ge1$ be an integer. A set $A$ of $n\ge 2^{6^{15}K^3}$ distinct points of the Euclidean plane determines **more than $K$** positive distances occurring on at most $n$ unordered pairs. In particular the minimum number of such distances is $\Omega((\log n)^{1/3})$.

**Status.** This is a classical argument based on [Dwij Mehta's proof of divergence](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md), pinned at commit 83ad87b6d1ca47cb606b9518ca75f7042833d17f, and the [explicit numerical witnesses of batch 1199, §§1–3](../effective-mehta-threshold-1199/theorem.md). It is not a Lean verification of the strengthened theorem. The key additional argument shares **the same two support points across different distances**. This makes the deep-degree cost two rather than 36 after averaging, allowing a factor-two contraction at every scale. We make no priority claim. The result does not settle [the finite all-sizes problem](https://www.erdosproblems.com/132).

Assume there are at most $K$ rare distances, calling the other distances rich. Write $B_i$ for the union of the first $i$ successive extreme-vertex layers, and let $R(i)=n-|B_i|$. For $J\ge K$ write $\Lambda$ for the largest $J$ distinct distances. Each $d\in\Lambda$ has a graph with these pairs as edges. Write $H_d$ for its 2-core; a degree below is a core degree (zero off the core).

## 1. One-band estimates and constants

Put
$$
L=6(K+2),\quad \alpha=1/L,\quad C_0=136048897,\quad
\epsilon=1/(64LJ).
$$
Throughout a band assume $3\le I<J$ and $n\ge 2^{51000}J^{27000}$. We recall the following inputs. Thresholds from [batch 1199](../effective-mehta-threshold-1199/theorem.md) refer to those exact proof witnesses, not arbitrary choices of existential witnesses.

1. We have more than $J$ distances since $n>2J^2+2$ by intersecting distance circles about two fixed sites. Every pair at a distance in $\Lambda$ lies in $B_J$ by [Layers](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Layers.lean#L140-L144). Each degree in $H_d$ is [below $8J$](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CoreDegree.lean#L123-L127).
2. At most $(C_0 I^2 J^{2/3}+1/2)n$ unordered pairs at lengths in $\Lambda$ lie in $B_I$. This is [few layers](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L312-L349) at error $1/2$, unchanged from batch 1199. It suffices that $n\ge 2^{47000}J^{25000}$.
3. We use [sparse anchors](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Anchors.lean#L16-L25): for $0<c\le1$, $0\le B\le 10J^2$, at $n\ge 2^{5000}J^{600}c^{-610}$ no chain of at least $cn$ points of $A$ can have both (a) a common positive anchor length $s$, i.e. each point has a partner in $A$ at distance $s$, and (b) at most $B$ points in every subchain of total length at most $s$. We use Mehta's chains throughout; [chain selection](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/ChainSelect.lean#L66-L70) gives such a chain structure on $m$ points of any $S\subseteq B_J$ with $|S|\le6Jm+2J$. The anchor and subchain conditions must of course be checked separately.

**Remainder bound.** Let $\delta$ be the smallest rich distance. For each site, its neighbors at $\delta$ lie in six sectors of aperture $60^\circ$. In one sector, distances from the first neighbor in angular order to the subsequent neighbors strictly increase and are at most $\delta$. There are at most $K+1$ such distances, so degree is at most $6(K+2)$. Since there are more than $n$ edges at $\delta$, their endpoint set $T$ has size greater than $2\alpha n$.

Apply chain selection to $T\cap B_J$. In any subchain of total length at most $\delta$ all pairwise distances are at most $\delta$ and hence take at most $K+1$ values. The two-circle argument gives at most $B=2(K+1)^2+2\le10J^2$ points. Take $c=\alpha/(24J)$ in sparse anchors; $c^{-1}\le432J^2$ and $n\ge8J/\alpha$. Thus $m<cn$, and $|T\cap B_J|\le6Jm+2J<\alpha n/2$. In particular
$$
R(J)>\tfrac32\alpha n. \tag{1}
$$

## 2. A rigidity observation allowing collinearities

Fix three distinct points $p,u,v$ and a pool of at least five distinct points $q$ whose distances to all three lie in $\Lambda$. We need only to pin **one** length $|p-u|$ or $|p-v|$. When the pool is not collinear, at least one of these lengths belongs to a universal list of size at most $64J^{15}$ depending only on $\Lambda$.

If the pool contains no collinear triple, [Mehta's $K_{3,5}$ configuration theorem](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/K35Classes.lean#L86-L99) gives at most $42J^{15}$ classes. Take the first base length from each.

If there is a collinear triple, order it $q_1,q_2,q_3$ on the line, and take $q_4$ off it. Record their twelve distances to $p,u,v$. Write $\Delta_a(q)=|q-a|^2-|q-p|^2$ for $a=u,v$; this is affine on the plane.

* If $\Delta_a$ varies on the line for either $a$, use the first such $a$. The parameter $t$ in $q_2=(1-t)q_1+t q_3$ is determined by the three differences. The quantity $(1-t)|q_1-p|^2+t|q_3-p|^2-|q_2-p|^2=t(1-t)|q_1-q_3|^2$ fixes the scale. Placing $q_1,q_3$ fixes each of $p,a$ up to reflection, giving at most two values of $|p-a|$.
* Otherwise $u-p$ and $v-p$ are perpendicular to the line. Write $v-p=\lambda(u-p)$ with $\lambda\notin\{0,1\}$. Then $\lambda=(\Delta_v(q_4)-\Delta_v(q_1))/(\Delta_u(q_4)-\Delta_u(q_1))$; the denominator is nonzero because $q_4$ is off the line. Now $\Delta_v(q_1)-\lambda\Delta_u(q_1)=(\lambda^2-\lambda)|u-p|^2$.

These collinear-triple cases add at most $2J^{12}$ possibilities. We also allow a wholly collinear pool **when a difference varies on its line**, by the first calculation with just three points, adding at most $2J^9$. The resulting list has size at most $64J^{15}$. No assertion is made when the pool is collinear and both differences are constant.

## 3. Shared supports at a deep point

For $p\notin B_3$ in $A$, choose once and for all at most three points from each of the first three layers whose convex hull contains $p$ in that layer's representation. This is possible because a finite set is spanned by its extreme vertices and by planar Carathéodory. The layers are disjoint, giving a set $U_p$ of at most nine points. For every vector $b$, at least three distinct $u\in U_p$ satisfy $(u-p)\cdot b\le0$, one per layer.

Call $p$ **exceptional at $d$** if either of the following holds:

* Two neighbors in $H_d$ make an angle at least $\pi/3$ at $p$.
* There are distinct neighbors $x,y$ in $H_d$ and a point $a\ne p$ with $|p-a|$ in the list of §2 and $|x-a|,|y-a|$ in $\Lambda$.

Fix $p$ and consider only nonexceptional $d$ with degree at least three. All neighbor directions fit in an arc of width less than $\pi/3$: lift the directions to within $\pi/3$ of one direction; the interval then has width below $2\pi/3<\pi$, so its extreme directions also differ by less than $\pi/3$. Choose a median ray. At least three supports have nonpositive projection on this ray. Each of their closed semicircles of nonpositive projection covers the entire left or the entire right half of the fan from the median, since its width is $\pi$ and the fan has width less than $\pi$. Two supports $u,v$ thus cover a common half, containing the median and at least $\lceil\deg_{H_d}(p)/2\rceil$ neighbors in total (use the lower median for even degree). Assign this support pair to $d$.

Form the pool of **all** $q\in A$ with $|p-q|\in\Lambda$ and nonpositive projection of $q-p$ on both $u-p$ and $v-p$. Each of $|q-u|,|q-v|$ strictly exceeds $|q-p|$ and hence also lies in $\Lambda$. Two covered neighbors $x,y$ occur in this pool. If the pool has at least five points, §2 implies exceptionality unless the whole pool is collinear and both differences are constant. In this last case $u-p,v-p$ are perpendicular to the row. The vector $b=(x+y)/2-p$ is a nonzero normal to the row because $|p-x|=|p-y|$ and the rays are not opposite. Both support vectors are negative multiples of $b$ by nonpositive projection. Every other $d$-neighbor $z$ has $(z-p)\cdot b>0$ since its angles to both rays are below $\pi/3$. Thus $z$ is in the pool, yet cannot lie on the row since a circle meets a line at most twice. This contradiction rules out the last case.

So the pool has at most four points. The degree is at most eight, and the same support pair can be assigned at most two distinct $d$, since each supplies two distinct points of the fixed pool and the sets supplied for different lengths are disjoint. Hence, apart from exceptions, each $p$ has degree above two at **at most $2\binom92=72$ lengths**, and then at most eight.

## 4. Few exceptions at any fixed distance

We prove that at most $\epsilon n$ sites outside $B_3$ are exceptional at any fixed $d$. Use at most
$$
P=2^{18}J^{17}
$$
classes, assigning one witness to each exceptional site.

For the first kind of exception, take the two neighbors $x_p,y_p$. Any point $p'\ne p$ with $|p'-x_p|,|p'-y_p|<d$ has direction from $p$ with positive projection onto both rays. Such directions lie in a wedge of width at most $2\pi/3$ centered at their bisector (for opposite rays the wedge is empty; choose any center). Divide bisector directions into eight intervals of width $\pi/4$. Two sites in one interval cannot both satisfy these strict inequalities toward each other's chosen neighbors: the two opposite displacement directions would differ by at most $2\pi/3+\pi/4<\pi$.

For the second kind, there are at most $64J^{15}\cdot4J^2$ direct-isometry classes of the ordered triples $(p,x_p,y_p)$ at this fixed $d$. Indeed normalize $p=0$ and $a=(|p-a|,0)$ by a direct isometry. Each of $x_p,y_p$ has at most two positions once its distance to $a$ is given. Subdivide the rotations carrying one representative to the actual triple into [630 buckets of angular span at most $0.01$ radians](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/DeepAuxSep.lean#L23-L55). Including the eight earlier classes gives the asserted bound on the total.

In either case apply [Mehta's separated-subset lemma](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/DeepAuxMain.lean#L182-L199) to the largest class $S$, if nonempty. Put $E=64J^2(4J+1)$ and $D=\lceil 2PE/\epsilon\rceil$. There exists $S'\subseteq S$ satisfying
$$
(D+1)|S|\le (D+1)^2 |S'|+En
$$
and $|p'-x_p|,|p'-y_p|<d$ for all distinct $p,p'\in S'$. In the first case $|S'|\le1$. In the second case [Mehta's separation lemma for congruent triples](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/DeepAuxSep.lean#L78-L109) gives $|x_p-x_{p'}|\ge0.4s$ for $p\ne p'$, where $s=|x_p-y_p|>0$ is fixed. The $x_p$ are distinct and lie in $B_J$. Selecting a chain among them gives $|S'|\le6Jm+2J$, with every chain point anchored at distance $s$ and every subchain of length at most $s$ containing at most three points. Sparse anchors imply
$$
m<\frac{\epsilon n}{24P(D+1)J}.
$$
The bound on $|S'|$ also holds in the first case with $m=0$. For $n\ge8JP(D+1)/\epsilon$, it follows that
$$
P|S|\le P(D+1)|S'|+\frac{PE}{D+1}n
\le(\tfrac14+\tfrac14+\tfrac12)\epsilon n.
$$
This bounds the entire exceptional set.

For the size assumptions, $\epsilon^{-1}\le2^{11}J^2$, $E\le 2^9 J^3$, $D+1\le2^{40}J^{22}$. Hence $24P(D+1)J/\epsilon\le2^{74}J^{42}$. The anchor threshold is at most $2^{50140}J^{26220}$; all the band assumptions in §§1–4 follow from $n\ge2^{51000}J^{27000}$.

## 5. Halving the remainder

Take $I_0=3$, $M=\lceil\log_2 L\rceil$ and, for $0\le t<M$,
$$
I=I_t,\quad W=L(6C_0 I^2+K+3),\quad J=I_{t+1}=W^3 .
$$
In particular $J>I$ and $J-K\ge 72\cdot8\cdot12 L$ (already $W\ge100L$). Write $R_t=R(I_t)$.

For each rich $d\in\Lambda$, let $e_d,v_d$ count core edges and vertices and let $x_d$ count its vertices outside $B_I$. Before peeling, the graph on $B_J$ has more than $n$ edges. Deleting isolated vertices and leaves cannot decrease edges minus vertices, so
$$
e_d-v_d>R_{t+1},\qquad x_d\le R_t-R_{t+1}.
$$
This retains the actual remainder in [Mehta's surplus proof](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Surplus.lean#L43-L59).

Let $a_d$ count all $d$-pairs inside $B_I$ and $b_d$ the sum, over nonexceptional core sites outside $B_I$, of the positive part of degree minus two. By §3, $\sum_{d\in\Lambda}b_d\le 72\cdot8 n$. Edges not internal to $B_I$ are counted at least once by the degrees of the $x_d$ vertices, so §4 gives
$$
e_d\le a_d+2x_d+b_d+8J\epsilon n .
$$
Subtract $v_d\ge x_d$ and average over the at least $J-K$ rich lengths. The mean of $b_d$ is at most $\alpha n/12$. The mean of $a_d$ is at most $\alpha n/6$ by §1, because
$$
J-K-6L(C_0 I^2J^{2/3}+1/2)=L(K+3)W^2-K-3L>0.
$$
Since $8J\epsilon=\alpha/8$, we obtain
$$
R_{t+1}<R_t-R_{t+1}+\tfrac38\alpha n,\qquad
R_{t+1}<\tfrac12 R_t+\tfrac{3}{16}\alpha n .
$$
Thus $R_M<2^{-M}n+\tfrac38\alpha n\le\tfrac{11}{8}\alpha n$, contradicting (1).

## 6. Uniform size and inversion

As $L\le18K$ and $18(6C_0+4)<2^{34}$, we have $I_{t+1}\le2^{102}K^6 I_t^6$. Write $x=\log_2 K$. Then
$$
\log_2 I_M\le \left(2+\frac{102+6x}{5}\right)6^M\le24(1+x)6^M .
$$
Therefore, for each $J\le I_M$ in the argument,
$$
51000+27000\log_2 J
\le(51000+27000\cdot24)(1+x)6^M
<(1+x)6^{M+8}.
$$
We have $M\le6+x$, $6^3<2^8$ and $1+x\le6K^{1/3}$ since $2^{x/3}\ge1+x(\log 2)/3\ge1+x/6$. Consequently
$$
(1+x)6^{M+8}\le 6K^{1/3}6^{14}K^{8/3}=6^{15}K^3 .
$$
All size conditions are thus simultaneous under the stated hypothesis. Taking $K=\lfloor((\log_2 n)/6^{15})^{1/3}\rfloor$ when this is at least one proves the growth assertion.

**Replay.** Run **python3 verify.py** for integer and rational majorant checks. The script includes the inherited one-band inputs from batch 1199; it is not a verification of the geometry or of the cited sources.
