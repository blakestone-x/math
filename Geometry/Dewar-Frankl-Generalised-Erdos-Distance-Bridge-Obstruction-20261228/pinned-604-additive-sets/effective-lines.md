# What bounded rotations force on arbitrary pinned circles

**28 December 2026 · Proposed inverse theorem for independent review**

[Project](../README.md) · [Localization](localization.md) · [Shift heights](shift-heights.md) · [Exact checks](check_effective_lines.py) · [Output](effective-lines-results.txt)

## 1. Recovering sites from rotations

Let $P$ be any $n$ points in the plane, $n\ge2$. Put $S=\sum_x D_x(P)$ and $M=\max_x D_x(P)$ for the sum and maximum of the counts of distinct positive distances from the pins. Draw a uniform ordered pair $x,y$ of distinct points, then draw $z$ uniformly on the same circle about $x$ in $P$, allowing $z=y$. In complex coordinates write
$$
                   u=(z-x)/(y-x).
$$
Fix a set $U$ of complex numbers of modulus one, and suppose $\Pr(u\in U)\ge\delta$ for fixed $\delta>0$. Take any integer $k\ge2$ and put
$$
                    J=1+\frac{\log(2n)}{\log k}.
$$

**Claim.** There are positive constants depending only on $\delta$ such that either
$$
                            S\gg_\delta n^2/k                              \tag{1}
$$
or one direct similarity $v\mapsto(v-p)/(q-p)$ with $p\ne q$ in $P$ has the following property. At least $c_\delta n$ sites, **and every pin with $2D_x(P)<c_\delta n-1$**, have transformed coordinates expressible as
$$
               \frac{F(u_1,\ldots,u_l)}{G(u_1,\ldots,u_l)},\qquad
             u_i\in U,\quad G(u_1,\ldots,u_l)\ne0 .                        \tag{2}
$$
Here $F,G$ are integer polynomials. The number $l$ of inputs, total degrees and logarithms of the sums of absolute coefficients (using $\log(2+\cdot)$) are all $O_\delta(J^2)$. Inputs can differ from site to site. Crucially the construction also bounds the **sum of the separate maximum degrees** in the inputs by $O_\delta(J^2)$, taking maxima across both polynomials. Repeated inputs are permitted. This is a statement about arbitrary real configurations and allows transcendental numbers.

