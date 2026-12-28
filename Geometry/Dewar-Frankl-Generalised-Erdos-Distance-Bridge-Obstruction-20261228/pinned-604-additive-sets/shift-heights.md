# Recovering shifts of bounded height from repeated pinned lengths

**28 December 2026 · Proposed proof for independent review**

[Grid problem](README.md) · [Field cosets](field-cosets.md) · [Step heights](step-heights.md) · [Checks](check_shift_heights.py) · [Output](shift-heights-results.txt)

## 1. An effective version of the single-coset conclusion

Use $K=\mathbb Q(\sqrt{-d})$ in the plane for a positive squarefree integer $d$. Write coordinates in the basis $1,\sqrt{-d}$. The height $h$ of $(a+b\sqrt{-d})/c$ is the maximum of $|a|,|b|,c$ in relatively prime integer coordinates with $c>0$. Put $h=\infty$ outside $K$. Use the same definition on rationals, and the largest entry height on rational matrices.

Let $P$ consist of $n$ distinct points partitioned into $m$ nonempty sets
$$
                    P_i\subset a_i+C_i[N_i]^2
$$
in these coordinates, with the shifts $a_i$ **arbitrary real vectors**, $C_i$ invertible rational matrices, $[N]=\{0,\ldots,N-1\}$. A common similarity before specifying the grids is allowed. Assume
$$
 \begin{gathered}
               B=\sum_i N_i^2\le n^{1+o(1)},\qquad
                         m\le n^{1/3-\epsilon},\\
             H\ge\max\{2mB/n,\ d,\ \max_i h(C_i)\}.
 \end{gathered}                                                            \tag{1}
$$
For each fixed $\delta,\epsilon>0$ and sufficiently large $n$, we propose the following. There are an absolute $A$ and a constant $C_\delta$ such that if at least $\delta n^2$ directed arms satisfy
$$
                  h(y-x)>L_0=n^A H^{C_\delta\log^2(2m)},                  \tag{2}
$$
then
$$
                         \sum_xD_x(P)\gg_{\delta} n^2.                     \tag{3}
$$
The large-$n$ threshold can depend on the rate in (1).

In particular if the sum is $o(n^2)$, then after one translation **all but any prescribed fixed fraction** of the points have height at most $L_0$ for the corresponding $\delta$. Take a pin missing fewer than $\delta n$ targets in this height test. One can keep whole pieces by increasing $A,C_\delta$, since adding any difference within a piece costs at most another factor $nH^{O(1)}$. For $H=(\log n)^{O(1)}$ the bound on height is polynomial in $n$. In general $H=n^{O(1)}$ gives $\exp(O_\delta((\log n)^3))$ for fixed implied exponent. These are individual bounds with no common denominator assumed.

The main issue in [Field cosets §5](field-cosets.md) is that small-height scalars do not form a field. We recover a genuine vector space on a large set of arms. Repeated pinned lengths yield small-coefficient linear equations between sites. A single piece and a logarithmic number of additional points generate many sites by short chains of equations. The resulting linear system has only logarithmically many variables, so rational elimination can distinguish a large displacement from a bounded one. We can then use the line estimate of [Field cosets §3](field-cosets.md). The other input is the uniform conic estimate in [Shift incidences §2](shift-incidences.md). No general plane distance estimate is assumed.

## 2. A large displacement forces a small rotation or reflection

Fix a pin $x$ and two target pieces $i,j$. Use the variables $v,w$ of [Field cosets §2](field-cosets.md) for the two grid indices. We count equal radii only on arms satisfying (2), calling them large arms. For sufficiently large absolute $A$ and baseline $C_\delta$ the following holds.

Apart from $O_\sigma(N_i B^\sigma)$ ordered comparisons, all matches for these fixed pieces and pin lie on at most two rational affine maps $w=Rv+b$. Each is an identity of squared lengths with $R$ invertible. To see this write the length equation as
$$
 v^T C_i^T G C_i v-w^T C_j^T G C_j w
       +\lambda\cdot v+\mu\cdot w+c=0,\qquad G=\operatorname{diag}(1,d).
