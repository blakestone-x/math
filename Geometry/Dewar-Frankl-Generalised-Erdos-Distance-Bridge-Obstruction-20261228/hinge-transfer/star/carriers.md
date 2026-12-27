# Pinned distances on a union of lines and circles

**27 December 2026 · Proposed proof for review.** This argument uses a published Elekes–Szabó incidence theorem. The pin count does not require arithmetic structure, the box reductions, or any recent candidate solution of a planar distance problem.

Let $P$ be a set of $n\ge2$ distinct planar points covered by $t\ge1$ lines and circles in any combination. All circles have positive radius. Directions, centers, radii, spacing and populations can vary freely. Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$. We obtain
$$
 \boxed{\displaystyle
 \sum_{x\in P} D_x(P)\gg
 \frac{n^2}{1+t^{9/7}n^{-2/7}}.}                                    \tag{1}
$$
In fact at least $c n$ points each have at least $c n/(1+t^{9/7}n^{-2/7})$ radii, for an absolute $c>0$. A positive-density subset covered in this way suffices with constants depending on the density. Special cases include

* linearly many radii at linearly many pins when $t=O(n^{2/9})$,
* the strong order $n/\sqrt{\log(2n)}$ at linearly many pins when $t=O(n^{2/9}(\log(2n))^{7/18})$.

This is a sufficient covering hypothesis. It does not include the general square grid using the indicated values of $t$.

## 1. Counting equal radii on three curves

We use [Solymosi and Zahl, *Improved Elekes–Szabó type estimates using proximity*, Theorem 1.4](https://arxiv.org/pdf/2211.13294#page=2) ([published version](https://doi.org/10.1016/j.jcta.2023.105813)). For a bounded-degree irreducible polynomial over $\mathbb C$ in three variables and real sets of sizes at most $m$, the number of zeros in the product is $O(m^{12/7})$ unless the polynomial omits a variable or its surface has local additive structure. Use the coordinatewise analytic formulation of the latter as in [Raz, Sharir and de Zeeuw, Theorem 1.1(ii)](https://arxiv.org/pdf/1504.05012#page=2). Namely, locally around a generic point of the surface the relation becomes
$$
                         f(u)+g(v)+h(w)=0                              \tag{2}
$$
under separate analytic changes of coordinates having analytic local inverses. The incidence constant depends only on degree. One can pad smaller sets to equal size.

Consider the relation
$$
             |x-y|^2=|x-z|^2,\qquad x\in A,\quad y\in B,\quad z\in C.  \tag{3}
$$
Here $A$ is the pin curve and $B,C$ are the target curves. We claim the $O(m^{12/7})$ bound for finite subsets on the three curves of sizes at most $m$ in either of the following situations.

1. All three curves are circles and $B\ne C$.
2. All three are lines, $A$ is perpendicular to neither $B$ nor $C$, and $C$ is neither $B$ nor its reflection in $A$.

Use affine parameters on lines. On a circle take a rational parametrization by a real coordinate, with the omitted point chosen outside its finite set. For example use a rotation of $((1-s^2)/(1+s^2),2s/(1+s^2))$ followed by scaling and translation. Over $\mathbb C$ we extend squared norm by $X^2+Y^2$, without complex conjugation. Clearing denominators gives bounded degree. Discard factors supported on the poles of the parametrizations.

There are no remaining factors omitting a variable. Indeed, a factor omitting the pin parameter would give a curve of pairs $y,z$ for which (3) holds identically on $A$. For $y=z$ there are only finitely many pairs since the two targets are distinct. Otherwise the identity requires $A$ to be the bisector, which is impossible on a circle. For line targets this would require infinitely many common points of $C$ with the reflection of $B$ in $A$. Likewise for (3) to hold identically as $z$ varies, $C$ must be a circle centered at $x$, and $y$ must be in $B\cap C$, giving only finitely many pairs. The same applies with the targets exchanged. These arguments hold after complexification as well. In the line case the squared norm on the target line has nonzero quadratic coefficient.

To rule out (2) for **any** factor, fix two generic pins $x,x'$ on $A$ and project the simultaneous relations
$$
              |x-y|^2=|x-z|^2,\qquad |x'-y|^2=|x'-z'|^2                \tag{4}
$$
onto the $z,z'$ coordinates. We show that the resulting algebraic curve is irreducible and that only boundedly many generic pin pairs yield the same curve. This suffices. In fact a local branch (2) would give an open arc of
$$
                       h(w')-h(w)=f(u)-f(u')
$$
for each pair $u,u'$ of nearby pin parameters. The same nonempty arc, after shrinking the neighborhoods, would occur for infinitely many generic pairs with the difference $f(u)-f(u')$ fixed. To see this choose one generic pair inside the neighborhoods, then vary $u$ slightly and solve for $u'$ using the analytic inverse. All conditions defining the generic set persist after shrinking. The variable $v$ is recovered by solving the first relation in (2). Two irreducible algebraic curves sharing this arc must coincide, a contradiction. We may make invertible rational changes of the target parameters for this test on open sets. The incidence theorem itself is applied in the real parameters.

## 2. Three lines

