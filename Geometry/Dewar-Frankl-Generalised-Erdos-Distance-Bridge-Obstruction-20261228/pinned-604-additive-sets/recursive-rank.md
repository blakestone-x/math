# A subpolynomial rank bound from two passes through the pins

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Pin rank](pin-rank.md) · [Cluster rank](cluster-rank.md) · [Gaussian localization](gaussian-localization.md) · [Checks](check_recursive_rank.py) · [Output](recursive-rank-results.txt)

## 1. Statement

For $n\ge3$ distinct sites $P$ in the real plane write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$. On a set $B$ let $r_1(B)$ be the dimension over $\mathbb R$ of the space of velocities $v:B\to\mathbb R^2$ satisfying
$$
      (x-y)\cdot(v_x-v_y)=(x-z)\cdot(v_x-v_z)
         \qquad(x,y,z\in B,\quad |x-y|=|x-z|>0).                          \tag{1}
$$

**Claim.** For absolute $c,C>0$,
$$
 \max_{x\in P}D_x(P)\le c n
   \quad\Longrightarrow\quad
        r_1(P)\le \exp\left(C\sqrt{\log(2n)\log\log(3n)}\right).             \tag{2}
$$
In particular if $\sum_x D_x(P)\le c n^2/4$ then the same bound holds on
$$
                       B=\{x:D_x(P)\le c n/2\}.
$$
Indeed $|B|\ge n/2$ and $D_x(B)\le c |B|$ there. The bounds also hold for coordinate transcendence degree over $\mathbb Q$ by differentiation as in [Pin rank §1](pin-rank.md). Values on a transcendence basis can be assigned freely to a derivation into $\mathbb R$, which extends through the algebraic extension in characteristic zero. Applying it to the coordinates gives (1) and recovers the derivation on their field.

Thus on any sequence with $\sum_x D_x(P)=o(n^2)$, both dimensions on a subset of $(1-o(1))n$ sites are $n^{o(1)}$. This improves the power in [Cluster rank](cluster-rank.md) and covers sets with algebraic coordinates and many infinitesimal motions as well. For example, if the dimension on $P$ itself is at least $n^{0.01}$ for large $n$, (2) forces a pin with $\gg n$ distances.

Here is the main idea. Keep a large set of pins while repeatedly shrinking just the set of targets. A matrix on these two sets treats velocities in the two roles as separate variables. The pin part can be normalized even when a pin sees just one direction of comparisons. A large nullity then gives a smaller target set with many internal comparisons. After iteration we can fix a set of targets with few constraints. Those targets may determine only **one component** of the velocity at each of many pins. We repeat with just those pins, forbidding the direction already obtained. This recovers both components. Repeating on the remaining pins gives a fixed fraction of the whole set.

We give two localization proofs. The [Gaussian argument](gaussian-localization.md) gives the displayed rate. Section 6 uses only high even moments for the qualitative $n^{o(1)}$ bound.

## 2. Starting a pass

Assume the hypothesis of (2), with $c$ an absolute constant sufficiently small, and take $n$ large. One pass starts with a set $X\subseteq P$ of pins of size $s\ge n^{1-o(1)}$. At each pin we may forbid **one** line through it as a perpendicular bisector. Our target set starts as $P$.

We use ordered triples $(x,y,z)$ with $x\in X$ and distinct targets $y,z$ satisfying (1)'s distance hypothesis. At each pin and on each positive circle with at least three sites take the two ordered comparisons from each site to its predecessor and successor in circular order. Drop both orientations if the bisector is forbidden. At most one partner per site is lost by reflection. At each pin at least $n-1-2cn$ ordered triples remain. They are symmetric in $y,z$ and use any given site at most twice as first target for this pin.

For a target set of size $N$, call $\delta$ a density lower bound when we have at least $\delta n N$ such ordered triples with both targets in the set. We use the original $n$ throughout the passes. With $N=n$ we will start at $\delta=s/(2n)$.