$$
If the solution vectors $(v,w)$ affinely span four dimensions, five of them determine $\lambda,\mu,c$ by a nonsingular rational system. Each of these coefficients then has height at most $(nH)^{O(1)}$ by minors of fixed size since $N_i,N_j\le n$ eventually. But $\lambda=2 C_i^T G(a_i-x)$, so $a_i-x$, and hence every displacement $a_i+C_i v-x$, would also have height at most $(nH)^{O(1)}$. This contradicts (2) when at least one such arm is present.

Thus there is a nontrivial rational affine constraint $\alpha^T v-\beta^T w=c_0$. We also have a rational quadratic equation with the displayed quadratic part. Indeed the real affine coefficients solving the linear constraints imposed by the actual solutions can be replaced by a rational solution of that consistent system. Now slice as in Field cosets §2. If $\beta=0$ then $\alpha\ne0$, giving the same $O_\sigma(N_i B^\sigma)$ conic count. With $\beta\ne0$, the quadratic part left after completing the square in the free coordinate of $w$ is proportional to
$$
                  C_i^T G C_i-\frac{\alpha\alpha^T}
                              {\beta^T(C_j^T G C_j)^{-1}\beta}.
$$
It is nonzero even when $\alpha=0$. The nonsingular slices, the exceptional slices and the nonsquare case give exactly the stated error. The possible two affine maps in the remaining case must be tested in the **original** real equation. Each contributes $O(N_i)$ solutions or is an identity. In the latter case the linear and quadratic terms give
$$
               z-x=U(y-x),\qquad U=C_j R C_i^{-1},\qquad U^T G U=G .        \tag{4}
$$

