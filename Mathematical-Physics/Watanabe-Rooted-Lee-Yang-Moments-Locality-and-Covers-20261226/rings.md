# Comparing rings of different lengths

## A family with all orders and all ranks

Use the [main paper](manuscript.md) and its references. Take a connected
finite loopless multigraph $G$ with positive couplings. Split a vertex
$v$ into two terminals $L,R$ by partitioning its incident edges between
them. Require the split graph to be connected. Join $m$ identical copies
in a ring by identifying $R_j$ with $L_{j+1}$ cyclically. Write $G_m$
for the resulting cover, so $G_1=G$. All fields and couplings are
pulled back from the base. A cyclic shift acts transitively on each
fiber. This is the construction in [W, §3.1.3].

Starting with a triangle yields cycles of lengths $3m$.
Arbitrary finite covers of a connected unicyclic base are disjoint
unions of rings of the split base, by taking a spanning tree and
following the permutation on its one omitted edge [W, §2.6].
The split graph may also contain arbitrarily many cycles. Taking a
single nonbridge edge on one side of the split works on any connected
base containing a cycle.

Call a simple cycle *crossing* if it enters and leaves $v$ on
different sides of the split. Parallel edges can make a two-cycle.
These are exactly the negative cycles of $G_2$. Put
$$
 r=\min_C |V(C)|,\qquad R_i=\min_C (|V(C)|+d_G(i,C)),
$$
over crossing cycles. Connectedness after the split ensures their
existence. Write $q_k(m,i)$ for the rooted moment at any lift of $i$.
For a nonzero nonnegative field direction $\lambda$ let $t_{m,j}$ be
the $j$-th positive zero of $Z_{G_m}(it\pi^*\lambda)$, and let
$N_m(t)$ count those in $(0,t]$. We index all positive zeros, including
those beyond the first period when the field is periodic.

**Theorem 7.** Let $1\le m<\ell$. There is no divisibility assumption.

**1.** In a uniform field, $q_k(\ell,i)\ge q_k(m,i)$ at every vertex
and every integer $k\ge0$. The inequality is strict exactly when
$k\ge(m-1)r+R_i$.

**2.** At zero field every rooted signed cumulant of even order at least
two increases strictly from $m$ to $\ell$. Here the first mark is
a specified lift, all other marks are fiber sums, repetitions are
allowed and the sign in order $2s$ is $(-1)^{s-1}$.

**3.** In every direction as above, $t_{\ell,j}<t_{m,j}$ for each $j\ge1$.
More precisely for **any** positive $m,\ell,j$,
$$
 N_\ell(t_{m,j})=
 \left\lfloor\frac{\ell(2j-1)}{2m}+\frac12\right\rfloor .        \tag{13}
$$
The $j$-th zero for $m$ coincides with the $k$-th for $\ell$
precisely when $(2j-1)/m=(2k-1)/\ell$.

**4.** At $t_{1,1}$ the continuous phase pinned at any one lift of $i$
in $G_m$ is at least $m\pi/2$. For odd $m$ it equals $m\pi/2$.
For even $m$ and strictly positive directions equality holds exactly
when every crossing cycle contains $i$.

In particular the three tentative comparisons in [W, §12] and the
rank question [W, Problem 12.14] hold for these connected covers.
[W, Proposition 3.5] already proves the transfer formula and strict
monotonicity of the *first* zero in $m$ for a uniform field. Newton
[N] reports the count $2j-1$ at the $j$-th base zero for double
covers under a broader cycle condition. This is the case $m=1$,
$\ell=2$ of (13). Our method for the first two assertions connects
the transfer formula to ordinary walks in nested intervals.

## 1. The determinant and a walk identity

For arbitrary base fields, put half of $h_v$ on each terminal.
Let $M$ be the $2\times2$ matrix of partition sums with the two
terminal spins prescribed. Write $Z=Z_G$, $D=\det M$. Multiplying
and closing the chain shows
$$
 Z_{G_m}=\operatorname{tr}M^m,\qquad Z=\operatorname{tr}M,
 \qquad Z_{G_2}=Z^2-2D .
$$
Since every negative cycle of $G_2$ passes through $v$, (6) gives
$$
 2D=\sum_U D(U) Z_{G-U}^2,\qquad
 z=\frac D{Z^2}=\frac12\sum_U D(U)(Z_{G-U}/Z)^2.             \tag{14}