Some consequences for [Erdős 604](https://www.erdosproblems.com/604) follow.

* Suppose $M=o(n/\sqrt{\log(2n)})$. Take $k=\lceil\sqrt{\log(2n)}\rceil$. If the rotation test has success probability bounded below, then **all** normalized points have (2), with complexity $O_\delta((\log(2n)/\log\log(3n))^2)$. A fixed $k$ gives the analogous conclusion for $M=o(n)$. With just $S=o(n^2/k)$ we obtain all but $o(n)$ sites by the low-distance pin clause.
* If the inputs are algebraic of absolute multiplicative height $\le H$, $H\ge2$, each of those normalized sites is algebraic of height at most $H^{O_\delta(J^2)}$. There is no degree bound required. If $U$ is in an imaginary quadratic field $\mathbb Q(\sqrt{-d})$, $d\le H$, and its members have [coordinate height](shift-heights.md) at most $H$, the same conclusion holds for coordinate height. See §5.
* On a failing sequence for the maximum pin bound, normalize at **any** two distinct sites. The first conclusion still holds, since this takes only a fixed number of additional field operations on three coordinates. Thus in a fixed imaginary quadratic field, for example, if $B$ is the maximum normalized coordinate height and $B>H^{C_\delta J^2}$, the probability of a rotation of height at most $H$ must be below $\delta$ for sufficiently large $n$.

The older [subfield argument](localization.md#2-localizing-by-proper-subfields) uses lines over a subfield. Division need not preserve a height cutoff. We instead lift part of the configuration into a space in which collinearity gives short expressions for ratios. A growth argument, related to [Shift heights §3](shift-heights.md), may stop when the number of expressed targets is still very small. We will count incidences with **more pins than targets** in this case. There is no assumption that the eligible pin–target pairs also work in reverse.

## 2. Growing a set of targets

For each pin and positive circle choose one reference target on it, retaining only targets whose rotation from the reference belongs to $U$. Maximize the count over the reference. By averaging a uniform reference on each circle, at least $\delta n(n-1)$ arms are retained. For two distinct retained targets $y,z$ in one group (one pin and circle) we have
$$
        z=(1-w)x+wy,\qquad w=u_2/u_1,\quad u_1,u_2\in U,\quad w\ne1.          \tag{3}
$$

Set $\gamma=\delta/16$. Let $B_0\ge3$ be a large integer depending only on $\delta$, to be fixed by §4. Put $k'=\max(k,2B_0)$. In the bipartite graph of pin–target pairs delete any target of degree below $\gamma n$ and any group of size below $k'$, repeating until stable. These cost at most $\gamma n^2$ and $k'S$ arms respectively, since each target and group can trigger at most once. Unless (1) holds, the graph is nonempty and each remaining target receives at least $\gamma n$ arms. The choice of references need never be changed.

Start with one remaining target, calling its location the first formal variable. Write $T$ for the set of already expressed targets and $s=|T|$. There are at least $\gamma ns$ arms into $T$. Repeat the following rule.

* If at least $\gamma ns/2$ of these arms belong to groups containing **fewer than $B_0$ targets of $T$**, some pin sees at least $\gamma s/2$ such arms. Introduce that pin as one fresh variable. Each of at least $\gamma s/(2B_0)$ different groups at this pin supplies at least $k'/2$ distinct new targets outside $T$, given by (3) from one old target and this pin. Add them all. Different groups here are disjoint.
* Otherwise retain the arms into $T$ in groups with **at least $B_0$ targets of $T$**. For each used pin, express it by $x=(z-wy)/(1-w)$ from two targets in one such group. Stop.

Each expansion has growth factor at least $1+\gamma k'/(4B_0)$. Thus there are $O_\delta(J)$ expansions and variables, including when $k$ is bounded. The process must stop since $s\le n$. It ends with at least $\gamma ns/2$ retained arms, although we have no lower bound comparable to $n$ on $s$. Each target expression uses just one previous expression and one new variable at each step along its construction. A pin recovery can combine two such expressions.

## 3. A lift controlling the complexity of collinear ratios

Use $K=\mathbb Q(U)\subset\mathbb C$. The site expressions are linear forms in the formal variables with coefficient rows in $K^r$, $r=O_\delta(J)$. For each used site take its row. If a pin also occurs as a target, impose equality of the two rows in the quotient below. Fresh variables at earlier steps may be copies of actual sites, which causes no problem since they will be evaluated at the chosen locations.

Take the quotient of $K^r$ by the span of the equality rows just described and all rows
$$
                          v_z-(1-w)v_x-wv_y
$$
for pairs of targets in one retained group at a pin, using (3). Here $v_x$ denotes the expression row for a site. Evaluation at the actual variables annihilates the relations and descends to the quotient. Different sites are therefore distinct in this space. Each group and its pin lie on one affine $K$-line.

We claim that any three collinear lifted sites $v_p,v_q,v_a$ with $p\ne q$ give (2) for $(a-p)/(q-p)$. To see the complexity bound, allow a fresh indeterminate for each occurrence of a rotation input in an expression, specializing repeated values to the same actual number at the end.

1. Clear a single polynomial denominator per expression row. In an expansion with $w=u_2/u_1$, replace the old denominator $D$ by $u_1D$, multiply its old numerators by $u_2$, and put $(u_1-u_2)D$ in the new column. Recovery uses the product of two earlier denominators times $u_1-u_2$. All denominators are nonzero at specialization. The number of inputs per row is $O_\delta(J)$, each occurring with degree at most one in every numerator and denominator. Their coefficient sums in absolute value are at most $\exp(O_\delta(J))$ by the triangle and product inequalities for polynomial coefficient sums. Clearing a row of relations or a difference of sites combines only a bounded number of such expressions, giving the same bounds with new constants.
2. In the original space take independent relation rows spanning the relations, and adjoin $v_q-v_p$. Evaluation shows the new row is independent of them. By collinearity $v_a-v_p$ belongs to the enlarged span. The coefficient of $v_q-v_p$ is the desired ratio, again by evaluation. Clear the rows, including both difference rows, as above. Use a nonsingular minor and Cramer's rule of order at most $r$, undoing the two difference denominators afterward.
3. Use independent copies of the inputs across rows. Each determinant has $O_\delta(J^2)$ inputs and degree at most one per input. Its coefficient sum is bounded by $r!\exp(O_\delta(rJ))$. The two extra denominators still give bounded degree per input. This proves all claims about (2) for these three sites. No bound on the number of relations is needed.


## 4. Many pins lie on one lifted line

For each lifted line through a retained arm let $a$ and $b$ be the numbers of used pins and expressed targets on it, respectively. Here we count the two roles separately. The line supports at most $ab$ retained arms and $b\ge B_0$. We have $s$ targets and at most $n$ pins.

Use [Tóth's complex incidence theorem](https://arxiv.org/abs/math/0305283) as in [Field cosets §3](field-cosets.md). Embed by coordinates over $K$, then project generically to $\mathbb C^2$ preserving distinctness and all tests of collinearity on the finite set. The number of lines with at least $t\ge2$ targets is $O(s^2/t^3+s/t)$. At bounded $t$ this follows from pair counting.

For $B_0\le b\le\sqrt s$ split into dyadic ranges $t\le b<2t$ starting at $B_0$. A range has $O(s^2/t^3)$ lines. Apply the same incidence theorem with the **pins** on these lines. The number of retained arms on them is at most
$$
         \sum a b\ \ll\
            t\big(n^{2/3}(s^2/t^3)^{2/3}+n+s^2/t^3\big)
             = n^{2/3}s^{4/3}/t+nt+s^2/t^2 .                             \tag{4}
$$
The sum over these ranges is $O(ns/B_0)$ since $s\le n$ and $s\ge B_0^2$ whenever the range is nonempty. Fix $B_0$ large enough that this costs at most $\gamma ns/4$.

The lines with $b>\sqrt s$ number $O(\sqrt s)$, and their total target population is $O(s)$ by one further application of the incidence theorem. At least $\gamma ns/4$ retained arms remain on them. Hence $\max a\gg_\delta n$. Take any two distinct pins $p,q$ on a maximizing line and apply §3 to all its pins. Bounded $n$ can be covered by (1) with a sufficiently small constant. This proves the first site count.

Write $P_0$ for these normalized pins, so $|P_0|\ge c_\delta n$. Every pin $x$ with $2D_x(P)<c_\delta n-1$ has three distinct equidistant targets in $P_0$ by pigeonholing. In normalized coordinates call these $a,b,c$. Their circumcenter $X$ solves the two equations
$$
  (\bar a-\bar b)X+(a-b)\bar X=a\bar a-b\bar b,\qquad
  (\bar a-\bar c)X+(a-c)\bar X=a\bar a-c\bar c .
$$
The determinant is nonzero since three distinct points on a positive circle cannot be collinear. Complex conjugation of (2) only replaces the inputs by their reciprocals, since all are rotations. Multiply both polynomials by the product of the separate maximum powers to clear these inverses. This preserves the separate degree bounds and coefficient sums. Solving the displayed equations now takes a bounded number of field operations on the three expressions and their conjugates. Hence $X$ has (2) with the asserted complexity. This proves the claim.

## 5. Heights, scope and checks

For algebraic inputs take a number field containing the finitely many inputs used and write the absolute multiplicative height using its places with local degrees divided by the global degree. Thus the height of $a/b$ uses the product of local maxima of $|a|,|b|$ with these weights, by the product formula. Equivalently one can use the [minimal polynomial convention](specialization.md#3-a-uniform-count-for-algebraic-multipliers). For the pair $F,G$ of (2) the local maximum is at most
$$
          C_v\prod_{i=1}^l\max(1,|u_i|_v)^{d_i}
$$
where $d_i$ is the separate maximum degree and $C_v$ is one at finite places and the larger coefficient sum in absolute value at infinite places. Multiplication gives the height claim by $\sum d_i=O_\delta(J^2)$. For the elementary quadratic coordinate version, clear the inputs' rational integer denominators to the powers $d_i$. Each cleared polynomial value then has integer coordinates of size $H^{O_\delta(J^2)}$ since $d\le H$. Division by the nonzero second value and rationalization by its conjugate gives the stated bound.

This does not guarantee an a priori small set of rotations. For instance taking $U$ to be the entire unit circle makes the complexity assertion trivial, since two unit complex numbers and elementary field operations can represent an arbitrary complex number. The useful direction is to restrict the inputs in advance. One open question is whether bounded-height rotations are forced with positive probability after a distance-preserving algebraic specialization with useful height and degree bounds. A second is how to use short individual expressions when their sets of inputs differ. No sharp unrestricted lower bound is proved here.

The [exact checks](check_effective_lines.py) with [saved output](effective-lines-results.txt) test generation with asymmetric roles, recovery, elimination, counting on lines and the circumcenter step. They do not verify the incidence theorem or the asymptotic conclusions.