We arrange one more property at the start. Fix the absolute constant $\alpha=10^{-4}$. Remove both orientations whenever the pin and either target lie on a line with at least $\alpha s$ pins of $X$. There are at most $O_\alpha(1)$ such lines by counting pairs of pins, and their total pin incidence is at most $s+O_\alpha(1)$ by pairwise intersections. Every line contains at most $2cn+1$ sites since a single pin sees at most $cn$ positive radii. Thus the removal costs at most $4(2cn+1)(s+O_\alpha(1))$ triples. This leaves the stated starting density. In particular, for a fixed first target $y$, pins on any one line through $y$ now account for at most $2\alpha s$ ordered triples.

## 3. A matrix for the current targets

Suppose a set of $N$ targets has density lower bound $0<\delta\le1$. Use only the original triples still internal to these targets. We need either the starting line bound in §2 with $\delta=s/(2n)$, or
$$
                              N\le \delta n/100 .                            \tag{3}
$$
In the latter case, for any $y$ and a line through $y$, all pins on that line account for at most $N-1$ ordered triples with $y$ first. Indeed for each $z\ne y$ its bisector with $y$ misses $y$, so meets the line in at most one point. Thus in both cases at most $\delta n/100$ such triples at $y$ have any one direction $x-y$, counting opposite directions together.

Prune targets with fewer than $\delta n/8$ current triples as first target, deleting their triples in both target roles only. No pin is pruned, even if its site was removed as a target. The deletions cost at most $\delta nN/4$. In the remaining set $V$ each target admits $m=\lfloor\delta n/32\rfloor$ disjoint pairs of its ordered triples with the two directions independent in each pair. Indeed pair greedily until the remaining directions are parallel. Assume $\delta n$ sufficiently large. Keep just these assigned rows. Some triples may still occur in both orientations.

Use one pair of columns per remaining target, and **separate** columns for the pins, including when a site has both roles. Write the equation in the form
$$
       (y-x)\cdot v_y+(x-z)\cdot v_z+(z-y)\cdot w_x=0 .                      \tag{4}
$$
Every field in (1) is a solution on setting $w_x=v_x$. We relax this last requirement.

* Apply the scaling in [Pin rank §2](pin-rank.md) to the **target columns only**, using the assigned pairs. It multiplies whole rows by positive scalars, also applied to the pin entries, and uses invertible changes of target coordinates at each vertex. The target Gram diagonal blocks become identity and the squared norm of the target part of any row is at most $2/m\ll1/(\delta n)$. The scaling proof by log determinants uses the assignments only. It requires no bound on the number of times two targets occur together.
* At each pin replace its scaled columns by an orthonormal basis of their column span, of size zero, one or two. This leaves unchanged which target solutions extend to some pin variables. Distinct pins have disjoint row supports, so the combined pin columns are orthonormal.

Write the resulting matrix as $[A\ B]$, $A$ for targets and $B$ for pins. Let $r$ be its nullity. It bounds the dimension of the image of (1) on $V$ by restriction. In fact projection of this relaxed kernel to the transformed target variables is injective since $B$ has independent columns. We will also use
$$
                   \|A^{\mathsf T}B\|_F^2\ll 1/\delta .                    \tag{5}
$$
Indeed a given target and pin occur in at most four rows. For their block of the product, Cauchy–Schwarz bounds the squared Frobenius norm by four times the sum of the products of squared row-block norms. Summing over the blocks costs at most $4(2/m)\|B\|_F^2$, with $\|B\|_F^2\le2n$. This bound is independent of $N$. It is the reason for keeping the pin columns.

## 4. Ending a pass or finding a smaller target set

If $r$ is small, impose at most $r$ linear conditions to force $v_y=0$ for every $y\in V$. For instance take independent coordinate functionals spanning all the restrictions to $V$ of the velocities in (1). At every pin of the remaining triples, (4) in the original variables then forces
$$
                          (z-y)\cdot v_x=0 .                                \tag{6}
$$
There are at least $\delta n/4$ distinct such pins since at least $3\delta nN/4$ triples survived target pruning and each pin accounts for at most $2N$. This count uses all the triples after pruning, including rows left out of the scaling. Keep one constraint (6) per such pin. None has the forbidden bisector.

