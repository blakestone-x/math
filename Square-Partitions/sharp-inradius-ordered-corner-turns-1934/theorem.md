# Sharp inradius from the ordered corner turns of a Jordan curve

A list of individually bounded left turns gives a finite optimization problem. **Two or three consecutive blocks suffice**, even without convexity. Their order matters. Below we give the sharp infimum, including an attainment test. A [linear-size scan](scan.md) and [free-order corollary](partition.md) are separate from the geometric proof.

## 1. Statement and formula

Let $\beta_1,\ldots,\beta_n$ be a cyclically ordered list of angles in $(0,\pi)$, and put $S=\sum_i\beta_i$. Take a closed Jordan domain in the plane, oriented with interior on the left. Its boundary consists of positive-length regular $C^2$ sides, $C^2$ up to their endpoints, with a corner at each junction in the prescribed order. A corner has a **positive exterior turn**, either exactly $\beta_i$ for each $i$ or in $(0,\beta_i]$ for each $i$. Signed curvature along every open side is at most $\kappa>0$. There is no lower curvature bound. Write $r$ for the inradius, the maximum radius of an enclosed disk.

For $n=0$ use a smooth regular $C^2$ Jordan curve; for $n=1$ allow the one side to return to its initial corner, with distinct one-sided tangent directions there. Zero entries, if desired, are merely smooth marks and are deleted before applying the result. No curvature discontinuity is implicit at such a mark.

**Theorem.** The infimum of $\kappa r$ and the answer as to its attainment are the same for the exact and capped versions.

* For $n\le1$ the infimum is one, attained.
* For $S\ge2\pi$ the infimum is zero, not attained.
* Suppose $n\ge2$ and $S<2\pi$. Partition the cyclic list into either two or three nonempty **contiguous** blocks. Here $A,B,C$ denote sums of the specified $\beta_i$ in the respective blocks. Use these scores:

  1. Every pair of blocks scores
     $$
                     u(A,B)=\sin\big(\min(A,B)/2\big).
     $$
  2. For three blocks require $A,B,C<\pi$. Set $a=\sin(A/2)$, $b=\sin(B/2)$, $c=\sin(C/2)$. Use the triple only if
     $$
                      2\max(a^2,b^2,c^2)<a^2+b^2+c^2.
     $$
     Its score is the circumradius of the acute triangle with sides $2a,2b,2c$:
     $$
       u(A,B,C)=\frac{2abc}
       {\sqrt{(a+b+c)(-a+b+c)(a-b+c)(a+b-c)}} .
     $$

  Let $u_*$ be the largest score. Then
  $$
                   \boxed{\inf \kappa r=1-u_*}.
  $$
  It is attained if and only if at least one maximizing partition satisfies one of the following tests:

  * a pair for which **every** block of minimum sum is a singleton;
  * a triple of singletons.

For $S<2\pi$ even the exact-turn infimum and all positive attainment assertions are realized or approached by **convex** domains. When $S>2\pi$ the exact construction instead uses negative curvature. The statements concern each fixed list; no uniform lower bound for side lengths across approximations is imposed.

## 2. Contact input

