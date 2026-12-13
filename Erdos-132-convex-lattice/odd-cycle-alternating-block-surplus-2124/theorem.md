# Alternating blocks and surviving end contacts on odd diameter cycles

Let the whole diameter graph of $n$ planar sites be a simple
odd cycle of length $h\ge7$ and isolated vertices. There are
no attached edges. Scale the largest three distinct distances
to $D>1>d$ and suppose **both** $\mu(1)>n$ and $\mu(d)>n$,
with multiplicities on unordered pairs. We give necessary
conditions for the **unequal** angular alternative
$\lambda>\tau$ in
[2107 §4](../irregular-odd-diameter-cycle-contact-ledger-2107/theorem.md).
This is neither an exclusion of that alternative nor a statement
about $\lambda=\tau$.

## 1. Statement and prior inputs

Use the cyclic diameter traversal $T_i$, the angles
$\theta_i=\angle T_{i-1}T_iT_{i+1}$, and the legs
$\ell_i=|T_{i-1}T_{i+2}|$. Write $p=D^2-1$, $\delta=1-d^2$.
Thus
$$
 F(v,w)=8D^2\sin(v/2)\sin(w/2)\cos((v+w)/2),\qquad
 F(\theta_i,\theta_{i+1})=D^2-\ell_i^2\ge p.
$$
The angles are in $(0,\pi/3)$ and sum to $\pi$, and $F$ is
strictly increasing in each argument. Let $k$ count missing
joins $\ell_i<1$, and $e$ count short joins $\ell_i<d$.
Missing joins not short have $\ell_i=d$.

The arc $C_i$ centered at $T_i$ in the common unit-disk
intersection has endpoints $X_{i-1},X_{i+1}$. As in 2107, the
net value $v_i$ is the number of $d$-contacts from selected
sites on this closed arc to $T_{i-2},T_{i+2}$ minus the number
of selected sites in its relative interior (singles). These
contacts are counted without duplication, at most one per
flank, and $v_i\le2$. Put
$$
 \mathcal R=\{i:v_i=2\},\qquad r=|\mathcal R|,\qquad
 L=\sum_i(1-v_i)_+.
$$
By 2107 §§1–4,
$$
 r-L\ge e+2,\qquad
 (\theta_{i-1},\theta_i,\theta_{i+1})=(\lambda,\tau,\lambda)
 \quad(i\in\mathcal R),\qquad
 F(\lambda,\tau)=p,\quad d=\Phi(\lambda,\lambda).             \tag{1}
$$
In particular $r\ge2$. Here $\Phi$ is the increasing function of
both angles in 2107 (4). At a unit join on one side of an arc,
the corresponding flank distance at the opposite endpoint is
$\Phi(\text{other neighbor angle},\text{same neighbor angle})$.
At a missing join that flank distance is strictly below $d$.
The same-side endpoint has distance one, with strict monotonicity
along the arc. These are the slot and endpoint facts of 2107 and
[2096 §2](../simple-odd-diameter-cycle-joint-bound-2096/theorem.md).

Assume from now on that $\lambda>\tau$. Cut the cyclic angle
word at all missing joins, retaining the edges corresponding to
unit joins. Call a resulting component **critical** when it
contains a member of $\mathcal R$. Its word alternates
$\lambda,\tau$ by strict monotonicity. Call a critical block
**surplus** if
$$
      |\mathcal R\cap\text{block}|-\sum_{i\in\text{block}}(1-v_i)_+>0 .
$$

**Theorem.**

1. Every interior $\lambda$ of a critical block has $v_i\le0$.
   A surplus block has net surplus exactly one. Its word is
   $\lambda,\tau,\ldots,\tau,\lambda$, of length at least three.
   Every $\tau$ has $v_i=2$, each interior $\lambda$ has $v_i=0$,
   and both boundary angles have $v_i=1$.
2. If $B$ counts the surplus blocks and $L_0$ sums $(1-v_i)_+$
   on all blocks **without** a member of $\mathcal R$, then
   $$
                           B\ge e+2+L_0 .                     \tag{2}
   $$
   In particular there are at least two disjoint surplus blocks,
   $k\ge4$ and $h\ge9$.
