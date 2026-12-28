# Where the moment bound changes on the square grid

**28 December 2026 · AI-assisted proposed proof for independent review**

[Plane guide](README.md) · [Long ears](long-ears.md) · [Short ears](quantitative-graphs.md) · [Finite checks](check_ear_lower.py) · [Output](ear-lower-results.txt)

## 1. Result

Let $P=\{0,\ldots,m-1\}^2$, $n=m^2$, $L=\log(2n)$. Draw $k$ labeled sites uniformly without replacement, $3\le k\le n$. For a path record the ordered lengths and both endpoint sites. For a cycle record the ordered lengths and the site of label zero. In either case let $M_k$ count **all** injections with this same record.

For any fixed $0<\alpha\le1$ put $d=2^\alpha-1$. We propose the following two-sided estimate, with $C=C_\alpha$ independent of $m,k$.
$$
 \boxed{\displaystyle
   C^{-k}\left(1+\frac{L^{d(k-1)}}{n^\alpha}\right)
   \le \mathbb E M_k^\alpha
   \le C^k\left(1+\frac{L^{d(k-1)}}{n^\alpha}\right).}                 \tag{1}
$$
The lower bound through $k\le L^2$ uses only the arithmetic in §§2–3. This already determines the obstruction at the transition. Section 4 extends it through $k=n$ using doubly stochastic matrices. The upper bound in §§5–6 uses incidence arguments from [Long ears](long-ears.md) (LE) and [Quantitative graphs](quantitative-graphs.md) (QG), including the proposed comparison estimates cited there. The unrestricted pin moment is unnecessary on this grid.

For general planar sites LE gives $\|M_k\|_\theta\le C^k(1+L^k/n)$ for some absolute $\theta>0$, writing $\|M\|_\theta=(\mathbb E M^\theta)^{1/\theta}$. On the grid (1) gives the transition for order $\alpha$ at
$$
                         k\sim \frac{\alpha}{2^\alpha-1}
                                         \frac{L}{\log L}.             \tag{2}
$$
Indeed at or below the displayed quantity the upper bound is exponential in $k$. Above any fixed larger multiple of $L/\log L$ the lower bound outgrows every $C^k$. The coefficient is one at order one and tends to $1/\log 2$ as the order decreases to zero. Even allowing an arbitrarily small **fixed** moment, a universal exponential bound cannot extend beyond that latter coefficient.

## 2. Radius weights

Use $D(N)=r_2(N)/4$ for positive integers, with $r_2$ counting all ordered signed representations by two squares. Thus $D$ is multiplicative, with values on $p^a$ given by $a+1$ for split primes $p\equiv1\pmod4$, $\mathbf1_{2\mid a}$ for inert primes and one at $2$. This follows from Gaussian integer factorization. We need
$$
            \sum_{N\le X}D(N)^{1+\alpha}\asymp_\alpha
                               X\log(2X)^d,\qquad X\ge1.               \tag{3}
$$

Here are details. Write the pointwise power as a Dirichlet convolution $D^{1+\alpha}=D*h$. On split prime powers $p^a$, $a\ge1$,
$$
               h(p^a)=(a+1)^{1+\alpha}-2a^{1+\alpha}+(a-1)^{1+\alpha}.
$$
These values are nonnegative by convexity, with $h(p)=2d$. All other positive prime powers have zero $h$. Since $\sum_{N\le Y}D(N)\asymp Y$ by a lattice disk count, it suffices to estimate $\sum_{l\le X}h(l)/l$. The Euler product through $X$ is $O_\alpha(\log(2X)^d)$ by the reciprocal-prime estimate
$$
               \sum_{p\le X,\ p\equiv1\bmod4}\frac1p
                           =\tfrac12\log\log X+O(1).                  \tag{4}
$$
The prime powers of exponent at least two contribute a bounded factor. For (4) one may take logs of the Euler products for $\zeta(s)$ and $L(s,\chi_4)$ at $s=1+1/\log X$. The latter has nonzero limit $\pi/4$ by the alternating series. Replacing $p^{-s}$ by $1/p$ through $X$ costs $O((\log X)^{-1}\sum_{p\le X}(\log p)/p)=O(1)$, and the tail is $O(1)$ by Chebyshev's prime counting bound and partial summation.