Dilate by $\kappa$, so the curvature upper bound is one and $r$ below denotes the normalized inradius. Only $r<1$ needs a lower-bound argument. In these units put $u=1-r\in(0,1)$. We use the local conclusions of [1929, §§2–3](https://github.com/blakestone-x/math/blob/a6df3897746eb42c7a52aa10b443781b7dafc58e/Square-Partitions/sharp-inradius-bounded-corner-turns-1929/theorem.md), **not** its equal-cap optimization.

1. A largest disk touches only interior points of sides, at most once on any open side. These conclusions use $r<1$ and corner turns in $(0,\pi)$, not a common cap bounded by $2\pi/n$. The same-side argument of §2 works on any compact smooth subarc between two contacts: no alternation of chords for distinct multiply tangent disks, then bisection using another contact of the maximal tangent disk at the midpoint, would give coalescing contact pairs on the subarc. The limiting quotient in (2) of that proof would exceed the curvature upper bound. Thus this also excludes two contacts on a single smooth portion for $n=0,1$.
2. On a positive boundary arc between two contacts let $H\in(0,\pi)$ be the **actual sum of corner turns only**, not including smooth turning. If $\sin(H/2)<u$, the shorter angular distance $d$ between the two contact normals satisfies
   $$
                d\le F_u(H):=2\arcsin(\sin(H/2)/u)<\pi .
   $$
   If the arc has at least two corners, one may allow $\sin(H/2)=u$ as well, and $d<F_u(H)$ throughout this multiple-corner case. This is an application of the oriented contact lemma to the largest disk; no assumption about the order of its normals is needed.

On $0\le x\le \alpha_u:=2\arcsin u$ the function $F_u$ is increasing and strictly convex, with $F_u(0)=0$, $F_u(\alpha_u)=\pi$; in the interior its derivative is $\cos(x/2)/\sqrt{u^2-\sin^2(x/2)}$, strictly increasing for $x>0$. In particular $F_u(x)+F_u(y)<F_u(x+y)$ for positive $x,y$ with $x+y\le\alpha_u$.

The origin lies in the convex hull of the outward contact normals: if they were in an open semicircle, a small translation of the disk center away from them would strictly increase its distance from the boundary, by uniform slack outside neighborhoods of the contacts. This first implies $r\ge1$ for $n\le1$, since otherwise there is at most one contact. In the remaining case select a minimal set of normals whose convex hull contains zero. By planar Carathéodory, or eliminating weights along any affine dependence, these are two antipodal normals or three with the origin strictly inside their triangle. Take the selected contacts in **boundary** order. They cut the corner list into nonempty blocks by the first contact fact. For two contacts both shorter angular distances are $\pi$; for three they are each below $\pi$ and sum to $2\pi$, since all three unordered pairs occur and the cyclic normal gaps are each less than $\pi$. Additional unselected contacts do not affect the contact inequality.

## 3. Lower bound and necessity for equality

Assume $S<2\pi,\ n\ge2$.

**Two contacts.** Let the smaller block sum be $A\le B$, so $A<\pi$. If $u>\sin(A/2)$, the actual sum $H\le A$ forces the normal gap to be below $\pi$, a contradiction. If $u=\sin(A/2)$ then each block of minimum sum must have actual sum equal to its cap sum and consist of just one corner, by the strict part of the contact lemma.

**Three contacts, large block.** If $A\ge\pi$, then $T=B+C<\pi$. If $u\ge\sin(T/2)$, the two smaller blocks have combined normal distance at most $F_u(B)+F_u(C)<F_u(T)\le\pi$. Their combined distance must exceed $\pi$, so in this case $u$ is strictly below the score of the pair $A,T$.

**Three contacts, failed acute test.** Assume all block sums below $\pi$, ordered so $a\ge b\ge c$. If $a^2\ge b^2+c^2$, put $v=\sqrt{b^2+c^2}$. The identity
$$
 b^2+c^2=1-\cos((B+C)/2)\cos((B-C)/2)<1
$$
gives $B+C<\pi$. Then $\sin^2((B+C)/2)=v^2+2bc\cos((B+C)/2)>v^2$, so the pair $A,B+C$ scores at least $v$. But $u\ge v$ would force the two smaller normal distances to sum to at most $2\arcsin(b/v)+2\arcsin(c/v)=\pi$, again impossible. This includes the right-angle boundary.

**Three contacts, acute test passed.** There is a unique $v\in(a,1)$ solving
$$
                     F_v(A)+F_v(B)+F_v(C)=2\pi.                       \tag{1}
$$
At $a$ the sum is strictly greater than $2\pi$ by $b^2+c^2>a^2$; at one it is $S<2\pi$, and between those arguments it decreases strictly. The acute test ensures the triangle inequalities and acute angles for sides $2a,2b,2c$. By the sine law and Heron's formula its circumradius is precisely $v$ as given above: all three angles are principal inverse sines. In particular every eligible score is below one. For $u\ge v$ the contact inequalities apply strictly below their domain endpoints, so the three normal distances sum to at most the left side of (1) with $u$ in place of $v$. Hence $u\le v$, with equality possible only when every actual block sum equals the specified one and all blocks are singletons.

This proves $u\le u_*$ and the necessity of the two attainment tests. The [construction proof](construction.md) supplies the converse, including the cases of zero or one corner and of total turn at least $2\pi$.

## 4. Relation to prior claims

The smooth in-disk problem has a one-sided curvature literature; see [Aamand, Abrahamsen and Thorup](https://arxiv.org/abs/1909.00852). The [Solynin–Zalgaller paper](https://doi.org/10.1112/blms/bdq028) studies curvilinear polygons and a containment theorem; [Solynin's description, p. 64](https://matematicas.uam.es/~dragan.vukotic/respub/seminar_2023_03_06_slides-A_Solynin.pdf#page=64) concerns comparison with a circular polygon. We use neither as an ordered-corner optimization theorem. The specific mathematical input is the contact argument in 1929. An ordered positive list is not in general handled sharply by replacing it by its largest entry. No historical priority claim is made.
