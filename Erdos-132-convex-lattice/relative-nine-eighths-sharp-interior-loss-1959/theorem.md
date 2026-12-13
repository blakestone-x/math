# The square-root loss at the relative-gap optimum and its exact interior cost

Let $S_n$ consist of $n$ distinct planar sites with second-largest
distinct distance scaled to one. Write $D$ for the diameter, $m$
for the minimum separation, and $N,M$ for the unordered multiplicities
of one and $m$, respectively. Set
$$
       \tau=(D^2-1)/m,\qquad
       \ell_n=\frac{9n/8-\min(N,M)}{\sqrt n},\qquad
       \Delta=\sqrt n+(9n/8-\min(N,M))_+ .
$$
Throughout, $n\to\infty$ and $n\tau\to\infty$.
This is the restricted regime of
[1920](../sharp-relative-gap-nine-eighths-1920/theorem.md),
not the unrestricted simultaneous $9/7$ problem.

**Theorem A (universal loss in this regime).** Every such sequence satisfies
$$
                    \liminf\ell_n\ge\frac{\sqrt3}{8}.              \tag{1}
$$
There exist sequences with $\ell_n\to3\sqrt3/8$.
Thus a deficit of order $\sqrt n$ is necessary and sufficient in
order of magnitude. We do not assert the optimal unrestricted-over-shapes
coefficient in (1).

**Theorem B (cost at a fixed enclosing body).** Fix a compact convex
body $K$ of constant width one. Require that
$$
                 \max_{y\in S_n}\operatorname{dist}(y,K)\to0.      \tag{2}
$$
This includes all outliers. Let $A$ be the diameter endpoints,
$B$ the remaining sites incident to a unit pair, and $U$ the
rest. Suppose the empirical probability measures on $U$ converge
weakly to $\nu$ (in particular $U$ is nonempty eventually).
If $\liminf\ell_n<+\infty$ then $\nu$ is a probability on $K$
of the form
$$
      \nu=\sum_z p_z\delta_z,\qquad
      H(\nu)=\sum_z\sqrt{p_z}<\infty,                               \tag{3}
$$
where equal atoms are combined. Put
$H_i=\sum_{z\in\operatorname{int}K}\sqrt{p_z}$,
$H_b=\sum_{z\in\partial K}\sqrt{p_z}$. Then
$$
         \liminf\ell_n\ \ge\ \frac{\sqrt3}{8}(3H_i+H_b).           \tag{4}
$$
No positive uniform distance of the interior atoms from the boundary
is assumed.

**Theorem C (attainment and exact interior coefficient).**
For each choice of $K,\nu$ satisfying (3) with $\nu$ supported
on $K$, the upper construction gives
$$
            \limsup\ell_n\ \le\ \frac{3\sqrt3}{8}H(\nu).           \tag{5}
$$
More precisely it realizes these data with (2) at every sufficiently
large integer cardinality, and with **any** compatible scale and
angular population from [1945](../near-nine-eighths-weak-limit-classification-1945/theorem.md)
as specified below. In particular, if $\nu(\partial K)=0$, the
minimum possible limiting coefficient with these data is exactly
$3\sqrt3\,H(\nu)/8$, attained as a limit. The lower bound
$H_b\sqrt3/8$ for the boundary contribution is not claimed sharp.

The proofs use [the finite contact ledger](ledger.md) and the
[weak-limit construction of 1945](../near-nine-eighths-weak-limit-classification-1945/construction.md).
They concern two specified multiplicities, not the general two-rare-distances
problem or a historical priority claim. For the original question on simultaneous
multiplicities see [Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3).

## 1. The lower estimates

To prove (4), pass to a subsequence realizing the liminf, initially
allowing even $-\infty$. Its normalized losses are bounded above,
so $\Delta=O(\sqrt n)$, precisely the condition for the
[ledger](ledger.md). In particular $u=|U|=n/4+O(\sqrt n)$.
Take the shortest-distance graph induced on $U$, sort its connected
components by decreasing sizes $s_{n,k}$, and pad by zeros. By
ledger (1) and Harborth's contact bound applied component by component,
$$
  \sum_{k:s_{n,k}>0}\sqrt{12s_{n,k}-3}=O(\sqrt n).
