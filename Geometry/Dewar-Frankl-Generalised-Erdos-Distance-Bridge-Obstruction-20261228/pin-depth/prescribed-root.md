# How much can a prescribed root lose?

**27 December 2026 · Proof candidate for review**

A bound for almost every root can fail at a specific root. We quantify the largest possible loss for a single edge and for every fixed bridgeless graph on subsets of the square lattice. The two scales can be different. These are extremal estimates with a **prescribed** root. Erdős #604 lets us choose the pin, so none of the upper examples disprove it.

## 1. Statements

Let $G$ be a fixed connected simple graph with a specified root, $v\ge2$ vertices and $k=v-1$. For an $n$-point set $P$ with $a\in P$, count labeled edge-length vectors of injective drawings with the root at $a$. Denote their number by $D_{G,a}(P)$. Write
$$
 m=\left\lceil\sqrt{n e^T}\right\rceil,\qquad 1\le T\le\log n,\qquad
 R_G(n,T)=\min_{P,a} D_{G,a}(P),
$$
where $P\subset[0,m)^2\cap\mathbb Z^2$ and $a\in P$. Here $T$ is a budget, so $P$ need not fill the prescribed square. Use natural logarithms and put
$$
 H=\log\log n,\qquad B=\frac{T}{\log(2+T)},\qquad
 F=H+\frac{T}{\log(2+T/H)} .
$$
For sufficiently large $n$ the following estimates hold uniformly in the budget. Constants can depend on the fixed graph.

| Rooted graph | $\log(n^k/R_G(n,T))$ |
| --- | --- |
| Every connected $G$ | Between $c_G B$ and $C_G F$ |
| At least one bridge | Between $c_G(H+B)$ and $C_G F$ |
| At least one bridge, none incident to the root | $\Theta_G(H+B)$ |
| $G$ has no bridges | $\Theta_G(B)$ |
| The root is adjacent to a vertex of degree one, including a single edge | $\Theta_G(F)$ |
| Every connected $G$ when $T\ge H^{1+\epsilon}$ for fixed $\epsilon>0$ | $\Theta_{G,\epsilon}(B)$ |

The two rows about graphs with at least one bridge use [the companion argument on typical pairs](typical-pairs.md). In particular every graph with a bridge has log loss $\Theta_{G,C}(H)$ if $T\le C H$.

For a single edge the minimum number of positive distances from a prescribed point is
$$
 \boxed{\quad n\exp\left[-\Theta\left(\log\log n+
                 \frac{T}{\log(2+T/\log\log n)}\right)\right].\quad}         \tag{1}
$$
The estimates specify the order of the **logarithmic loss**, not its leading constant. The last row follows from the first because $F\asymp_\epsilon B$ there. In particular for every fixed $0<\delta<1/2$, allowing a side length $\lfloor n^{1-\delta}\rfloor$ gives a log loss of order $\log n/\log\log n$ for **all** these connected graphs. Sandwich this side between the sides for $T=(1-2\delta)\log n\pm 1$ and use monotonicity.

**Where the root matters.** Attach a leaf to one corner of a triangle. Use the budget $T=H\log H$. If the root is at the corner adjacent to the leaf, the log loss has order $H\log H/\log\log H$. At either of the other two triangle corners it has order $H$. This compares two worst-case counts for the same graph with the same budget, taking the minimum separately for each specified vertex.

Even for triangles and $T=\sqrt{\log n}$ there are sets with a root admitting $o(n^2)$ records, though [the unequal-endpoint argument](unequal-endpoints.md) gives $\gg n^2$ at all but any prescribed fixed fraction of the roots. Compare also the [dense arithmetic core argument](../separated-bridges/core-root.md), which prescribes a point anywhere in the plane but requires bounded density loss in its normalized arithmetic setting. Here the root belongs to $P$. The proofs here use elementary lattice counts, standard prime estimates and §§1–2 of that argument. No general pinned-distance preprint is needed.