For the lower bound use only squarefree products of split primes $P_0<p\le X^\epsilon$, with $P_0$ sufficiently large and $\epsilon>0$ sufficiently small, both fixed. In the measure proportional to $(2d)^{\omega(l)}/l$ on these products, the expected $\log l$ is $O(\epsilon\log X)$, and the expected $\sum_{p\mid l}1/p$ is at most $2\sum_{p>P_0}p^{-2}$. Thus by Markov, for any fixed small $\eta>0$ one can arrange
$$
   \sum_{l\in\mathcal S_X}\frac{(2d)^{\omega(l)}}{l}\gg_{\alpha,\eta}
                     \log(2X)^d,                                     \tag{5}
$$
where $\mathcal S_X$ consists of squarefree split products $l\le X^{1/4}$ with $\sum_{p\mid l}1/p\le\eta$. Indeed both restrictions retain together at least half the above product mass, which has this order by (4). This proves (3).

We also use $\max_{1\le N\le 2n}D(N)=\exp(O(L/\log L))$. To see this for large $n$, bound the contribution to the log divisor count from primes below $\sqrt L$ by $O(\sqrt L\log L)$ and use $\log(a+1)\le a\log2$ above that cutoff.

## 3. The lower bound near the transition

First group injective paths by just their ordered squared lengths. Let $m_R$ denote a class size at any current prefix. Each endpoint admits at least $D(N)$ targets at squared distance $1\le N\le n/9$, by taking all nonnegative-coordinate displacements and choosing the signs toward the longer sides of the grid. This works for $m\ge3$. For a prefix with $j$ sites the preceding labels bar at most $j$ choices. Averaging the numbers barred over the class gives nonnegative $b_N$ with $\sum b_N\le j$, and
$$
                           m_{R,N}\ge m_R(D(N)-b_N)_+ .
$$
Therefore for $j\le L^2$ and large $n$,
$$
       \sum_N m_{R,N}^{1+\alpha}\ge m_R^{1+\alpha} c_\alpha n L^d .
$$
Indeed by (3) the unbarred sum of the powers of $D$ has this lower bound with a larger constant, and deleting the barred choices loses at most $2j\max D^\alpha=n^{o(1)}$ in that sum.

Start with the empty length list on one label, of multiplicity $n$. Iterating gives
$$
                    \sum_R m_R^{1+\alpha}
                     \ge n^{1+\alpha}(c_\alpha nL^d)^{k-1}.             \tag{6}
$$
Refining by the ordered endpoint sites divides the right side by at most $n^{2\alpha}$ by convexity. This refinement also determines the pinned cycle record on adding the closing edge. Dividing by $(n)_k\le n^k$ proves the lower bound of (1) for $k\le L^2$, since $M_k\ge1$ always.

## 4. Preserving the lower bound up to all sites

Here the barred choices could include most of the useful displacements. We use a matrix supported on the grid itself. For distinct sites $x,y$ put
$$
         W_{xy}=D(|x-y|^2)^\alpha,\qquad W_{xx}=0.
$$
All its row sums are at most $C_\alpha n L^d$ by (3). We claim there is a doubly stochastic matrix $B$ such that entrywise
$$
                          W\ge c_\alpha n L^d B .                     \tag{7}
$$

### A doubly stochastic matrix from congruence classes

Take $l\in\mathcal S_n$ from (5). For each $p\mid l$ choose one Gaussian prime ideal above $p$, and let $I$ be their product of norm $l$. In each coset of $I$ on the grid join distinct points whose difference is not in $p\mathbb Z[\mathrm i]$ for any $p\mid l$. Let $A_I$ be the resulting zero-one matrix. Then
$$
                       \sum_{l\in\mathcal S_n}d^{\omega(l)}
                                      \sum_{I} A_I\le W.               \tag{8}
$$
For a given nonzero difference $z$, each split prime dividing $|z|^2$ gives at most one admissible choice of prime ideal. When both divide $z$ the prime is forbidden. Allowing all subsets gives a factor at most $1+d=2^\alpha$ per such rational prime, bounded by the corresponding factor of $D(|z|^2)^\alpha$.

