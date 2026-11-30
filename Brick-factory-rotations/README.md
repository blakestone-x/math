# Five unmatched rotation classes in the brick factory problem

[Manuscript (PDF)](five-rotation-classes.pdf) · [Editable LaTeX](five-rotation-classes.tex) · [Exact five-class checker](verify.py) · [Four-class Lean proof](FourClasses.lean)

The finite checker requires Python 3 and its standard library. The Lean file was checked with Lean 4.33.1 and mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`.

Let $F(t)=\lfloor t/2\rfloor\lfloor(t-1)/2\rfloor$ for positive integers $t$, with $F(0)=0$. In a good plane drawing of $K_{m,n}$, label the vertices of the $m$-shore and read their incident edges clockwise at each vertex of the $n$-shore. This gives a cyclic order of the labels, its **rotation**. Cyclic shifts represent the same rotation. Reversal is distinguished. A good drawing here has simple edge arcs, no crossing at a vertex, no adjacent-edge crossings, no triple crossings, and at most one crossing per pair of edges.

**Theorem.** Suppose the $n$-shore has at most five distinct rotations, with class sizes $w_1,\ldots,w_k$. If $s_I=\sum_{i\in I}w_i$, then the crossing count $C(D)$ satisfies

$$
 C(D)\ \ge\ F(m)\min_{I\subseteq\{1,\dots,k\}}
 \left[\binom{s_I}{2}+\binom{n-s_I}{2}\right].
$$

In particular, $C(D)\ge F(m)F(n)$. The result also applies with the two shores exchanged. If the closest a union of whole classes comes to balancing the shore is an imbalance $h=\min_I |n-2s_I|$, the lower bound exceeds $F(m)F(n)$ by $F(m)(h^2-(n\bmod 2))/4$. For instance, five classes of size three in $K_{7,15}$ force at least 459 crossings. The ordinary Zarankiewicz number is 441.

**Extension.** On one shore, pair vertices with mutually reversed rotations until no such pair remains. If the unmatched vertices occupy at most five rotation classes, the original drawing has at least $F(m)F(n)$ crossings, even when there were arbitrarily many distinct rotations before cancellation. The class-size excess above the Zarankiewicz number for the unmatched vertices carries over to the original drawing.

The proof uses two classical geometric results and an exact finite calculation. The class-size bound is the exact optimum of the stated numerical relaxation. Attainability by drawings with prescribed rotations is a separate question.

## 1. From drawings to ten inequalities on triples and one on the total

Write $L=F(m)$. The case $L=0$ is immediate. Let $c(u,v)$ count crossings between the stars of distinct vertices on the $n$-shore. Every crossing contributes to exactly one such unordered pair. Two classical facts give local lower bounds.

1. If $u,v$ have the same rotation, then $c(u,v)\ge L$. See Christian, Richter and Salazar, Section 2, or Woodall's cyclic-order graph argument.
2. The crossing numbers of $K_{m,3}$ and $K_{m,5}$ are $L$ and $4L$ respectively, by the classical small-shore results collected in Kleitman's theorem.

For distinct nonempty classes $i,j$, let $q_{ij}$ be the mean of $c(u,v)/L$ over all $w_iw_j$ choices of $u$ and $v$ from those classes. Choose one representative independently and uniformly from each class in a triple. The expected crossing count of its $K_{m,3}$ is $L$ times the sum of the three $q_{ij}$. With five classes, the same argument for $K_{m,5}$ gives the sum over all ten pairs. Pad fewer than five classes with zero weights and set any $q_{ij}$ involving an empty class to 4. The resulting vector lies in the polyhedron

$$
 P=\left\{q\in\mathbb R_{\ge0}^{10}:
     q_{ij}+q_{ik}+q_{jk}\ge1\ \ (i<j<k),\quad
     \sum_{i<j}q_{ij}\ge4\right\}.
$$

Adding the contributions from pairs within classes and across classes gives

$$
 C(D)/L\ \ge\ \sum_i\binom{w_i}{2}
                    +\sum_{i<j}w_iw_jq_{ij}. \tag{1}
$$

## 2. The five-vertex polyhedron

**Finite lemma.** Up to permutation of the five labels, $P$ has exactly three vertices. Each is a zero-one vector. The graph of zero coordinates is respectively $K_{1,4}$, $K_{2,3}$, or the five-cycle.

Here is the exhaustive computation as a reproducible finite proof. Use lexicographic pair order $12,13,14,15,23,24,25,34,35,45$. There are twenty-one rows: ten for nonnegativity, ten for triangles, and one for the full set. A vertex has ten linearly independent tight rows. Conversely the unique feasible intersection of ten independent tight rows is a vertex. Permuting labels preserves all rows. For each ten-row subset, modulo the 120 label permutations, solve the equations by exact Gaussian elimination. Discard singular bases and points violating any row. Identify the remaining points up to label permutations.

| Ten-row subsets | Subset orbits | Feasible point orbits |
| ---: | ---: | ---: |
| 352,716 | 3,450 | 3 |

| Lexicographically least vector | Sorted degrees of its zero-edge graph |
| --- | --- |
| 0000111111 | 1, 1, 1, 1, 4 |
| 0001110100 | 2, 2, 2, 3, 3 |
| 0011101100 | 2, 2, 2, 2, 2 |

[verify.py](verify.py) implements these steps using the Python standard library. Run `python3 verify.py`. Row elimination uses integers and back substitution uses exact fractions. The code checks the full representative list and the triangle-free property directly.

## 3. A weighted neighborhood bound

Let $H$ be any triangle-free graph on the five classes, with vertex weights $w_i\ge0$ and total weight $n$. Choose a vertex with maximum weighted degree $s$, where weighted degree means the sum of the weights of its neighbors. Its neighborhood $I$ has total weight $s$ and is independent. Thus each edge has an end outside $I$, and

$$
 \sum_{ij\in E(H)}w_iw_j
 \le\sum_{i\notin I} w_i\deg_w(i)
 \le(n-s)s
 \le\max_J(n-s_J)s_J .
$$

At a vertex of $P$, take $H$ to be its zero-edge graph. Subtracting its weighted edge sum from the sum over all pairs and adding the within-class binomials in (1) proves the claimed inequality there. The recession cone of $P$ is the nonnegative orthant. Every point of this nonempty pointed polyhedron is a convex combination of its vertices plus a recession vector. The coefficients $w_iw_j$ are nonnegative, so the same lower bound holds throughout $P$.

Conversely, for any bipartition of the five labels, put $q_{ij}=1$ within the two parts and $q_{ij}=0$ between them. Every triple has a pair within one part. The total number of within-part pairs is at least four. This point belongs to $P$ and attains (1)'s right-hand side for that bipartition. Choosing the closest attainable split proves exactness for the relaxation. The displayed imbalance formula follows by expanding the two binomials. This proves the theorem.

## 4. Cancelling reversed rotations

Assume $m\ge3$. In Woodall's cyclic-order graph, a step interchanges adjacent labels in a cyclic order. Write $d$ for its graph metric and $\bar r$ for the reverse of a rotation $r$. Woodall's Theorems 3(c) and 5 give $d(r,\bar r)=L$ and $c(x,z)\ge d(r_x,\bar r_z)$. If $r_y=\bar r_x$, the triangle inequality gives, for each $z$ distinct from $x,y$,

$$
 c(x,z)+c(y,z)\ \ge\ d(r_x,\bar r_z)+d(\bar r_z,r_y)
       \ \ge\ d(r_x,r_y)=L .
$$

Deleting $x,y$ from a shore of size $t$ therefore removes at least $(t-2)L$ crossings. Their mutual crossings can only increase this count. The identity $F(t)-F(t-2)=t-2$ for $t\ge2$ shows that the excess $C(D)-LF(t)$ is at least the excess after deletion. Other rotations on this shore retain the same labels and cyclic order. Cancel within each reversal pair of rotation classes. Their residual multiplicity is the absolute difference of the two original multiplicities. If these residuals are supported on at most five classes, apply the theorem to the remaining drawing and telescope. The same argument includes an empty residual shore, for which the excess is zero.

## 5. A direct certificate for four classes

When there are four classes, the five-vertex enumeration can be dispensed with. Order the sizes as $a\ge b\ge c\ge d\ge0$ and use $q_{ab},\ldots,q_{cd}$ for the six normalized costs, with the subscripts referring to the four class labels even when sizes coincide. The triangle constraints alone imply

$$
  \sum_{i<j} w_iw_jq_{ij}\ \ge\ bc+d\min(a,b+c).
$$

For an explicit dual certificate let $t=d\max(0,b+c-a)/2$. Multiply the triangle constraints for $abc,abd,acd,bcd$ by $bc-t,bd-t,cd-t,t$, respectively. All four multipliers are nonnegative, since $b+c-a\le c$. Their sum is $bc+d\min(a,b+c)$. On each pair the combined coefficient is at most the available product of its two weights. For $a\ge b+c$ this follows from $c+d\le b+d\le b+c\le a$. For $a\le b+c$, the only possible slack is on $ab$ and $ac$, where it is $(a-c)(b-d)$ and $(a-b)(c-d)$ respectively. The four-class bound follows by summation. A matching feasible cost vector comes from the partition $a\mid b,c,d$ when $a\ge b+c$, and $a,d\mid b,c$ otherwise.

[FourClasses.lean](FourClasses.lean) formalizes the displayed four-class inequality over any linearly ordered field, including the reals. It takes the four triangle inequalities as hypotheses. The five-class vertex census is checked separately in Python.

## 6. Where the argument stops

Six classes admit an explicit numerical obstruction. Take two vertices in one class and one vertex in each of five other classes. In quarter units, set the same-class pair cost to 4, each heavy-light pair cost to 1, and each distinct light-light pair cost to 2. The minimum cost among subcollections of each size is

| Number of selected vertices | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Minimum cost in quarter units | 1 | 4 | 9 | 16 | 24 | 34 |
| Required $4F(t)$ | 0 | 4 | 8 | 16 | 24 | 36 |

The seven-vertex count is $4+10\cdot1+10\cdot2=34$. Every restriction to at most six vertices passes the classical subdrawing bound, including restrictions meeting the repeated class twice. With $m=9$, $F(m)=16$, so the costs correspond to the integers 16, 4, and 8 and yield a model total of 136 against the target 144. This is an obstruction to the inequalities used here. No plane drawing is asserted to realize these costs.

## Context and references

This is a restricted theorem for drawings with prescribed rotation diversity. The argument leaves drawings with six or more unmatched rotation classes on each shore outside its scope. OpenAI’s family 165 reports a Lean proof for all positive $m,n$. LeftToSolve lists that general result as claimed and not independently verified. The present manuscript does not audit OpenAI’s formalization. The proof here uses the classical small-shore results and the same-rotation bound independently of that claim. No publication-priority claim is made.

- D. J. Kleitman, *The crossing number of* $K_{5,n}$, Journal of Combinatorial Theory 9 (1970), 315–323. [Paper](https://doi.org/10.1016/S0021-9800(70)80087-4).
- D. R. Woodall, *Cyclic-order graphs and Zarankiewicz's crossing-number conjecture*, Journal of Graph Theory 17 (1993), 657–671. [Paper](https://www.math.ru.nl/OpenGraphProblems/Wouter/Woodall.pdf).
- R. Christian, R. B. Richter and G. Salazar, *Zarankiewicz's conjecture is finite for each fixed m*, §2. [Manuscript](https://www.ifisica.uaslp.mx/~gsalazar/RESEARCH/crs.pdf).
- [LeftToSolve problem and status](https://lefttosolve.com/p/wp-turan-s-brick-factory-problem) and [OpenAI's description of its formalization](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/docs/165.md).