Let $q$ be the least positive integer with $qR$ integral. The integer $v$ for which $Rv+b$ is integral lie in one coset of a lattice of index at least $q$, if there are any. Indeed the finite subgroup $R\mathbb Z^2\bmod\mathbb Z^2$ has exponent $q$, and its order is the index. Projection onto one coordinate and counting in the fibers gives $O(N_i+N_i^2/q)$ points in the box, by the two steps whose product is that index. Discard the maps with $q>C'_\delta H$ for a sufficiently large constant. Over all pins and piece pairs, all exceptional or discarded comparisons now cost
$$
       O_\sigma\left(n B^\sigma m\sum_i N_i\right)
                    +O\left(\frac{nm B}{C'_\delta H}\right)
                             <\delta n^2/16                                \tag{5}
$$
by (1), taking $\sigma$ sufficiently small and then $n$ large.

Every surviving $R$ has real entries bounded in magnitude by $H^{O(1)}$ since $R=C_j^{-1}UC_i$ and $U$ preserves $G$. The denominator bound gives entry heights at most $H^{O_\delta(1)}$ and the same holds for $U$. This use of the index avoids a factor polynomial in $n$ in each rotation when the step heights and number of grids are small.

## 3. Generating many points from few starting values

Start from the symmetric family of large arms. For every failed comparison of distinct large arms in (5), delete the first arm and its reverse. At least $7\delta n^2/8$ ordered arms remain. At each pin and squared length with any arms remaining, choose a reference target. Relate the displacement of each target to this reference by a surviving matrix (4), using the identity for the reference. Split the targets by the sign of that determinant. For any two distinct targets $y,z$ in one group the ratio of their maps is a direct isometry defined over $K$, so in complex notation
$$
              z=(1-u)x+uy,\qquad u\in K,\quad |u|=1,\quad
                           u\ne1,\quad h(u)\le H^{O_\delta(1)}.           \tag{6}
$$
Indeed the relative matrix preserves $G$, has determinant one and its value at 1 gives this multiplier. The bounds on its entries follow by fixed-size arithmetic over the rationals. Groups will only shrink below, so the reference may later be deleted.

Write $S=\sum_x D_x(P)$. There are at most $2S$ groups. Assume $S$ is smaller than a sufficiently small fixed multiple of $n^2$ depending on $\delta$, since otherwise (3) holds. Regard the remaining arms as edges in a simple undirected graph, remembering their groups separately at each end. Iterate the following deletions until neither applies.

* Remove a vertex of degree less than $\gamma n$, where $\gamma=\delta/16$.
* If a group contains only one surviving arm, remove the corresponding edge in both directions.

These deletions cost at most $2\gamma n^2+4S$ ordered arms, since each group triggers at most once. The final nonempty graph has minimum degree at least $\gamma n$. At every vertex $x$ take a permutation $\pi_x$ of its neighbors that cycles each remaining group, so it fixes no neighbor. Formula (6) holds on every pair $y,\pi_x(y)$.

We now use formal expressions with a constant column and a growing list of variables, each variable representing the complex coordinate of a chosen vertex. Begin with the vertices of the graph belonging to a largest surviving piece, of size at least $\gamma n/m$. They are given by the first variable, a vertex of this piece, plus within-piece differences. The latter have a rational integer denominator at most $H^{O(1)}$ and both numerators at most $n H^{O(1)}$ in the basis of $K$, by clearing the entries of the step matrix.

Let $T$ be the vertices currently expressed. Until $|T|\ge\gamma n/2$, consider the pins $x$ having some $y$ and $\pi_x(y)$ both in $T$.

* If there are at least $\gamma n/2$ such pins, add all these pins and finish. For each, recover $x=(z-uy)/(1-u)$ from one such pair by (6).
* Otherwise the remaining pins receive altogether at least $\gamma n|T|/2$ incidences from $T$, by minimum degree and symmetry. One such pin $x$ has at least $\gamma |T|/2$ neighbors in $T$. Introduce its position as a new variable and express their images under $\pi_x$ by (6). All those images are distinct and outside $T$. If the pin was already expressed, use a fresh copy of its variable in this step, retaining the old expression for the pin as a site. Both values will be evaluated at the same actual point.

Thus there are $O_\delta(\log(2m))$ variables and rounds. Expansion rounds combine **one** old expression with one fresh variable. Combining two earlier expressions is needed only at the possible last recovery round and once more below. This order of operations controls denominators.

The final $T$ receives at least $\gamma^2 n^2/2$ ordered arms in the graph. Retain just the arms into $T$ in groups with at least two targets in $T$, losing at most $2S$. For each pin so used that lacks an expression, recover it from two of these targets by (6). The retained family has size at least $\gamma^2 n^2/4$ for sufficiently small $S/n^2$.

## 4. Passing to a vector space over the quadratic field

Let $e$ denote the constant column's unit vector, and let $v_x$ be the coefficient vector of the expression for each used site. The ambient space is $K^s$, with $s=O_\delta(\log(2m))$. Evaluation is the $K$-linear map to $\mathbb C$ sending $e$ to 1 and each other basis vector to the corresponding actual seed. In particular it sends $v_x$ to $x$.

Take a quotient by the span of the following rows.

1. For every two retained targets $y,z$ of the same group at $x$, use $v_z-(1-u)v_x-u v_y$ for the multiplier in (6).
2. For every two used sites $x,y$ in a common piece, use $v_y-v_x-(y-x)e$.

Every row evaluates to zero. Evaluation therefore descends, the sites remain distinct, and $e$ stays nonzero. The same symbols will denote images in the quotient. We claim that for each retained arm,
$$
                             v_y-v_x\notin K e .                           \tag{7}
$$

Here is the height calculation. Set $J=\log(2m)$. Each expression before taking the quotient can be cleared by a **single** positive integer denominator at most $H^{O_\delta(J)}$, with integer coordinates in the basis of $K$ bounded by $H^{O_\delta(J)}$ in every variable column and by $n H^{O_\delta(J)}$ in the constant column. At one expansion round multiply the common denominator by the denominator of $u$. The maximum numerator bound increases by at most $H^{O_\delta(1)}$ by (6) and $d\le H$. A recovery round may multiply the two earlier denominators and incurs at most another factor $H^{O_\delta(1)}$ by inversion of $1-u$. The expression remains linear, so no two constant coefficients multiply. At most two successive recovery rounds occur. The same bounds, with new constants, hold after clearing each displayed row of relations, and for a row expressing the difference of any two sites.

Choose a basis of the row space and clear each row separately. If $v_y-v_x$ in the quotient were a multiple of $e$, then the **cleared** difference row in the original space would be a combination of this basis and $e$. These rows are independent since $e$ evaluates to one. Solve for the coefficient of $e$ using a nonsingular minor of order at most $s$. Each determinant in Cramer's rule has at most one constant column. Thus in the ring $\mathbb Z[\sqrt{-d}]$ both of its integer coordinates are at most
$$
                n\,s!\,(2d)^s H^{O_\delta(Js)}
                             \le n H^{O_\delta(J^2)} .
$$
Divide these determinants and undo the denominator of the cleared difference row. Rationalizing by the conjugate gives height at most $n^2 H^{O_\delta(J^2)}$ for the resulting multiple of $e$. Evaluation identifies this multiple with $y-x$. This contradicts (2) for $A,C_\delta$ sufficiently large and proves (7). The constants used before this choice depended on the largeness threshold only through the fixed baseline in §2, so there is no circular choice.

## 5. Counting on the lifted lines

The used sites are now distinct points in a finite-dimensional vector space over $K$. A retained arm lies on a unique affine $K$-line. Its direction is not in $Ke$ by (7), whereas all differences within one piece are in $Ke$ by the second set of relations. Consequently every such line has at most $m$ sites. All targets in a retained group lie on the same line through their pin by the first set of relations.

The rich-line estimate of Field cosets §3 applies in this vector space by the same generic projection. A line with $t$ sites supports at most $O(t^{7/3})$ comparisons in the actual Euclidean plane, by the perpendicular-bisector estimate there. Thus the sum of squared retained group sizes is at most
$$
             O\left(\sum_{\substack{2\le t\le m\\ t\ {\rm dyadic}}}
                         (n^2/t^3+n/t)t^{7/3}\right)=O(n^2)
$$
since $m\le\sqrt n$. Every retained group has at least two arms and a unique counting line. The correspondence from sites to their lifted points is injective, and the physical lengths are always measured before lifting. Cauchy–Schwarz on at most $2S$ groups with total size $\gg_\delta n^2$ proves (3).

### Dependence on the number of distances

In fact for any integer $k\ge2$ one can replace $\log(2m)$ in (2) by
$$
                          J_k=1+\frac{\log(2m)}{\log k}
$$
if the conclusion is weakened to $S\gg_\delta n^2/k$. In §3 remove every group of size below $k$, deleting reverse arms as well. Each group causes loss at most $2k$ once, affordable when $S/n^2$ is a small enough multiple of $1/k$. The minimum degree bound is unchanged. In the generation step test whether a pin has **any** group containing at least two expressed targets. If enough such pins occur, use the recovery rule. Otherwise the new seed has at least $\gamma |T|/2$ neighbors in $T$ in distinct groups. Each supplies at least $k-1$ distinct new targets via (6). This gives growth by a factor $1+(k-1)\gamma/2$ and at most $O_\delta(J_k)$ rounds and variables. All final steps after generation can still use pairs. This proves the refinement. In particular one can use $k=\lceil\sqrt{\log(2n)}\rceil$ in a test for failure at the sharp pin scale.

## 6. Combining the step and shift bounds

Consider the common box size $N_i=M$, arbitrary real invertible step matrices $A_i$, $n\ge\delta_0 mM^2$, $m\le M^{1-\epsilon_0}$, for fixed positive $\delta_0,\epsilon_0$. The similarity normalization and (1) can now be obtained from [Step heights §1](step-heights.md). More precisely, suppose
$$
                     \sum_x D_x(P)=o(n^2/\sqrt{\log(2n)}).
$$
For each fixed $\eta>0$ and all sufficiently large $n$, we can keep pieces carrying at least $(1-\eta)n$ points whose sites, after a single similarity and translation, are in one imaginary quadratic field with
$$
 \begin{aligned}
 d,\ \max_i h(C_i)&\le (2m)^{O(1)},\\
       \log h(\text{site})&\ll
          \log n+\log(2m)
                    \left(1+\frac{\log(2m)}{\log\log(3n)}\right)^2 .        \tag{8}
 \end{aligned}
$$
The constants may depend on $\eta,\delta_0,\epsilon_0$ and the cited step estimates. In particular individual heights are polynomial in $n$ for $\log(2m)\ll(\log n)^{1/3}(\log\log(3n))^{2/3}$, with a fixed implicit constant.

To see this, by the contrapositive of Step heights (2) and averaging, choose a reference piece $i$ with normalized Gram matrix $G_i$ and relative matrices $A_i^{-1}A_j$ of height at most $(2m)^{O(1)}$ for pieces $j$ carrying at least $(1-\eta/2)n$ points. Normalize the first step of $i$ to 1. The other is $s\pm i_{\mathbb C}\sqrt t$ where $s=(G_i)_{12}$, $t=\det G_i>0$ and $i_{\mathbb C}=\sqrt{-1}$. Factoring the positive rational $t$ into a squarefree integer times a rational square yields $d$ and the required heights by fixed-degree arithmetic. This gives the first line of (8) and (1) on the retained union, since $m\le M^{1-\epsilon_0}$ and its size is comparable to $mM^2$. Its pin sum is bounded by the original one. Apply §5 there with $k=\lceil\sqrt{\log(2n)}\rceil$ and the consequence after (3) to lose at most another $\eta n/2$ points. This proves (8).

There is a stronger conclusion about individual sites, including those in the discarded pieces. Fix $\eta=1/4$ throughout. Now (8) holds on at least $3n/4$ sites with constants **independent of any desired exceptional fraction**. For each pin with $D_x(P)< n/3$, three of these sites are equidistant from it for large $n$. Solve the circumcenter equations of [Bounded rotations §4](effective-lines.md) over the same quadratic field. This extends the second line of (8) with a fixed increase of the constant to all such pins. They account for all but $o(n/\sqrt{\log(2n)})$ sites by the assumed bound on the sum. If $\max_x D_x(P)=o(n/\sqrt{\log(2n)})$, **every site** satisfies this height bound in one normalization. One can then normalize at any two distinct sites by fixed-size field arithmetic, even if the points were originally presented in pieces of extremely low density.

## 7. What remains

For the combined common denominator and containing square bound see [Overlapping grids §1](owned-grids.md#1-statement). The result allows $m$ to grow, but the containing square need not have positive density.

Even polynomial height for each site does not give a polynomial bound on a common clearing denominator. Different rational translations may have different large prime supports. Obtaining the sharp pin sum for many such pieces of small relative step height is a remaining arithmetic problem. An [extension without a grid](effective-lines.md) studies what the generation argument says about bounded-height rotations for arbitrary planar points. Neither result settles unrestricted [Erdős 604](https://www.erdosproblems.com/604).

Run the [standard-library checks](check_shift_heights.py) and compare with the [saved output](shift-heights-results.txt). The checks include the elimination of affine coefficients, generation and pin recovery, common row denominators, and a line test in a quotient. They do not verify the asymptotic assertions.