Each coset has $s\asymp n/l$ sites. Indeed an ideal of norm $l$ is a rotated square lattice of mesh $\sqrt l$, and tiling by its squares bounds the boundary error by $O(m/\sqrt l+1)$. Inside each coset the forbidden partners for a prime $p\mid l$ form a coset of $I\cap p\mathbb Z[\mathrm i]$ of norm $lp\le n^{1/2}$, so there are $O(n/(lp))$. Taking $\eta$ in (5) sufficiently small, at least $3s/4$ partners remain at every site, also accounting for the deleted diagonal.

On the two copies of that coset the bipartite adjacency matrix supports a doubly stochastic matrix with entries at most $2/s$. In fact put capacity $2/s$ on allowed edges and unit supply and demand on vertices. The max-flow min-cut inequalities are that any two subsets of sizes $a,b$ have total edge capacity at least $a+b-s$. If $a+b>s$ and $a\ge b$, each of the $b$ vertices has at least $a-s/4\ge a/2$ neighbors in the first subset. Thus capacity is at least $ab/s\ge a+b-s$. The other order is symmetric. Combining the cosets gives $A_I\ge c(n/l)B_I$ for a doubly stochastic $B_I$. Take a weighted average in (8), using the $2^{\omega(l)}$ choices of $I$ and (5), to get (7).

### From permutations to injective paths

Let $U_k$ be the total product of consecutive $W$ entries over all ordered injections of $k$ sites, with $U_1=n$. We show
$$
                        U_k\ge C_\alpha^{-k} n^k L^{d(k-1)} .           \tag{9}
$$
We use the van der Waerden permanent theorem of Egorychev and Falikman, $\operatorname{per}(B)\ge n!/n^n\ge e^{-n}$. By (7) and the divisor bound, the largest entry of $B$ is at most $n^{-1/2}$ for large $n$.

The total product weight in $B$ of permutations having at least $r=\lceil 8n/\log n\rceil$ cycles is at most $\binom nr n^{-r/2}$. Indeed regard $B$ as independent row choices. Select one distinguished vertex from each of $r$ distinct cycles. For fixed distinguished set, reveal all other images. In any admissible completion, starting at each vertex with missing preimage and following revealed edges gives a path ending at a distinguished vertex, possibly of length zero. That vertex must close its own path since the distinguished vertices occupy different cycles. So there is at most one completion, of conditional probability at most $n^{-r/2}$. Take the union over the sets.

This cost is at most $e^{-2n}$ for large $n$. Thus permutations with fewer cycles contribute at least $e^{-n}/2$ in $B$ and at least $e^{-n}(c_\alpha n L^d)^n/2$ in $W$. Cut one edge of each cycle and concatenate the resulting paths in a fixed deterministic order. Each removed weight is at most $n$ for large $n$, and each added weight at least one. There are at most $2^{n-1}$ preimages of the resulting ordered path, since specifying the cuts recovers all cycles. As $n^r=e^{O(n)}$, this proves (9) at $k=n$.

Write $n=qk+s$, $0\le s<k$. Splitting an ordered path on $n$ sites into consecutive blocks and dropping distinctness between blocks gives
$$
                     U_n\le n^q U_k^q U_s,\qquad U_0=1.
$$
Use $U_s\le (C_\alpha n L^d)^s$ from the row sums. Taking $q$-th roots gives $U_k\ge C_\alpha^{-O(k)} n^{k-1}L^{d(k-1/q)}$ since $n/q\le 2k$. Thus (9) follows for $k\ge L$ since the extra loss $n$ is at most $e^k$. For $k<L$ the row lower bound from (7) still holds with a smaller constant after excluding $k$ sites, by the divisor bound, proving (9) directly.

Finally, group by unpinned path lengths as in §3. Hölder gives
$$
       U_k \le \left(\sum_R m_R^{1+\alpha}\right)^{1/(1+\alpha)}
              \left(\sum_{N\le2n}D(N)^{1+\alpha}\right)^{(k-1)\alpha/(1+\alpha)}.
$$
Use (3) and (9) to get (6) with adjusted constants, now for every $k$. Refining by the endpoints as before proves the full lower bound.

## 5. Upper bound by separating the two kinds of comparisons

The long-walk estimate is most effective here if the arithmetic weight is charged only on walks that visit a large set of low-ranked entries. Charging it also on the other walks would leave an extra logarithmic power even well below (2).