3. At least four distinct ends of surplus blocks have a missing
   exterior join of length $d$. All such joins see the same
   exterior angle $\gamma>\tau$, specified by
   $F(\lambda,\gamma)=p+\delta$. If $\gamma=\lambda$, then
   $2\lambda+\tau\le\pi/2$. If $\gamma\ne\lambda$, at least
   four such ends additionally have $v\ge1$ on the exterior
   $\gamma$ arc and the next join in that direction is not
   short. In this latter case
   $$
      2\lambda+\tau+\gamma\le\pi/2,
   $$
   and the next angle after $\gamma$ is either $\lambda$ or
   the unique $\zeta<\lambda$ with $F(\gamma,\zeta)=p$.
   In either alternative the positive exterior $\gamma$ arc
   must have a single paying both flanks.

## 2. No interior high contribution

There is at least one missing join: otherwise all angles
alternate on an odd cycle and hence are equal. Thus the
components are paths, possibly singletons. Even if there
were just one cut, the resulting path on all $h$ vertices
would have two distinct ends. A critical path contains a
triple from (1), so has at least three vertices. Any endpoint
of such a path with angle $\tau$ has a $\lambda$ inside
neighbor, and the outside neighbor has angle $>\lambda$ by
the missing join. The flank of the unit join then has
opposite endpoint distance $>\Phi(\lambda,\lambda)=d$,
excluding that endpoint and all singles by monotonicity and
the absence of distances in $(d,1)$. The other opposite
endpoint is below $d$, so $v=0$ at this end.

Suppose an interior $\lambda$ has $v_i>0$. Its opposite
endpoint distances are $\Phi(\tau,\tau)<d$; its only possible
positive contribution is one single paying both flanks.
We apply the local midpoint comparisons of
[2117 §§2–3](../three-subunit-legs-odd-diameter-cycle-rarity-2117/theorem.md).
We specify why they apply without a three-join assumption.

Write $x=\lambda/2,\ y=\tau/2,\ z=2D\sin x,\ b=2D\sin y$.
Then $p=2bz\cos(x+y)$ and
$y<\eta<x$ for the fixed angle $F(2\eta,2\eta)=p$.
At the interior site the two identical flank tests
$J_y(\varphi)=J_y(\lambda-\varphi)=\delta$ of 2117 (6)
force $\varphi=x$ and thus
$$
          \delta=2b\sin(x+y)-b^2,\qquad
          \delta/p<1/(2D\cos(x+y)).                          \tag{3}
$$
At a $\lambda$ end of **any** critical path the inside angle
is $\tau$, and the exterior angle $2s$ is strictly larger
than $\tau$, by (1) and the missing join. Thus $s>y$;
we do **not** assume $s>\eta$. The unit flank can be paid only
at the midpoint $\varphi=x$ measured from the inside mate ray,
by the same strictly increasing test. Its opposite endpoint
is not there: the displacement from the outside mate ray is
$\arcsin(D\sin s)-s<\sigma/\sqrt3<x$ by 2117 §3, where
$\sigma=D-1$. A single cannot pay both flanks since
$$
   J_s(x)-J_y(x)
     =4D\sin(s-y)[\sin(s+y+x)-D\sin(s+y)]>0.
$$
Indeed the proof of 2117 (10) uses $s>y$ for the prefactor
and for the bracket only $s\le\arcsin(1/(2D))$,
$y<\eta<x$, and $D<5/4$. These hold by
[2095 §1](../simple-odd-diameter-cycle-structure-2095/theorem.md)
and (1): the angular spacing $2D\sin s$ is a polygon side,
less than one. Equivalently the bracket after division by
$\sin(s+y)$ is bounded below by its value at
$x=y=\eta$, $s=\arcsin(1/(2D))$, independent of which block
contains $2s$. The missing flank has opposite endpoint
distance below $d$, so this end has $v\le0$.

Accordingly the two different ends of any one critical path
each contribute at least one to $L$, even if their exterior
neighbor coincides. Hence $r\ge4$ by (1). Count the $r$
centers and their immediate neighbors, taking just the two
incident edges per center. These $2r$ distinct edges join
$\tau$ centers to $\lambda$ neighbors, all in the unit-join
paths. The resulting graph is a forest, so it has at least
$2r+1$ vertices, of which at least $r+1$ are $\lambda$
neighbors. Thus $h\ge9$ and
$$
               5\lambda+4\tau\le(r+1)\lambda+r\tau\le\pi .