$$
Here $D(U)$ denotes Watanabe's current weight, distinct from the
determinant $D$. The second equality is used only where $Z\ne0$.
The trace recurrence for a two-by-two matrix gives
$$
 \frac{Z_{G_m}}{Z^m}= f_m(z),\qquad f_0=2,\quad f_1=1,\quad
 f_m=f_{m-1}-z f_{m-2}\quad(m\ge2).
$$
By the Chebyshev formula [W, Proposition 3.5], or by taking powers
of the roots of $x^2-x+z$, for $m\ge1$,
$$
 f_m(z)=\prod_{j=1}^{\lfloor m/2\rfloor}
 \left(1-4z\cos^2\frac{(2j-1)\pi}{2m}\right).
$$
Indeed the distinct roots follow by setting the roots of the
quadratic to $\sqrt z\,e^{\pm i(2j-1)\pi/(2m)}$. The recurrence
bounds the degree by $\lfloor m/2\rfloor$ and fixes the constant.

Let $b_m(k)$ count walks of $2k$ steps of size $\pm1$ from zero to
zero staying strictly between $-m$ and $m$. The expansion is
$$
 L_m(z)=-\frac1m\log f_m(z)=\sum_{k\ge1}\frac{b_m(k)}{2k}z^k .  \tag{15}
$$
To see this, the adjacency matrix of the path on the $2m-1$ allowed
positions has eigenvalues $2\cos(j\pi/(2m))$ for $1\le j<2m$.
The normalized eigenvector for index $j$ at position $a$ has entry
$m^{-1/2}\sin(j(a+m)\pi/(2m))$, by the addition law and sine
orthogonality. Its squared central entry is $1/m$ for odd $j$ and
zero for even $j$. Taking the central entry of the $2k$-th power
pairs opposite eigenvalues and gives exactly twice the sum of
the $k$-th powers of the factors' multipliers divided by $m$.
This proves (15), including $m=1$.

The intervals are nested. A bridge reaching $m$ or $-m$ takes at
least $2m$ steps. For $k\ge m$ go out to $m$, return and fill the
remaining time by excursions $0,1,0$. Thus $L_\ell-L_m$ has
zero coefficients below degree $m$ and strictly positive ones from
degree $m$ onward. This proves the comparison even for sizes with no covering
map between them. The walk threshold is formalized in [Walks.lean](Walks.lean).

## 2. Rooting and strictness

