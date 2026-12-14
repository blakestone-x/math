# Sharp additive energy under an ordered-fiber cap

**2790.** We bound sums with multiplicity, with a correction controlled by the fibers of the two *summands*, and determine equality in the resulting uniform energy bound. One application is to angular sums or differences when at most $M$ points on each circle belong to any one regular polygon. This is an additive theorem, not a rare-distance cutoff.

## 1. Statement

Let $G$ be abelian, $\pi:G\to L$ a homomorphism into an abelian group with a translation-invariant total order, and $A,B\subset G$ finite nonempty sets. Write $r=|A|\le s=|B|$ and suppose every fiber of $\pi$ contains at most $M$ members of $A$ and at most $M$ members of $B$, separately. Here $M$ is a positive integer. Let $m_i$ be the sizes of the nonempty fibers of $A$, $n_j$ those of $B$, and $N=\max_j n_j$. Define
$$
 \nu_z=|\{(a,b)\in A\times B:a+b=z\}|,\qquad E(A,B)=\sum_z\nu_z^2.
$$

**Theorem.** We have
$$
 3E(A,B)\ \le\ 3r^2s-r^3+r+N\sum_i(m_i^2-1)
 \ \le\ 3r^2s-r^3+rM^2.                                      \tag{1}
$$
In particular the deficit of the left side from the right side is at least
$\sum_i(M-m_i)(M m_i+1)$. If $r=s$ we also have
$$
 E(A,B)\le \frac{2r^3}{3}+\frac{\sum_i m_i^3+\sum_j n_j^3}{6}. \tag{2}
$$
The inequalities hold as well for differences by replacing $B$ by $-B$.

Equality between the two ends of (1) holds **if and only if** there is a subgroup $H\le\ker\pi$ of order $M$ with the following properties:

* $A$ is a union of $q=r/M$ cosets of $H$ and $B$ a union of $p=s/M$ cosets of $H$, the cosets in each union having distinct images under $\pi$.
* If $q>1$, then for some $a,b,d\in G$ with $\pi(d)>0$,
$$
 A=\bigcup_{i=0}^{q-1}(a+i d+H),\qquad
 B=\bigcup_{j=0}^{p-1}(b+j d+H).
$$
When $q=1$ there is no progression condition on $B$.

Thus the uniform inequality is sharp for matching divisibilities when such cosets and steps exist. It is not asserted optimal for every $r,s,M$; when $M>r$ the immediate $E\le r^2s$ is stronger.

## 2. A two-cut truncation estimate

Order each set by nondecreasing image under $\pi$, breaking ties arbitrarily. In the $r\times s$ matrix of actual sums, for $1\le t<r$ retain the union of the first $t$ rows and the last $t$ columns. This has $t(r+s-t)$ cells. The row cut is after row $t$, the column cut after column $s-t$.

If either cut falls between distinct fibers, set $d_t=0$. Otherwise let the split row fiber have $m$ entries, $a$ of them before the cut, and the split column fiber have $n$ entries, $b$ before the cut. Set
$$
 d_t=\min\{ab,(m-a)(n-b)\}.
$$
Then
$$
 \sum_z \min(t,\nu_z)\ge t(r+s-t)-d_t.                         \tag{3}
$$

Indeed a given label occurs at most once in any one row or column. If it occurs more than $t$ times among the retained cells, it must occur in the northwest rectangle (first $t$ rows, first $s-t$ columns) and also in the southeast rectangle (remaining rows, last $t$ columns). For any such pair, both indices increase. Equality of the actual sums implies equality of each of the two images separately, since neither can decrease and the order is translation invariant. Thus both cuts must split fibers. Every such northwest and southeast occurrence belongs to the corresponding part of the *same* split-fiber product, determined by the cuts alone. Delete the smaller of these two parts simultaneously for all labels. What remains has each label at most $t$ times, proving (3). In particular
$$
 d_t\le\sqrt{a(m-a)b(n-b)}\le mn/4\le M^2/4
$$
when both fibers split.

For the energy estimate use a more precise one-sided bound. For a cut inside a row fiber of size $m$, at position $1\le a<m$,
$$
 d_t\le N\frac{a(m-a)}m.                                      \tag{4}
$$
This is immediate if the column cut does not split a fiber. Otherwise the increasing $ab$ and decreasing $(m-a)(n-b)$ agree at $b=n(m-a)/m$, so their minimum is at most $n a(m-a)/m$. As $t$ runs from $1$ to $r-1$ every internal row-fiber cut occurs once, and $\sum_{a=1}^{m-1}a(m-a)=(m^3-m)/6$. Hence
$$
 \sum_{t=1}^{r-1}d_t\le\frac N6\sum_i(m_i^2-1).
$$
Since $0\le\nu_z\le r$ and $\sum_z\nu_z=rs$, summing the scalar identity $v^2=(2r-1)v-2\sum_{t=1}^{r-1}\min(t,v)$ for integers $0\le v\le r$ gives
$$
 E\le r^2s-\frac{r^3-r}3+2\sum_{t=1}^{r-1}d_t.
$$
This proves (1), including the stated deficit since
$r(M^2-1)-M\sum_i(m_i^2-1)=\sum_i(M-m_i)(M m_i+1)$.