$$
Thus $p_{n,k}=s_{n,k}/u$ satisfy $\sum_k\sqrt{p_{n,k}}\le C$
and $p_{n,k}\le C^2/k^2$.
Take a diagonal subsequence on which all masses and chosen representative
sites converge (use any fixed point when a component is empty).
Write $q_k,z_k$ for these limits. No mass is lost by the summable
tail bound. Every component shrinks to a point by the diameter estimate
in the ledger, so $\nu=\sum_k q_k\delta_{z_k}$, and
$\sum_k\sqrt{q_k}\le C$ by finite partial sums. Merging coincident
positions gives (3).

Choose any finite list of positive limiting component masses.
Whenever $z_k$ is interior, its components eventually have no
shortest edges to $B$. Otherwise by (2), $m\to0$, and vanishing
component diameter, some $B$ sites converge to $z_k$ and their
unit partners have a limit point of $K$ at distance one from
$z_k$. This contradicts diameter one and interiority. Apply
ledger (6) to this finite list, calling the other selected components
boundary. Components outside this finite selection, including those
of vanishing mass, have already been charged in that estimate. Since
$$
       8\sqrt n\,\ell_n\ge 9n-5N-3M,\qquad
       \frac{\sqrt{12s_{n,k}-3}}{\sqrt n}\longrightarrow\sqrt{3q_k}
       \quad(q_k>0),
$$
we obtain (4) by exhausting the positive masses and using
$\sum_{k:z_k=z}\sqrt{q_k}\ge\sqrt{p_z}$.
This also excludes $-\infty$.

For (1), argue along a subsequence with finite upper bound on
$\ell_n$ in the same manner, since otherwise (1) is immediate.
Translate a site to the origin. Then $D\to1$ by ledger (1), so the
configurations stay bounded. Pass to a convergent subsequence of the
empirical $U$ probabilities and to a Hausdorff limit of the finite
sets, of diameter one. For instance take a subsequence of finite
nets at successive dyadic scales or use compactness of the nonempty
compact subsets of a compact metric space. Complete this limit to a
convex body $K$ of constant width one by
[1945 §2](../near-nine-eighths-weak-limit-classification-1945/theorem.md).
Now (2) holds and (4) applies; $H_i+H_b\ge\sum p_z=1$.
The one-atom interior example of §2 gives the assertion about existence.

## 2. A construction at every allowed scale

We make the scope of compatibility precise. On the angle circle
$\mathbb T=\mathbb R/(2\pi\mathbb Z)$ put
$e(t)=(\cos t,\sin t)$, $f(t)=(-\sin t,\cos t)$.
Use the width-one support map $x$ of $K$; by
[1945 §2](../near-nine-eighths-weak-limit-classification-1945/theorem.md)
it is Lipschitz,
$$
       x(t)-x(t+\pi)=e(t),\qquad
       x'(t)=\rho(t)f(t),\quad 0\le\rho\le1\quad\text{a.e.}
$$
Fix $0\le\lambda\le\pi$ and a probability $\mu$ on the angle
circle invariant under translation by $\pi$, satisfying
$$
                \lambda\,d\mu\le\min(\rho,1-\rho)\,dt .
$$
No additional restrictions are imposed when $\lambda=0$.
We realize (5) with
$$
       n^2m\to(8\lambda/3)^2,\qquad
       \operatorname{law}(A),\operatorname{law}(B)\ \Rightarrow\ x_\#\mu,
           \qquad \operatorname{law}(U)\Rightarrow\nu ,
$$
where each law is the empirical probability in that class.
The angular refinement with the regular matched directions in 1945
is preserved as well.

Use the paired windows in
[1945, construction §§1–4](../near-nine-eighths-weak-limit-classification-1945/construction.md),
including the exact moment correction, at a fixed stage $\epsilon>0$.
Here are the changes to that construction and the counts needed.
Put $H=H(\nu)$. Instead of the former active count take a nearest
even integer $a$ to
$$
                         3n/8-(\sqrt3/8)H\sqrt n .                \tag{6}
$$
Keep the angular spacing parameter $\omega=\lambda_\epsilon/a$
and the same radii as in that proof. Its use of $a$ requires
only that it be even, tend to infinity, and have $a/n\to3/8$:
at each fixed stage the window allocation rounds $a\mu_i$
to counts $k_i$ with error at most one, summing to $a/2$;
the strict margin $2\lambda_\epsilon\mu_i<l_i$
for nonempty windows still gives $2k_i\omega<l_i$.
Each such $k_i$ is eventually at least two. The cross-window
margins at a fixed stage are unchanged. Consequently for $g$
nonempty antipodal window pairs the counts are
$$
                |A|=|B|=a,\qquad N=3a-5g,\qquad M_{\rm arcs}=a .