Differentiate in the pulled-back field at $i$ before imposing a
uniform real field $h$. Transitivity turns the derivative of the
log partition function divided by the number of sheets into a single
rooted magnetization. From (14) and (15),
$$
 g_{G_\ell,x'}-g_{G_m,x}
 =(L'_\ell(z)-L'_m(z))
 \sum_U D(U)(Z_{G-U}/Z)^2(g_{G,i}-g_{G-U,i}),                \tag{16}
$$
where $x',x$ are over $i$. Indeed the sum is
$-\partial_{h_i} z/\tanh h$. At infinite field the series $z$ in
$w=\operatorname{sech}^2 h$ starts in degree $r$, with positive
coefficients from there onward, by (14) and Theorem 1. The sum in
(16) starts in degree $R_i$ with positive coefficients at every
subsequent degree, exactly as in (7). Formula (15) puts the first
factor in degree $(m-1)r$ with nonnegative coefficients, proving
the sharp assertion in part 1.

For imaginary fields $i\mathbf y$ near zero, $z(0)$ is positive and
less than $1/4$. Indeed both off-diagonal entries of $M(0)$ are
positive and its diagonal entries agree, while (14) gives $D>0$.
Thus (15) converges locally after substitution. Every coefficient
of $z(i\mathbf y)$ is nonnegative, by (14) and the argument for
$B$ in Theorem 3. The term $U=V(G)$ gives strict positivity for
every monomial of positive even total degree. Consequently
$(L_\ell-L_m)(z(i\mathbf y))$ has all these coefficients strictly
positive, already from its term of degree $m$ in $z$ because
$z(0)>0$. This is the difference of the per-sheet negative
log partition functions. Rooting the first derivative
as before proves part 2.

## 3. The ordering of every zero

At imaginary fields $D>0$ for all real times by (14), since the
full-set summand is strictly positive and the remaining squares
are real and nonnegative. Put $c(t)=Z/(2\sqrt D)$ at these fields.
Then $Z_{G_m}=2D^{m/2}T_m(c(t))$ where $T_m$ is the Chebyshev
polynomial of the first kind. Every positive zero of every $G_m$
is simple and depends continuously on the nonzero nonnegative
direction [W, Lemma 2.27]. In detail, at a pinned site of positive
direction the phase increases with speed at least that coordinate,
and the $j$-th zero is its unique crossing of $(j-1/2)\pi$.
This description applies in a neighborhood of each direction.

First put the field on the split vertex $v$ alone with unit strength.
Then $c(t)=K\cos t$ with $K>1$, because the trace is $Z(0)\cos t$
and the determinant is independent of this field. The strict bound
follows from $z(0)<1/4$. On each interval
$(b\pi,(b+1)\pi)$, $(-1)^b c(t)$ crosses all the Chebyshev levels
in decreasing order. The zero times across **all** ring sizes are
therefore ordered, with ties, by the numbers
$$
 \frac{j-1/2}{m},\qquad j=1,2,\ldots .
$$
Indeed the integer part gives $b$ and the fractional part times $\pi$
is the angle of the corresponding level for $(-1)^b c(t)$.

Deform this direction continuously to any allowed $\lambda$.
At a fixed indexed zero $c(t_{m,j})$ is continuous and confined
to a finite set of roots of $T_m$, hence constant. Two indexed
zeros with different levels cannot meet. For equal levels,
coincidence is a closed and open condition along the deformation.
At a meeting the derivative of $c$ in time is nonzero by simplicity
of the zero and positivity of $D$. Thus the nearby solution for
that level is unique, proving openness. All original orderings
and ties persist. Counting indices proves (13) and part 3.

## 4. The pinned phase at every base zero

Write $\theta_j=(j-1/2)\pi$, $F_m(\mathbf y)=Z_{G_m}(i\pi^*\mathbf y)$
and view $D$ at imaginary fields as a function of $\mathbf y$.
The phase pinned at any lift $x$ of $i$ obeys the exact law
$$
 \psi_{G_m,x}(t_{1,j})=
 m\theta_j+
 \begin{cases}
 0 & m\text{ odd},\\
 \arctan\!\left(-\dfrac{\partial_{y_i}D}{2D}\right) & m\text{ even},
 \end{cases}                                                   \tag{17}
$$
with the principal arctangent and the ratio evaluated at
$\mathbf y=t_{1,j}\lambda$.

For odd $m$ the zero coincides with the one at index
$m(j-1/2)+1/2$, so this follows from [W, Lemma 2.27]. For even $m$,
(13) places the phase within $\pi/2$ of $m\theta_j$ strictly.
At the base zero $c=0$ and $T'_m(0)=0$. Differentiating the trace
formula with respect to the base angle $y_i$ and using spin flip
and cyclic symmetry gives
$$
 -m\tan\psi_{G_m,x}
 =\frac{\partial_{y_i}F_m}{F_m}
 =\frac{m}{2}\frac{\partial_{y_i}D}{D}.
$$
This proves (17).

For a strictly positive direction, at the first base zero (14) gives
$\partial_{y_i}D\le0$, strictly if and only if some crossing cycle
avoids $i$. In fact each nonempty surviving $G-U$ with $D(U)>0$
is before its first zero by strict deletion [W, Lemma 2.23], and
its partition sum has strictly negative derivative at every remaining
vertex [W, Lemma 2.12]. The empty graph has constant sum one.
A positive term avoiding $i$ exists precisely when a crossing cycle
avoids $i$, by taking its vertex set. The sign in (17) proves part 4.
The weak bound extends to directions with zero coordinates by
continuity of the first zero and the pinned argument. $\square$

For historical context, periodic one-dimensional Ising transfer
matrices and their spectra are treated in Damanik, Fillman,
Lukić and Yessen [§4](https://arxiv.org/abs/1404.7065v2) and
Damanik, Embree and Fillman [Propositions 2.5 and 3.1](https://arxiv.org/abs/2211.01558v1).
The trace and Chebyshev methods have substantial precedent.

The [finite checks](verify_rings.py) use direct spin enumeration
and interval walk counts. A general cover can have several different
permutations at a vertex, or twists at multiple vertices. The
two-by-two trace recurrence does not cover those cases in general.