Write $A$ for the **positive-length** equal-distance matrix on pairs of sites, and define $H$ by multiplying each nonzero entry of $A$ of squared length $N$ by $D(N)^{\alpha-1}$. For any pair of starting sites, the number of matching next pairs at $N$ is at most $16D(N)^2$. Thus (3) gives
$$
     \|A\|_{\infty\to\infty}\ll nL,\qquad
     \|H\|_{2\to2}\le\|H\|_{\infty\to\infty}\ll_\alpha nL^d,            \tag{10}
$$
using symmetry. Both matrices satisfy the row and column cap of LE §2 for large $n$. We will assume $n$ sufficiently large in terms of $\alpha$, absorbing bounded $n$ into constants.

### The exceptional walks

Use LE §2, especially its estimate (5), with $\tau=1/\log L$. Put $R_0=\lfloor n^{2-2\tau}/2\rfloor$. For an initial vector $f\ge0$ and any $i\ge0$, the vector $(H/n)^i f$ outside its largest $R_0$ positions has Euclidean norm at most
$$
                    C_\alpha^{i+1} n^{-1+5\tau} L^{di}\|f\|_1.         \tag{11}
$$
Indeed iterate with truncation to $R_0$ sites as in LE. Its rank exponent $h=1/2-2\tau$ bounds the norm discarded at step $l$, starting at $l=0$, by $R_0^{-h}(C\tau^{-2})^l\|f\|_1$. Propagate that discarded vector using (10) for the remaining $i-l$ steps. Since $\tau^{-2}=(\log L)^2\le L^d$ eventually, the sum is bounded by (11). This bounds the error from an approximation supported on $R_0$ positions. Keeping the largest $R_0$ positions of the actual vector minimizes that error.

Consider walks of $j$ steps contributing to $f^{\mathsf T} A^j f$ with $f$ an indicator. At time $i$ choose a set $S_i$ consisting of the largest $R_0$ positions of **each** of $(H/n)^i f$ and $(H/n)^{j-i}f$, taking the union. Break ties arbitrarily.

* The walks staying in the prescribed sets have total **unweighted** count at most $(Cn)^j\|f\|_2^2$. Restrict each intermediate vector to $S_i$, including at the start. Its support has size at most $n^{2-2\tau}$. Thus LE (5) at rank exponent zero applies to $A/n$ at every step with an absolute constant.
* The other walks have total **weighted** count using $H$ at most
$$
          C_\alpha^{j+1}n^j n^{-2+10\tau} L^{dj}\|f\|_1^2 .            \tag{12}
$$
  Indeed fix a time $i$ outside $S_i$. The normalized contribution there is the dot product of the two vectors in (11), at times $i$ and $j-i$, restricted to the complement of $S_i$. Apply (11) on **both** sides, then sum over $0\le i\le j$. This use of forward and backward ranks is what gives two factors of $n^{-1+5\tau}$ even for an excursion at only one time.

For paths let $f$ be the diagonal indicator and $j=k-1$. For cycles fix the pin $a$, use the unweighted indicator $f_a(x,x')=\mathbf1_{\{|x-a|=|x'-a|>0\}}$ and $j=k-2$, then sum over $a$. The two edges at the pin are left unweighted. We have $\|f_a\|_1\ll nL$ by (10). Every pair of matching injective drawings is included in these walks. Allowing nonconsecutive sites to coincide only increases the counts.

Fix $c_*>0$ small. For paths of all sizes, and cycles with $k\ge c_*\log L$, the first kind of walk thus accounts for at most $C^k n^k$ pairs, while the other kind has total weight at most
$$
           C_\alpha^k n^k n^{-1+10\tau} L^{dj}.                       \tag{13}
$$
The additional factors $L$ and $L^2$ for cycles are absorbed into $C^k$ in this range, with constants allowed to depend on $c_*$.

### From paired walks to full moments

On each record $R$ define $w_R=\prod_{i=1}^j D(N_i)^{\alpha-1}$ over the $j$ edges used in the matrix walk. Every matching pair for $R$ has the same weight $w_R$. Write $m_R$ now for the full **pinned** class size. On classes where at least half the ordered pairs are of the first kind, $\sum m_R^{1+\alpha}\le\sum m_R^2\le C^k n^k$. On the other classes $\sum_R m_R^2 w_R$ is bounded by twice (13).

