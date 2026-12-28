# Fractional linear images of subfields and short cycles of rotations

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Rotation scales](rotation-scales.md) · [Rotation spaces](rotation-spaces.md) · [Checks](check_fractional_fields.py) · [Output](fractional-fields-results.txt)

## 1. A sum estimate for a fractional linear action

Let $P\subset\mathbb C$ have $n\ge3$ distinct sites and let $D_x(P)$ count the positive distances from $x$ into $P$. Put
$$
              L=\log(2n),\qquad \rho=n^{-2}\sum_{x\in P} D_x(P).
$$
Suppose a field embedding $\sigma:\mathbb Q(P,\bar P)\to\mathbb C$ satisfies
$$
               \sigma(a)=\frac{A a+B}{C a+D}
                 \qquad(a\in P),\qquad C\ne0,\quad AD-BC\ne0              \tag{1}
$$
with all denominators nonzero. We propose a bound stronger than the requested sum order in [Erdős 604](https://www.erdosproblems.com/604) on this class,
$$
                           \sum_x D_x(P)\gg n^2/(L\log(2L))^{2/9} .                  \tag{2}
$$
The implied constant is absolute. The coefficients in (1) can be arbitrary complex numbers. The embedding need not commute with complex conjugation.

One example is a set of distinct sites $(s-a)^{-1}$ as $s$ ranges over a finite subset of a subfield $F\subset\mathbb C$, with $a\in\mathbb C\setminus F$. Take an embedding fixing $F$ and moving $a$, extending to include the conjugate sites. On these coordinates it is $z\mapsto z/(1+(a-\sigma(a))z)$. More generally one can compose the example with any direct similarity. No bound on the degree of $F$ is needed.

Here is a consequence with no assumption on the sites. Write $B_0=\{x:D_x(P)\le n/10\}$ and, for distinct $b,c\in B_0$, put
$$
             K_{B_0}=\mathbb Q(w_x,\bar w_x:x\in B_0),
                   \qquad w_x=(x-b)/(c-b).
$$
This field does not depend on the normalizing pair. Take any $0<\delta<1$. If $\rho\le c_\delta/(L\log(2L))^{2/9}$ and at least $\delta n$ sites lie in the image of $F\cup\{\infty\}$ under one complex fractional linear bijection, then
$$
                                K_{B_0}\subseteq F .                      \tag{3}
$$
In particular $F$ need not be stable under conjugation. We prove (3) in §3. Section 4 uses it to show that **every dense family of comparisons** in the window or uniform experiment generates the whole field $K_{B_0}$ by products around cycles of bounded length. The cycles cancel arbitrary pin and target scales.

## 2. The second coordinate on a circle

Lift each label $a$ to
$$
                         Q_a=(\bar a,\sigma(\bar a))\in\mathbb C^2 .
$$
For a positive squared radius $R$ at a pin $x$, and any target $y$ on the circle, (1) gives
$$
 \begin{aligned}
        \sigma(\bar y)-\sigma(\bar x)
          &=\frac{\sigma(R)}{\sigma(y)-\sigma(x)}
            =h_{x,R}(\bar y-\bar x)(Cy+D),\\
        h_{x,R}&=\frac{\sigma(R)(Cx+D)}{(AD-BC)R}\ne0 .
 \end{aligned}
$$
Thus all lifted targets of this circle lie on the complex affine line
$$
              v=m u+b,\qquad m=h_{x,R}(Cx+D),\qquad
              b=\sigma(\bar x)-m\bar x+h_{x,R} C R                        \tag{4}
$$
in coordinates $(u,v)$. Indeed $(\bar y-\bar x)(Cy+D)=(Cx+D)(\bar y-\bar x)+CR$. For a fixed pin $x$ and this line, the slope determines $h_{x,R}$ and the intercept then determines $R$ since $C\ne0$. In particular **at most one circle per pin** is assigned to any one line. The line need not contain $Q_x$.

### Counting the incidences

For an integer $T\ge3$, count incidences on circles with at least $T$ targets. Assign each such circle to its unique line in (4). Write $s$ for the population of a line among the $Q_a$. By the [complex point-line theorem of Tóth](https://arxiv.org/abs/math/0305283), the number of lines of population at least $h\ge2$ is $O(n^2/h^3+n/h)$.

For one line, let $m_0$ count the assigned circles and $I$ their incidences with the $s$ physical targets of that line. Each circle is distinct, any two meet at most twice and at most one passes through three distinct points. Apply the [Pach–Sharir point-curve incidence theorem](https://math.nyu.edu/~pach/publications/incidences.pdf) for three degrees of freedom. It gives
$$
                  T m_0\le I\ll s^{3/5}m_0^{4/5}+s+m_0.
$$
For sufficiently large $T$ absorb the last term and substitute $m_0\le I/T$ to obtain $I\ll s^3/T^4+s$. Thus the range $T\le s\le\sqrt n$ costs
$$
                            O(n^2 L/T^4+n^2/T^2)                           \tag{5}
$$
in total by dyadic summation. Counting only triples of targets, via $\sum_l\binom l3\le\binom s3$ for the circle populations $l$ on one line, would give $I\ll s^3/T^2$. That already yields the requested $n^2/\sqrt L$ sum on this class.

For $s>\sqrt n$ use the one-circle-per-pin property. Among the at most $n$ assigned circles, any pair meets in at most two sites. The incidence count is $O(s+n\sqrt s)$ by Cauchy–Schwarz on the target degrees $d_a$, since $\sum d_a(d_a-1)=O(n^2)$. In a dyadic range with population comparable to $s$ the number of lines is $O(n/s)$. Thus all these large lines cost $O(n\log(2n)+n^{7/4})$ incidences. The remaining circles, those with fewer than $T$ targets, cost at most $T\sum_x D_x(P)$.

Already (5) with $T=\lceil C_1 L^{1/4}\rceil$ gives a sum $\gg n^2/L^{1/4}$ on choosing $C_1$ sufficiently large.

### Reducing the logarithm in the point-circle bound

Here are details for the stronger estimate used in (2). The input for $k$ points and $m$ distinct circles is the classical bound recorded with references in [Sharir–Zahl, Remark 3.2](https://arxiv.org/pdf/1604.07877#page=14),
$$
 I\ll k^{6/11} m^{9/11}\log^{2/11}(2m)+k^{2/3}m^{2/3}+k+m .             \tag{5a}
$$
We use the circle-specific bound quoted there. Their general algebraic-curve theorem with $m^\epsilon$ instead gives a slightly weaker result. We reduce to $m$ polynomial in the richness before applying (5a).

Fix the $s$ physical points of a line and the circles assigned to it with between $b$ and $2b$ targets, for a large dyadic threshold $b\le s$. Parameterize a circle by $(u,v,w)$ in its equation
$$
                      X^2+Y^2+uX+vY+w=0 .
$$
Each physical target gives a plane in this real three-dimensional parameter space. No three such planes have a line in common, since no three distinct targets lie on more than one circle, and solving the linear equations for three collinear targets is inconsistent.

Put $k=\min(s,b^3)$. If $s>k$ use a $1/r$-cutting for these planes with $r=\lceil s/k\rceil$. By [Chazelle, *Cutting Hyperplanes for Divide-and-Conquer*](https://www.cs.princeton.edu/~chazelle/pubs/CuttingHyperplanes.pdf), there are $O((s/k)^3)$ closed, possibly unbounded, three-dimensional simplices covering the space with at most $k$ planes cutting each interior. Assign each circle parameter to one containing simplex. Parameters assigned to vertices cost $O((s/k)^3 b)=O(s^3/b^8)$ incidences, by distinctness. At any point in the relative interior of a positive-dimensional face, every incident plane either contains the whole face or cuts the simplex interior. Indeed if the plane is nonconstant on the face, the affine equation has both signs on the face and thus both signs in the interior. At most two target planes contain a given positive-dimensional face. Thus for every remaining circle in the simplex at least $b-2$ incidences are among the at most $k$ targets cutting its interior. If $s=k$ simply use all the targets and one group, without a cutting.

For each group of $m$ remaining circles, write $I$ for the incidences with its at most $k$ designated targets. We have $m\le I/(b-2)$ and $m\le k^3$ by counting triples. In particular $\log(2m)\ll\log(2b)$ when $m>0$. Substituting into (5a) and absorbing the last term gives
$$
               I\ll k^3 b^{-9/2}\log(2b)+k^2 b^{-2}+k .
$$
This bounds the full incidence count of the group up to a constant since each circle has at most $2b$ targets. For $k=b^3$ the first term dominates both others. Summing over the simplices and including the vertex cost, or using the displayed bound directly when $k=s$, gives in both cases
$$
                      O(s^3 b^{-9/2}\log(2b)+s^2 b^{-2}+s).
$$
Sum over dyadic richness thresholds starting at $T$ and then over dyadic ranges of $T\le s\le\sqrt n$. The last term costs $O(s\log(2s/T))$ per line, so contributes $O(n^2/T^2)$ after geometric summation. The other terms give a total bound
$$
                   O\big(n^2 L T^{-9/2}\log(2T)+n^2/T^2\big)              \tag{5b}
$$
including the last term. Take $T=\lceil C_1(L\log(2L))^{2/9}\rceil$ with $C_1$ sufficiently large. For large $n$, (5b) and the large lines together account for less than half the $n(n-1)$ incidences. This proves (2), with bounded $n$ covered by reducing the constant.

## 3. Passing from a projective copy to normalized coordinates

We give details ensuring that (3) includes the conjugates of the sites. First suppose a subset $S$ of size $s\ge\delta n$ is in one affine copy of $F$. After a direct similarity take $S\subset F$. Such a similarity does not affect the normalization in §1.

For any distinct $x,y,z\in S$ with $|z-x|=|y-x|$,
$$
                    \frac{\bar z-\bar x}{\bar y-\bar x}
                          =\frac{y-x}{z-x}\in F.
$$
Hence on each circle at a pin in $S$ the conjugates of all the targets in $S$, together with the conjugate pin, lie on an affine $F$-line. Regard the conjugate sites as points in a finite-dimensional vector space over $F$ by taking an $F$-basis of their span. Collinearities and noncollinearities are preserved on extending scalars to $\mathbb C$ by the minor test and then projecting generically to $\mathbb C^2$, since there are only finitely many tests. Consequently the number of lines of population at least $h\ge2$ is $O(s^2/h^3+s/h)$.

For any integer $T\ge3$, circles with fewer than $T$ targets of $S$ use at most $T\rho n^2$ ordered arms within $S$. The other arms have their conjugate pairs on lines with at least $T$ sites. If the largest line has $b_*$ sites, summing the squares of line populations by dyadic ranges gives
$$
                       s(s-1)\le T\rho n^2+O(s^2/T+s b_*).
$$
Thus $b_*\gg s$ for sufficiently large fixed $T$ and small $\rho$ in terms of $\delta$. This step only needs $\rho$ below a fixed constant depending on $\delta$.

Normalize at two distinct sites from that line. Their fellow sites have coordinates in $F$ since $S\subset F$, and conjugate coordinates in $F$ by the affine line. Each pin with $D_x(P)\le4\rho n$ sees three of those sites on one positive circle, as soon as $b_*>8\rho n+1$. Such pins account for at least $3n/4$ sites. The circumcenter and its conjugate belong to $F$. Indeed in normalized coordinates the center $X$ satisfies
$$
           (\bar a-\bar c)X+(a-c)\bar X=|a|^2-|c|^2
$$
for two choices of $a$ among the three targets with $c$ the third. The determinant is nonzero by noncollinearity. Repeating on the recovered sites gives all of $B_0$. Changing the normalizing pair within $B_0$ now uses only field operations, proving the desired inclusion.

For a general fractional linear image of $F\cup\{\infty\}$, a map with pole at infinity already gives an affine copy on finite images. Otherwise compose with a direct similarity on the output to write it as $s\mapsto 1/(s-a)$. If $a\in F$ we again have an affine copy of $F$ on finite images. If $a\notin F$ take an embedding fixing $F$ and moving $a$. Such an embedding exists by separability in the algebraic case and by changing a transcendental generator in the other case. Extend it to include the conjugates by taking a transcendence basis and then extending over algebraic elements into $\mathbb C$ (equivalently extend to an automorphism of $\mathbb C$ by matching transcendence bases). The transformation in §1 verifies (1), including at zero, the possible image of infinity. By (2) on this subset,
$$
                    \sum_x D_x(P)\gg (\delta n)^2/(L\log(2L))^{2/9},
$$
contrary to $\rho\le c_\delta/(L\log(2L))^{2/9}$ for suitably small $c_\delta$. This proves (3).

## 4. Generating the field by products around short cycles

Use the two experiments of [Rotation scales §1](rotation-scales.md). Draw $x,y$ uniformly distinct in $P$, and take $z$ uniformly on the positive circle at $x$ through $y$, or take a uniform step $d\in[j,2j)$ to a successor of $y$ counterclockwise, using circles with at least $2j$ sites for this second rule. Here $1\le j\le1/\rho$ is integral. Take **any** family of distinct-site triples of probability at least $\delta$, with the unused draws counted as misses. Keep just its triples inside $B_0$.

Form a bipartite multigraph on pin and target copies of $B_0$. Each retained triple supplies two edges, with labels in $K_{B_0}^\times$,
$$
   x\longrightarrow y:\ r(u),\qquad
   x\longrightarrow z:\ r(1/u),\qquad
       u=\frac{z-x}{y-x},\quad r(v)=\frac{v}{1-v}.                         \tag{6}
$$
Traversing an edge backwards uses the reciprocal label. The product around a cycle is unchanged if one multiplies every edge label from $x$ to $a$ by $p_x/t_a$, with arbitrary nonzero complex scales on the two vertex classes.

**Claim.** If $\rho\le c_\delta/(L\log(2L))^{2/9}$ for a sufficiently small constant, then
$$
          K_{B_0}=\mathbb Q\big(\text{cycle products of length }
                                        \le C_\delta\big),                \tag{7}
$$
using simple cycles and allowing the length-two cycles on parallel edges. There is no finiteness assumption on the degree of $K_{B_0}$, nor any bound on the number of rotations used.

### A component of bounded diameter

All three marginals in the uniform experiment are uniform on $P$. This holds also for the window after setting $z=y$ on unused draws, since each step permutes a circle. Thus the restriction to $B_0$ costs at most $30\rho$ in probability. Repeatedly delete all remaining triples at a pin or target vertex incident with less than $\delta/(16n)$ probability mass, counting both endpoint roles for a target. The loss is at most $\delta/8$. The surviving mass is at least $\delta/2$.

For a given pin and target the mass of triples using that pair in either endpoint role is at most $2/(n(n-1))$ by the pair marginals. Each used vertex therefore has $\gg_\delta n$ distinct neighbors. In particular there are $O_\delta(1)$ components and the diameter of each is $O_\delta(1)$, since every third vertex on a shortest path has a disjoint neighborhood from the others selected. Choose a component of mass $\gg_\delta1$ and take a spanning tree of bounded depth from shortest paths.

Let $F$ be the right side of (7), taking $C_\delta$ larger than twice this depth plus one. Starting at the root with scale one choose vertex scales $p_x,t_a$ so every scaled edge label on the tree is one. Each other scaled label now belongs to $F$, since it is a product around its fundamental cycle. In particular for each triple of the component we have in $F$ the two coefficients
$$
                         g=r(u)p_x/t_y,\qquad g'=r(1/u)p_x/t_z.
$$

### The projective lines of the component

Regard $\mathbb C^2$ as a vector space over $F$. Assign the projective representatives
$$
                   P_x=p_x(1,x),\qquad T_a=t_a(1,a)
$$
to the pins and targets. By (6),
$$
                              P_x+gT_y+g'T_z=0 .
$$
Thus each triple lies on a projective $F$-line. Among the at most $2n$ points merge identical projective points. The two copies of one site may still be distinct, but on a line supporting a triple the physical coordinates are injective. Indeed two representatives from the triple are independent even over $\mathbb C$ in the original two coordinates. So their complex linear combinations give different ordinary projective images for different projective coefficient pairs over $F$. The physical sites on this line belong to one fractional linear image of $F\cup\{\infty\}$ by taking the ratio of the second and first coordinates.

The number of lines with population at least $h\ge2$ is $O(n^2/h^3+n/h)$, by taking an $F$-basis of the span of all representatives, extending scalars, projecting generically to three complex coordinates and taking a projective chart, as in [Rotation spaces §5](rotation-spaces.md). We claim some line supporting a triple has $\gg_\delta n$ sites. Otherwise if $b_*$ is their maximum population, the starting pairs on lines of population above a fixed $R\ge2$ have probability
$$
                              O(1/R+b_*/n)
$$
by the same sum of squares as in §3.

For lines with population at most $R$, each ordered target pair is used with at most $R$ distinct pins since its two representatives fix the line. In the window experiment their probability is $O(R/n+(Rj\rho^2)^{1/3})$ by [Consecutive chords (3)](arcs.md). In the uniform experiment there are at most $Rn^2$ such triples. The sum of squares of the individual sampling masses over all triples is $\rho n^2/(n(n-1))^2$ since a circle of size $s$ gives $s^2$ draws of mass $1/(s n(n-1))$. Cauchy–Schwarz gives probability $O(\sqrt{R\rho})$. Taking $R$ sufficiently large in terms of $\delta$ and then $\rho$ sufficiently small proves the claim.

Apply (3) to the line just found, with the threshold on $\rho$ chosen for its guaranteed fraction of the sites. This gives $K_{B_0}\subseteq F$. The reverse inclusion follows from (6) in the normalized coordinates. This proves (7).

### A test without specified cycles

Even if the family uses sites outside $B_0$, suppose its two scaled labels on each triple belong to some subfield $F'\subseteq\mathbb C$, with one scale per vertex in each role. The scales themselves may lie outside $F'$. Then $K_{B_0}\subseteq F'$ by (7), since the cycles cancel the scales. Conversely taking scales one on triples within $B_0$ always uses labels in $K_{B_0}$. This identifies the smallest possible field in this dense regime.

## 5. Scope and verification

The [finite check](check_fractional_fields.py) and [saved output](fractional-fields-results.txt) test (4), including a noncommuting embedding, and the field and scaling of cycle products on a small grid. They do not verify the asymptotic estimates.

The factor $L$ in §2 comes from allowing the same normalized incidence bound on every dyadic range of line populations up to $\sqrt n$. Can the estimate on such images be strengthened beyond (2)? The field equality (7) imposes no bound on the heights of the edge labels in general. The unrestricted sharp estimate of [Erdős 604](https://www.erdosproblems.com/604) remains open.
