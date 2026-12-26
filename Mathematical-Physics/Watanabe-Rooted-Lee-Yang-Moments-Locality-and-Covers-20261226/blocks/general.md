# Spin insertions and Lee–Yang multipliers

*Proposed proofs, 26 December 2026.*

Adding a ferromagnetic bond to a pair ferromagnet brings its first
Lee–Yang zero no later. We first prove a related comparison after
inserting any even product of spins. The [multiplier theorem](multipliers.md)
then allows any real spin-symmetric Lee–Yang weight as the multiplying
factor and gives the exact equality criterion. Reversing the roles
of the factors can give a strictly later zero, even in a uniform
field on [five spins](asymmetry.md).

Write [W] for [Watanabe](https://arxiv.org/abs/2612.02542v1).
Let $G$ be a finite connected loopless graph, with parallel edges
allowed, and let $J_e\in(0,\infty)$. For an even set $S\subseteq V$
and a nonzero direction $y\ge0$ write
$$
 F_S(t)=\sum_\sigma
 \exp\left(\sum_{e=uv} J_e\sigma_u\sigma_v+it\sum_k y_k\sigma_k\right)
 \prod_{k\in S}\sigma_k .
$$
Write $F=F_\varnothing$ and $t_G(y)$ for the ordinary first positive
zero.

**Insertion theorem.** The function $F_S$ has a positive zero no
later than $t_G(y)$.

The assertion concerns the *first* zero. There may be several
inserted zeros before that time, so the sign of $F_S(t_G(y))$ alone
need not decide the comparison. The proof uses a deformation that
keeps $t_G(y)=1$ and keeps $F_S(1)$ strictly positive when starting
with a putative counterexample.

## 1. First-zero facts

By spin reversal both functions are real on the real line.
$F_S(0)>0$ by the high-temperature expansion, using symmetric
differences of paths that pair up $S$. Every zero of $F_S$ is real
since inserting $\sigma_k$ amounts to shifting the angle at $k$
by $\pi/2$, up to a constant factor. At nonreal $t$ the fields
have real parts of one sign and some nonzero, so [W, Lemma 2.2]
applies. The ordinary first zero is simple
by [W, Lemma 2.13].

We will vary the angles $y$ and one bond parameter $p=e^{-2J_{ij}}$,
removing the constant $\exp(J_{ij})$ from all spin weights, so that
this bond contributes $p^{[\sigma_i\ne\sigma_j]}$. At $p=1$ this
deletes the edge, and $p=0$ identifies its endpoints, adding their
angles and reducing their insertion multiplicity modulo two. Loops
arising upon identification give only positive constants.

Along a continuous path with $0<p<1$, nonnegative angles,
$F(1)=0$ and $F_S(1)>0$, a counterexample remains a counterexample.
Indeed the ordinary and inserted zero counts on $(0,1)$ remain
constant. Neither function can have a zero enter or leave at $0$.
There is no inserted zero at $1$ and the ordinary zero there stays
simple. To see local constancy, use small disjoint discs about
the real zeros, uniform convergence on compact sets, and the
reality of every zero. This argument also shows that at a limiting
endpoint, if $F_S(1)>0$ there, neither function has a zero on $(0,1)$.
In fact an interior zero of either limiting function would attract
zeros of the same function along the path by Hurwitz's theorem, and
they would be real. The limiting functions are nonzero entire
functions by $F(0)>0$ and $F_S(1)>0$.

For a single positive coordinate both functions are their values
at zero times the same cosine. With at least two positive coordinates
and $t_G(y)=1$, every coordinate is strictly below $\pi/2$ by
[W, Lemma 2.16(ii)] and the one-coordinate result.
We also use the following strict derivative at the ordinary first
zero. If $y_i>0$ and $j$ can reach another positive coordinate in
$G-i$, allowing $j$ itself, then
$$
 \partial_{J_{ij}} F(1)<0 .
$$
This follows from the proof of [W, Lemma 2.20]. More explicitly, pin
$i$ to $+1$. Its partial sum $P_i$ at the first zero is purely
imaginary with positive imaginary part [W, Lemma 2.13]. Denote the
conditional magnetization at $j$ with this pin by $m_j$. Then
$\partial_{J_{ij}}F(1)=2\operatorname{Re}(P_i m_j)$.
By strict vertex deletion [W, Lemma 2.23] and [W, Lemma 2.25],
$\operatorname{Im}m_j$ is bounded below by a positive factor times
the ordinary imaginary magnetization at $j$ of $G-i$. The latter
is strictly positive by [W, Lemma 2.12], since its linear coefficient
on this ray includes a positive two-point correlation to the other
marked vertex times that vertex's positive coordinate. Positivity
of this correlation follows by the path expansion, and for $j$
itself the correlation is one.

## 2. A bond and its two phases

Suppose a counterexample exists. Normalize $y$ so $t_G(y)=1$
and select a counterexample with the fewest edges, breaking ties
by fewest positive angles. It has at least two positive angles.
Select an edge $ij$ as the first step on a simple path from a
positive coordinate to another one. Thus $y_i>0$ and the strict
derivative applies. Put
$$
 U=y_i+y_j,\qquad V=y_i-y_j,\qquad p=e^{-2J_{ij}} .
$$
Hold the remaining angles and interactions fixed. At time one
write the normalized ordinary and inserted sums, each divided by
two, as
$$
 f=\operatorname{Re}(A e^{iU})+p\operatorname{Re}(B e^{iV}),
 \qquad
 g=\operatorname{Re}(A' e^{iU})+p\operatorname{Re}(B'e^{iV}).
$$
Here $A,B$ sum over terminal spins $(+,+)$ and $(+,-)$ with
their terminal angles and the chosen bond omitted. The primed
sums include the insertion, with all terminal factors included.
Spin reversal gives the two displayed real parts since $|S|$
is even. At the initial point $f=0$, $g>0$. Differentiating the
ordinary sum in $J_{ij}$ at a zero gives
$$
 K(U):=-\operatorname{Re}(Ae^{iU})
     =p\operatorname{Re}(Be^{iV})>0
$$
by the strict derivative above.

Thus $A,B$ are nonzero. Write $A=|A|e^{ia}$, $B=|B|e^{ib}$.
We will determine the needed phase sign at the next step.

## 3. Moving the two terminal angles

Keep $U$ fixed and vary $V$ in $[-U,U]$, imposing
$$
 p=\frac{K(U)}{|B|\cos(b+V)}, \qquad
 g=\operatorname{Re}(A'e^{iU})+
 K(U)\big(c-d\tan(b+V)\big),\qquad c+id=B'/B .
$$
The formula for $g$ is monotone in $V$ on the interval where
$p\in(0,1)$. For $d>0$ move toward $-U$, for $d\le0$ toward
$U$, stopping at $p=1$ if necessary. This keeps $g$ at least
as large as its original positive value, and $f=0$ throughout.
The denominator cannot tend to zero since $p\le1$ and $K(U)>0$.
Thus the path either deletes the edge or reaches an endpoint with
just one terminal angle positive. In the latter case rename
the endpoints so that $y_i=x>0$, $y_j=0$. Interchanging endpoints
conjugates $B$ and $B'$, leaving $A,A'$ fixed, so now $d\le0$.

Now vary $x$ with $U=V=x$. At the current point put
$L=\operatorname{Re}(Be^{ix})>0$. As
$\operatorname{Re}(Ae^{ix})=-pL$, taking the imaginary part of
$Ae^{ix}\overline{Be^{ix}}$ gives
$$
 |A||B|\sin(a-b)=
 L\big(\operatorname{Im}(Ae^{ix})+p\operatorname{Im}(Be^{ix})\big)
 =-L\,\partial_{y_i} f>0 .
$$
The last inequality is [W, Lemma 2.13] at the ordinary first
zero, differentiating with the bond fixed. Thus the phases may
be chosen so that $0<a-b<\pi$. Use the connected open interval
containing the current point on which
$$
 0<x<\pi/2,\quad K(x)>0,\quad \cos(b+x)>0,\quad
 0<p(x)=\frac{K(x)}{|B|\cos(b+x)}<1 .
$$
Along it $f=0$ and
$$
 g(x)=\operatorname{Re}(A'e^{ix})+
       K(x)\big(c-d\tan(b+x)\big).
$$
A differentiation gives
$$
 g''(x)+g(x)=
 -2d\,\frac{|A|\sin(a-b)}{\cos^3(b+x)}\ \ge 0.
$$
Indeed $K''+K=0$ and
$K'+K\tan(b+x)=|A|\sin(a-b)/\cos(b+x)$.
Consequently $g(x)/\cos(x-\pi/4)$ is convex as a function of
$\tan(x-\pi/4)$, its second derivative in that variable being
$\cos^3(x-\pi/4)(g''+g)$. Move to one end of the interval
in a direction where this convex function is nondecreasing,
using the sign of its derivative. This keeps $g$ bounded below
by a strictly positive constant, since $\cos(x-\pi/4)\ge1/\sqrt2$.
The denominator of $p(x)$ cannot tend to zero, because $0\le p\le1$
would force $K$ to vanish there too and $\sin(a-b)\ne0$.
Therefore at the endpoint $p=0$, $p=1$, $x=0$, or $x=\pi/2$.

## 4. The endpoints

In every case the first-zero facts of Section 1 apply, including
to the limit. If the bond is deleted without disconnecting the
graph, or contracted, this is a counterexample with fewer edges.
If a deletion disconnects the graph into two components, the
ordinary and inserted functions factor over them. If each component
receives an even insertion, consider a component attaining the
ordinary first zero at one. Its inserted function has no positive
zero up to one, again contradicting minimality. If each receives
an odd insertion, any component with identically zero direction
has identically zero inserted function. Otherwise each odd
inserted function has expansion $i c t+O(t^3)$ with $c>0$, by
positivity of every even correlation in that connected component.
Their product is negative for small positive $t$. Both alternatives
are impossible since the limiting inserted product is strictly
positive at one and has no zero on $(0,1)$.

If $0<p<1$ remains and $x=0$, the number of positive angles has
strictly decreased from the original choice, contradicting minimality.
At $x=\pi/2$ either another positive angle remains, contradicting
$t_G(y)=1$, or there is a single positive coordinate, which cannot
give a counterexample. This exhausts the endpoints and proves
the theorem. $\square$

## 5. Consequence for double-cover pinning

In Section 2 of [the corner argument](insertions.md), apply this
theorem to $\widehat X$ directly. It needs no planarity or restriction
on the number of attachment vertices. Thus [W, Conjecture 12.1]
holds at every lift of every base vertex whenever each block that
contains a negative cycle is itself a cycle. Untwisted blocks can
be arbitrary. Equality occurs exactly when deletion of the base
vertex makes the cover trivial. The proof is unchanged from
Section 3 there.