Put $u,v,w$ for signed unit-speed parameters of $x,y,z$ respectively. Let $P(u),Q(u)$ be the orthogonal projections of $x$ in the signed coordinates of $B,C$, respectively. These are nonconstant affine functions by the direction assumption. Then (3) becomes
$$
                 (w-Q(u))^2=(v-P(u))^2-H(u)
$$
where $H$ is the difference between the squared distances of $x$ to $C$ and to $B$. It is not identically zero. Otherwise one of the signed distance functions equals the other up to sign identically on $A$. Their unit normals then have the same component along $A$ after adjusting sign, so are either identical or reflections across the direction of $A$. Equality of signed distance at a point on $A$ would force the excluded coincidence or reflection of the lines.

Write $P,Q,H$ and $P',Q',H'$ for the values at $u,u'$. Take $u\ne u'$ with $HH'\ne0$. The two quadratic polynomials $(v-P)^2-H$ and $(v-P')^2-H'$ are squarefree with different pairs of roots since $P\ne P'$. Their square classes are nontrivial and distinct in $\mathbb C(v)$. Adjoining their square roots gives a field of degree four over $\mathbb C(v)$. The coordinate ring of (4) is a free module of rank four over $\mathbb C[v]$, by the two separate monic equations in $w,w'$. It embeds into that field by extension of scalars, so is a domain.

Subtract the equations to recover $v$ as
$$
 2(P'-P)v=(w-Q)^2-(w'-Q')^2+P'^2-P^2+H-H'.
$$
Thus the projected curve is defined by substituting this expression for $v$ into the first equation and multiplying by $4(P'-P)^2$. The elimination is reversible, giving an irreducible polynomial with leading term $(w^2-w'^2)^2$ after choosing the sign. Its $w^3$ and $w'^3$ coefficients are $-4Q$ and $-4Q'$. These recover the pins, proving the required finite multiplicity.

## 3. Three circles

Let $b,c$ be the centers of $B,C$ with radii $r,s$. Use complex coordinates $(X+iY,X-iY)$ so that squared norm is the product. A unit vector has coordinates $(q,q^{-1})$ for $q\in\mathbb C^\times$. Put $q$ for the direction of $y-b$ and $w$ for that of $z-c$ after normalization. For a generic complexified pin $x$ on $A$ write
$$
 x-b=\rho(\xi,\xi^{-1}),\qquad x-c=\sigma(\zeta,\zeta^{-1}).
$$
We can choose either square root of each nonzero squared norm. These norms are not identically zero on $A$. Define
$$
 c_\xi(q)=\tfrac12(q/\xi+\xi/q),\qquad
 a=\frac{\rho^2+r^2-\sigma^2-s^2}{2r\rho},\qquad
 d=\frac{s\sigma}{r\rho},\qquad L(w)=a+d\,c_\zeta(w).
$$
Then (3) says $c_\xi(q)=L(w)$. We have $d\ne0$ and generically $a\ne0$. When $b=c$ the numerator of $a$ is the nonzero constant $r^2-s^2$, and otherwise its zero set is a line.

As a quadratic in $w$ after multiplying by $w$, the equation has discriminant with the same square class in $\mathbb C(q)$ as
$$
                         (c_\xi(q)-a)^2-d^2.
$$
The zeros of odd order are the simple roots of $c_\xi(q)=a\pm d$. Each of the two distinct right sides gives two simple roots unless it is $1$ or $-1$, when it gives a double root. Both exceptions cannot hold together since $a\ne0$. Thus the nonempty set of odd zeros has size two or four, and is invariant under $q\mapsto\xi^2/q$. There are no odd poles at zero or infinity.

For a second generic pin the two odd-zero sets differ. Indeed if they agree, then $\xi'^2$ is the product of two members of the first set, leaving finitely many possible directions of $x'-b$. Each line through $b$ meets $A$ in at most two points. This also explains the genericity used in §1. Away from double roots the roots vary locally continuously, and an identically doubled root can simply be omitted. Exclude also $\xi'^2=\xi^2$ and $\xi'^2=-\xi^2$, which again remove only finitely many choices for a fixed first pin.

The two nontrivial discriminant classes are now distinct. As in §2 the two monic quadratics give a domain, this time free of rank four over $\mathbb C[q,q^{-1}]$. The constant terms of the monic quadratics are nonzero constants, so the target coordinates are units. Set
$$
 \kappa=\tfrac12(\xi/\xi'+\xi'/\xi).
$$
The two equations in (4) recover $q,q^{-1}$ by an invertible linear system from $L(w),L'(w')$. Requiring their product to be one gives exactly
$$
              L(w)^2-2\kappa L(w)L'(w')+L'(w')^2=1-\kappa^2.
$$
The projection is again reversible, so this is an irreducible Laurent polynomial in $w,w'$ up to a unit. Its support reaches both $-2$ and $2$ in each variable. Thus if two pin pairs give the same curve, their equations differ only by a scalar, since a Laurent monomial shift would change at least one extremal exponent. The ratio of coefficients of $w^{-2}$ and $w^2$ equals $\zeta^4$, and likewise the second coordinate gives $\zeta'^4$. The directions of the two pins from $c$ therefore each have only boundedly many possibilities. Each direction line intersects the pin circle in at most two points. This proves finite multiplicity and finishes the proof of the three-curve estimate.


