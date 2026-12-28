# Logarithmically many random pins from expanding triangles

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Random pins](random-pins.md) · [Effective rank](effective-rank.md) · [Checks](check_expanding_triangles.py) · [Output](expanding-triangles-results.txt)

## 1. Full row coverage on nearly complete squares

For a finite planar set $P$ of $n$ distinct labeled sites put
$$
        W_y=(y_1,y_2,|y|^2),\qquad a_x=(-2x_1,-2x_2,1).
$$
A positive comparison at $x$ is an equality $|x-y|=|x-z|$ for distinct $x,y,z$ in $P$. Its **row** on the $3n$ target variables $Y_y\in\mathbb R^3$ is
$$
                         a_x\cdot(Y_y-Y_z)=0.                             \tag{1}
$$
The true lifts $W_y$ satisfy these rows. Use all positive comparisons at the sampled pins. Pin coefficients use their actual coordinates.

**Square theorem.** There are absolute $c,C>0$ with the following property for all sufficiently large $M$. Delete at most $cM^2$ sites arbitrarily from $\{0,\ldots,M-1\}^2$, and apply any plane similarity. Let $P$ be the resulting set. For a uniform subset of $\min(n,\lceil C\log(2n)\rceil)$ pins, with probability at least $1-n^{-10}$,

* The sampled rows span **all** comparison rows. Their kernel has dimension exactly eight. In the original grid labeling, on each parity class $j$ of the coordinate sum it has the form
  $$
                        Y_y=b_j+\lambda_j W_y
                \qquad(b_j\in\mathbb R^3,\ \lambda_j\in\mathbb R).
                                                                         \tag{2}
  $$
* Using just these sampled comparisons and the coordinates of the sampled sites, one linear system recovers every site uniquely. This holds even against alternative distinct-site realizations allowing additional ties. At most $3n-8$ comparisons at the sampled pins suffice. No grid labels, parity information or missing locations are needed by the decoder.

The logarithmic order is necessary for this high probability of full row coverage even on the complete square. The theorem is an application of a more general spectral criterion below. Its triangles are formed from **target pairs**. Each side can be witnessed by different pins. The three sides need never occur at a common pin.