Otherwise use [Gaussian localization](gaussian-localization.md) on the matrix of §3. Its hypotheses hold with $|V|\le N$, two target blocks per row, and the uniform bounds of §3. In particular if $r\ge C_1\delta^{-10}$ for a sufficiently large absolute constant, there is a nonempty subset of targets of size $N'$ with
$$
                N'\le N/\sqrt r,\qquad
                \delta'\ge c_2\delta/\sqrt{\log(2r)}                       \tag{7}
$$
as a new density lower bound. We used the bound $O(N/r)$ there, weakening it to simplify iteration. Count the selected rows whose two targets are in the subset. They give at least this many original ordered triples. Restore all the original internal triples on these targets, in both orientations, before the next application of §3.

## 5. Counting conditions

Set $L=\log(2n)$ and $R=\exp(100\sqrt{L\log L})$. End a pass whenever $r<R$ and otherwise use (7). We claim the following two passes work for any set of at least $n/2$ pins.

1. Start with those pins, with no forbidden directions. This costs at most $R$ conditions and gives (6) at $s_1$ pins.
2. Use just these $s_1$ pins, forbidding at each the bisector corresponding to its selected (6). This costs at most another $R$ conditions. At every pin recovered this time the two orthogonality conditions are independent, since both bisectors pass through that pin and are distinct. Thus its velocity vanishes.

Here are bounds ensuring the iterations are valid. In each pass at most $2L/\log R$ reductions (7) are possible by the size bound. Every reduction loses at most a factor $C_3\sqrt L$ in density since $r\le4n$. Starting the second pass loses at most another factor eight from $\delta$ at the end of the first. The final pin count is at least $\delta n/4$ at termination of the second pass. Throughout both passes the densities, and the final recovered fraction, are therefore at least
$$
                    \frac1{128}(C_3\sqrt L)^{-4L/\log R}
                          \ge R^{-1/100}                                  \tag{8}
$$
for large $n$. Indeed the log loss is at most $O(1)+4L\log(C_3\sqrt L)/\log R$. These estimates apply to every prefix of the iteration, so $r\ge R$ suffices for the hypothesis of (7) whenever it is needed. Within a pass after the first reduction $N\le n/\sqrt R$, which ensures (3). Both starting pool sizes satisfy §2.

Now apply the two passes successively to the pins not yet recovered, until at least $n/2$ pins have zero velocity. This uses at most $\lceil R^{1/100}\rceil$ applications by (8), each with at most $2R$ linear conditions. Each application can be chosen on the original system before imposing any conditions. Combining the conditions preserves all the preceding implications. Every other pin then sees at least three known sites at a common positive distance by $D_x(P)\le cn$. The three sites are noncollinear on this circle, so two independent equations (6) force the pin velocity to be zero. Hence
$$
                      r_1(P)\le 2R\lceil R^{1/100}\rceil ,
$$
which proves (2).

## 6. An alternative proof by high moments

This section gives $r_1(P)=n^{o(1)}$ under the same hypothesis, without [Gaussian localization](gaussian-localization.md). We detail the argument to separate the rate from the recursion. It uses the even-moment method in [Cluster rank §§4–5](cluster-rank.md), with a weighted graph and no dyadic restrictions.

Take a sequence $n\to\infty$ and fix any $0<\varepsilon<1$. In §3 suppose $\delta=n^{-o(1)}$ and $r\ge n^\varepsilon$. We will find a smaller nonempty target set with
$$
               N'\le (N/r)n^{o(1)},\qquad \delta'=n^{-o(1)} .                \tag{9}
$$
Let $G$ be the Gram matrix of $[A\ B]$, and $\Pi$ the orthogonal projection onto its kernel. Put $F=I-G$ and let $F_1$ be its target–target part, extended by zero on the pin coordinates. Since $\operatorname{tr}(\Pi F)=r$ and (5) gives
$$
       |\operatorname{tr}(\Pi(F-F_1))|\ll\sqrt{r/\delta}=o(r),
$$
we have $\operatorname{tr}(\Pi F_1)\ge r/2$. On $V$ let $P_*$ be the symmetric matrix with entry at $y,z$ equal to the number of assigned rows with these two targets in either order divided by $4n$. Its row sums are at most one by the two-partner rule, and its diagonal vanishes. Each corresponding block of $F_1$ has operator norm at most $C_4(P_*)_{yz}/\delta$ by the target row norm bound.

