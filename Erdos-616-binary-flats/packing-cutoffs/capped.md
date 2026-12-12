# Packing at most four members through any two-space

12 December 2026 · Supplement to [Sharp local cutoffs for binary subspace packings](proof.pdf)

Fix $m=9$ or $10$, $n=m+4$ and $V=\mathbb F_2^n$. Take a family of four-spaces $H\le V^*$ such that distinct members meet in dimension at most two. An edge consists of the nonzero points of $H^\perp$. Impose one more condition. **Each dual two-space belongs to at most four members.**

**Theorem.** The following cutoffs are sharp for this class. At every cutoff from $3r-3$ through the given value, where $r=2^m-1$, the maximum transversal number is 31. This last statement holds both in the class and among arbitrary binary projective $m$-spaces with unrestricted ambient dimension.

| $m$ | $n$ | $3r-3$ | Largest cutoff valid for all packings with the extra condition | Least empty-intersection union in points |
|---:|---:|---:|---:|---:|
| 9 | 13 | 1530 | **1693** | 1694 |
| 10 | 14 | 3066 | **3557** | 3558 |

In both cases a packing with at most 40,000 members attains the transversal bound. Its existence is probabilistic. The witnesses for sharpness of the local cutoff each have only four members.

## Existence with transversal number 31

Select $M=40000$ independent uniform four-spaces, with replacement. Call a pair of indices a conflict if the spaces coincide or meet in dimension three. For each dual two-space also count one conflict per five indices whose spaces contain it. Write $N$ for the number of four-spaces, $D$ for the number of distinct four-spaces meeting a fixed one in dimension three, and $P$ for the number of two-spaces. By counting ordered bases and extensions of three-spaces,

$$
N=\prod_{i=0}^3\frac{2^n-2^i}{16-2^i},\qquad
D=15(2^{n-3}-2),\qquad
P=\frac{(2^n-1)(2^n-2)}6.
$$

Each four-space contains 35 two-spaces, so a specified two-space lies in a random four-space with probability $35/P$. The expected conflict count is

$$
\binom M2\frac{D+1}{N}+\binom M5\frac{35^5}{P^4}<58.
$$

For any set $S$ of 30 nonzero points, a random annihilator misses $S$ with probability at least

$$
\prod_{j=5}^n\frac{2^j-31}{2^j-1}>\frac1{100}.
$$

Indeed, grow a uniform $m$-space one dimension at a time. Given avoidance so far, at most 30 of the $2^j-1$ nonzero directions in the current quotient are forbidden. If $X_S$ counts the sampled annihilators missing $S$, independence gives $\mathbb E 6^{-X_S}\le(119/120)^M$. Thus

$$
\Pr(\text{some }X_S\le63)
\le\binom{16383}{30}6^{63}(119/120)^M<1/224.
$$

By Markov's inequality the probability of at least 64 conflicts is below $58/64$. The two upper bounds sum to less than one. Choose an outcome avoiding both events and delete one index from each conflict still present. At most 63 deletions suffice and every $S$ is still missed by an annihilator. Any five-space meets all annihilators, giving the exact value 31. The general upper bound for arbitrary admissible projective families at $3r-3$ is on page 1 of the [manuscript](proof.pdf).

## Lower bounds on the union

Use the notation and equations (1)–(4) of the [manuscript](proof.tex) for a minimal spanning collection of $k$ dual spaces. In this section $D=\sum_{i<j}(1/4-p_{ij})$ denotes the pair deficit in that paper. Count vectors **including zero**, so the targets for $\mathcal U$ are 1695 and 3559. Put $u=\mathcal U/2^m$ and $d=m-k+1$. The quotient images $A_i$ are distinct $d$-spaces with common intersection zero. Call a pair tight when its images meet in dimension $d-1$ and loose otherwise. A loose pair costs at least $1/8$ in $D$.

### Four members

At $m=9$ the earlier four-member proof already gives 1695. At $m=10$ the forest bound allows total weight at most two, where an edge has weight $\dim(H_i\cap H_j)$. The sum $S_2=\sum p_{ij}$ is at most $9/16$. Below equality it is at most $8/16$, already giving 3584 vectors. At equality either one pair has weight two or a triangle has all weights one, with remaining weights zero.

In the first case the two triples containing the pair each contribute at least 16 vectors, and the others at least four each. In the triangle case that triple contributes at least 16 and each other triple contributes at least eight. These follow by subtracting the dual rank from 14. Thus $\mathcal U\ge3520+40-1=3559$.

### Five members

The proof of (3) gives $u\ge95/32+5D/8$. The forest bound gives $D\ge1/2$ for $m=9$ and $D\ge3/4$ for $m=10$. Each deficit is a multiple of $1/16$. If the lower bound on $D$ is strict we already get at least 1700 and 3560 vectors, respectively.