[Random pins](random-pins.md) covers almost all the rows in a much more general setting, at a subpolynomial sample cost for fixed positive density. Here full coverage and the logarithmic cost use extra hypotheses. In particular we do not infer expansion from a low pinned-distance count. The unrestricted problem [Erdős 604](https://www.erdosproblems.com/604) remains open.

A similarity $y\mapsto sRy+t$, with $s>0$ and $R$ orthogonal, sends $W_y$ to $F W_y+W_t$ for the invertible linear map
$$
                   F(v,r)=(sRv,\ s^2r+2s t\cdot Rv).
$$
The new pin row satisfies $a_{sRx+t}F=s^2a_x$ in row notation. Thus span assertions and (2) transfer back and forth. In the spectral estimates normalize $|y|\le1$ and $\operatorname{diam} P\le1$.

## 2. A criterion on a target subset

Let $A\subseteq P$ have $m\ge3$ sites. Use an undirected graph $E$ of unordered pairs in $A$, and a family $\mathcal T$ of triples of sites of $A$ whose three pairs are in $E$. Write $e\subset T$ for these sides of $T$. Assign positive weights $w_T$ and put
$$
              h_e=\sum_{T\supset e}w_T>0,\qquad
              d_y=\sum_{T\ni y}w_T\ge\sigma n\quad (y\in A).            \tag{3}
$$
Use parameters $0<\sigma,\alpha,\beta,\gamma\le1$. Assume the following.

1. Each triangle of **lifts** $W_y$, $y\in T$, has all altitudes at least $\alpha$. A lower bound for ordinary target altitudes suffices by orthogonal projection.
2. On each side $e=\{y,z\}$ take comparison weights $c_{x,e}\ge0$, positive only on pins $x\in P$ witnessing that side in (1). Require
   $$
        \sum_x c_{x,e}=h_e,\qquad \sum_{e\ni y}c_{x,e}\le1
                  \quad(x\in P,\ y\in A).
   $$
   With probabilities $c_{x,e}/h_e$ the pin on the bisector must have variance $\mathbb E|x-\mathbb Ex|^2\ge\beta^2$.
3. The graph on the sides, joining each two sides of each triangle with weight $w_T$, has the following Poincaré inequality for all real $f_e$:
   $$
    \sum_{T\in\mathcal T} w_T
         \sum_{\{e,e'\}\subset\binom{T}{2}}(f_e-f_{e'})^2
             \ \ge\ \gamma\min_b\sum_e h_e(f_e-b)^2 .                   \tag{4}
   $$
   The inner sum uses three unordered pairs. Its graph has weighted degrees $2h_e$.

**Claim.** With probability at least $1-n^{-13}$ the positive-weight comparisons at a uniform sample of
$$
                \min\left(n,\left\lceil
             \frac{6000\log(2n)}{\sigma\alpha^2\beta^2\gamma^2}
                                    \right\rceil\right)                    \tag{5}
$$
pins of $P$ have kernel on $A$ exactly
$$
                 \mathcal K=\{(b+\lambda W_y)_{y\in A}:
                           b\in\mathbb R^3,\ \lambda\in\mathbb R\}.
$$
In particular they span every comparison with both targets in $A$, regardless of its pin. The result applies simultaneously on multiple subsets by a union bound, using the same sample enlarged to the largest requirement.

### Controlling differences along the sides

For $e=\{y,z\}$ decompose orthogonally
$$
          Y_y-Y_z=\lambda_e(W_y-W_z)+E_{yz},\qquad E_{zy}=-E_{yz}.
$$
Write $|E_e|=|E_{yz}|$. The comparison energy is
$$
              Q(Y)=\sum_{x,e} c_{x,e}|a_x\cdot(Y_y-Y_z)|^2
                     \ \ge\ \frac{4\beta^2}{5}\sum_e h_e|E_e|^2 .       \tag{6}
$$
Indeed let $u$ be a unit vector along the bisector and $\bar x$ the mean pin on this side. The mean of $a_x^{\mathsf T}a_x$ equals the sum of the outer product of $a_{\bar x}$ with itself and $4\mathbb E|x-\bar x|^2$ times that of $(u,0)$. Both vectors are perpendicular to $W_y-W_z$. On this plane the determinant is at least $4\beta^2$ since $a_{\bar x}$ has last coordinate one. The trace is at most five. This proves (6).

For a triangle $T$, sum the three differences in cyclic order to get zero. Subtract one side's $\lambda_e$ times the sum of the three lift differences. The other two lift differences now have coefficients $\lambda_{e'}-\lambda_e$ and $\lambda_{e''}-\lambda_e$. Project perpendicular to the last of those two lift differences. The altitude bound gives
$$
             |\lambda_{e'}-\lambda_e|^2\le
                      3\alpha^{-2}\sum_{a\subset T}|E_a|^2 ,
$$
where the sum is over the three sides. By (4) there exists $\lambda$ with
$$
             \sum_e h_e(\lambda_e-\lambda)^2
                  \le\frac{9}{\gamma\alpha^2}\sum_e h_e|E_e|^2 .
$$
Putting $Z_y=Y_y-\lambda W_y$ and using $|W_y-W_z|^2\le5$ and orthogonality gives
$$
         \sum_{e=\{y,z\}} h_e|Z_y-Z_z|^2
                   \le\frac{46}{\gamma\alpha^2}\sum_e h_e|E_e|^2 .     \tag{7}
$$

### Transferring expansion to the targets

Use (4) coordinatewise on $f_e=(Z_y+Z_z)/2$. On a triangle the three squared differences of these averages sum to one quarter the sum of the three squared target differences. Since $\sum_{e\ni y}h_e=2d_y$, for some $b\in\mathbb R^3$ we obtain
$$
\begin{aligned}
      \sum_y d_y|Z_y-b|^2
        &=\sum_e h_e\big(|f_e-b|^2+|Z_y-Z_z|^2/4\big)\\
        &\le\frac{1+\gamma^{-1}}4\sum_e h_e|Z_y-Z_z|^2 .
\end{aligned}
$$
Equations (3), (6), (7) imply the quantitative estimate
$$
         Q(Y)\ge\frac4{115}\,\sigma n\alpha^2\beta^2\gamma^2
                         \operatorname{dist}(Y,\mathcal K)^2 .          \tag{8}
$$

### Sampling

At a single pin the contribution to $Q$ has operator norm at most ten by $|a_x|^2\le5$ and the load bound in assumption 2. Draw independent uniform pins from $P$ with replacement. In the current kernel take the subspace perpendicular to $\mathcal K$, of dimension $r$. The mean trace of the next pin's quadratic form restricted there is at least $(4/115)\sigma\alpha^2\beta^2\gamma^2r$ by (8) on an orthonormal basis. Its rank is at least its trace divided by ten, and this rank is the decrease in $r$. This is the contraction argument of [Effective rank §4](effective-rank.md).

Thus after $s$ draws the probability of positive $r$ is at most its expectation, bounded by
$$
       3n\exp\big(-4s\sigma\alpha^2\beta^2\gamma^2/1150\big).
$$
For the uncapped size in (5) this is below $n^{-13}$. Enlarge the distinct draws uniformly to this size when it is below $n$. The resulting subset is uniform by symmetry, and adding rows preserves the conclusion. Taking all pins works directly by (8).

## 3. An elementary sufficient condition for expansion

Suppose $m$ is large and the following constants are positive, with $a,k,b\le1$.

* Each vertex of $E$ has degree at least $0.99m$. Every side has length at least $a$ in the normalized plane. Every strip of points within distance $k$ of a line contains at most $0.01m$ sites of $A$.
* Each edge has two chosen witnessing pins separated by at least $b$. A given pin is chosen on at most $B$ edges at any one target.

Then (5) applies with
$$
      \alpha=ak,\qquad\beta=b/2,\qquad
      \gamma=1/100,\qquad\sigma=m/(5Bn).                                \tag{9}
$$

Take all triangles of the graph whose ordinary altitudes are at least $ak$, each with weight $1/(mB)$. Given two incident edges $e=yz$, $e'=yw$, at least $m/2$ sites $v$ are common neighbors of $y,z,w$ outside the strips around $yz$ and $yw$. Both $yzv$ and $ywv$ qualify, since twice their areas are at least $ak$ and their longest sides at most one. Thus each edge is in at least $m/2$ qualifying triangles. We have $1/(2B)\le h_e\le1/B$, which gives (3) by the minimum degree. Give the two pins on each edge weight $h_e/2$ each.

For a function $f$ on the edges let $D$ sum $(f_e-f_{e'})^2$ over unordered pairs of incident edges. Let $D_T$ be the corresponding sum for just the pairs in qualifying triangles. For each $e,e'$ as above compare through $yv$ and average over the at least $m/2$ choices. This bounds the squared difference by $4/m$ times the sum of the two squared differences through $yv$ over those choices. Each qualifying pair of incident edges occurs at most $2m$ times in these sums, since either member could be the intermediate edge and there are at most $m$ choices of the other original edge. Therefore $D\le8D_T$.

Let $p_y$ be the mean of the values on edges through $y$, and $p$ the mean of the $p_y$. Then
$$
             S=\sum_y\sum_{e\ni y}(f_e-p_y)^2
                       \le D/(0.99m),\qquad
             \sum_{yz\in E}(p_y-p_z)^2\le2S.
$$
The first assertion is the pairwise variance identity at each vertex. To compare $p_y,p_z$ for any two vertices, average through at least $m/2$ common neighbors as above. This gives
$$
              m\sum_y(p_y-p)^2=\sum_{y<z}(p_y-p_z)^2
                           \le8\sum_{yz\in E}(p_y-p_z)^2\le16S .
$$
Thus $2\sum_e(f_e-p)^2=S+\sum_y\deg(y)(p_y-p)^2\le17S$. Since $h_e\le1/B$ this implies (4) with the stated $\gamma$.

## 4. Two target subsets in the square

Work in the integer grid $G=\{0,\ldots,M-1\}^2$ before applying any similarity. Let $N=M^2$, $o$ be the center of the square and $D=G\setminus P$ the deletions, with $|D|\le cN$. Use integer lengths here. For applying §§2–3 translate by $-o$ and divide lengths by $2M$.

Consider the central square $\|y-o\|_\infty\le M/100$. Within it let $A_j^0$ be the grid sites with coordinate sum congruent to $j$ modulo two, for $j=0,1$. Both have size $\asymp N$, as do the four individual coordinate residue classes modulo two. We build a graph as in §3 on a subset $A_j\subseteq A_j^0\cap P$, losing at most $1/100$ of **each** $A_j^0$. All constants will be absolute.

### Lattice witnesses on a bisector

For two distinct sites $y,z\in A_j^0$, write $y-z=g u$ with $g$ the positive coordinate gcd of the difference and $u$ a primitive integer vector. The bisector equation on integer pins is
$$
                       u\cdot(x-z)=g|u|^2/2 .
$$
The right side is integral since $g(u_1+u_2)$ is even and $|u|^2\equiv u_1+u_2\pmod 2$. By primitivity the integer pins on the infinite line form an arithmetic progression of step $Ju$, where $J$ turns by a right angle. The step length is at most $2\sqrt2 M/100$.

On either side of the midpoint of $y,z$ take the closed interval of distances $[M/8,M/4]$ along the bisector. These intervals lie inside the geometric square for large $M$. Each contains at least two grid pins by the step bound. Keep the pair only if at least one undeleted pin is available in **each** interval. Choose one in each, giving separation at least $M/4$.

### Discarding pairs and bounding the load

First discard pairs of length less than $a_0 M$ or with $g>K$, for fixed $a_0>0$ sufficiently small and integer $K$ sufficiently large. The cost is
$$
                       O((a_0^2+K^{-1})N^2).
$$
Indeed the first estimate counts grid points in a disk for each $y$. For the second, sum over integers $K<q\le M$ the at most $O(N/q^2)$ possible other sites in the same coordinate residue class modulo $q$ for each $y$.

All remaining pairs have $|u|\ge a_0 M/K$. A single bisector line reflects only $O_{a_0,K}(1)$ of these pairs. In fact the primitive normal $u$ is determined up to sign, there are at most $K$ choices of $g$, and for each choice $y$ runs along a fixed parallel line with integer step length $|u|$. A line failing the interval test contains two deleted sites and hence there are at most $\binom{|D|}{2}$ such lines. Thus the pairs lost to failed tests and deleted endpoints together number at most
$$
                         O_{a_0,K}(|D|^2)+O(N|D|).                      \tag{10}
$$

There is also a uniform constant bound $B=B(a_0,K)$ on the number of remaining partners $z$ at any fixed $x,y$, even before choosing the two witnesses. Indeed $y+z-2x$ is an integer vector perpendicular to $u$, so
$$
                   2(y-x)=g u+hJu,\qquad h\in\mathbb Z .
$$
We have $|h|\le 2\sqrt2 K/a_0$, and $gI+hJ$ is invertible for $g\ge1$. Thus each choice of the bounded integers $g,h$ gives at most one $u$, and hence at most one $z$. This load bound allows the constant parameters in (9).

### Keeping nearly all central sites

Write $m_0=|A_j^0|$. By choosing $a_0$ small, $K$ large and finally $c$ small, the total number of missing pairs including all pairs at deleted sites is at most $10^{-6}m_0^2$ for each $j$. Remove all vertices missing more than $0.004m_0$ incident pairs, including the deleted vertices. At most $0.0005m_0$ vertices are removed. In the induced graph on $A_j$ every vertex has degree at least $0.99|A_j|$ for large $M$.

The normalized strip condition holds for some fixed $k>0$. Indeed a strip within distance $2Mk$ of a line in integer units meets $O(kN+M)$ grid sites, by surrounding them with disjoint unit squares and bounding the area in the enlarged strip. We have $|A_j|\asymp N$. Thus (9) applies with $a=a_0/2$, $b=1/8$ and $m=|A_j|$, all four parameters there bounded below by absolute positive constants. By §2, with failure probability at most $2n^{-13}$ the restrictions of any solution to the sampled rows have the form (2) on both $A_j$.

## 5. All targets, certificates and the logarithmic lower bound

For every $y\in P$ of parity $j$, there are $\gg N$ sites $z\in A_j$ different from $y$ that agree in **both** coordinate residues modulo two. Indeed either such residue class has asymptotically half the sites of $A_j^0$. The midpoints $x=(y+z)/2$ are distinct grid sites. After omitting deleted midpoints there are still $\gg N$ choices by taking $c$ small enough. Each midpoint witnesses a comparison with targets $y,z$.

With high probability, for **each** $y$ at least three noncollinear such midpoints belong to the sample. To see this, for each $y$ and each line through two grid sites, the set of eligible midpoints outside the line has size $\gg N$ since at most $M$ grid sites lie on it. A uniform sample of $s$ sites misses any one of these sets with probability at most $\exp(-c_1 s)$ for some absolute $c_1>0$. A union bound over $O(n^3)$ tests suffices. Also require at least two sampled sites in each $A_j$, by the same estimate after excluding any one of its members. For sufficiently large $C$ the extra failure probability is at most $n^{-12}$.

If $Y$ satisfies the sampled rows, then for the indicated midpoints
$$
                       a_x\cdot(Y_y-b_j-\lambda_j W_y)=0
$$
by (2) at $z$ and the true equality at $x$. Three noncollinear midpoints have independent rows $a_x$, proving (2) everywhere. Conversely every positive comparison has targets of the same parity, by reducing the squared distances modulo two. Hence every vector in (2) satisfies all rows. Each class contributes four dimensions since it has at least two distinct lifts. Equality of kernels proves full row coverage.

Fixing the sample lifts now forces $b_j=0$, $\lambda_j=1$ by two distinct sampled lifts in each $A_j$. The decoder forms (1) from the supplied comparisons at sampled pins, fixes the variables of the sampled sites at their known lifts, and solves by elimination. It uses no comparisons at the other pins. The lifts from any competing realization would solve the same system. The uniqueness also implies that a basis of the sampled comparison rows gives the asserted certificate. As in [Random pins §4](random-pins.md), using a nonsingular square subsystem after fixing the sample gives ratios of integer polynomials in the sampled coordinates of degree $O(n)$ and log coefficient sum $O(n\log(2n))$. One can include the rows fixing the lifts in that subsystem, since their right sides have degree at most two.

### Necessity for full coverage even on the complete square

Take $y=(0,0)$ and the undeleted square. For any grid pin $x$ with both coordinates strictly above $(M-1)/2$, the target $y$ is its unique farthest site, by maximizing squared distance in each coordinate. Thus no sampled comparison uses $y$ as target if all sampled sites lie in this opposite quadrant. A positive comparison at $(1,0)$ with targets $y,(2,0)$ cannot be covered on that event. For sample sizes $s=o(n)$ the event has probability at least $c_2^s$ for a fixed $c_2>0$, by sampling without replacement. This gives the claimed $\Omega(\log n)$ requirement for failure probability at most $n^{-10}$. It concerns full coverage and data from just the sampled pins.

## 6. Scope and checks

Run [the standard-library check](check_expanding_triangles.py) with Python 3.10 or later and compare [the saved output](expanding-triangles-results.txt).

* For a finite example of §2 use the 19 points $(2i+j,\sqrt3 j)/8$ with $\max(|i|,|j|,|i+j|)\le2$ for integers $i,j$. Take all 123 sides having at least two witnessing pins, then all 357 triangles of these sides. Of these triangles 105 have no common witnessing pin. Start with unit triangle weights and distribute each side weight uniformly over its pins. Divide all weights by the maximum pin load at a target. The check gives $\sigma=288/2527$, $\alpha^2=1/320$, $\beta^2=3/64$ and verifies (4) at $\gamma=1/10$. For (4) it grounds one side value at zero, then checks positive leading minors of the difference of the two quadratic forms by fraction-free elimination.
* On this example and two squares, the script verifies the real ranks for particular samples by finding modular rank lower bounds and matching them with explicit independent real kernel vectors. It tests the lattice progressions, load calculation, missing witnesses and midpoint step separately. These finite tests do not establish the asymptotic statements or a useful numerical value of $C$.

The square proof uses a high-density induced graph on two small central subsets. The remainder uses integer midpoints. For an arbitrary positive-density subset of the square, (10) can exceed the whole central pair count and the midpoint step may fail. More generally the spectral criterion requires quantitative expansion and spread along bisectors. A next question is whether one can replace the high minimum degree in §3 by an expansion argument on the sides available in smaller-density sets.
