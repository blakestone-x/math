# Longer paths and graphs with bridges at a prescribed root

**28 December 2026 · Proposed proof for independent review**

[Project](README.md) · [Radius quantiles](radial-quantiles.md) (RQ) · [Prescribed roots](prescribed-root.md) (PR) · [Unequal endpoints](unequal-endpoints.md) (UE) · [Finite checks](check_longer_paths.py) · [Output](longer-paths-results.txt)

## 1. The path coefficient

Take $n$ sites of the integer square of side $m$, including a prescribed root $a$. For a fixed connected simple labeled graph $G$ with a specified root, let $R_G$ minimize the number of labeled edge-length vectors of injective drawings at $a$, over the set and the choice of $a$. Write
$$
 \begin{gathered}
      N=m^2,\quad L=\log N,\quad W=\log L,\quad T=\log(N/n),\\
      1\le T=o(W\log W),\qquad E=(W+T)/\log W,\qquad
      \mathcal L_G=\log(n^{|V(G)|-1}/R_G),\\
      h=\log 2,\quad J(\lambda)=1-\lambda+\lambda\log\lambda,\qquad
      c=T/W,\quad J(\lambda_c)=c,\quad \lambda_c>1 .
 \end{gathered}
$$
All estimates are as $m\to\infty$. We propose the following extension of RQ (19).

**Path of $t+1$ edges rooted at an endpoint, $t\ge1$.** Put $\lambda_*=\min(\lambda_c,2^{1/t})$. Then
$$
   \boxed{\displaystyle
      \mathcal L_G=W\left(\frac t2+h\lambda_*-tJ(\lambda_*)\right)
                                        +O_G(E).}                          \tag{1}
$$
The coefficient becomes constant at $c=J(2^{1/t})$, and equals $t(2^{1/t}-1/2)$ from there on. In particular the three-edge path has limiting coefficient $2\sqrt2-1$ after $c=J(\sqrt2)$. The two-edge proof in RQ translates only the last vertex. Here all $t$ remaining sites must land back in the set under the **same** translation. Each saves a factor approximately $\exp(-WJ(\lambda))$ in an off-diagonal comparison. For (1) one also needs to count many assignments with few vector choices for **every** given length beyond the first, even though these displacements are coupled along the path.

### A graph version

Delete just the bridges incident to the specified root. Denote the component at that root by $G_0$. Write $G_1,\ldots,G_b$ for the other connected components, each with distinguished vertex $y_i$ originally joined to the root. Let
$$
 \begin{aligned}
    k_i&=\#\{\text{bridges in }G_i\},\qquad k=\sum_{i=0}^b k_i,\\
    t_i&=|V(G_i)|-1\quad(i\ge1),\\
    t_0&=\#\{\text{vertices of }G_0\text{ outside the root component
                           after deleting its remaining bridges}\}.
 \end{aligned}
$$
Thus $k$ excludes the $b$ deleted edges. In particular $k_0=0$ whenever $G_0$ is bridgeless, including the singleton. With $[x]_+=\max(x,0)$ define
$$
 \begin{aligned}
   U(\lambda)&=\frac k2+
                    \sum_{i=1}^b[h\lambda-t_i J(\lambda)]_+,\\
   D(\lambda)&=[k_0/2-t_0 J(\lambda)]_+
                    +\sum_{i=1}^b[k_i/2+h\lambda-t_i J(\lambda)]_+ .
 \end{aligned}                                                            \tag{2}
$$
Then, taking both maxima over $1\le\lambda\le\lambda_c$,
$$
             W\max D-O_G(E)\ \le\ \mathcal L_G\
                              \le\ W\max U+O_G(E).                         \tag{3}
$$
Each maximum is a finite calculation. Expand the positive parts by maximizing over subsets of terms. An expression $A+B h\lambda-C J(\lambda)$ with $B,C\ge0$ has maximum at $\min(\lambda_c,2^{B/C})$ for $C>0$, and at $\lambda_c$ if $C=0$.

This gives the following sharp cases up to $O_G(E)$.

* Suppose $k_0=0$, $b\ge1$ and all $t_i=t\ge1$ for $i>0$. The $G_i$ can differ in their edges, bridge counts and attachment vertices. The common maximum is $k/2+b(h\lambda_*-tJ(\lambda_*))$, with $\lambda_*$ as in (1). Indeed $h\lambda-tJ(\lambda)$ is positive at its maximizer. In particular any tree of $t+1$ edges rooted at a leaf has (1), as does the path. Multiple equal-length paths from the root are allowed.
* If every bridge of $G$ is incident to the root, $k=0$ and $U=D$ identically. The attached components can have arbitrary different sizes, including single leaves.
* If $b=0$, both maxima equal $k/2$. More generally $k_0=0$ and $h\lambda_c\ge (\max_{i>0}t_i)c$ suffice for equality when $b>0$, since $J(\lambda)/\lambda$ is increasing on $[1,\infty)$.

