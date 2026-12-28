# Recovering a site from eight pins by two triples of reflections

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Consecutive chords](arcs.md) · [Three reflections](chord-triangles.md) · [Random pins](random-pins.md) · [Exact checks](check_short_frames.py) · [Output](short-frames-results.txt)

## 1. An arbitrary set of pins

For a set $P$ of $n\ge3$ distinct real planar points let $D_x(P)$ count positive distances from $x$ to $P$. Put $M=\max_{x\in P}D_x(P)$. There are absolute $c,C>0$ with the following proposed property. If $M\le cn$, take **any** subset $X\subset P$ of size
$$
                       s\ge C(1+M^2/n).                                   \tag{1}
$$
Then every site is determined by the coordinates of at most **24 members of $X$** and a bounded number of the original pinned equalities. Its coordinates are ratios of integer polynomials in those inputs with nonzero denominators and absolute bounds on degree and coefficient sums. Only finitely many formulas are needed independently of the configuration. The choices of inputs and comparisons can depend on the site and configuration.

In particular, on a hypothetical failure of the maximum-pin bound in [Erdős 604](https://www.erdosproblems.com/604), **any** subset of size $\lceil n/\log(2n)\rceil$ suffices for large $n$. One could use even smaller subsets by (1). Under failure of the sum bound the same conclusion holds on a subset of size $(1-o(1))n$, using its own size for $n$. Indeed if $\rho=n^{-2}\sum_xD_x(P)=o(1/\sqrt{\log(2n)})$, discard pins with $D_x(P)>n\sqrt{\rho/\sqrt{\log(2n)}}$. The discarded fraction is $o(1)$ and the remaining maximum satisfies the required bound.

[Random pins](random-pins.md) uses fewer known sites in regimes where the sample there is smaller than (1). It needs a random choice and the degrees of its coordinate formulas can grow with $n$. The present argument is local, works for **every** choice, and keeps absolute arithmetic complexity. It gives a height consequence and an agreement bound for coordinate fields in §5. None of the arithmetical estimates for grids are needed.

## 2. Two lines from the pins

We first work with arbitrary finite sets of pins $X$ and targets $Y$ of sizes $s,t$, possibly overlapping. For distinct targets $y,z$ write $\ell_{yz}$ for their perpendicular bisector. Say that $(x,y)$ gives a line if there are distinct targets $y,z,w$ on a positive circle about $x\in X$, with
$$
            |X\cap\ell_{yz}|,\quad |X\cap\ell_{zw}|,\quad
                      |X\cap\ell_{wy}| \ \ge2 .                             \tag{2}
$$
We may also use targets from a prescribed larger set in this definition. The condition gives the line $xy$ from at most **four** pins. Indeed, use $x$ and one other pin on each of the three axes. As in [Three reflections §2](chord-triangles.md), reflect successively in $\ell_{yz},\ell_{zw},\ell_{wy}$. The composition fixes $x$ and $y$ and has determinant $-1$, so it is reflection in $xy$. Each axis is known from the two pins on it.

A site $y$ for which we get two distinct such lines is recovered by intersection from at most **eight** pins. These instructions use only equality of the distances from the two pins on each axis to the corresponding two targets. They work even if there are extra equalities in another realization by distinct sites fixing the indicated pins. Indeed the new bisectors must still be the lines through the same two pins and the composition still fixes the new $y$. Throughout the note an instruction may use labels of other targets without any of their coordinates being supplied.

To see the arithmetic bound, reflection in the line through $x$ along $v\ne0$ is
$$
            p\longmapsto x+\left(2vv^{\mathsf T}/(v^{\mathsf T}v)-I\right)(p-x).
$$
For the composite take any nonzero row of its linear part minus $I$ as a normal to the fixed line through $x$. The formula for intersection uses an invertible two-by-two matrix. This proves the constant complexity and finite list assertions for these sites.

## 3. An incidence estimate for the other targets

Suppose no $y\in Y$ gives two distinct lines in §2 with pins in $X$. Use any selection of nonzero arms $(x,y)\in X\times Y$. Let $e$ be the number selected and $m$ the number of distinct pairs of a pin and a radius on these arms. We claim
$$
                e\ll m+t+(tm)^{2/3}+\sqrt{stm}.                            \tag{3}
$$

Work in circular order on each selected pin and radius, using only selected targets on it. Circles with at most two selected targets cost at most $2m$. On every other one, for each selected $y$ consider the next two targets $z,w$. If (2) fails one of the three edges of this triangle has a unique bisecting pin in $X$. Charge it to that directed arc, using the step-one arcs from $y$ to $z$ and $z$ to $w$, and the step-two arc from $y$ to $w$. Each directed arc receives at most three charges.

The number of such arcs with a unique bisecting pin is $O(t+(tm)^{2/3})$. This is the simple crossing-number argument of [Consecutive chords §2](arcs.md). For clarity retain each target independently with probability $1/2$. Draw these arcs if their endpoints are kept and any intervening selected target is not. Each survives with probability at least $1/8$. The surviving arcs have disjoint interiors on each circle and multiplicity at most two per unordered pair, since the pin is unique. Other retained vertices lying on the arcs are bypassed in small neighborhoods as in that argument, giving $O(m^2)$ crossings since two distinct circles meet at most twice. Keep one arc per unordered pair and apply the simple crossing lemma on at most $t$ vertices. The expected count gives the assertion.

For the remaining arms the line $xy$ is fixed for each $y$. For each line $\ell$ so used write $b_\ell$ for the number of assigned targets on it and $h_\ell$ for its number of pins. Write $m_x$ for the number of selected radii at $x$. For $h_\ell\ge2$, let $a_{\ell x}$ count these remaining arms at $x\in X\cap\ell$ with target assigned to $\ell$. We have $a_{\ell x}\le b_\ell$ and $a_{\ell x}\le2m_x$. Thus
$$
 \left(\sum_{\ell:h_\ell\ge2}\sum_{x\in X\cap\ell}a_{\ell x}\right)^2
 \le\left(\sum_\ell b_\ell\right)
     \sum_{\ell:h_\ell\ge2} h_\ell \sum_{x\in X\cap\ell}
                                          \frac{a_{\ell x}^2}{b_\ell}
 \le 4tsm .
$$
Indeed at a fixed $x$ the sum of $h_\ell-1$ on these lines is at most $s-1$, by uniqueness of the line to any other pin. Lines with just one pin cost at most $t$. This proves (3). In particular the argument includes sets $X$ lying entirely on a line.

## 4. Completing the recovery

Apply (3) to all nonzero arms from $X$ to the set $Y\subset P$ of sites for which the eight-pin construction does not work, allowing all of $P$ as targets in §2. Here $e\ge(s-1)t$ while $m\le sD$, where
$$
                          D=s^{-1}\sum_{x\in X}D_x(P).
$$
For $s$ above an absolute constant we can absorb the $O(t)$ term. One of the other three terms must dominate, yielding
$$
                       t\ll D+D^2/s .                                     \tag{4}
$$
Thus under (1), for $c$ small and $C$ large, at least $3n/4$ sites are recovered by intersection. Every remaining pin is the circumcenter of three of them since it has at most $M$ positive radii. They are noncollinear, so one last two-by-two solve proves §1. We used at most $3\cdot8=24$ known sites and at most $3\cdot12+2=38$ pinned equalities for one output. The choices described here are certified by positive equalities alone.

One also obtains a two-set alternative. Use $s$ sufficiently large and $t$ arbitrary. If no target is recovered from two lines and all nonzero arms are counted, then
$$
           \sum_{x\in X}D_x(Y)\gg\min(st,s^{3/2}\sqrt t).                   \tag{5}
$$
In particular (5) holds if the coordinates of every target lie outside the finite list of rational constructions from eight pins. In (4)–(5) one can restrict the count to selected arms of size at least $\gamma st$ with fixed $\gamma>0$, using the selected pin counts and allowing dependence on $\gamma$ also in the lower threshold on $s$. This follows directly from (3).

## 5. Fields and heights

All statements apply in any coordinates related to the original configuration by a common similarity. Write $K=\mathbb Q(P)$ for the field generated by both real coordinates of every site in the chosen system. Under §1 we have $\mathbb Q(X)=K$. In particular a proper subfield contains both coordinates of at most $O(1+M^2/n)$ sites. Any two distinct field embeddings of $K$ in $\mathbb C$ can agree on the two coordinates of at most that many sites. No compatibility between an embedding and complex conjugation is required in real coordinates.

For example take $a$ sites at each of which the pair of coordinates generates a field of degree at most $d<\infty$ over $\mathbb Q$. Then either $[K:\mathbb Q]\le d$ or
$$
                       a\ll d(1+M^2/n).                                   \tag{6}
$$
Indeed if $a$ is at least the threshold (1) the full field is a number field. Suppose its degree $b$ exceeds $d$. Take two uniformly sampled distinct embeddings without replacement. At any of the $a$ sites of individual degree $f\le d$, the probability of agreement is $(b/f-1)/(b-1)\ge1/(2f)$ since $f$ is a proper divisor of $b$ and each embedding of the smaller field has $b/f$ extensions. Compare the mean number of agreements to the preceding bound. When $a$ is smaller than the threshold the inequality is automatic. The argument works over any real base field in place of $\mathbb Q$, by considering embeddings over that base.

Suppose instead that $s$ sites satisfying (1) have algebraic coordinates of absolute multiplicative height at most $H\ge2$. Then all sites are algebraic of height $H^{O(1)}$, with absolute exponent. Indeed the usual inequalities for absolute heights of algebraic numbers give
$$
             H(a/b)\le H(a)H(b)\quad (b\ne0),\qquad
             H(a+b)\le 2H(a)H(b).
$$
These follow from the product formula and local triangle inequalities as in [Recovering sites from rotations §5](effective-lines.md). One can work in the joint number field of all inputs. The constant number of field operations in §2 and §4 suffices. This conclusion concerns individual heights and does not bound a common denominator by the same expression.

### A bounded-degree model from a small parametrized set

Suppose that the coordinates of the $s$ known sites of (1) are rational functions of $r$ real parameters. In numerator and denominator take integer polynomials of degree at most $b$ with coefficient sum at most $H\ge2$. The parameters can have arbitrary height or be transcendental. All denominators are nonzero. Then the **whole configuration** has a model preserving the order of all distances including ties and the orientation signs of all triples, in a real number field of degree $O_{r,b}(1)$ with individual absolute multiplicative heights at most $H^{O_{r,b}(1)}$.

Indeed substitute into the recovered coordinates. Degrees are $O(b)$ and coefficient sums $H^{O(1)}$, using absolute bounds on the number of inputs and operations. Impose the signs of all output denominators and the original denominators, of all squared distance differences including comparison to zero, and of the signed area determinants. Clear by squared common denominators on each test. The resulting degrees and coefficient sums still have the same bounds. Apply the [fixed-variable sign lemma](specialization.md#1-specialization-with-bounded-degree-and-polynomial-height), whose bounds are independent of the number of tests, and use the preceding height estimates on the evaluated formulas.

For example, in the maximum-pin failure regime it would suffice to find $\lceil n/\log(2n)\rceil$ sites lying in **one** progression $a+\sum_{i=1}^k[-n^A,n^A]_{\mathbb Z}v_i$ with fixed $k,A$ and arbitrary real vectors. This would give bounded degree and polynomial individual heights on the other sites too, in a model preserving all the indicated signs. It does not put those sites in the progression.

### An obstruction using local rules of bounded size

For each site, the supports of its valid instructions using at most 24 known sites form a family of sets meeting every requirement of §1 in the following sense. Every $X$ as in (1) **contains** some support. Consequently, provided $s_0=\lceil C(1+M^2/n)\rceil\le n/2$, each site has $\gg n$ pairwise disjoint supports avoiding that site. Simply remove each support after choosing it, starting without that site and proceeding while at least $s_0$ candidates remain. Each removes at most 24 sites. This counts disjoint sets of coordinate inputs. The auxiliary point labels certifying comparisons need not be disjoint.

## 6. Verification and remaining question

Run [the exact checks](check_short_frames.py) and compare the [saved output](short-frames-results.txt). They test the composition of three reflections, the two-line solve, the final circumcenter and the exceptional-arc and line counts on small configurations. They do not prove the incidence bound or give a useful numerical constant in (1).

The proof uses no upper bound on the number of times a recovered site is supplied by a particular **auxiliary** label. It also leaves the individual heights of the known sites unrestricted. One question is whether these short instructions can force small height or a common denominator on almost all sites after a similarity, even if the initial sites themselves have large height. The unrestricted sharp pin estimate remains open.