Consequently, for every integer $j\ge1$ and $b=C_5/\delta$ with $C_5$ sufficiently large,
$$
                             \operatorname{tr} P_*^{2j}\ge r/b^{2j}.
$$
In an eigenbasis of $F_1$, Jensen with the diagonal weights of $\Pi$ gives $\operatorname{tr}F_1^{2j}\ge r/2^{2j}$. Expand the block trace and use the bound of twice the product of operator norms on each closed walk to obtain the assertion.

Take $j\to\infty$ sufficiently slowly that $b^{2j}=n^{o(1)}$, possible since $\log b=o(\log n)$. Some site $a$ has $\|P_*^j e_a\|_2^2\ge r/(N b^{2j})$. All preceding iterates starting at $e_a$ have at least this norm and have $\ell^1$ norm at most one. Some consecutive pair has ratio of later to earlier $\ell^2$ norm at least $(r/(N b^{2j}))^{1/(2j)}=n^{-o(1)}$ by the product of the ratios. Denote the sum of those two iterates, each separately normalized in $\ell^2$, by $f$. By nonnegativity and symmetry,
$$
           \|f\|_2\le2,\quad \|f\|_1\le2\sqrt{N/r}\,b^j,\quad
                    \langle f,P_* f\rangle=\beta\ge n^{-o(1)}.
$$

Zero entries of $f$ below $\beta^2/(256\|f\|_1)$ to get $g$. The loss in $\ell^2$ is at most $\beta/16$, so $\langle g,P_*g\rangle\ge\beta/2$. The support has size at most $256\|f\|_1^2/\beta^2\le(N/r)n^{o(1)}$. By Cauchy–Schwarz,
$$
 (\beta/2)^2\le
   \left(\sum_{y,z}(P_*)_{yz}\min(g_y^2,g_z^2)\right)
   \left(\sum_{y,z}(P_*)_{yz}\max(g_y^2,g_z^2)\right).
$$
The second factor is at most eight. Integrate the internal weight of $\{y:g_y^2\ge t\}$ over $t>0$ for the first factor. The integral of its size is at most four. Thus some nonempty such set has internal weight at least $\beta^2/128$ times its size. Converting to assigned rows gives (9).

In each pass stop when $r<n^\varepsilon$, using the first paragraph of §4. Otherwise (9) reduces size by at least $n^{\varepsilon/2}$ for large $n$. After any fixed number of steps the density remains $n^{-o(1)}$, and (3) holds after the first step within each pass. There are at most $2/\varepsilon$ reductions in each pass. Thus two passes cost $2n^\varepsilon$ conditions and recover $n^{1-o(1)}$ pins. These estimates are uniform over starting sets of size at least $n/2$ and all choices in the construction. For example the moment choices and estimates apply to any sequence of choices, passing to subsequences with fixed numbers of steps in the two passes. Equivalently choose the worst recovered fraction over starting sets at each $n$ and apply the argument to that sequence. Repeating on unrecovered pins as in §5 yields $r_1(P)\le n^{\varepsilon+o(1)}$. Since $\varepsilon$ was arbitrary this proves the qualitative conclusion.

## 7. Checks and limits

Run [the exact diagnostic](check_recursive_rank.py) and compare its [recorded output](recursive-rank-results.txt). It checks the separation of pin and target variables, rank-one pin columns, the transfer of the two constraints, and the weighted-matrix calculation on finite data. The [companion diagnostic](check_gaussian_localization.py) addresses the quantitative localization. These checks do not establish the asymptotic bounds.

The scaling step is the two-column form of a design matrix argument, with the proof and source given in [Pin rank §2](pin-rank.md). No conclusion about the field degree or heights of a realization follows just from the dimension estimate. In particular an isolated realization up to similarities could have large algebraic degree. The result also permits every configuration with just the four infinitesimal similarities. It supplies a necessary condition in the unrestricted [Erdős 604 problem](https://www.erdosproblems.com/604). The sharp pin bound is still open. A next question is how to control the order type or obtain arithmetic structure on the low-dimensional configurations that remain.
