# Sharp pinned distances on oblique rows with arbitrary spacing

27 December 2026 · Proposed proof for independent review

Fix $C,\alpha>0$. In the Euclidean plane take two independent real vectors $v,w$, arbitrary distinct real levels $h_j$, and integer sets $A_j$. Up to translation put
$$
 P=\bigcup_j \{a v+h_j w:a\in A_j\},\qquad
 m_j=|A_j|\ge n^\alpha,\qquad n=\sum_j m_j .
$$
Assume $A_j$ is contained in an interval of length $C m_j$ and the union of the **integer labels** has diameter at most $n^C$. Neither the angle nor the levels have to be fixed as $n$ varies. There is no upper bound on the physical diameter. Write $D_x(P)$ for the number of different positive distances from $x$ to $P$. We claim
$$
                       \sum_{x\in P}D_x(P)\gg_{C,\alpha}
                           \frac{n^2}{\sqrt{\log(2n)}}.              \tag{1}
$$
The angle can approach zero. The levels can be sparse or transcendental. The hypothesis controls labels in these two directions, so this does not allow independent arbitrary shifts of the rows.

We use [the perpendicular case](../separated-bridges/rows-real.md), called RR below, [the two-progression count](few-progressions.md) §1, [algebraic sampling and height bounds](../pinned-604-additive-sets/specialization.md), and the [one-band sieve](../pinned-604-additive-sets/sieve.md) in the form justified in RR §4. The uniform reciprocal prime sum is as in [the rank-two proof](../pinned-604-additive-sets/rank-two.md) using [Price v1, §23](https://hexagonmath.org/2612.03581v1). The global distance and box-iteration claims are unnecessary.

After a similarity, a change of units on the levels, and an integer translation, the points are
$$
             a+(c+i)b_j,\qquad 0\le a\le n^C,\quad a\in A_j .
$$
Here $i^2=-1$. For $c=0$ apply RR, so take $c\ne0$ real and put $A=1+c^2$. A row of size at least $n/4$ suffices by circle-line intersection. Otherwise take all ordered row pairs $(j,k)$ with $j\ne k$, $m_j\le m_k$. Their weight, using $m_jm_k$, is at least $3n^2/8$. Both choices are allowed on a tie.

## 1. The oblique correspondence

For a collision from the same pin on row $j$ into different target rows $k,l$, write $\beta=b_k-b_j$, $\gamma=b_l-b_j$, $s=\beta-\gamma=b_k-b_l$ and let $a,b$ now denote integer label differences on the two arms. Then
$$
 H_a(\beta)=H_b(\gamma),\qquad H_a(t)=a^2+2cat+At^2 .
$$
For fixed $j,k,l$ there are $n^{o(1)}$ pairs $(a,b)$ if $\beta^2\ne\gamma^2$. Indeed $(a+c\beta)^2-(b+c\gamma)^2=\gamma^2-\beta^2$ and the conic estimate in the two-progression count applies after translating the integer intervals. We always use a uniform $o(1)$ here.

Omit $a=0$ throughout, at a total cost at most $n$ times the number of rows, and require the other arm to satisfy the same restriction. For the graph consider only $a^2\ne b^2$. Now
$$
 \beta=F_{a,b}(s)=\frac{As^2-2cbs+b^2-a^2}{2(As+c(a-b))}.             \tag{2}
$$
At the pole the numerator is $(b^2-a^2)/A\ne0$, so there is no missed solution. For fixed $\beta,a$, an omitted label $b=\pm a$ permits at most four choices of $\gamma$ in total. Thus these omitted comparisons cannot by themselves give unbounded multiplicity at a fixed pin and radius.

Make a bipartite multigraph with left vertices $(j,k)$ and right vertices $(k,l)$, using one edge per triple and pair of nonzero labels satisfying (2), $a^2\ne b^2$, $\beta^2\ne\gamma^2$, and $|a|,|b|\le n^C$. At a left vertex one label pair gives at most two right vertices. At a right vertex one label pair gives at most one left vertex by (2).

**Lemma.** For any fixed $\delta>0$ there are constants $D,H$ depending only on $\delta,C$ such that the following holds. Call a left vertex bounded if its $\beta$ satisfies
$$
 P(c,\beta)=0,\qquad P(c,X)\not\equiv0,
$$
for some integer polynomial in two variables of degree at most $D$ with coefficients of absolute value at most $n^H$. On restricting to the other left vertices, every nonempty subgraph has a vertex of degree below $n^\delta$, for large $n$.

**Proof.** Follow the field tower method of RR §1. The forward functions and the branching test change. Suppose such a subgraph has minimum degree at least $n^\delta$. Start at any left vertex, replace its numerical value by an indeterminate $X$, and take a fixed number $r>4/\delta$ of rounds. One round takes an edge backward to a right vertex, solving $F_{a,b}(S)=T$ for its value $S$, then another edge forward, setting $T'=F_{a',b'}(S)$. Work over $\mathbb C(X)$ with the given numerical $c$ a constant. All formal entries are nonconstant.

Inductively the current field is $\mathbb C(X,T)$ of degree $2^j$ after $j$ rounds, initially $T=X$. Its irreducible equation has bounded bidegree after clearing denominators. Except for boundedly many complex $z$, there is a place of this field where $T-z$ has order one. As in RR, use a simple finite root in $X$ of the primitive equation (content in $\mathbb C[X]$ removed) at $T=z$, excluding the zeros of the leading coefficient and discriminant in $X$.

The quadratic for $S$ has discriminant, up to a nonzero square,
$$
                    (AT+ca)^2+a^2-b^2.                              \tag{3}
$$
It has two distinct roots as a polynomial in $T$, at least one nonzero since $ca\ne0$. Each **nonzero** prescribed root $z$ occurs for only $n^{o(1)}$ admissible integer labels. In fact
$$
                         b^2-A(a+cz)^2=A z^2 .
$$
If $z$ is real, use the same conic estimate. If $z$ is nonreal, the imaginary part of the original equation $(Az+ca)^2+a^2-b^2=0$ determines $a$, then there are at most two $b$. Thus we can select $\gg n^{\delta-o(1)}$ backward edges, each with a good nonzero root not shared with any other selected edge. First discard labels for which all nonzero roots are bad. Then greedily pick a good nonzero root and avoid any overlap of nonzero roots, at a cost $n^{o(1)}$ per choice. At a place for the selected root (3) has odd order. All these quadratic extensions are therefore genuine and pairwise distinct up to isomorphism fixing the current field, by applying this test also to ratios of discriminants.

The value $S$ determines $T$, so has $2^{j+1}$ images. For different images $S_1,S_2$, equality of their forward images under a label $(a,b)$ is equivalent to
$$
               a^2-b^2+(AS_1+c(a-b))(AS_2+c(a-b))=0 .              \tag{4}
$$
Two solutions with different $a-b$ would force both $S_1+S_2$ and $S_1S_2$ constant, which is impossible. For fixed $a-b\ne0$, (4) determines $a+b$. Thus only boundedly many forward labels are forbidden. Choose one permissible edge deterministically for each backward history. The new value $T'$ generates the entire enlarged field over $\mathbb C(X)$. In making either selection use the minimal polynomial, so the decision is independent of a choice of conjugate.

Here are the degree and specialization details. Start with the equation $T-X=0$. At a backward step eliminate $T$ using the numerator of $F_{a,b}(S)-T$, which has constant nonzero leading coefficient in $S$. At a forward step eliminate $S$ using the numerator of $F_{a',b'}(S)-T'$. On the formal images the denominators are nonzero since the images are nonconstant. Thus each resultant over $\mathbb C(X)$ is a nonzero scalar times the new irreducible polynomial by the image count. We can keep the raw resultants without factoring. The numerical path satisfies them as well, by the common-root property. The degrees in $X$, the last variable and the parameter $c$, and the exponents of $n$ bounding the integer coefficients before evaluating $c$, stay bounded after a fixed number of these operations. This also supplies the bidegree bound used above.

If two paths have the same numerical endpoint, the resultant of their last equations in the endpoint variable vanishes at the original numerical $X$. Its coefficient bounds are included in $D,H$. By the unbounded-vertex hypothesis it must be identically zero in $X$ at our $c$. The two final irreducible polynomials over $\mathbb C(X)$ are consequently the same up to scale. As in RR, identify their final fields with one degree-$2^r$ extension by sending the last value to one chosen root. There are boundedly many chains of intermediate fields, by taking a normal closure of degree at most $(2^r)!$. For a fixed chain and current embedded value, the next extension singles out at most one chosen backward edge by the discriminant test. There are at most two choices for its embedded $S$ and the forward edge was fixed by the history. Thus only boundedly many paths reach one numerical endpoint. The $\ge n^{r\delta-o(1)}$ selected paths and at most $n^2$ endpoints contradict this, proving the lemma.

## 2. From the correspondence to bounded algebraic degree

Take $\delta=\alpha/4$. If the unbounded left pairs of our size ordering have weight at least $n^2/8$, keep those pairs. Use the lemma with $m_j\le m_l$ imposed as well. For each edge remove the first arms involved in the indicated comparison. There are at most $m_j$ choices at that edge since the integer difference is specified. Peel low-degree vertices and charge each edge to the first of its vertices removed, bounding the charge by $m_j$ at the left or $\min(m_k,m_l)$ at the right. With $R\le n^{1-\alpha}$ rows the total cost is at most $2n^{1+\delta}R=o(n^2)$. The remaining multiplicity is bounded. Relative to any one surviving arm, others at that pin and radius must either have the same absolute vertical displacement (at most two rows and two targets each), or use label $\pm a$ (at most four further possibilities). This proves a linear average in this case.

Otherwise bounded pairs have total weight $\gg n^2$. There is an anchor $j$ whose bounded neighbors $k$ have total size $\gg n$ by weighted averaging. Keep only these rows and translate the anchor to height zero by subtracting $(c+i)b_j$. Every retained height satisfies the lemma's polynomial test at the common $c$. Use [simultaneous specialization](oblique-specialize.md), including the sign of $c$. It preserves all distance comparisons and gives $c$ and the heights individually bounded degree and polynomial height. In particular any fixed number of them generates a field of bounded degree with polynomial bounds for conjugates and common denominators. No single field of bounded degree containing all heights is asserted.

It suffices to prove (1) for these rows in this algebraic model. Continue to use the original $n$ for asymptotic scales. If one row contains a fixed fraction, we are done. Otherwise take all ordered pairs of different retained rows, of total weight $\gg n^2$. In an arm from a pin on $j$ to a target on $k$ put
$$
              z=a+(c+i)\beta,\qquad r=z\bar z=H_a(\beta).
$$
Restrict to a subfamily of row pairs of weight $\gg n^2$ in one of the following two cases.
* The rational case has $c\beta,A\beta^2\in\mathbb Q$.
* In the other case at least one of these is irrational.

In the latter case put $K_0=\mathbb Q(c,i)$. Except for boundedly many $a$ per row pair, $r$ generates $K=K_0(\beta)$ over $K_0$. Indeed any two distinct conjugates of $\beta$ over $K_0$ have distinct images under $H_a$ except possibly at one $a$, since $c\ne0$. Delete these exceptions, at cost $o(n^2)$ arms. Thus each pin-radius class in this case has a common field $K$, stable under conjugation. It can vary from class to class. In the rational case $q=c\beta\in\mathbb Q^\times$ and $A/c^2\in\mathbb Q$, so $c^2\in\mathbb Q$. Use the same imaginary quadratic field $K=\mathbb Q(i/c)$ for every arm in this case.

## 3. Common direction and negative orders

In either case we have
$$
 z=a+V t,\qquad \bar z=a+\bar V t,
$$
where in the irrational case $V=c+i,t=\beta$ and in the rational case $V=1+i/c,t=q$. In each comparison $V$ is fixed, $t$ is real, and all quantities belong to $K$. Their heights are polynomially bounded. Thus all nonzero conjugates have absolute values between $n^{-C_1}$ and $n^{C_1}$ and the numerator and denominator ideals have norms at most $n^{C_1}$ for a uniform constant, as in RR §2.

At a prime ideal with additive order $w$, write $\lambda=w(z)$, $\mu=w(\bar z)$, $m=w(r)=\lambda+\mu$. Write $x^+=\max(x,0)$ and $x^-=\min(x,0)$. Since $a$ is integral,
$$
    \lambda^-=\min(0,w(V)+w(t)),\qquad
    \mu^-=\min(0,w(\bar V)+w(t)).                                    \tag{5}
$$
For two arms in a class these pairs of negative parts are coordinatewise comparable. More precisely order them so $w(t)\ge w(t')$. Then $\lambda-\lambda'\ge-(\lambda')^+$, and using the equal sum also $\lambda-\lambda'\le(\mu')^+$. In particular
$$
          |\lambda-\lambda'|\le\lambda^++\mu^++(\lambda')^++(\mu')^+.  \tag{6}
$$
This estimate allows very large denominators without counting their prime factors.

Choose $X=n^\theta$ for a sufficiently small fixed $\theta>0$. Within a class group by the orders of $z$ at all primes over $p>X$. This costs a bounded factor. In fact the primes with $m\ne0$ are bounded in number by the polynomial bounds on the ideals of $r$, and each order is bounded as well. If $m=0$ and $\lambda\ne0$, exactly one of $\lambda,\mu$ is negative, so (5) implies $w(V)\ne w(\bar V)$. Only boundedly many such ideals over $p>X$ are possible by the height of the fixed $V/\bar V$ in the common field. Thus the number of large-prime order vectors is uniformly bounded. The same grouping is used in both cases.

For a fixed pin and target row and a given prime ideal over $p$, a condition $w(z)\ge h>0$ is empty or restricts the target label to one residue modulo $p^{\lceil h/e\rceil}$, $e=w(p)$, by subtracting labels. The same holds for $\bar z$. This is the only input needed for the small-prime averages below.

## 4. Irrational case

Given a small $\epsilon>0$, choose $\theta$ sufficiently small. As in RR §3 retain a positive fraction of the arms with
$$
             \sum_{\mathfrak p\mid p,\ p\le X}\lambda^+\log N\mathfrak p
                            \le\epsilon\log n .
$$
Indeed for $H_p=\lceil2\log X/\log p\rceil$ discard any arm reaching order $eH_p$ at one of those primes. Since $X^2\le p^{H_p}\le X^3\le m_k$, the loss per pin and target row is $O(m_k/X)$ by the residue test. Sum the tests at all smaller positive orders weighted by $\log N\mathfrak p$. The total is $O(m_k\sum_{p\le X}\log p/(p-1))=O(m_k\log X)$, and Markov gives the claim. The sum with $\mu^+$ is identical by conjugation.

Further subdivide the large-prime groups by intervals of width $\epsilon\log n$ in the log modulus at each embedding. This costs a bounded factor. In one part the ratios $u=z'/z$ have modulus one, denominator ideal norm at most $n^{4\epsilon}$ by (6), and all archimedean absolute values at most $n^\epsilon$. Thus their absolute multiplicative heights are at most $n^{5\epsilon}$. Across all groups and fields there are at most $O(n^{C_2\epsilon})$ such ratios by the bounded-degree minimal-polynomial count, with $C_2$ independent of $\epsilon$.

Fix a pin and target row. Write $u=u_R+i u_I$. If the new arm has integer label difference $b$, projection along $c+i$ gives
$$
      b=s a-t_0,\qquad s=u_R-cu_I,\qquad t_0=A\beta u_I .
$$
At most one integer $a$ is possible unless $s,t_0$ are both rational. Remove the single possibilities over the list of ratios. This costs $o(m_k)$ by taking $C_2\epsilon<\alpha/2$. For rational $s,t_0$, the equation is
$$
                 s^2+2s t_0\frac{c}{A\beta}
                          +t_0^2\frac{1}{A\beta^2}=1 .
$$
If $t_0\ne0$, reduction modulo the rational subspace $\mathbb Q\subset\mathbb R$ after dividing by $t_0$ gives a nontrivial rational-linear constraint on $s,t_0$. Indeed the two displayed coefficients cannot both be rational, since their ratio is $c\beta$. Its kernel in $\mathbb Q^2$ has dimension at most one. A line meets this positive definite ellipse at most twice. Including $t_0=0$ there are at most four ratios for the chosen initial arm, each determining at most one target. Thus every retained part has bounded multiplicity, giving $\gg n^2$ distinct pin-radius pairs.

## 5. Rational case

Write $\Delta=|\operatorname{disc} K|$, at most $n^{C_3}$ by the degree and height bounds. Test split primes as in RR §4. If $\Delta$ is bounded take all split $p\le X$ with the least exponent $h_p\ge1$ for which $p^{h_p}\ge H$ for a sufficiently large fixed $H$. For $\Delta$ above a sufficiently large fixed threshold take $Y=\Delta^\kappa$ with $\kappa>0$ sufficiently small and test split $Y<p\le X$ at exponent one. Ensure $H\le Y\le X$ and $Y^2\le n^{\alpha/20}$ in this case.

At a tested prime the local integrality of $z$ on each of its two sides is fixed by the row pair, by (5). If both are integral use the same chosen side for the whole field at that prime. If precisely one is integral use that side. On the side used, forbid order at least $h_p$. If neither is integral pad by one arbitrary exclusion. Each test excludes one residue of the integer label difference modulo $p^{h_p}$, since the local residue ring at a split prime power is $\mathbb Z/p^{h_p}\mathbb Z$.

At $h_p=1$ the sum $m$ now determines both orders. For $m\ge0$ both sides are integral, since any positive order opposite a negative one would have been excluded. The chosen side has order zero. For $m<0$ both orders are nonpositive, so (5) and the common sum force the same pair for every survivor. At the boundedly many tested primes with $h_p>1$, when both are integral the chosen order has at most $h_p$ possibilities. When precisely one is integral it has at most $h_p$ possibilities and there are two choices for that side. When neither is integral use (5) as before. Grouping by these extra choices thus costs a bounded factor.

Use the uniform reciprocal prime estimate and one-band calculation of RR §4 with
$$
       \Omega=\prod_{\rm tested}(1-p^{-h_p})\gg 1/\sqrt{\log(2n)} .
$$
For each **row pair** $(j,k)$ the passing count summed over the pins on $j$ and targets on $k$ is $\gg\Omega m_jm_k$. An extra condition at an untested split prime of order at least $h$ with $p^h\le n^{\alpha/20}$ costs at most $O(\Omega m_jm_k/p^h)$. These sieve counting constants are uniform on decreasing the cutoffs. The lower bound for $\Omega$ itself may depend on $\kappa$. At primes fixed by conjugation the orders are forced by $r$.

For bounded $\Delta$ the ideals $(z)$ within a group now agree at every prime. Their ratios are units in an imaginary quadratic field, so there are at most six choices. For large $\Delta$ use the auxiliary estimate at split $p\le Y$. Delete arms reaching order $\lceil\log Y/\log p\rceil$ on either side. This costs $O(\Omega m_jm_k/\sqrt Y)$ by splitting the prime sum at $\sqrt Y$. At lower positive orders sum the same bound times $\log p$, for a total $O(\Omega m_jm_k\log Y)$. Thus $\gg\Omega m_jm_k$ pairs remain with
$$
           \sum_{p\le Y,\ p\ {\rm split}}\ \sum_{\mathfrak p\mid p}
                  w_{\mathfrak p}(z)^+\log p\le C_4\log Y
$$
with $C_4$ independent of $\kappa$. Fix $\kappa$ small enough for $4C_4\kappa<1/3$, then increase the discriminant threshold as needed. By (6) the denominator ideal norm $b_0$ of any ratio $u$ in a group is at most $Y^{4C_4}\le\Delta^{1/3}$. Then $b_0u$ is an algebraic integer of modulus $b_0<\sqrt\Delta/2$, whereas a nonreal integer in $K$ has imaginary part of magnitude at least $\sqrt\Delta/2$. Thus $u=\pm1$. We have bounded multiplicity in both cases and at least a constant times $n^2/\sqrt{\log(2n)}$ surviving arms. All preliminary power-saving deletions can be intersected at the end. This proves (1).

## Consequences

Any fixed positive-density subset retains a comparable number of points on rows still meeting the hypotheses with relaxed fixed constants. Discard rows retaining less than half that density. Applying (1) to such a subset of bad pins gives $\gg n/\sqrt{\log(2n)}$ distances into $P$ for all but an arbitrarily small fixed fraction of the pins, with constant depending on that fraction as well. Applying the same argument inside dense subsets supplies the recursive good sets for trees. With [the graph assembly argument](../pinned-604-additive-sets/extensions.md) and its additional bridgeless drawing input, one gets the conjectured bridge exponent on these sets for every fixed connected simple graph. The square grid is included, so the logarithmic scale cannot improve uniformly.