$$
In particular $D>1$, $m\sim\omega^2$ and $\tau\to2$ as before.

Approximate $\nu$ by truncating and pooling the tail at one
retained atom. Let $p'_1,\ldots,p'_h$ be the resulting weights;
$\sum_l\sqrt{p'_l}\le H$. Use the same inward shift of the centers
as in the construction, and round $u p'_l$ with errors at most
one to integers $u_l$ summing to $u=n-2a$. The original proof gives
strict separation from the arcs and between different patches, with
all such distances in $(m,1)$ for large $n$ at each fixed stage.
The patches still lie entirely in $U$.

Use a triangular lattice patch with mesh $m$, with the sharper
estimate of [1863, finite patch](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md).
Explicitly the complete hexagon of graph radius $t$ has
$s=1+3t(t+1)$ sites and $3s-6t-3$ contacts.
On appending a consecutive part of the next shell, each site
contributes at least three contacts except for a loss of one per
corner and one for the initial missing predecessor. Hence any size
$u_l>0$ costs at most $\sqrt{12u_l}+7$ contacts below $3u_l$,
since $6t+3=\sqrt{12s-3}$. Its radius is at most $2m\sqrt{u_l}$;
omit empty patches.

Take stages tending to zero with thresholds chosen large enough
for all fixed-stage conditions, including $g,h\le n^{1/4}$
and geometric approximation errors tending to zero. This works on
whole integer intervals from one threshold up to the next, with no
subsequence restriction. In particular the support maps of the
auxiliary width-one bodies converge uniformly to $x$; the radial
displacements, changes of scale, inward center shifts and maximal
patch radii tend to zero. Thus (2) holds. The mass errors are
$O(g/a+h/u)=o(1)$, and $a/n\to3/8$ gives the same scale,
angular and position limits, including $\lambda=0$ or $\pi$.
Also
$$
     \sum_l\sqrt{u_l}\le\sqrt u\,H+h,\qquad
     M\ge a+3u-\sqrt{12u}\,H-O(h).
$$
Since $\sqrt{12u}=\sqrt{3n}+O_H(1)$, substituting (6) gives
$$
 \begin{aligned}
 N&=9n/8-(3\sqrt3/8)H\sqrt n+o(\sqrt n),\\
 M&\ge9n/8-(3\sqrt3/8)H\sqrt n-o(\sqrt n).
 \end{aligned}
$$
This proves (5); the equality for $N$ even makes
$\ell_n\to(3\sqrt3/8)H$ on these examples, also for boundary atoms.

## 3. If the body is not prescribed

Statements (2)–(5) distinguish actual enclosing information from a
choice of completion based only on empirical data. For example,
fix only the limit tuple $((8\lambda/3)^2,\sigma,\sigma,\nu)$
of scale and empirical probabilities. Let $\mathcal K$ consist of
the bodies in the 1945 classification compatible with this tuple:
there must be an admissible $\mu$ with $x_\#\mu=\sigma$
and $\nu$ supported in $K$. If (3) holds and
$\mathcal K\ne\varnothing$, the infimum of possible normalized
lower limits for this tuple lies between
$$
   \frac{\sqrt3}{8}\inf_{K\in\mathcal K}(3H_i(K)+H_b(K))
          \qquad\text{and}\qquad
   \frac{3\sqrt3}{8} H(\nu).
$$
For the lower estimate use the completions of the **entire**
normalized clouds in [1945 §3](../near-nine-eighths-weak-limit-classification-1945/theorem.md)
along a subsequence approaching a finite or smaller lower limit.
This gives a compatible limiting body and (2); the upper estimate
is §2 here. They coincide, for example, if every compatible body
places all the atom mass in its interior. One cannot justify using
an arbitrary favorable completion in the lower proof by simply
ignoring vanishing populations. No optimality claim is made here
for a boundary atom.

For reproducible finite diagnostics run **python3 -IB verify.py**
and compare **replay.txt**. The arguments above and in the ledger
are analytic, not extrapolations from those tests.