For (2) use $2d_t\le a(m-a)+b(n-b)$ by the geometric-mean bound, with zero contribution for each unsplit fiber. For $r=s$ the column cuts too sweep all internal positions once. Substitution gives (2).

## 3. Classification of equality

Equality in the uniform bound forces $m_i=M$ for every $i$ by the deficit. It forces equality in (3) at every $t$ because all truncation losses enter with the same sign. When $r>1$, $d_1\le M-1$ by (4) or by a cut between fibers, and thus $|A+B|=r+s-1-d_1\le r+s-M$. When $r=1$, $M=1$ is forced and $|A+B|=s$ directly.

Write $A_i,B_j$ for the fibers in increasing order, with $q$ row fibers and initially $p$ column fibers. In the $q\times p$ array of sets $A_i+B_j$, a path from $(1,1)$ to $(q,p)$ advancing one row or one column at each step visits $q+p-1$ distinct images. Each visited cell contains at least $M$ actual elements, since it contains a translate of $A_i$. Consequently
$$
 r+s-M\ \ge\ |A+B|\ \ge\ (q+p-1)M\ \ge\ r+s-M .
$$
Hence $s=pM$, all $B_j$ have size $M$, every cell has size $M$ (each lies on such a path), and every path covers the entire sumset.

If $|U|=|V|=|U+V|=M$, then all $U+v$ for $v\in V$ coincide. The stabilizer of $U$ contains $V-v_0$ for any $v_0\in V$ and has size at most $M$ because its translate by one member of $U$ lies in $U$. Thus both sets are cosets of this subgroup of order $M$. Applying this in every cell yields a single common subgroup $H$: in each row it is the stabilizer of $A_i$, and in each column that of $B_j$. It lies in $\ker\pi$ since its translates are fibers of the finite sets.

If $q>1$ then $p>1$. For each elementary square of the array compare two paths identical except for the choice of the intermediate cell in that square. Since each path covers the sumset by disjoint cells, $A_{i+1}+B_j=A_i+B_{j+1}$. In $G/H$ this equates every successive increment of the row cosets to every successive increment of the column cosets. Lifting the common increment gives $d$ with $\pi(d)>0$.

Conversely, for the displayed progressions each index sum occurs on one coset of $H$, with distinct index sums giving distinct images. If $c_k$ is the number of index pairs with sum $k$, each of the $M$ elements in that coset has $M c_k$ representations. Thus
$$
 E=M^3\sum_k c_k^2=M^3\left((p-q+1)q^2+2\sum_{i=1}^{q-1}i^2\right)
   =r^2s-\frac{r^3-rM^2}{3}.
$$
For $q=1$, the same answer follows from $s$ sums of multiplicity $M$, regardless of the positions of the distinct column fibers. This also proves sharpness in (2) for the equal-size progression examples.

## 4. Angular specialization and context

In any abelian group one can restrict to the subgroup generated by $A\cup B$ and quotient by its torsion subgroup. The resulting finitely generated torsion-free abelian group has a translation-invariant total order by a free basis and lexicographic order. In $\mathbb R/\mathbb Z$ the fibers are phases modulo rational turns. A finite set of one phase lies in a regular polygon by taking a common denominator, and the converse holds. For every $1\le q\le p$ and every $M\ge1$, take the subgroup of order $M$ and an irrational step (reverse the step if necessary). This realizes the sharp angular examples. Equal angular differences are counted here with their signs; equality of cosines is not the same condition.

For comparison [2744, §1](https://github.com/blakestone-x/math/blob/8ade9cda80bb7bd18a7810a860e503650d94e6cd/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md) uses this phase order for planar shells and gives a separate geometric restriction: in a putative Erdős–Pach failure on $n$ sites each phase on each positive-radius circle has size $<\sqrt{48n}$. For two such angle sets one may therefore use their maximum actual phase size $M$ in (1), with $M^2<48n$. The present proof does not use that geometric restriction and gives no new order threshold on its own.

The truncation $\sum_z\min(t,\nu_z)$ is the sum of the sizes of the first $t$ popular sumsets in Pollard's theorem. [Hamidoune–Serra, Theorem 1](https://arxiv.org/pdf/0804.2593) use the largest size of a subgroup coset **contained in the sumset**. See also the quadratic correction in [Grynkiewicz–Wang, Theorem 1.6](https://arxiv.org/pdf/2601.17922) in terms of that sumset parameter and their different structural Theorem 1.8. Here (3) uses the two particular split fibers of the **summands**, followed by summation of (4) to obtain an energy and equality statement. The parameters need not agree: for $A=B=\{0,1,\ldots,k\}$ in the cyclic group of order $2k+1$ with $k\ge1$, the torsion fiber cap is $k+1$ but the sumset is the whole group; for $A=B=\{0,1\}$ in a cyclic group of prime order at least five the corresponding sizes are two and one. These comparisons, checked 2026-12-14, are not a priority claim.

## 5. Reproduction

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The script checks every unordered pair of nonempty subsets of three finite grids: three rows over the cyclic kernel of order 3 and two rows over each of the two abelian kernels of order 4. Row coordinates add in $\mathbb Z$, not cyclically. It tests the seam bound, energy, deficit and equality criterion at the actual maximum fiber size, as well as 936 full progression examples. These finite controls are not substitutes for the proof.