$$
Now the last comparison in 2117 §3 contradicts (3).
Specifically its inputs are the non-strict bound
$5\lambda+4\tau\le\pi$, $\lambda>\tau$, the two identities
in (1) for $F,\Phi$, and the scale bound
$D\le(2\cos(\pi/h)-1)^{-1}$ of 2095 §1.
They give $D<1.14$, $x+y<\pi/9$, and, in 2117 (8),
$2\cos(x+\psi)-w>1.125>1/\cos(x+y)$ and $H+A\le2D$.
No equality exclusion on the angle sum is needed.
This proves the first assertion.

## 3. Surplus paths

For a critical path let $t$ be its number of interior
$\tau$ angles. There are at most $t$ centers from $\mathcal R$.
Each interior $\lambda$ and each boundary $\tau$ costs at
least one in $L$ by §2. The resulting counts are
$$
\begin{array}{c|ccc}
 \text{ends}&\text{interior }\lambda&\text{boundary }\tau&
     \text{surplus upper bound}\\ \hline
 \lambda,\lambda&t-1&0&1\\
 \lambda,\tau\ \text{or reversed}&t&1&-1\\
 \tau,\tau&t+1&2&-3
\end{array}
$$
These counts follow by alternating entries, including $t=1$.
To attain positive surplus all the bounds in the first row
must be tight: every $\tau$ has value two, every interior
$\lambda$ zero and both end values one (a boundary cannot
have value two because one incident join is missing).
Summing over disjoint paths proves $r-L\le B-L_0$, giving (2).

By [2112](../odd-diameter-cycle-missing-join-parity-2112/theorem.md)
the cases $k=1,2$ are impossible: if so at least one unit leg
exists within the active polygon, whose own second distance is
then one. The case $k=3$ contradicts 2117. Therefore $k\ge4$.
Each surplus path uses at least three vertices, and there are
$k$ nonempty paths, so $h\ge k+2B\ge8$, hence $h\ge9$ by parity.

## 4. The exterior test

There are $2B$ distinct end vertices of surplus paths. A short
join accounts for at most two incidences, so at least
$2B-2e\ge4$ ends see length $d$ across their missing join.
The angle across such a join is the same $\gamma>\tau$
by (1) and strict monotonicity of $F$. Two surplus blocks
already contain at least four $\lambda$ angles and two
$\tau$ angles, giving $2\lambda+\tau\le\pi/2$.

Suppose $\gamma\ne\lambda$. Then no such $\gamma$ belongs to
a critical path since it differs from both alternating angles.
Discard a surplus end if:

* its exterior join is short;
* its exterior join is at $d$, but the following join in
  that direction, leaving $\gamma$, is short;
* its exterior join is at $d$, the next join is not short,
  and the $\gamma$ site has $v\le0$.

The first two rules together discard at most $2e$ ends:
assign each to the **near endpoint** of the short join in
its direction of inspection. The direct assignments use
$\lambda$ ends and are unique there. The second assignments
use $\gamma$ sites, which are distinct from those ends; at
any such site the edge other than the short join is the
incoming length-$d$ edge and determines the original end
uniquely. Thus each short join is charged at most once per
endpoint. For the third rule a $\gamma$ site can be seen
from at most two sides and contributes at least one to
$L_0$. The total remaining is at least $2B-2e-2L_0\ge4$.
These incidences use at least two distinct $\gamma$ sites
outside the surplus paths. Counting their angles as well
gives $2\lambda+\tau+\gamma\le\pi/2$.

At such a site the next join is either at $d$, forcing the
next angle to be $\lambda$, or unit, forcing an angle
$\zeta<\lambda$ by $F(\gamma,\lambda)=p+\delta$ and strict
increase. Neither case allows an endpoint payment on the
$\gamma$ arc: a missing join gives an opposite endpoint below
$d$, and the possible unit join gives
$\Phi(\lambda,\zeta)<d$. Thus the positive value requires
exactly one single paying both flanks. $\square$

The [diagnostic](verify.py) checks finite alternating words,
path charges and the incidence accounting including adjacent
short joins and shared exterior sites. The proof at arbitrary
size is analytic.