## 2. A lower bound at every pin for every graph

Let $r_2(t)$ count ordered signed representations of $t$ as a sum of two squares. For a positive integer $s$ and $X\ge2$,
$$
   \sum_{1\le t\le X} r_2(t)^s
                \le 4^s X(1+\log X)^{2^s-1}.                                \tag{2}
$$
Indeed $r_2(t)\le4\tau(t)$ by Gaussian factorization. Each split prime exponent $e$ allows $e+1$ assignments to the two sides, nonsplit primes have at most one, and there are four units. Also $\tau(t)^s\le d_{2^s}(t)$, where $d_j$ counts ordered products of $j$ positive integers. At a prime power, encode $s$ choices from $\{0,\ldots,e\}$ as rows of $e$ binary entries with that many initial ones. The multiset of columns recovers all row sums and has at most $\binom{e+2^s-1}{e}$ possibilities. Sum $d_j$ by choosing the first $j-1$ factors and bounding the number of last factors by division. This proves (2).

Take $u=\lfloor\log_2(2+T/H)\rfloor\ge1$ and $X=2m^2$. From any pin the number of targets on circles with $r_2(t)>\exp(CF)$ is at most
$$
                e^{-uCF}4^{u+1}X(1+\log X)^{2^{u+1}-1}=o(n).
$$
In fact $\log(X/n)\le T+O(1)$, $\log(1+\log X)\ll H$, $2^u H\ll H+T$, and $uF\gg H+T$, so a large absolute $C$ suffices. Grow a spanning tree from the root. For each new vertex one has at least $n/2$ admissible unused positions and therefore at least $n e^{-CF}/2$ distinct lengths. Keep one placement per length and continue. This gives $R_G\ge n^k e^{-O_G(F)}$ since all tree labels appear in the graph record.

## 3. Rotating several vertices together

We next construct a root with at most $n^k\exp(-c_G B)$ records for any connected graph. For large $T$ let $s=\lfloor cT/\log(2+T)\rfloor$ for small absolute $c>0$. Let $q$ be the product of the first $s$ rational primes $p\equiv1\bmod4$. Write $p=\pi_p\bar\pi_p$ with Gaussian primes. The prime number theorem in this fixed progression gives $\log q=O(s\log(2s))$, so choose $c$ to make $3\log q\le T/2$. For each binary vector $e$ indexed by these primes let $\alpha_e$ be the product choosing $\pi_p$ or $\bar\pi_p$ according to $e_p$. Put
$$
 J=\left\lceil\sqrt{n/2^s}\right\rceil,\qquad
 Y=\{1+q(u+iv):1\le u,v\le J\}.
$$
The copies $\alpha_eY$ are disjoint by their valuations at the chosen primes and avoid zero. With zero adjoined, they fit after translation into a square of side $O(q^{3/2}J)\le m$ for large $T$. Their union contains at least $n$ points. Keep any $n$ including the root zero, understood before translation.

For a placement of the other $k$ vertices, record their $k$ elements of $Y$ and all ratios $\alpha_{e_i}/\alpha_{e_1}$. This determines the lengths since $|\alpha_{e_1}|=\sqrt q$. At a single prime the vector of binary choices on the $k$ vertices gives at most $2^k-1$ possible vectors of differences from the first entry. The two constant vectors give the same differences. Hence the number of records is at most
$$
           J^{2k}(2^k-1)^s\le(1+o(1))n^k(1-2^{-k})^s .                      \tag{3}
$$
Rounding is harmless uniformly since $2^s=n^{o(1)}$. For bounded $T$ take a centrally symmetric lattice set of odd size $n$ or $n+1$ including its center. It fits since an odd square of side $\sqrt n+O(1)$ suffices. All nontrivial injective rooted assignments pair off under the half-turn. If necessary delete one noncentral point. This gives a fixed positive log loss and completes the construction.

## 4. Every root of a bridgeless graph

