# Angular alignment and the 205/224 convex-subset threshold

For $n$ distinct planar points $P$, let $D$ count distinct positive distances, $H$ the largest population on a positive-radius circle, and $\mathcal R$ the number of distances occurring on at least one and at most $n$ unordered pairs.

**Theorem.** Fix $C\ge1$ and $\epsilon>0$. Suppose $D\le Cn$ and at least
$$
                        n^{205/224+\epsilon}
$$
of the sites are in strictly convex position (vertices of their own convex hull). For all sufficiently large $n$ depending on $C,\epsilon$, with $\tau=\min\{\epsilon,1/2000\}$, one has
$$
                  H\ \ge\ n^{3/4+\tau}.
$$
Consequently, apart from a possible site at their common center, **all** the sites lie on $k_*=O_C(1)$ concentric circles. Moreover
$$
 D-\mathcal R=O_C(n^{2/3}),\qquad
 \mathcal R\ge (k_*+1)(n-1)/4-O_C(n^{2/3}).
$$
With just the convex-subset hypothesis, eventually $\mathcal R\ge n/2-2$.

Here $205/224=11/12-1/672$. The result is a sufficient exponent with a positive addition. It does not settle the endpoint, give an explicit onset, or solve the unrestricted Erdős–Pach problem.

**Approach and context (checked December 14, 2026).** Compare [Cinna Davis's inverse framework](https://github.com/1337isnot1337/solved-conjectures/blob/c548654fbeefcdf0e001074cb21c7148f48c0cec/results/fishburn-polygon-rigidity/proof.md), [1997](https://github.com/blakestone-x/math/blob/cb0d3140422ba07c92840e9cdeda25edd4663546/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md) at $11/12+\epsilon$, and [2466](https://github.com/blakestone-x/math/blob/cb0d3140422ba07c92840e9cdeda25edd4663546/Erdos-132-convex-lattice/convex-subset-inverse-threshold-2466/theorem.md) at $11/12-10^{-8}$. We reuse the consecutive-anchor and angular-energy ideas. Instead of extracting low-rank multiplicative groups, we align many actual angular subsets to one reference set, then use **all noncentral pins** in a single point–curve incidence problem. Distinct choices of target radii can duplicate a curve; the key estimate below controls the second moment of this multiplicity by an Elekes–Szabó problem in the pin radii. This comparison is not a historical priority claim.

## 1. Aligning angular subsets

Write
$$
 \alpha=205/224+\tau,\quad \beta=3/4+\tau,\quad
 M=\lceil n^\alpha\rceil,\quad U=n^\beta,\quad h_0=M^3/n^2.
$$
Suppose to the contrary that $H<U$. Constants below may depend on $C,\epsilon$ but are uniform in all radii and rotations. We work for sufficiently large $n$.

Take $M$ convex sites. By [2483, (1)](https://github.com/blakestone-x/math/blob/cb0d3140422ba07c92840e9cdeda25edd4663546/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md), all but at most $M/8$ are on $s=O_C(n^2/M^2)$ positive-radius circles about a common center $o$. Indeed take $\lceil 5000\cdot64\, C^2 n^2/M^2\rceil$ shells there; $100D^{8/9}=o(M)$. Take $o$ as origin. By [1997, §1](https://github.com/blakestone-x/math/blob/cb0d3140422ba07c92840e9cdeda25edd4663546/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md) the $M$ sites have an acute cap of length at least $M/4$: in suitable coordinates horizontal coordinates strictly increase and successive slopes strictly decrease within $(-1,1)$. Every subsequence is again a cap by averaging slopes. Retain $2m+1$ covered sites of this cap with $m=\lfloor M/20\rfloor$. The first $m+1$ are anchors and the remaining $m$ are pins for this section.

Among consecutive anchor edges discard those whose lines pass through $o$, leaving $e\ge m-2$ edges. They are supporting lines of the strictly convex anchor polygon; at most two pass through a point (at an exterior point use the two extreme visible rays). For a retained directed edge $(A_i,B_i)$ and cap pin $x$, take the pair of distance ranks from $x$ to $A_i,B_i$, using ranks $1,\ldots,D$. Let $E$ count ordered equal-profile pairs $(i,x),(j,y)$, including repetitions. Along the anchors the distances to each pin strictly decrease because all forward chord vectors of the cap have positive mutual dot product. Thus rank gaps are positive with sum at most $D$ per pin, including after deletion. The weight $(1-g/T)_+$ for rank gap $g$, $T=3D/e$, has total at least $2em/3$ over occurrences and total squared weight at most $D\int_0^T(1-w/T)^2\,dw=D^2/e$ over distinct profiles. Therefore
$$
             E\ge 4e^3m^2/(9D^2)\gg M^2h_0.                    \tag{1}
$$

For fixed retained $i,j$ and pin radii $r,t$, the two equalities of squared distances give $y=Kx+b$ with $K$ invertible, since each pair of anchor vectors has rank two. On $|x|=r$ the condition $|Kx+b|=t$ has at most four solutions unless an identity (a trigonometric polynomial of degree at most two). As in [2483, §2](https://github.com/blakestone-x/math/blob/cb0d3140422ba07c92840e9cdeda25edd4663546/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md), the identity implies $b=0$, $K=(t/r)R$ with $R$ orthogonal, and
$$
 |A_i|=(t/r)|A_j|,\qquad |A_i|^2-|A_j|^2=t^2-r^2.
$$
Thus $\{|A_i|,r\}=\{|A_j|,t\}$ as multisets, whether the radii agree or swap. Nonidentity charts contribute at most $4e^2s^2=O_C(n^4/M^2)=o(M^2h_0)$ since $7\alpha>6$.

Let $T_a$ be the set of directions of all retained cap sites on radius $a$, as angles modulo $2\pi$, and $N_a=|T_a|$. Here these are the $2m+1$ sites before edge deletion, so $\sum_a N_a=2m+1$, and each $N_a\le U$. Write
$$
 r_{ab}(\theta)=\#\{(\xi,\eta)\in T_a\times T_b:\xi-\eta=\theta\}.
$$
For the identity charts the angle differences at the first anchors and their pins agree up to sign by the cosine rule. The ordered radii are preserved or reversed. The first anchor determines its retained edge, so these comparisons cost at most $4\sum_{a,b,\theta}r_{ab}(\theta)^2$, by Cauchy–Schwarz and $r_{ba}(\theta)=r_{ab}(-\theta)$. Sums over angles are over finite supports. It follows that
$$
      \sum_{a,b} N_aN_b\max_\theta r_{ab}(\theta)
                       \gg M^2 h_0 .
$$
Some $a$ therefore satisfies $\sum_b N_b\max_\theta r_{ab}(\theta)\gg M h_0$. Fix this reference direction set $T=T_a$. Take $h=\lfloor c_0h_0\rfloor$ for a sufficiently small fixed $c_0>0$. The terms with maximum below $h$ cost at most $Mh$; each remaining term costs at most $U^2$. Thus for
$$
          k\gg M h_0/U^2
$$
distinct target radii $b$ we can choose $h$ actual sites each, with directions obtained by a fixed rotation $R_b$ of an $h$-element subset of $T$. The chosen subset may depend on $b$. Only the direction set is put in reference coordinates: the targets themselves are not moved. Below we reuse $a,b,c,d$ for arbitrary target radii in this selected family.

For later comparison put
$$
 \ell=3\alpha-2=167/224+3\tau,\quad
 \kappa=\alpha+\ell-2\beta=9/56+2\tau,\quad
 \gamma=2(1-\beta)/7.
$$
Thus $h\asymp n^\ell$, $k\gg n^\kappa$, and $\kappa>\gamma>0$.

## 2. One incidence problem on the reference directions

Take the $kh$ selected targets against every pin in $P\setminus\{o\}$, allowing a target to be its own pin. At most $D+1$ distance values occur including zero. The count of ordered equalities
$$
               |aR_a X-p|=|bR_b Y-q|                            \tag{2}
$$
is at least $(kh(n-1))^2/(D+1)\gg k^2h^2n$ by Cauchy–Schwarz. Here $X,Y$ denote the unit vectors in reference directions actually selected, and $p,q$ are noncentral pins.

Call (2) matched if $\{a,|p|\}=\{b,|q|\}$ as multisets. For $a=b$, the pin pairs have equal radii, hence at most $nU$ choices. Given the first target and the pins, the second target has at most two choices by circle intersection since $q\ne0$. This costs at most $2khnU$. For $a\ne b$, the pin radii must be $b,a$ in that order and the cost is at most $2k^2hU^2$. Both are $o(k^2h^2n)$ since $\kappa+\ell>\beta$ and $1+\ell>2\beta$.

For the remaining, unmatched, equations we may enlarge the point set to the entire product $T\times T$. Write $\widetilde p=R_a^{-1}p$ and $\widetilde q=R_b^{-1}q$. Expanding squares shows that the projective coefficient vector is represented by
$$
          (a\widetilde p,\ b\widetilde q,\ a^2-b^2+|p|^2-|q|^2).
                                                                    \tag{3}
$$
Indeed its first two vector entries pair with $2X,-2Y$ and the last entry is the right side. Use one half-angle chart for all reference directions, rotating the axes so none is omitted. Clear the two factors $1+t^2$ of the chart (one in each variable). The five functions $1,\cos x,\sin x,\cos y,\sin y$ are linearly independent, so projective coincidence of the polynomials is exactly proportionality in (3).

We use [1799, §1](https://github.com/blakestone-x/math/blob/cb0d3140422ba07c92840e9cdeda25edd4663546/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) for irreducibility: for **each** template $(a,b)$ the argument there only needs nonzero pins, unchanged norms and unmatched radii. In brief, after angle shifts one has $\cos y=\lambda\cos x+\nu$ with $\lambda>0$ and $(\lambda,\nu)\ne(1,0)$. The quadratic discriminant in exponential coordinates, up to a square, is
$$
 (\lambda z^2+2(\nu-1)z+\lambda)
 (\lambda z^2+2(\nu+1)z+\lambda).
$$
The factors are coprime and cannot both have double roots. Thus the curve is irreducible over $\mathbb C$ in the nonzero coordinates; the half-angle substitution is birational, with no denominator-line components by the nonzero real pin vectors. Distinct projective classes have no common component and belong to one fixed four-dimensional linear family.

Group unmatched templates and ordered pin pairs by (3). Denote weights by $w_F$ for distinct projective classes $F$, and put $W=\sum w_F$, $Q=\sum w_F^2$. We have
$$
             W\le k^2n^2,\qquad \max w_F\le 2k^2.                \tag{4}
$$
Indeed for the same template, proportionality requires both pins scaled by the same $\xi\ne0$ with
$(\xi-1)(\xi(|p|^2-|q|^2)-(a^2-b^2))=0$.
The two differences cannot both vanish for an unmatched equation.

## 3. A radial bound on repeated curves

We claim
$$
                   Q\ll k^4 n^{2-\gamma}(\log n)^4.              \tag{5}
$$
Compare two ordered templates $(a,b),(c,d)$, with pins $p,q$ and $p',q'$ respectively. Put $u=b^2/a^2$ and $v=d^2/c^2$. If $u=v$, the first three radii determine the fourth, so these templates contribute at most $2k^3n^2$ altogether by the fixed-template argument in (4).

Fix templates with $u\ne v$. Suppose the second coefficient vector is $\xi$ times the first. Use normalized radii
$$
 x=|p|/a,\quad z=|q|/b,\quad
 y=\operatorname{sgn}(\xi)|p'|/c,\quad
 w=\operatorname{sgn}(\xi)|q'|/d .
$$
The first two entries of (3) imply
$$
           \xi=\frac{c^2y}{a^2x},\qquad w=\frac{uyz}{vx}.
$$
The constant entries give
$$
            x(1-v+y^2-vw^2)=y(1-u+x^2-uz^2).
$$
If $vx=uy$ this reduces to $(v/u-1)(1-vx^2/u)=0$ after cancellation of nonzero factors. Thus $x^2=u/v$ and $\xi=d^2/b^2$. There are at most $U$ choices for $p$, at most $n$ for $q$, and then the first two vector entries determine $p',q'$ uniquely. This costs at most $nU$.

Otherwise the variable $Z=z^2$ obeys
$$
     Z=F(x,y)=\frac{v x\,[\,y(1+x^2-u)-x(1+y^2-v)\,]}
                         {u y(vx-uy)}.                         \tag{6}
$$
Here $x,z>0$ and $y$ can have either sign but is nonzero. This is a necessary condition only.

### 3.1 Nondegeneracy on the full graph

We apply the balanced real Cartesian-product bound of [Solymosi–Zahl, Theorem 1.4](https://doi.org/10.1016/j.jcta.2023.105813), in the form stated in [Kokkinos–Warren, Theorem 3 and Lemma 1](https://doi.org/10.1007/s00454-026-00884-0); compare [Raz–Sharir–de Zeeuw, Theorem 1.1(ii)](https://arxiv.org/pdf/1504.05012#page=2) for the coordinatewise additive exception. For a bounded-degree complex irreducible trivariate polynomial involving all three variables, the number of zeros on three real sets each of size at most $N$ is $O_{\deg}(N^{12/7})$ unless its zero set generically admits a local analytic relation
$\phi_1(x)+\phi_2(y)+\phi_3(Z)=0$ with locally invertible univariate changes. Smaller sets may be padded.

In (6) reduce the rational fraction first (in particular a factor $y$ cancels if $v=1$). Clearing the **reduced** denominator gives an irreducible polynomial in $\mathbb C[x,y,Z]$ by primitivity and linearity in $Z$, of degree at most four. For a local additive relation on the graph, differentiation gives $F_x/F_y=\phi_1'(x)/\phi_2'(y)$, so the rational expression
$$
          \partial_y\left(\frac{\partial_x(F_x/F_y)}{F_x/F_y}\right)
                                                                    \tag{7}
$$
would vanish identically, since vanishing on a nonempty open set suffices.

To check the **actual** rational function, scale $(x,y)$ simultaneously by a parameter $L>0$ and divide its value by $L^2$. The result is
$$
 \frac{F(Lx,Ly)}{L^2}=\frac vu G(x,y)+
             L^{-2}\left(F(x,y)-\frac vu G(x,y)\right),
 \qquad G=x^2\frac{x-y}{vx-uy}.
$$
With $t=y/x$,
$$
           \frac{G_x}{G_y}=J(t)=
               \frac{2v-(3u+v)t+2ut^2}{u-v}.
$$
Both partials are nonzero as rational functions, hence so are those of $F$ by the displayed scaling. If (7) vanished identically for $F$, it would for every scaled function, and then for $G$ by taking the limit on the open set where the limiting denominators and partials are nonzero. Equivalently one may specialize the rational identity in $L^{-2}$ at zero. But for $G$ the expression is $-x^{-2}(tJ'(t)/J(t))'$, not identically zero since the last derivative at zero is $-(3u+v)/(2v)\ne0$. Evaluation at zero tests a rational identity, not a proposed pin. This rules out local additivity on any open portion of the graph, in particular on either admissible sign domain. It also verifies all three variables occur. No lower bound on $|u-v|$ or separation from $1$ is needed: the Cartesian-product constant is uniform in the bounded degree.

### 3.2 Lifting back to actual pins

Assign each of the four pins to a dyadic bin $[B,2B)$ according to the number of **all sites of $P$** on its circle about $o$. There are $O((\log n)^4)$ choices. For fixed bins put $V$ equal to the smaller bin base of $p,p'$ and $J$ to the smaller for $q,q'$. We may have $V\ge J$ by exchanging the two sides of both equations if needed. This always means performing the entire calculation above in the chosen order: after an exchange $u,v$ are replaced by $1/u,1/v$, still unequal, and the pole case in that order is allowed its own $nU$ bound.

There are at most $n/V$ possible $x$, at most $2n/V$ possible $y$ allowing signs, and at most $n/J$ possible $Z$. Partition the $Z$ set into $O(V/J)$ pieces of size at most $\lceil 2n/V\rceil$. By §3.1 the number of triples is
$$
                         O((V/J)(n/V)^{12/7}).
$$
Each triple fixes $\xi$, $z>0$ and $w$. For $p,p'$ choose the pin belonging to the smaller bin first: there are at most $2V$ possibilities on its fixed circle and the other pin is determined by the nonzero scalar and fixed rotations in (3). Likewise at most $2J$ choices exist for $q,q'$. This gives
$$
 O\big(VJ (V/J)(n/V)^{12/7}\big)
       =O(n^{12/7} V^{2/7})=O(n^{2-\gamma}).
$$
Since $nU\le n^{2-\gamma}$ and $k\gg n^\kappa$ with $\kappa>\gamma$, adding the pole costs, bins, templates and same-ratio term proves (5).

## 4. Weighted incidences and the exponent

By [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=5), with the four-dimensional family in §2, $N$ distinct classes against our at most $U^2$ points give
$$
       O_\delta\big(U^{4/3} N^{2/3}+ U N^{7/8+\delta}+U^2+N\big)
$$
incidences for any fixed $\delta>0$. As in [1799, §1](https://github.com/blakestone-x/math/blob/cb0d3140422ba07c92840e9cdeda25edd4663546/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md), empty curves can be dropped; a polynomial with only isolated real points costs $O(1)$ since they are singular and a nonzero partial shares no component with the irreducible polynomial.

In a dyadic weight class $w_F\in[L,2L)$ of size $N$, we have $LN\le W$, $L^2 N\le Q$, and $L\le 2k^2$. Thus
$$
    L N^{2/3}\le W^{1/3} Q^{1/3},\qquad
    L N^{7/8}\le W^{3/4} Q^{1/8}.
$$
Taking $\delta=\tau/16$, using $N\le n^4$, and absorbing fixed powers of logarithms and $N^\delta$ into $O(n^\tau)$, the total unmatched count is at most
$$
  O\left(n^\tau k^2
    \left[ U^{4/3}n^{4/3-\gamma/3}
          +U n^{7/4-\gamma/8}+U^2+n^2\right]\right).             \tag{8}
$$
This is $o(k^2h^2n)$. Indeed the exponent to beat after removing $k^2$ is
$$
              1+2\ell=279/112+6\tau .
$$
The second term in brackets has exponent
$\beta+7/4-\gamma/8=279/112+(29/28)\tau$, leaving $(139/28)\tau$ before the outer $n^\tau$. The first has exponent $(4\beta+4-\gamma)/3=97/42+(10/7)\tau$, and the two remaining exponents are at most $2$. This contradicts §2. At $\tau=0$ the critical comparison would have no slack.

We have proved $H\ge n^{3/4+\tau}$. The all-site and rarity consequences now follow directly from [1799, Theorem (1)](https://github.com/blakestone-x/math/blob/cb0d3140422ba07c92840e9cdeda25edd4663546/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) with $\delta=\tau$. For the last assertion, if $D\le n$ use this conclusion with $C=1$: for $k_*\ge2$ the leading coefficient is at least $3/4$, and on one circle plus a possible center at most its radius can be nonrare, with at least $(n-2)/2$ positive lengths by pinning on the circle. If $D>n$, fewer than $n/2$ lengths can occur on more than $n$ unordered pairs.

**Checks.** Run `python3 -IB verify.py` with SymPy (tested with 1.14.0) and compare with [replay.txt](replay.txt). These diagnostics check the rational identities, actual positive and negative projective coincidences, the denominator exception, a three-shell cap and the exponent ledger. They are not a computational premise of the proof.