At equality in either case there are six tight pairs forming a complete graph on four vertices. Indeed at $m=9$ at least four pairs are loose, and equality forces exactly four, each of deficit $1/8$. At $m=10$ a maximal tight forest must have three edges and must use the entire rank budget, so the components have sizes four and one for equality. All four pairs joining the fifth space to the first four then have deficit $3/16$.

The first four dual spaces together span ten dimensions. The upper bound follows by tightness, and the fifth adds at most three or four dimensions respectively. In any ordering of the first four, every increment after the first is exactly two. Thus they share a two-space $R$, since any third member meets the sum of the first two in dimension two and this must equal each of its two intersections. Modulo $R$ the four remaining two-spaces are in direct sum. Their annihilators have normalized union $4(1-(3/4)^4)=175/64$. The fifth space meets their dual span in a line in $R$ at $m=9$ and in zero at $m=10$. A vector in the first union already kills $R$. Exactly a fraction $2^{-(m-6)}$ of that union kills the additional independent directions of the fifth space, by uniform extension of linear functionals. Hence

$$
u=1+(1-2^{-(m-6)})\frac{175}{64}.
$$

This gives 1737 and 3649 vectors.

### Six or more at $m=9$

An all-tight collection for $k\ge5$ is impossible in the cases used below. Indeed for $d\ge2$ the manuscript's common-subspace argument puts all images in a $(d+1)$-space, hence all dual members through a single two-space. For $k=6$ here $d=4$, so the loose-case bound gives at least 1704 vectors. Seven members give at least $512(105/32+71/1024)>1695$, and eight or more give more than $512\cdot27/8$.

### Six members at $m=10$

Now $d=5$. We claim $D\ge11/16$. Let $G$ be the graph of loose pairs. If the claim fails, there are at most five edges. Any loose pair with a common tight neighbor has intersection dimension three in the quotient, since its two hyperplanes inside that neighbor intersect in at least three dimensions. If a loose pair has no such neighbor there are already at least five loose edges, since each of the other four vertices is loose with at least one endpoint. In that case any deficit larger than $1/8$ would give $D\ge11/16$. Consequently every loose pair meets in dimension three.

For a loose pair $A,B$ put $J=A\cap B$. Any other member $C$ cuts $J$ in codimension at most the number of its loose pairs with $A,B$. With no loose pair it contains $J$ as just proved. With one loose pair it cuts a hyperplane on the other member, and with two it cuts $A$ in codimension two. As all images have zero common intersection, these costs sum to at least three. Thus every edge of $G$ has endpoint degree sum at least five.

There must be a loose edge by the all-tight exclusion. At most three edges cannot satisfy the degree sum. With four edges every edge meets every other, forcing a star. With five edges, an isolated vertex is impossible. To see this, let $A$ be its image, tight with all five others. Those five hyperplanes cut on $A$ have independent normals since their common intersection is zero. Thus any two span $A$. Two of the five images are tight precisely when their lines modulo $A$ agree. This makes the loose graph on them complete multipartite. The number of edges on five vertices in such a graph is zero, four, or at least six, by considering the largest part.

With five edges and no isolate there is a vertex of degree one. Its neighbor must have degree at least four. If the degree is four, the last edge must reach the sixth vertex from one of the four neighbors, violating the degree sum. Hence this graph too is a star.

Either star gives five pairwise tight images. They lie in a common six-space or contain a common four-space, by the two alternatives proved on page 5 of the manuscript before using trivial common intersection. The first alternative violates the two-space cap on dual members. In the second, the remaining image meets a leaf in dimension at least three, so meets the common four-space in dimension at least two. This contradicts zero common intersection and proves the claim.

Now (4), including its correction at the zero fiber, gives

$$
\mathcal U\ge1024\left(\frac{101}{32}+\frac{11}{24}\frac{11}{16}\right)+17
=\frac{10715}{3}>3559.
$$

### Seven or more at $m=10$

At $k=7,8$ the all-tight exclusion applies. The few-loose-pairs argument on page 4 gives $D\ge3/8$ and $D\ge1/4$, respectively. At seven, (4) gives $u\ge105/32+(11/24)(3/8)+71/1024$. At eight the secant of $f$ through 4 and 5 gives $u\ge8(15/32-(13/160)(3/8))$ since the mean in (1) is at most $4+3/8$. At nine or more, Jensen gives $u\ge9f(5)=279/80$. All three bounds exceed $3559/1024$.

## Equality examples and reproducibility

At $n=13$ take four dual four-spaces through the same line, independent modulo the line. At $n=14$ use two four-spaces sharing a two-space and add two further independent four-spaces in direct sum with their span. Both constructions span the full dual and attain the four-member counts.

Run `python3 -B cap_check.py | diff -u cap_checks.txt -` with [check.py](check.py) in the same folder. The [script](cap_check.py) checks the probability inequalities by integer arithmetic and the small examples by enumerating primal vectors. [Recorded output](cap_checks.txt).

The extra condition excludes the extremal configurations of the earlier packing calculation. We do not know the greatest cutoff at which the transversal number 31 remains attainable without the cap.