By §2 we need only treat $T<H^2$, so $m=n^{1/2+o(1)}$. In this range all circles centered at lattice sites contain $n^{o(1)}$ points of the square. We use the elementary bound
$$
   \log\tau(t)\ll \frac{\log(2t)}{\log(2+\log(2t))}.
$$
For large $t$, primes below $\sqrt{\log t}$ contribute at most $O(\sqrt{\log t}\log\log t)$ to the logarithm. Larger primes have total exponent at most $2\log t/\log\log t$, and $e+1\le 2^e$. This proves the bound.

### A triangle at one fixed root

Translate the root to zero. For ordered distinct nonzero displacements $x,y$ let $I=(x,y)$ be their Gaussian gcd ideal. Each nonzero ideal $D$ of norm $d\le2m^2$ divides at most $O(m^2/d)$ displacements, by the lattice spacing $\sqrt d$. No larger ideal divides a nonzero displacement here. There are $O(U)$ ideals of norm at most $U$ by counting generators. Thus
$$
       \#\{(x,y):\mathrm N I>R\}
             \ll m^4\sum_{\mathrm N D>R}(\mathrm N D)^{-2}
             \ll n^2 e^{2T}/R .
$$
Use $R=C e^{2T}$ with $C$ large. At least $0.9n^2$ pairs remain for large $n$.

Any other ordered triangle with the same root and lengths is given by a rotation of the two displacements, possibly after conjugation. This follows from equality of the Gram matrices and includes collinear pairs. A rotation taking the pair to lattice points is multiplication by a Gaussian rational $u=\alpha/\beta$ in lowest terms. Its denominator divides both inputs. Moreover $\alpha\bar\alpha=\beta\bar\beta$ and coprimality imply $\beta\mid\bar\alpha$. Equality of norms makes them associates. Thus each denominator ideal allows at most four rotations. There are at most $\tau(\mathrm N I)^2$ ideal divisors by prime factorization, and the conjugate ideal has the same count. Each retained pair therefore has at most
$$
                         8\tau(\mathrm N I)^2\le \exp(O(B))                  \tag{4}
$$
competitors. This proves the required triangle comparison estimate at every root.

### Paths and cycles with their old vertices fixed

For each fixed $j\ge1$ and two distinct prescribed endpoints, the number of ordered pairs of injective $j$-edge paths with matching edge lengths between them is $O_j(n^{j-1})$. For $j=1$ this is immediate. For $j\ge2$ put the terminal point at zero. Separate the last two edges, writing $A,B'$ for the respective vertices immediately before those two edges and $x,y$ for the last intermediate vertices. If $|A|=|B'|$, appending a temporary edge to zero gives matching $(j-1)$-edge paths. By induction there are $O_j(n^{j-2})$ such prefix pairs, and for each $x$ at most two $y$ by the two circles since $B'\ne0$. For $|A|\ne|B'|$ the circle bound gives at most $n^{j-2+o(1)}$ prefix pairs. The [unequal-endpoint bound](unequal-endpoints.md) gives $O(m\log(2m))$ last pairs for each, contributing $o(n^{j-1})$.

For a $j$-cycle with prescribed root, $j\ge3$, retain at least a fixed fraction of all $n^{j-1}$ tuples with at most $n^{j-1}\exp(O_j(B))$ ordered comparisons. Start with (4), then require the prefix of $j-1$ vertices closed by a temporary edge to be retained by induction. Every such prefix has $n-O_j(1)$ injective extensions. The equal-radius part now costs at most $2n$ times the preceding comparison bound, and the unequal part again costs $n^{j-2+o(1)}O(m\log(2m))$. Only the original cycle edges enter the final record.

Decompose a bridgeless graph starting at its root as in [the assembly proof](unequal-endpoints.md) §3. Each step adds an open path between two fixed old vertices or a cycle at one fixed old vertex, with $t$ new vertices. The estimates just proved are uniform in those old positions. Avoiding the other occupied sites discards only $O_G(n^{t-1})$ tuples. Cauchy–Schwarz gives at least $n^t\exp(-O_G(B))$ records at each step. Choose one extension per record and multiply. This proves the claimed bridgeless lower bound at every root.

