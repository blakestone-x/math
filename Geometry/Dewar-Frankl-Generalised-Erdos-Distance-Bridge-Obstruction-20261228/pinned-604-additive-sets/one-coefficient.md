# One scaled coefficient gives a field and height test

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Two scales](rotation-scales.md) · [Short cycles](fractional-fields.md) · [Checks](check_one_coefficient.py) · [Output](one-coefficient-results.txt)

## 1. One end of a comparison

Take the experiment of [Two scales §1](rotation-scales.md) (SC) for $n\ge3$ distinct sites $P\subset\mathbb C$. Write
$$
        L=\log(2n),\qquad N=n^2/\sum_{x\in P}D_x,\qquad \rho=1/N,
                    \qquad B=\{x:D_x\le n/10\}
$$
for the positive pinned-distance counts $D_x$. Draw a uniform ordered pair $x,y$ of distinct sites. Draw $z$ uniformly from the sites on the circle about $x$ through $y$, or take the counterclockwise successor at a uniform integer step $d\in[j,2j)$ with $1\le j\le N$ integral. The latter rule uses circles with at least $2j$ targets. Count unused draws and $z=y$ as misses.

For arbitrary nonzero complex scales $p_x,t_y$ fixed at the pins and targets, use only
$$
   u=\frac{z-x}{y-x},\qquad r=\frac{u}{1-u}=\frac{z-x}{y-z},
                \qquad g=r\frac{p_x}{t_y}.                                \tag{1}
$$
Use $K_B=\mathbb Q(w_a,\bar w_a:a\in B)$ for $w_a=(a-b)/(c-b)$ with any distinct $b,c\in B$.

Fix $0<\delta<1$. Assume
$$
                  \rho\le c_\delta,\qquad L\le c_\delta N^4                \tag{2}