For $0<\alpha<1$, on these latter classes,
$$
 \sum_R m_R^{1+\alpha}
    \le \left(\sum_R m_R^2 w_R\right)^\alpha
         \left(\sum_R m_R w_R^{-\alpha/(1-\alpha)}\right)^{1-\alpha}.
$$
The second sum inside parentheses is at most $C_\alpha^k n^k L^{dj}$, since each drawing contributes $\prod_i D(N_i)^\alpha$ and one can sum along the path of $j$ edges using the row sums of $W$. In the cycle case choose the extra pin freely. At $\alpha=1$ use (13) directly. Dividing by $(n)_k\ge n^k e^{-k}$ gives
$$
          \mathbb E M_k^\alpha
             \le C_\alpha^k(1+n^{-\alpha+10\alpha\tau}L^{dj}).
$$
For $k\le \alpha L/(2d\log L)$ the second term inside parentheses is bounded for large $n$. For larger $k$ absorb $n^{10\alpha\tau}$ into $C_\alpha^k$. Since $j\le k-1$, this proves the required upper bound in this range.

## 6. Short cycles on the grid

Here $3\le k<c_*\log L$. We prove $\mathbb E M_k\ll 1$ using the geometric comparison in QG §3. Choose $c_*$ small enough that the product of the successive $k-1$ pin multiplicities is bounded by $n^e$ on every drawing for $e=10^{-5}$. This follows from the divisor bound of §2. The same holds for every single pair and therefore the maximum pinned class size is at most $n^e$ by generation along the path from the pin.

Every line or irreducible conic has $O(\sqrt n)$ grid points, by vertical slicing, with vertical lines counted directly. Thus there are no rich curves in QG §3. With the product cut automatic, the deletions through QG (11) have fraction $O(n^{-6e})$. Explicitly, those estimates are
$$
     O(k2^k n^{2\sigma+e-b}+n^{-7e}+n^{-1+4\sigma}+n^{3\sigma-b}),
                 \qquad \sigma=9e,\quad b=100e .
$$
Consequently every comparison of retained drawings is given by one orthogonal motion about the pin. All comparisons with a deleted drawing cost $O(n^{-5e}(n)_k)$ by the maximum class size.

For a fixed pin $a$ put $m_a(U)=|\{x\ne a:x\in P,\ a+U(x-a)\in P\}|$. Then
$$
                         \sum_{U:m_a(U)>0} m_a(U)^2\ll n^2 .           \tag{14}
$$
Identify the plane with the complex numbers. A direct motion here has multiplier $u$, and a reversing one has the form $z\mapsto u\bar z$ on displacements. A positive match forces $u=A/B$ in lowest Gaussian terms with $|A|^2=|B|^2=q\le 2n$. The Gaussian integers $A,B$ are coprime, so $A\mid\bar B$ and $A$ is an associate of $\bar B$. There are $O(Q)$ possibilities for $Q\le q<2Q$. The original displacement, or its conjugate, belongs to $B\mathbb Z[\mathrm i]$. There are $O(n/Q)$ such displacements in the disk of radius $\sqrt{2n}$ by spacing. Sum $O(Q(n/Q)^2)$ over dyadic $Q$ to get (14).

For each $a,U$ choose the first two free sites using $m_a(U)^2$, then the other originals in at most $n^{k-3}$ ways. All images are determined. By (14) this is $O(n^k)$ comparisons after summation, and $(n)_k\asymp n^k$ in this range. This finishes (1).

## 7. Checks and scope

The [script](check_ear_lower.py) and [output](ear-lower-results.txt) exercise the convolution, ideal subgraphs, weighted paths and cycle covers, the two-sided walk split, and full record counts. They are finite tests. The upper estimate uses the geometric and incidence arguments in the cited drafts, and the lower bound for the largest $k$ uses the classical permanent theorem. No formal verification is claimed.

The transition in (2) is for moments of labeled **injective** drawings of these two graphs. It does not give a sharp count of distinct records in every family. For arbitrary sets, can one separate walks by their forward and backward ranks while replacing the common radius weight by one reflecting site-dependent multiplicities? Such a bound could distinguish a small positive moment from full comparison energy beyond the LE range.