## 5. A single prescribed pin in the intermediate range

We finish the matching construction for (1). When $T\ge H^2$, §3 suffices because $F\asymp B$. For $T\le C_0 H$ with fixed large $C_0$, put $n$ sites in a square of side $\lceil\sqrt n\rceil$. The [Landau–Ramanujan estimate](https://mathworld.wolfram.com/Landau-RamanujanConstant.html) bounds the number of possible squared distances by $O(n/\sqrt{\log n})$, giving log loss $\gg H\asymp_{C_0} F$.

It remains to treat $C_0 H<T<H^2$. Set
$$
     r=\left\lfloor \frac{c T}{\log(2+T/H)}\right\rfloor,\qquad
     Y=n^{1/(10r)}
$$
with small absolute $c>0$. Use the split primes $H^4<p\le Y$ and choose one Gaussian prime $\pi_p$ above each. By [Mertens' theorem in a fixed progression](https://people.math.carleton.ca/~williams/papers/pdf/057.pdf),
$$
                 \mu=\sum_p 1/p=(1/2+o(1))H
$$
since $\log\log Y=H-O(\log H)$ and $\log\log(H^4)=o(H)$. Define $e_r=\sum_{|S|=r}\prod_{p\in S}p^{-1}$ for subsets of this prime list. Selecting primes successively without replacement loses at most $r/H^4=o(1)$ reciprocal weight at any step. Thus $e_r\ge (H/3)^r/r!$ for large $n$.

In the disk $0<|z|\le m/4$ of Gaussian lattice points, let $W(z)$ count $r$-subsets $S$ for which $\prod_{p\in S}\pi_p$ divides $z$. Every union of two such subsets gives an ideal of norm at most $Y^{2r}=n^{1/5}$. Its nonzero points in the disk therefore number between constant multiples of $m^2$ divided by its norm, by scaling the disk. Consequently
$$
  \sum_z W(z)\gg m^2 e_r,\qquad
  \sum_z W(z)^2\ll m^2 e_r\,2^r e^\mu .                                      \tag{5}
$$
Indeed fix the first subset. There are at most $2^r$ choices for the intersection with the second one. Sum the remaining reciprocal products over all subsets of the other primes, bounded by $\prod(1+1/p)\le e^\mu$.

Cauchy–Schwarz gives at least $c_1 m^2 e_r 2^{-r}e^{-\mu}$ distinct nonzero points with $W>0$. Thus
$$
         \log\frac{\#\{z:W(z)>0\}}{m^2}
                \ge -O(H)-O\big(r\log(2+r/H)\big).
$$
Choose $C_0$ sufficiently large, then $c$ sufficiently small. This is at least $-T/2$, so there are more than $n$ such points.

Each circle represented by one of these points has at least $2^r$ lattice points in the disk. For any witnessing subset, replace each selected Gaussian factor by itself or its conjugate independently. All outputs have the same norm and are distinct by valuation, even if the original number contains further copies of the primes. Thus one can select $n-1$ sites on at most $\lceil(n-1)/2^r\rceil$ circles, using the full circles, and adjoin zero. Translate into the prescribed square. As $r\gg F$ in this range and $2^r=n^{o(1)}$, this proves (1).

If a degree-one vertex is joined directly to the specified root, first assign the other $k-1$ free vertices in at most $n^{k-1}$ ways. The remaining edge has only the distances from the root as possible labels, so the same construction gives the asserted graph upper bound.

The remaining case for this logarithmic classification is a root incident to a bridge but adjacent to no leaf, in the intermediate budgets where $F/(H+B)$ can grow. The path with two edges rooted at one end is the first such case. No unrestricted planar graph law is asserted.

[Finite checks](check_prescribed_root.py) · [Recorded output](prescribed-root-results.txt)