The record lower bound corresponding to $W\max U+O_G(E)$ holds at every prescribed site. The constructions for the other side can use a smaller square and its center. Neither bound concerns the best choice of a pin in unrestricted Erdős #604.

## 2. Prime counts and smaller occupied squares

We give details to make the dependence on $T$ and the construction explicit. This proof uses RQ §§5, 7–8 for elementary sieve and frequency estimates. It does not need the Selberg–Delange estimate from RQ §2. Write $Q(x)=|x|^2$, identify the lattice with $\mathbb Z[i]$ and use
$$
          X=\exp(W^6),\qquad Z=N^{1/W^3}.
$$
A split prime means a rational prime $p\equiv1\bmod4$. Its sides are the two prime ideals over $p$. Put $s(x)=\#\{X<p\le Z:\ p\text{ split},\ p\mid Q(x)\}$, for $x\ne0$. The independent hit probabilities and their sum are
$$
             a_p=2/p-1/p^2,\qquad \mu=\sum_p a_p=W+O(\log W)
$$
by Mertens in this progression. Write $e_j(a)$ for the elementary symmetric polynomial of order $j$ in the $a_p$.

On any translated integer square of side comparable to $m$ or disk of radius comparable to $m'$ with $n\le (m')^2\le N$, deleting zero, one has
$$
          \mathbb E\binom{s(x)}j
               =(1+O(N^{-1/3}))\,e_j(a),\qquad 0\le j\le C(W+T),             \tag{4}
$$
for any fixed $C$. A chosen set of primes has product at most $Z^j=N^{o(1)}$, and its independent probability is at least the reciprocal product. The proportions are exact on complete tiles of side that product. Tiling the regions inside and outside costs the relative boundary error $N^{-1/2+o(1)}$, and deleting one point is harmless.

In particular all but $o(n)$ displacements in the square have
$$
                        s(x)\le \lambda_c W+W/(\log W)^2.                  \tag{5}
$$
For an integer threshold $j>W$ up to $10(W+T)$, apply (4) at $r=j-\lfloor W\rfloor$. The probability of $s\ge j$ is bounded by
$$
            (1+O(N^{-1/3}))\,\frac{\mu^r (j-r)!}{j!}
                    \le \exp\big(-WJ(j/W)+O((\log W)^2)\big).              \tag{6}
$$
This follows from Stirling, $j=O(W\log W)$ and the estimate for $\mu$. We have $\lambda_c\le 4(1+c)=O(\log W)$, so the threshold just above (5) is in range. The increase in $WJ$ above $T$ is $\gg W/(\log W)^5$ by $J''(v)=1/v$. This proves (5).

### Constructing a set on few circles