## 4. Summing over the cover

Assign each point to one covering curve. Keep the more populous type, line or circle. In the line case group the directions into pairs of perpendicular directions, allowing one side to be absent. In each pair keep the more populous side. Thus at least $n/4$ points remain and no two retained directions are perpendicular. Call the retained set $S$, with $N=|S|$, and discard all empty curves and duplicates. Let $t_0\le \min(t,N)$ denote the number of curves still used.

Use **all** $N$ retained points as pins. For each pin $x$ ignore only the targets assigned to a circle centered at $x$. This costs at most $N$ ordered pairs in total since every target has just one assigned circle. Delete loops as well. Let $d_x(u)$ count the remaining targets at distance $u>0$ from $x$. Thus $\sum_{x,u}d_x(u)\ge N^2-2N$.

For a fixed pin, targets on a single assigned curve give at most two occurrences of each positive distance. This handles comparisons between targets on the same curve at cost $O(N^2)$ over all pins. For a pin on a line $A$ and targets on two distinct lines reflected into each other across $A$, each choice of first target permits at most two second targets, since the reflected line is unique. This also costs $O(N^2)$. All other comparisons meet the hypotheses of §1.

Divide the assigned points on each curve into groups of at most $m=\lceil N/t_0\rceil$. There are at most $2t_0$ groups. Apply the three-curve bound to each ordered triple of groups in the remaining cases. This gives
$$
 \sum_{x,u}d_x(u)^2
     \ll N^2+t_0^3m^{12/7}
     \ll N^2+t_0^{9/7}N^{12/7}.                                     \tag{5}
$$
Cauchy–Schwarz gives (1), with small $N$ covered by changing the constant. For the positive fraction statement, all but $O(1)$ pins retain at least $N/2$ targets since at most $2N$ ordered pairs were lost. By (5), at least half the pins have $\sum_u d_x(u)^2\ll N+t_0^{9/7}N^{5/7}$. Apply Cauchy–Schwarz separately at each of their surviving pins.

For $t=o(n^{2/9})$, there is also a near-linear explicit estimate before passing from $S$ back to $P$. The nonexceptional comparisons cost $o(N^2)$, hence $o(N)$ at all but $o(N)$ pins. Delete at most that many targets there, hitting every such equal-radius pair. Each surviving radius then involves at most one assigned circle, or at most two lines reflected across the assigned pin line. All but $o(N)$ pins in $S$ see at least $N/2-o(N)$ positive radii in the circle case and $N/4-o(N)$ in the line case.

## 5. Graph implication

Let $G$ be any fixed connected simple graph on $v$ vertices with $k$ bridges. Put $M=1+t^{9/7}n^{-2/7}$. The preceding argument is hereditary on every fixed positive fraction of $P$ with changed constants. Thus for every fixed tree on $v$ vertices one gets $\gg_G (n/M)^{v-1}$ labeled injective records by the nested choices below, without further geometric input. Assuming the repository's dense drawing theorem for bridgeless components, the general result is
$$
                  |\mathcal D_G(P)|\gg_G n^{v-1}/M^k.                \tag{6}
$$
For $M=O(\sqrt{\log(2n)})$ this attains the conjectured universal lower bound. For $M=O(1)$ it gives the full power of $n$ without any logarithmic loss.

To see the iteration take $M\le n/C_G$ first, with $C_G$ sufficiently large in terms of the finitely many losses below. Starting at $P_0=P$, successively keep a fixed positive fraction $P_i$ of $P_{i-1}$ for $i\le 2k+1$ such that every kept point sees $\gg_G n/M$ positive radii into $P_{i-1}$. Also keep only points at which each of the finitely many possible rooted bridgeless components on $h$ vertices has $\gg_G n^{h-1}$ records with free vertices in $P_{i-1}$ even avoiding $O_G(1)$ forbidden positions. The additional property follows by choosing a sufficiently small fixed loss in the dense drawing theorem and discarding exceptional pins by averaging. The deletion of drawings hitting forbidden positions costs only $O_G(n^{h-2})$ assignments for $h\ge2$. Singleton components require no extra input.

Root the tree of components anywhere. Draw its root component from a prescribed point of $P_{2k+1}$, choosing a witness for each record with free vertices in $P_{2k}$. At a bridge leaving the part already drawn inside $P_i$, choose a new length into $P_{i-1}$ avoiding all used points, fix the endpoint and draw its component rooted there with free vertices in $P_{i-2}$. Two levels per bridge suffice. The new lengths give $\gg_G n/M$ choices at each step, and independent record coordinates allow multiplication of all counts. This proves (6). If $M>n/C_G$, the power $(n/M)^k$ is bounded. The same argument without pin requirements allows any one fresh bridge endpoint in $P_{i-1}$ and gives the required $\gg_G n^{v-1-k}$ records. As usual (6) concerns sufficiently large $n$ for the fixed graph.