$$
for sufficiently small $c_\delta>0$. Our proposals concern **arbitrary real planar sites**, with no structure assumption beyond (2). This range includes any putative failure sequence at the sharp order in [Erdős 604](https://www.erdosproblems.com/604).


* With absolute logarithmic height $h$, infinite on transcendental numbers, for any $H\ge1$,
$$
                    \Pr(h(g)\le H,\ h(u)>C_\delta H)<\delta .              \tag{3}
$$
  This removes the second coefficient in SC (2) under (2) here.
* For every complex subfield $F$, if $\Pr(g\in F)\ge\delta$ then
$$
                               K_B\subseteq F\bar F .                     \tag{4}
$$
  The right side denotes the compositum with the conjugate field. In particular we obtain $K_B\subseteq F$ for fields closed under conjugation.

For a dense family of triples in $B$, (4) identifies a set of generators of $K_B$ from short cycles on **just the starting arms**, together with their conjugates. It gives (in §6) a related test for sums with dilates when there are no restrictions on the sizes of the additive sets relative to $n$. The new issue in (3) is that many first coefficients of small height might occur without any second ones. In (4) the two scales can even lie outside $F\bar F$.

### Two partners on the same arm

On one ordered arm $x,y$ with distinct partners $z,z'$ one has $g/g'=r/r'$ where primes indicate the second triple. These ratios are nonreal since $r,r'$ are distinct with real part $-1/2$. Consequently $u$ is given by a bounded number of field operations in $g,g'$ and their conjugates, by SC (7). Thus for the height assertion all these partners have height $O(H)$ if both readings have height at most $H$. For (4) we have $u\in F\bar F$ if both readings belong to $F$.

The probability of hits with only one successful partner at their arm is at most $2/N$ for uniform targets and $1/j$ in a window by SC §2. Thus the new argument will be needed only for $j=O_\delta(1)$. For (4) we also use that every nonidentity embedding of $K_B$ moves almost every rotation in $B$ as $\rho\to0$.

This is the fixed-factor-one bound in [Twisted angles §4](twisted-angles.md), using only $O((j/N^2)^{1/4})$ in the window case, and [Radial lines §5](radial-lists.md) for uniform targets. All internal dependencies are used as proposed proofs.

## 2. Two chords witnessed by the same three pins

Consider any family of window triples with $j\le J$ for a fixed $J$. For an ordered chord $y,z$ its pins are those $x$ giving a triple in the family. They lie on the real perpendicular bisector $\ell$ of $y,z$.

Suppose three distinct pins $i,k,l$ occur on two distinct ordered chords $y_1,z_1$ and $y_2,z_2$. The bisector must be the same since two pins determine it. We have $z_1\ne z_2$, since reflection in the bisector determines the other endpoint. Write $g_{ia}$ for the first reading at $i$ on chord $a$, and form the minors
$$
       D_{ik}=g_{i1}g_{k2}-g_{i2}g_{k1}
            =\frac{p_i p_k (i-k)(z_1-z_2)}
                   {(y_1-z_1)(y_2-z_2)t_{y_1}t_{y_2}} .
$$
Here $i,k,l$ in the differences are the physical complex coordinates. Thus $D_{ik}\ne0$ and
$$
       \frac{p_i/\bar p_i}{p_l/\bar p_l}
                  =\frac{D_{ik}/D_{lk}}{\overline{D_{ik}/D_{lk}}}.         \tag{5}
$$
Indeed $(i-k)/(l-k)$ is real. This recovers a relative phase modulo signs, with bounded height if the readings have bounded height. All three relative phases are available. The identity is unchanged by a similarity in the source preserving orientation.

### How many pins can fail to have matching witnesses?


Give each pin a color, in any set, subject to the rule that every three pins on two common ordered chords have the same color. For any $\epsilon>0$ we may restrict to a **single color on each chord**, keeping at least $R$ pins per surviving chord, at probability cost at most $\epsilon$ if $N$ is sufficiently large and $L/N^4$ sufficiently small depending on $\epsilon,J$. We may take $R=\lfloor c N^2\rfloor$ for a sufficiently small fixed $c=c(\epsilon,J)>0$.

First delete bisectors with more than $\sqrt n$ sites at cost $O(\sqrt\rho)$ by [Rotation lists (9)](chord-lists.md) and its window argument. Delete chords with fewer than $2R$ pins at cost
$$
                         O(R/n+(Rj/N^2)^{1/3})
$$
by [Consecutive chords (3)](arcs.md). Recall $N^2\ll n$ by intersecting the two families of circles of two pins with $D_x\le2\rho n$.

For the remaining chords, every triple of pins of mixed colors occurs on at most one chord. If there are $b\ge2R$ pins on a chord and $m$ outside its largest color, at least $b m$ ordered pairs have different colors. Thus $\gg m b^2$ ordered triples there are mixed. For $h_\ell=|P\cap\ell|$, real Szemerédi–Trotter gives
$$
                      \sum_{3\le h_\ell\le\sqrt n} h_\ell^3\ll n^2 L .
$$
So the sum of $m$ over all these chords is $O(n^2L/R^2)$. Delete all except the largest color on each chord and delete that too when its size is below $R$. This costs at most twice that sum in triples. Dividing by $n(n-1)j$ and choosing the parameters in the stated order proves the assertion.

## 3. A comparison of two sets of scales


Suppose we have nonzero complex numbers $f_x,\tilde f_x$ at pins and $h_y,\tilde h_y$ at starting targets. Tildes need not denote actual conjugation. Assume on a family of window triples, $j\le J$, that
$$
            r \frac{h_y}{f_x}+\bar r\frac{\tilde h_y}{\tilde f_x}=-1,
                           \qquad h_y\ne f_x .                            \tag{6}
$$
Suppose the colors $f_x/\tilde f_x$ satisfy the rule of §2. We claim that for any fixed $\epsilon>0$ the family has probability below $\epsilon$ when $N$ is sufficiently large and $L/N^4$ sufficiently small in terms of $\epsilon,J$.

Discard pins with $D_x>n\sqrt\rho$ at probability cost at most $\sqrt\rho$ and apply §2 with budget $\epsilon/3$. Consider the remaining pins of a color $a$. Write $k$ for their number, so $k\ge R$ whenever used. We have $\bar r=-1/(1-u)$. Equation (6) gives
$$
            u=\frac{a\tilde h_y-f_x}{h_y-f_x}.
$$
Thus the three lifted points
$$
                         (x,f_x),\quad (y,h_y),\quad (z,a\tilde h_y)
$$
are on one complex affine line of nonzero slope. For a given chord the line is the same for all its remaining pins. It contains at least $R$ of the $k$ pin points. On each such line, $y$ determines $z$ since the last height is fixed by $y$ and the slope is nonzero.

### Counting for one color

Write $s,t$ for the line populations among the $k$ pin points and the at most $n$ starting target points respectively. Count only lines carrying at least one triple. For either set of $v$ points use the [complex point-line estimate of Tóth](https://arxiv.org/abs/math/0305283), giving $O(v^2/b^3+v/b)$ lines of size at least $b\ge2$.


* For $s\le\sqrt k,t\le\sqrt n$, count at most $s t$ triples per line. The sum of $s^2$ is $O(k^2/R)$ and that of $t^2$ is $O(n^2)$ by dyadic summation, using the pin bound to count lines with $t=1$. Cauchy–Schwarz gives $O(kn/\sqrt R)$.
* For $s\le\sqrt k,t>\sqrt n$, the sum of $t$ is $O(n)$, giving $O(n\sqrt k)$. Indeed there are $O(\sqrt n)$ such lines, and applying the incidence theorem to this entire family gives the bound. Equivalently, use Cauchy–Schwarz and the fact that two lines meet in at most one point.
* For $s>\sqrt k$ we have $O(\sqrt k)$ lines and $\sum s=O(k)$ by the same argument. On one line let $I$ be the number of triples and $d_y$ the pin degrees at its starting targets. Two pins share at most $2jn\sqrt\rho$ such targets. Indeed each shared $y$ gives a unique $z$ on this lifted line, and their physical perpendicular bisector must be the line through the two pins. At the first pin, each circle and step gives at most two directed chords with that bisector, by nesting on the two semicircles as in SC §5. Therefore
$$
           I^2\le t\sum_y d_y^2\le t(I+2s^2 j n\sqrt\rho).
$$
  Summation gives $O(n\sqrt k+kn\sqrt j\,\rho^{1/4})$ triples.

Since $\sum k\le n$ and $\sqrt k\le k/\sqrt R$, the total probability after deletion is $O_J(1/\sqrt R+\rho^{1/4})$. This proves the claim with constants independent of the number of colors.

## 4. Height


Assume contrary to (3) that a family of probability at least $\delta$ has readings $g$ of height at most $H$ but rotations above $C_\delta H$. We can take $j$ bounded in terms of $\delta$ by §1. Use the sample of both roles in SC §3, under “Recovering both sets of scale values”, on this family. The argument there uses the number of successful triples and single-rotation predictions, independently of the size of the set of possible readings. We recall the output and why it applies.

Take $O_\delta(1)$ original pin and target scales as parameters. For at least half the family, at each pin and each starting target two measurements against sampled parameters with distinct rotations are available. Indeed discard vertices in either role with a single rotation repeated on $\ge\tau n$ different neighbors and vertices with fewer than $4\tau n$ neighbors, using the single-prediction estimate of SC §3 with tolerance sufficiently small in terms of $\tau,\delta$, and $\tau$ small enough in terms of $\delta$. At each remaining vertex one measurement per neighbor then gives probability $\gg\tau^2$ of two distinct rotations from two independent uniform opposite labels. Repeated sampling and averaging suffice, as each vertex accounts for probability at most $1/n$ by the pair marginals.

The two measurements recover the corresponding scale by rational operations on the parameters and the readings and their conjugates. Indeed in
$$
                    g\,q_x t_y+\bar g\,\bar q_x\bar t_y=-1,\qquad q_x=1/p_x
$$
solve two real equations in the real and imaginary parts of $q_x$ or $t_y$. The two coefficients are independent over the reals since the two corresponding $r$ values have nonreal ratio. Fix such expressions for $p_x,t_y$ on the retained family, permitting the two measurements used for a formula to be outside that subfamily.

Use SC §4 on the real and imaginary parts of the bounded number of parameters. Require all scales and denominators nonzero, all retained measurement equations above, and all (5) on triples of pins sharing two chords in the retained family.

Each individual test, with denominators cleared, uses bounded degree and real algebraic coefficients of height $O_\delta(H)$ by (5) and the bounded formulas. The actual parameters pass. The sign-pattern result there gives simultaneous algebraic solutions with all resulting scales $p'_x,t'_y$ of height $O_\delta(H)$, uniformly in the number of tests.

Set $f_x=p'_x/p_x$, $h_y=t'_y/t_y$ and use actual conjugation for tildes. Since (5) holds with the same right side before and after resampling, the colors $f_x/\bar f_x$ agree at every triple of pins sharing two chords. We have the equation of (6). If $h_y=f_x$ then $r=g t'_y/p'_x$ and $u=r/(1+r)$ has height $O_\delta(H)$, contrary to the choice of family for large $C_\delta$. This gives both parts of (6) and §3 gives the contradiction.

## 5. The field

Write $E=F\bar F$, and suppose that $K_B\not\subseteq E$. Choose an embedding $\sigma$ fixing $E$ but moving $K_B$, extending it to the normalized coordinates and their conjugates and all the scales and their conjugates. This is possible by separability or changing a transcendence basis element, then extending into $\mathbb C$. Normalize by the chosen direct similarity, which leaves $r$ unchanged.

Restrict hits $g\in F$ to triples inside $B$ losing $O(\rho)$ in probability by the marginals. Delete those with $\sigma(u)=u$. By the estimates of §1 this costs $o(1)$ for $\rho\to0$. Thus for small $\rho$ at least $\delta/2$ probability would remain. This already gives a contradiction on uniform targets and for $j>4/\delta$ by the two-partner argument.

For remaining windows put
$$
          f_x=\sigma(p_x)/p_x,\qquad \tilde f_x=\sigma(\bar p_x)/\bar p_x,
   \qquad h_y=\sigma(t_y)/t_y,\qquad \tilde h_y=\sigma(\bar t_y)/\bar t_y .
$$

Both $g$ and $\bar g$ are fixed, so $\sigma(r)=r h_y/f_x$ and similarly for $\sigma(\bar r)$. Applying $\sigma$ to $r+\bar r=-1$ gives (6), including $h_y\ne f_x$ since $u$ moves. Applying it to (5) gives the color rule since all readings and their conjugates are fixed. No interchange of $\sigma$ and conjugation is needed. Section 3 proves (4).

### Short cycles

For any family of comparisons of probability at least $\delta$, keep those in $B$. Put just the edge $x\to y$ labeled $r$ on the bipartite graph of pins and starting targets, keeping parallel edges. Use the reciprocal when traversing in reverse. Then $K_B$ equals the field generated over $\mathbb Q$ by all products on simple cycles of length $\le C_\delta$ and their conjugates, including length-two cycles. Arbitrary scales on both classes cancel from the products.

Indeed all products are in $K_B$. Prune the graph by deleting vertices with remaining edge mass below $\delta/(16n)$, leaving at least $\delta/2$ mass by the marginals and small $\rho$. Each used vertex has $\gg_\delta n$ distinct neighbors since the ordered starting pair has mass at most $1/(n(n-1))$. Each component has diameter $O_\delta(1)$ by disjointness of every third neighborhood on a shortest path. Take a shortest-path tree per component. Choose scales $p_x,t_y$ giving $g=1$ on tree edges. Each other $g$ equals a product on a cycle of bounded length. Apply (4) with tolerance $\delta/2$ to the field generated by these products, decreasing $c_\delta$ as needed.

Compare [Short cycles §4](fractional-fields.md). That statement uses the coefficients at both endpoints of the chord and does not need to adjoin conjugates. Here even the first coefficient alone suffices, in the sense of (4). No fixed bound on the number of cycles is asserted.

### Removing conjugates with enough partners

For uniform targets and for windows with $j\ge C_\delta$, (4) improves to
$$
                                  K_B\subseteq F .                         \tag{4a}
$$
Hitting families in these cases already suffice in the short-cycle statement without adjoining conjugates, by applying (4a) in the same tree normalization.

At a fixed pin $x$ put $d_a=1/(a-x)$. For distinct sites $a,b$ on a positive circle about $x$, write $g_{ab}$ for (1) on the triple $x,a,b$. Then
$$
             g_{ab}^{-1}=(d_b-d_a)/k_a,\qquad k_a=d_a p_x/t_a .
$$
Suppose two distinct starting sites $a,a'$ have two different common successful partners $b,b'$. Subtracting the two inverse readings at each start gives
$$
       \frac{k_{a'}}{k_a}
       =\frac{g_{ab}^{-1}-g_{ab'}^{-1}}{g_{a'b}^{-1}-g_{a'b'}^{-1}}
          \in F .
$$
Subtracting at the same partner after this conversion gives $g_{aa'}^{-1}\in F$, and likewise $g_{a'a}^{-1}\in F$. These are precisely the two readings used by [Short cycles §4](fractional-fields.md).

For one positive pinned circle of population $s$, let $e$ count successful ordered pairs of start and partner there. Ordered distinct starts give at least $e^2/s-e$ incidences with a common successful partner by Cauchy–Schwarz. On uniform circles removing pairs with fewer than two common partners costs at most $s^2$ incidences. Dividing by at most $s$ partners per pair leaves at least $e^2/s^2-2s$ ordered pairs. In the uniform experiment the resulting probability is at least
$$
             \frac{\sum e^2/s^3-2\sum_x D_x}{n(n-1)}
                         \ge\delta^2-O(\rho)
$$
since $\sum s=n(n-1)$ and $\sum e/s\ge\delta n(n-1)$.


In a window use only circles with $s\ge2j$. Starts with a common partner have cyclic separation less than $j$, so removing pairs with just one common partner costs at most $2sj$ incidences. Divide by at most $j$ partners per pair and keep the orientation with forward distance less than $j$. This leaves at least $e^2/(2sj)-2s$ pairs. Since $\sum e\ge\delta n(n-1)j$, summing this bound gives $\gg\delta^2 n^2j$ such pairs for $j$ sufficiently large in terms of $\delta$. Partition the forward distances by windows with lower endpoints $1,2,4,\ldots<j$. Their widths sum to less than $2j$ and all these circles qualify for each one. Some window therefore gives probability $\gg\delta^2$ of both readings in $F$.

In either case apply the two-reading field conclusion of Short cycles §4. Its smallness condition holds upon decreasing $c_\delta$ in (2), since $L\le N^4$ gives $(L\log(2L))^{2/9}/N=o(1)$ as $N\to\infty$. This proves (4a).


## 6. Consequence for additive tests


Use [Operator families §4](operator-families.md). Given finite sets $A_x,B_y\subset\mathbb C$ of common size $a$, suppose
$$
           \Pr(|A_x+r B_y|\le Ka)\ge\delta,\qquad
                   k=\log(2K),\qquad \log a\ge C_\delta k^2 ,
$$
with $K\ge1$. Under (2), with $D_0=[K_B:\mathbb Q]$, we obtain
$$
         D_0\ll_\delta k^2,\qquad
         \Pr(|A_x+r B_y|\le Ka,\ \sqrt{D_0}\,h(u)>C'_\delta k)
                          <\delta/2 .                                     \tag{7}
$$
There is **no comparison of $k^2$ with $\log n$** here. For $L\ge C_\delta k^2$ the stronger linear degree and full degree weight are already in Operator families.

Indeed prune as in that proof with losses below $\delta/8$. Every remaining component has mass bounded below in terms of $\delta$, as each used pin has $\gg_\delta n$ distinct neighbors each having mass $\gg_\delta1/n$. In each component the root construction gives scales $p_x,t_y$ for which all the $g$ lie in one number field $F$ of degree $D\ll_\delta k$ with $D h(g)\ll_\delta k$. Thus $K_B\subseteq F\bar F$ by (4) with the component tolerance. This gives $D_0\le D^2$ and hence $h(g)\ll_\delta k/\sqrt{D_0}$ in every component. Use (3) on these scales together, completing them arbitrarily elsewhere. The height threshold may be taken at least one since $\sqrt{D_0}\ll_\delta k$. This proves (7).

For uniform targets and $j\ge C'_\delta$, (4a) on each component gives $D_0\le D$, so (7) improves to $D_0\ll_\delta k$ with $D_0$ in place of $\sqrt{D_0}$ in the height bound.

## 7. Checks and open questions

The [finite check](check_one_coefficient.py) verifies (5) and the line identities with rational complex coordinates. It includes an example where the tildes cannot be replaced by conjugation, and tests both the mixed-color deletion count and the recovery from common partners. See the [output](one-coefficient-results.txt).

These examples do not certify the asymptotic estimates, the sign-pattern argument or the earlier inputs.

For bounded windows, does (4) already imply $K_B\subseteq F$ in this regime? A positive answer would remove the square in the degree bound of (7). Another question is whether $\rho$ small alone suffices in (2). The logarithm comes from summing the cost of triples of pins on a line, prior to imposing the constraints at their starting targets. None of these tests supplies the required heights, fields or small sums for a general configuration. Unrestricted sharp #604 remains open.