For every $1\le\lambda\le\lambda_c$ we can use a square of side $m'\le m$ with
$$
          \log((m')^2/n)=WJ(\lambda)+O(E)
$$
containing a set $P$ of $n$ points and a root $a\in P$ with
$$
                       D_a(P)\le n\exp(-h\lambda W+O(E)),                  \tag{7}
$$
where $D_a$ counts positive distances. Here and below $W$ refers to the original budget.

When $T\le W^{2/3}$ use the original square and its central site. By (4) at $j=1,2$ the variance of $s$ is $O(W)$, so at least $n-1$ displacements from the center have $s\ge W-W^{2/3}$ since $n/N\le e^{-1}$. Each corresponding squared radius has at least $2^{W-W^{2/3}}$ representations by Gaussian factorization. All its representations lie in the disk of squared radius $2N$. Thus the number of such radii is $O(N\,2^{-W+W^{2/3}})$. Here $\lambda_c-1=O(W^{-1/6})$, and $W^{5/6}=o(E)$, proving (7).

For larger $T$ put
$$
         T'=\max(W^{2/3},WJ(\lambda)),\quad
         m'=\left\lceil\sqrt{ne^{T'}}\right\rceil,\quad
         WJ(\lambda')=T',\quad\lambda'>1.
$$
Then $m'\le m$, $\lambda'\ge\lambda$ and $\lambda'-1\gg W^{-1/6}$. We show there are at least $n$ nonzero displacements in the disk of radius $m'/4$ with
$$
                           s(x)=j=\lfloor\lambda' W-\sqrt W\rfloor .
$$

Indeed the law at $j$ differs from that of the independent hit count by $O(\exp(-5(W+T)))$. Truncate binomial inversion
$$
             \sum_{r\ge j}(-1)^{r-j}\binom rj\,\mathbb E\binom sr
$$
through $r=R=\lceil C(W+T)\rceil$ for a sufficiently large fixed $C$. The error is bounded by the next unsigned term, by Bonferroni applied to the remaining hits after choosing $j$ hits. For each law this is $O((2e\mu/(R+1))^{R+1})$. The summed error from (4) is $O(N^{-1/3}e^{2\mu})$. In the independent law the probability is
$$
         \prod_p(1-a_p)\, e_j\left(\frac{a_p}{1-a_p}\right)
                   =\exp\big(-WJ(j/W)+O((\log W)^2)\big).
$$
For the symmetric sum use successive sampling, losing at most $O(j/X)$ in the available weight per choice. This gives $(1+o(1))\mu^j/j!$ since $\sum_p a_p^2\ll1/X$. Now $WJ(j/W)\le T'-\Omega(W^{1/3})$ by $J'=\log\lambda$ on this short interval. Hence the disk contains more than $n$ such points. Each entire circle in it has at least $2^j$ representations. Fill at most $\lceil(n-1)/2^j\rceil$ of the circles successively and add the center, proving (7).

### Lower bound on the loss

Use this construction and write $N'=(m')^2$. In $G_i$, $i\ge1$, the attaching edge has at most $D_a(P)$ choices. Each internal bridge has $O(N'/\sqrt L)$ choices by Landau–Ramanujan, since $\log N'\sim L$. Each component of size $w$ after deleting these bridges has $O_G((N')^{w-1})$ records by recording displacements from one of its vertices. Thus the total number on this branch, including the attaching edge, is at most
$$
         O_G\big(D_a(P)(N')^{t_i}L^{-k_i/2}\big).
$$
We can also use $n^{t_i+1}$ by assigning vertices. In $G_0$ assign the root's bridgeless component first in at most $n^{|V(G_0)|-1-t_0}$ ways, and count the rest by $O_G((N')^{t_0} L^{-k_0/2})$, again allowing the trivial assignment bound on the whole component. Multiply these separate upper bounds and maximize $D$ in (2). This proves the first inequality of (3).

## 3. Passing from vectors to edge lengths

Set $v=|V(G)|$. In exceptional-set bounds let $A_0$ be a sufficiently large fixed constant compared with $v$, for example $100(v+1)^2$. All implied constants from now on may depend on $G,A_0$. We record the following strengthening of the use of PR §4. It lets us convert relative vectors to lengths even if their common translation is unknown.

**Bridgeless components.** Fix a connected bridgeless graph $F$ on $w$ vertices, one vertex placed at zero. Consider injective assignments of its other vertices in a lattice box $[-C m,C m]^2$ for fixed $C$. Apart from
$$
                         O_F(N^{w-1}e^{-A_0(W+T)})                         \tag{8}
$$
assignments, the number of other such assignments with identical edge lengths is $\le\exp(O_F(E))$. This counts all competitors in the box, including any exceptional ones.

Here is a proof. All endpoints and placements below are lattice sites in this box. We can increase $C$ by a fixed factor at any intermediate step. Every integer circle centered at a lattice point with squared radius $O(N)$ has $N^{o(1)}$ sites by the divisor bound. In a triangle at a fixed vertex discard pairs of nonzero displacements whose Gaussian gcd ideal has norm exceeding $R=\exp(2A_0(W+T))$. This costs $O(N^2/R)$ by summing $O(N^2/d^2)$ over ideals of norm $d>R$ as in PR §4. Every retained triangle has at most $\exp(O_F(E))$ competitors, since a common rotation after possible conjugation has denominator dividing that gcd or its conjugate. Use $8\tau(d)^2$ and $\log\tau(d)\ll \log(2d)/\log\log(3d)$.

For an open path of $j$ edges with two fixed distinct endpoints, allow its competitor to have **another** fixed pair of distinct endpoints. Apart from $O_j(N^{j-1-1/2+o(1)})$ original placements the number of competitors is at most $2^{j-1}$. This is immediate for $j=1$. Translate each terminal point to zero. Denote the last two vertices before zero by $A,x$ and $B,y$ respectively. If $|A|\ne|B|$, there are $O(m\log(2m))$ choices of $x,y$ by UE §2 for each pair of prefixes ending at $A,B$. There are at most $N^{j-2+o(1)}$ prefix pairs in total by the circle bound, choosing the original prefix freely. Discard all original placements having such a competitor. If $|A|=|B|$, replace the last two edges by the temporary edge to zero. By induction discard the exceptional shorter originals with all $O(N)$ extensions. Each shorter competitor gives at most two choices for $y$ by the two circles with distinct centers.

For a cycle at a prescribed vertex, start at the triangle estimate and use the same induction on replacing the final two edges. Here both terminal vertices coincide with the respective starting vertices. At length $j\ge4$ the unequal case again costs $N^{j-2+o(1)}O(m\log m)$ pairs. The equal case preserves the exceptional estimate of the triangle after multiplying by $O(N)$ per new vertex, and multiplies the competitor bound by at most two.

For the full component start with the indicated vertex and repeatedly add an open path between old vertices or a cycle at one old vertex as in UE §3. Indeed each remaining component has at least two edges to the placed set, whose endpoints inside it can be joined by a simple path. Each good old assignment has at most $\exp(O_F(E))$ old competitors. For an open path discard the exceptional extensions against **each** of those competitors. The factor $\exp(O_F(E))$ on the discarded count is absorbed by the $N^{-1/2+o(1)}$ saving. For a cycle, translate its starting vertex to zero and use one enlarged box for every competitor, so the same exceptional extensions suffice for all. The triangle cutoff had exponent $2A_0$, leaving room for fixed constants. Old exceptional assignments cost at most $O_F(N)$ per unrestricted new vertex. Induction gives (8), including the trivial singleton.

### Choosing many assignments on the given set

Translate the prescribed root to zero and fix arbitrary $P$ in the original square. Use
$$
               K=\lceil C_1 E\rceil,\qquad Y=N^{1/(10000(v+1)K)}
$$
with $C_1$ sufficiently large in terms of $A_0$. Put $w_*(x)=1$ when $x$ avoids one designated side of each split prime $X<p\le Y$, and zero otherwise. Choose the side once per prime for the whole argument. Its independent survival probability is
$$
                P_*=\prod_{\substack{X<p\le Y\\p\equiv1\bmod4}}(1-1/p)
                                =\exp(-W/2+O(\log W)).
$$

We need two estimates from RQ §§5, 7, with constants enlarged. Write $r_2$ for the number of signed ordered representations as a sum of two squares. Outside $O(N e^{-A_0(W+T)})$ nonzero displacements in $[-2m,2m]^2$,
$$
 \begin{aligned}
 r_2(Q(x))&\le 2^{s(x)}\exp(O_G(E)),\\
 w_*(x)=1&\ \Longrightarrow\
       \#\{u\in\mathbb Z^2:Q(u)=Q(x),\ w_*(u)=1\}\le\exp(O_G(E)).           \tag{9}
 \end{aligned}
$$
For any two subsets $B_1,B_2$ of the translated square of size $\gg_G n/(W+T)$,
$$
                    \sum_{x\in B_1,y\in B_2} w_*(x-y)
                             \gg_G |B_1|\,|B_2| P_* .                     \tag{10}
$$

To specify the uniformity, for (9) in RQ (20) take the small-prime moment of order $\lceil W+T\rceil$, with threshold a sufficiently large fixed multiple of $E$ depending on $A_0$. The moment bound there is $(C_2 E)^{\lceil W+T\rceil}$, so this gives the required exponential error. The cutoff costs $O(N/X^3)$ and repeated large primes cost $O(N/X)$. For the interval $(Z,Y]$, prescribing $K$ hit primes costs at most $O(N)(O(\log W))^K/K!$, sufficient by the choice of $C_1$. Above $Y$ the total order is $O(K)$. This proves (9). For (10) use the two-pin variance calculation of RQ §7 with pins in $B_1$. The truncations $2(K+j)$ on $2^{-j-1}\log Y<\log p\le2^{-j}\log Y$ give relative sieve error $O(e^{-10(W+T)})$ by the same factorial bound. The shared-side residue estimate uses just $O(N/(p|B_1|))$ per residue and the cutoff $X$. Thus the variance about $P_*$ is $\ll P_*^2e^{-10(W+T)}$ on the full translated square. Cauchy–Schwarz on $B_2$ yields (10).

By (5) and (9) there is a subset $A\subset P\setminus\{0\}$ of size $M\gg n/(W+T)$ throughout which $s(x)=s$ is constant and the first inequality of (9) holds. Write
$$
              \lambda=\max(1,s/W)\le\lambda_c+1/(\log W)^2 .               \tag{11}
$$
Use **this same** $A$ for every component. In $G_i$, $i\ge1$, all $t_i+1$ vertices are free. In $G_0$ all but the prescribed root are free. Denote this number of free sites by $f_i$. The $k_i$ internal bridges form a forest on the free vertices, since no bridge in $G_0$ touches the root. At each such edge require $w_*=1$ on the displacement.

There are $\gg_G M^{f_i}P_*^{k_i}$ injective assignments in $A$ with these requirements, even excluding a fixed bounded number of occupied sites. To see this, build nested sets $A=A_0',A_1',\ldots,A_v'$ of size at least $M/2$ by keeping in $A_d'$ those vertices of $A_{d-1}'$ with at least $c_G M P_*$ allowed neighbors there. By (10) fewer than $M/(2v)$ vertices are lost at each step for small enough $c_G$. Choose roots of forest components in $A_v'$ and follow the forest into successively larger pools. All other edges can take arbitrary lengths at this stage. Bounded exclusions are negligible.

Discard any assignment failing (9) on an internal bridge or failing (8) on a bridgeless component after translating its attachment to zero. Root the tree of components at the distinguished vertex, using the specified root in $G_0$. These deletions cost at most
$$
                   O_G\big(M^{f_i}(N/M)^v e^{-A_0(W+T)}\big)
                                =o(M^{f_i}P_*^{k_i})
$$
for $f_i>0$, by fixing the attachment and using the exceptional counts for each set of relative positions. When there are no free vertices the assertion is immediate.

For every retained drawing, consider the vector tuple of all vertices relative to the distinguished vertex. Among retained drawings, any prescribed internal edge lengths allow at most
$$
                               \exp(O_G(E))                               \tag{12}
$$
such tuples. For each bridgeless component (8) bounds the possible tuples of offsets at its attachment using one retained drawing with those lengths. Each bridge vector has the second bound of (9), using that same drawing. These determine all the relative positions. The statement permits the distinguished vertex itself to move. For $G_0$ it is fixed, so we already have at least
$$
                        n^{f_0}\exp(-k_0 W/2-O_G(E))                       \tag{13}
$$
different records on this component.

## 4. A Fourier estimate with one variable for each translated target

Fix one $i>0$, let $t=t_i\ge1$, and number its vertices $0,1,\ldots,t$ locally, with vertex $0$ denoting the attachment $y=y_i$. The global root at the origin is outside this indexing. Denote the other sites by $z_1,\ldots,z_t$. Write $\mathcal F$ for the internal bridges, arbitrarily oriented. For $e\in\mathcal F$ let $\delta_e$ be the head position minus the tail position. We will bound, for $y'\ne y$ with $Q(y)=Q(y')$, how many assignments satisfy
$$
                  z_j+y'-y\in A\quad(1\le j\le t),\qquad
                  w_*(\delta_e)=1\quad(e\in\mathcal F).
$$
All $z_j,y,y'$ must belong to $A$.

Use the nonnegative majorants $F_+,w_+$ of RQ §7. Explicitly $F_+$ uses the elementary symmetric polynomial of order $r=\max(0,s-\lfloor W\rfloor)$ in the sums of the two side-divisibility indicators at each split prime $X<p\le Z$, divided by $\binom sr$. Thus $F_+\ge1_A$. Use $w_+$ equal to the product of the even Bonferroni polynomials of orders $2(K+j)$ in the blocks of (10). Write
$$
   F_+(x)=\sum_\xi c_\xi e(\xi\cdot x),\qquad
   w_+(x)=\sum_\eta d_\eta e(\eta\cdot x),\qquad e(a)=\exp(2\pi i a).
$$
The following facts are RQ (21) with the present $K$, also following directly by expanding divisibility in characters. For the reduced denominator $d(\xi)$ of a torus frequency, put $\beta(\xi)=1/d(\xi)$, with $\beta(0)=1$. Then
$$
 \begin{aligned}
     c_0&\le \exp(-WJ(\lambda)+O((\log W)^2)),\qquad d_0\ll P_*,\\
     |c_\xi|&\le e^{O(W)}\beta(\xi),\qquad
                  |d_\eta|\le e^{O(W)}\beta(\eta).                         \tag{14}
 \end{aligned}
$$
Indeed $c_0$ is bounded by the expression in (6) with $\mu$ replaced by $2\sum_{X<p\le Z,\,p\ {\rm split}}1/p$ when $s>W$, and equals one when $s\le W$. The mean $d_0$ is the upper sieve in the independent model. Each active prime, meaning a nonzero component, costs $1/p$ in its character expansion. Other primes can be summed at cost $\prod_{p\le Y}(1+2/p)$. Each frequency has squarefree denominator on $X<p\le Y$, with $O_G(W^2)$ active primes. Each nonzero component is on one of the two dual lines over $\mathbb F_p$, spanned by $(1,\pm r_p)$ for $r_p^2=-1\bmod p$.

We will use orthogonality for sums involving a fixed number of these frequencies. The factor $v+1$ in the definition of $Y$ ensures the required denominator bound for any fixed graph. By (11) and the geometric sum over blocks, the denominator of each $\xi$ is at most $Z^r=N^{o(1)}$ and that of each $\eta$ is at most $N^{(4K+4)/(10000(v+1)K)}$. Thus the product of denominators for $t$ frequencies of the first kind and $k_i\le v$ of the second is at most $N^{1/1000}$ for large $N$.

### How the frequencies enter

Use one $\xi_j$ for each translated point and one $\eta_e$ for each internal bridge. Write $\varepsilon_{je}=1$ at the head, $-1$ at the tail and zero elsewhere. Put
$$
   \theta_j=\xi_j+\sum_e\varepsilon_{je}\eta_e\quad(1\le j\le t),\qquad
   \Xi=\sum_{j=1}^t\xi_j,\qquad H=-\sum_e\varepsilon_{0e}\eta_e .
$$
Define
$$
  P_A(\theta)=\sum_{z\in A} e(\theta\cdot z),\qquad
  \mathcal M(\Xi,H)=\sum_{\substack{y,y'\in A,\ y\ne y'\\Q(y)=Q(y')}}
                               e\big(\Xi\cdot(y'-y)-H\cdot y\big).
$$
On expanding the majorants and summing over $A$, the resulting expression is
$$
          \sum_{\boldsymbol\xi,\boldsymbol\eta}
             \mathcal M(\Xi,H)\prod_{j=1}^t c_{\xi_j}P_A(\theta_j)
                                  \prod_{e\in\mathcal F}d_{\eta_e}.         \tag{15}
$$
We claim the sum of the absolute values of the terms **other than the all-zero input** is at most
$$
                           O_G(N^{t+1}e^{-W^5}).                            \tag{16}
$$

Each frequency variable enters exactly two factors among $\mathcal M$ and the $t$ point sums. Regard the factors as vertices of a multigraph and the variables as edges. Each $\xi_j$ joins $\mathcal M$ to the $j$th point sum. Each $\eta_e$ joins the sums at its two endpoints, using $\mathcal M$ for vertex $0$. Give each edge counting measure weighted by $\beta$ on its finite frequency support. For functions $B_j$ of the incident edge variables,
$$
        \sum_{\rm inputs}\prod_{\rm edges}\beta\ \prod_{\rm vertices}|B_j|
                  \le \prod_{\rm vertices}
                       \left(\sum_{\rm incident\ inputs}
                                    \prod_{\rm incident\ edges}\beta\,
                                              |B_j|^2\right)^{1/2}.        \tag{17}
$$
Indeed sum over any one edge by Cauchy–Schwarz on its two endpoint functions with all other variables fixed. Replace each by its partial square norm and continue until no edges remain. This works for parallel edges too.

### Local fibers and the chord sum

We use the box estimate of RQ §8. For a Fourier sum on a two-dimensional box of side $O(B)$, $B\gg\sqrt m$, with coefficients bounded by one, the norm over distinct frequencies of denominator at most $D=N^{1/1000}$ is $O(B^2)$ in $\ell^2$. The Gram matrix of the characters has at most $O(D^3)$ entries per row, diagonal $O(B^2)$ and off-diagonal $O(BD^2)$, so the estimate follows from $D^5\ll B$.

Suppose at a vertex its output frequency is a sum of integer linear maps applied to the incident variables. Call a prime good there when each map is injective on each possible dual line over that prime. For inputs active only at good primes, the total product weight $\prod\beta$ at any given output is at most $\exp(O_G(W))$. For a nonzero output this improves to $\exp(O_G(W))/X$. Indeed at a prime with $q\ge1$ active incident variables, fix their indices and choose their lines. There are at most $p^{q-1}$ solutions at a specified output, each of weight $p^{-q}$, by solving for the last variable. Thus the local bound is $1+O_G(1/p)$, or $O_G(1/p)$ if the output there is nonzero. Multiply using Mertens. These bounds apply to every $P_A(\theta_j)$ since its individual maps are signed identities. In particular its norm in (17) is at most $N\exp(O_G(W))$, gaining $X^{-1/2}$ when restricted to $\theta_j\ne0$.

If there are $O_G(\log N)$ bad primes the weight at an output is still bounded by $\exp(O_G(W^3))$. At each such prime sum all incident inputs freely at cost $O_G(1)$. At most $O_G(W^2)$ bad primes are active, so even summing over all subsets of this size costs $\exp(O_G(W^3))$.

As in RQ §8 write the chord parameters
$$
         y'-y=k' u,\qquad y'+y=l\mathcal I u,
$$
where $u$ is primitive with first nonzero coordinate positive, $k'\ne0$ and $l$ are integers and $\mathcal I$ is the quarter turn. Work in one dyadic shell $D_0\le |u|<2D_0$ with $|k'|,|l|\ll H_0=m/D_0$. Use $B=\max(D_0,H_0)$ and $B_0=N/B^2$. There are $O(B_0)$ fixed parameter choices, with one variable Fourier sum $\mathcal M_0$ on a box of side $O(B)$ per choice. The coefficients restricting membership and parity are independent of frequencies, apart from a single overall phase of modulus one.

* For $D_0\le\sqrt m$ fix $u$ and vary $k',l$ in parity classes. The frequency on the two variables after writing each as twice a variable plus a remainder is
$$
                     ((2\Xi+H)\cdot u,-H\cdot\mathcal I u).
$$
All relevant split primes not dividing $Q(u)$ are good at $\mathcal M_0$. This follows by evaluating the two dual lines on $u$ and $\mathcal I u$.
* For $D_0>\sqrt m$ fix $k',l$ and vary $u$ in parity classes. The output is
$$
                2k'\Xi+(k'\mathrm{Id}-l\mathcal I)^{\mathsf T}H.
$$
All relevant split primes not dividing $k'((k')^2+l^2)$ are good by invertibility.

In these tests count the divisors indicated as bad, even if a particular vertex uses fewer inputs. Only active primes of **incident** variables matter to the chord factor. For each fixed choice, the norm of $\mathcal M_0$ in (17) is at most $B^2\exp(O_G(W^3))$ by the crude fiber estimate. On inputs with no active bad prime it is at most $B^2\exp(O_G(W))$, gaining $X^{-1/2}$ when the output is nonzero.

### Three parts of the absolute bound

By (14) we may use (17) at a further cost $\exp(O_G(W))$. In the sum over one shell, for each input split the fixed parameter choices as follows.

**A bad prime is active at the chord.** For given incident inputs, at most $O_G(B_0 W^2/X)$ choices have such a prime. For each prime $p$ involved, the number of nonzero $u$ in the first case is $O(D_0^2/p)$ by the spacing in the two ideals above $p$. The same count on $k',l$ gives $O(H_0^2/p)$ in the second case for $p\mid (k')^2+l^2$. This also bounds $p\mid k'$ since $k'\ne0$. Now sum the chord factor over the bad choices **before taking its absolute value**, leaving a function of the incident inputs. Its squared norm in (17) is at most
$$
     O_G(B_0 W^2/X)\cdot O_G(B_0 B^4)\exp(O_G(W^3))
                             \ll_G N^2\exp(O_G(W^3))/X .
$$
Here the first factor is from Cauchy–Schwarz at each input, then we used the crude bound for each fixed choice. With the point factors in (17) this saves $X^{1/2}$ in the denominator.

**No bad prime is active at the chord, and some output is nonzero.** At each fixed choice use (17) with one vertex restricted to nonzero output, summing over the possible witnesses. The good-prime norm estimates give $O_G(B^2 N^t\exp(O_G(W))/\sqrt X)$ per fixed choice. The restriction to good inputs at the chord is always imposed on the chord factor itself.

**All outputs vanish, with no active bad prime at the chord.** This needs a separate calculation because vanishing vertex sums can support nontrivial circulations. At any active prime, fix the nonempty subset of active edges and a dual line for each. The homogeneous equations of vanishing outputs have rank at least two in the active scalar variables whenever there is a solution with all these variables nonzero.

Indeed each column has nonzero entries at its two endpoint vertices by goodness, so no active vertex has degree one in a solution. Two edges with different unordered pairs of endpoints give independent columns by their supports. If every edge has the same endpoints, the only possibility is the parallel pair consisting of $\xi_j$ and an internal bridge from $0$ to $j$ or its reverse. The point output forces $H=-\Xi$ locally. In the short-direction case the chord's second coordinate then forces $H=0$ by goodness. In the long-direction case the remaining equation is $(k'\mathrm{Id}+l\mathcal I)^{\mathsf T}\Xi=0$, again impossible for nonzero $\Xi$. This proves the rank assertion.

With $q$ active edges the local weight is therefore at most $p^{q-2}p^{-q}$ for each choice of lines and support, or zero when $q=1$. Summed over all nonzero inputs with zero outputs it costs at most
$$
                     \prod_{p>X}(1+O_G(1/p^2))-1\ll_G 1/X .
$$
Use the trivial $O_G(B^2 N^t)$ for the Fourier factors at each fixed choice. This completes the third case.

For each input the triangle inequality allows splitting its chord sum into these three pieces, keeping the first piece summed over fixed parameters. Since $B_0 B^2=N$, the total per shell is at most $N^{t+1}\exp(O_G(W^3))/\sqrt X$. Summing $O(\log m)$ shells proves (16).

## 5. Comparisons and multiplication of records

In the branch of §4 take the retained assignments from §3, numbering
$$
                          H_1\gg_G M^{t+1}P_*^{k_i}.
$$
Use the intermediate record
$$
                     \big(Q(y),z_1-y,\ldots,z_t-y\big).
$$
In its sum of squared multiplicities, comparisons with $y'=y$ contribute exactly $H_1$. For $y'\ne y$ the competitor must have $z_j'=z_j+y'-y$. Applying the majorants of §4, dropping other restrictions and summing all $y,y',z_j\in A$ with $Q(y')=Q(y)$ and $y'\ne y$ gives precisely (15) as an upper bound.

At the all-zero input, $P_A(0)=M$ and
$$
                 \mathcal M(0,0)\le M\exp(h\lambda W+O_G(E))
$$
by (9). Thus (14) and (16) give the off-diagonal upper bound
$$
            M^{t+1}P_*^{k_i}
                  \exp\big((h\lambda-tJ(\lambda))W+O_G(E)\big).             \tag{18}
$$
The error in (16) is negligible even on using $\lambda=O(\log W)$ and $T\le W\log W$. Cauchy–Schwarz now gives at least
$$
         M^{t+1}P_*^{k_i}
                  \exp\big(-[h\lambda-tJ(\lambda)]_+ W-O_G(E)\big)
$$
distinct intermediate records. Indeed $H_1^2/(H_1+x)$ increases in $H_1$ for fixed $x\ge0$, so its lower estimate suffices. By (12) forgetting the vectors and keeping the actual edge lengths loses at most another factor $\exp(O_G(E))$. Since $\log(n/M)=O_G(\log W)$, the resulting lower count on this branch is
$$
                 n^{t_i+1}\exp\left(
                   -W\left(\frac{k_i}{2}+[h\lambda-t_iJ(\lambda)]_+\right)
                      -O_G(E)\right).                                     \tag{19}
$$
For $t_i=0$ this follows directly from $M-O_G(1)$ possible attachment points and (9).

Begin with (13). For each partial record keep one placement and apply (19) to the next branch, excluding the bounded number of occupied sites. The set $A$ and hence $\lambda$ are unchanged, all choices of different records stay distinguishable, and the formulas use precisely the edges of $G$. Multiplication gives $\mathcal L_G\le W U(\lambda)+O_G(E)$. In (11) the excess above $\lambda_c$ is at most $1/(\log W)^2$. Since the derivative of $J$ is $O(1+\log\log W)$ in this range, replacing $\lambda$ by $\min(\lambda,\lambda_c)$ costs $O_G(E)$ in the loss. This finishes (3).

## 6. Where the bounds separate

For a path with three edges rooted at the second vertex, the deleted branches consist of one leaf and one two-edge path. More generally (2) is sharp when all positive parts in $U$ can be used without truncation at its maximizing parameter and $k_0=0$. But large differences in the branch sizes can obstruct this. For example take the root joined to one leaf and to the start of a ten-edge path, so that $t_1=0,t_2=k_2=10$. At $c=1$, $U$ can use $\lambda=e$ to obtain $5+h e$, whereas the maximum of $D$ is $5+10(2^{1/5}-1)$. The gap arises when the diagonal term dominates the off-diagonal estimate (18). That proof guarantees only a fraction of order $P_*^{k_i}$ of the assignments even if the displacement vectors on a branch are already virtually unique. Whether a different choice of displacements can recover more actual length labels in that case is open here.

The error $E$ reaches order $W$ when $T$ reaches order $W\log W$. At that scale even the small-prime part of a radius can have $\exp(\Theta(W))$ possible allocations. For instance take an ideal formed by choosing one side above each of the first $\lfloor W/2\rfloor$ split primes, all smaller than $X$. Its norm is $\exp((1/2+o(1))W\log W)$ by the prime number theorem in the fixed progression. At $T=W\log W$ there are more than $n$ nonzero multiples of this product ideal in the disk of radius $m/4$, and every corresponding norm has at least $2^{\lfloor W/2\rfloor}$ small-prime allocations. Sharpening that step, or resolving the mixed branch example above, would extend the present calculation. The results are specific to lattice squares with prescribed roots.

[Standard-library diagnostic](check_longer_paths.py) · [Saved output](longer-paths-results.txt). The checks test finite Fourier identities on several graphs, the local rank argument, the weighted norm inequality and the optimizations. They do not establish the asymptotic statements, which rely on the cited lattice, prime, sieve and unequal-endpoint estimates.
