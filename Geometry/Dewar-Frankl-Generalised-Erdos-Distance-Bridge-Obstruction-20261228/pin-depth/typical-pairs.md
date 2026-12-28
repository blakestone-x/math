# Typical pins and a prescribed root away from the bridges

**27 December 2026 · Proposed direct argument for independent review**

Use the notation of [prescribed roots](prescribed-root.md). In particular
$$
 m=\left\lceil\sqrt{n e^T}\right\rceil,\qquad H=\log\log n,\qquad
 B=\frac{T}{\log(2+T)},\qquad 1\le T\le\log n .
$$
Take any $P\subset[0,m)^2\cap\mathbb Z[i]$ with $|P|=n$ sufficiently large. All constants below are independent of $T$ in the indicated ranges. Write $r_2(t)$ for the number of Gaussian integers of norm $t$. The pin $x$ sees $D_x(P)$ distinct positive distances.

## 1. Statements

In the range $T\le H^2$ put
$$
                      X=\exp(\exp(\sqrt H)),\qquad Y=n^{1/10}.
$$
For **every** $A\subset P$ with $|A|\ge n X^{-1/2}$,
$$
 \frac{1}{|A|n}\sum_{x\in A}\sum_{y\in P\setminus\{x\}}
                     \log r_2(|x-y|^2)\ll H+B .                              \tag{1}
$$
Consequently, for an absolute $C$,
$$
         D_x(P)\ge n\exp(-C(H+B))
             \quad\text{for all but at most }n X^{-1/2}\text{ pins in }P.    \tag{2}
$$

Let $G$ be a fixed connected simple graph on $v$ vertices having at least one bridge. Suppose **no bridge has the specified root as an endpoint**. For the minimum $R_G(n,T)$ of the number of labeled edge-length vectors of injective drawings with that root prescribed in $P$, we get on the entire range $1\le T\le\log n$
$$
                \boxed{\displaystyle
       \log\frac{n^{v-1}}{R_G(n,T)}=\Theta_G(H+B).}                            \tag{3}
$$
The estimates give the order of the logarithmic loss. No leading constant is claimed.

For (1) we use short products of small primes for a moment estimate at any pin. At larger primes, averaging over pins matters. We use orthogonality on a box to bound the aggregate excess of collision probabilities above the uniform baseline. No general pinned theorem or recent distance preprint is needed.

## 2. Factoring the representation count

For each split rational prime $p\equiv1\pmod4$ use both Gaussian prime ideals $\mathfrak p$ above it. For $z\ne0$ let $v_{\mathfrak p}(z)$ be its order at that ideal. Gaussian factorization gives
$$
 \log r_2(|z|^2)\le\log 4+
           \sum_{\mathfrak p}\sum_{j=1}^{v_{\mathfrak p}(z)}\frac1j .         \tag{4}
$$
Indeed the local number of choices is $1+v_{\mathfrak p}(z)+v_{\bar{\mathfrak p}}(z)$, bounded by the product of one plus each order. Also $\log(1+b)\le\sum_{j=1}^b 1/j$. The other primes offer no choices apart from the four global units.

We separate the sum by $p^j\le X$, $X<p^j\le Y$ and $p^j>Y$. Here $X<Y$ eventually. The last part costs $O(1)$ for every nonzero displacement. Each such $1/j$ is at most $(\log p)/\log Y$ and $\sum_{\mathfrak p}v_{\mathfrak p}(z)\log p\le\log |z|^2\le\log(2m^2)$.

## 3. Short prime powers at one pin

Fix any $x\in P$. For $p^j\le X$ the sides over $p\le(2+T)^{1/3}$ contribute, even on the diagonal with truncation,
$$
  O\big((2+T)^{1/3}(1+\log\log X)\big)=O(H+B).
$$
In fact $\log\log X=\sqrt H$. For $T\le H$ this expression is $O(H)$, and for $T>H$ it is $O(T^{5/6})=O(B)$.

For the other sides put
$$
 U_x(y)=\sum_{\substack{\mathfrak p,\ j\ge1:\ p^j\le X\\p>(2+T)^{1/3}}}
                    \frac{1_{\mathfrak p^j\mid y-x}}{j},
 \qquad k=\lceil H+T\rceil .
$$
In an independent model take independent nonnegative integer variables $V_{\mathfrak p}$ with $\Pr(V_{\mathfrak p}\ge j)=p^{-j}$. Define $U$ by replacing the indicators in $U_x$ with $1_{V_{\mathfrak p}\ge j}$. Then
$$
                 \frac1n\sum_{y\in P} U_x(y)^k
                        \ll e^T\mathbb E U^k .                               \tag{5}
$$
To check this expand the moment, keeping repetitions. Each monomial requires one residue class modulo a product of ideal powers, using the largest required exponent at each ideal. Its norm $d$ satisfies $d\le X^k=n^{o(1)}$ since $k\log X=O(H^2 e^{\sqrt H})=o(\log n)$. The class contains $O(m^2/d)$ points in the whole square by the spacing $\sqrt d$ of the ideal lattice. The model probability of the conjunction is exactly $1/d$. The coefficients are nonnegative and $m^2/n\ll e^T$, proving (5).

Let $\lambda=\log(2+T)/8$. The contribution from one side in the model is at most $V_{\mathfrak p}$. Since $e^\lambda/p\le (2+T)^{-5/24}<1$, its exponential moment at $\lambda$ is at most $1+O(e^\lambda/p)$ by the geometric series. Thus the ordinary reciprocal prime estimate gives
$$
     \log\mathbb E e^{\lambda U}\ll
         (2+T)^{1/8}(1+\log\log X)=O(k).
$$
For example the prime estimate follows by taking $s=1+1/\log X$ and using $\sum_{p\le X}1/p\le e\log\zeta(s)\le e\log(1+\log X)$. As $u^k\le (k/(e\lambda))^k e^{\lambda u}$ for $u\ge0$, taking the $k$th root in (5) and applying the power mean inequality yields
$$
                \frac1n\sum_{y\in P} U_x(y)
                         \ll k/\lambda\ll H+B .
$$
This part needed no averaging in $x$.

## 4. Larger prime powers on a product of sets

For $S=A$ or $P$ write $f_S(\xi)=|S|^{-1}\sum_{z\in S}e^{2\pi i\xi\cdot z}$ for $\xi\in(\mathbb R/\mathbb Z)^2$, using integer vector coordinates for $z$. Write $\Gamma_{\mathfrak p,j}$ for the characters trivial on the ideal $\mathfrak p^j$. This group has size $p^j$ and all frequency denominators divide $p^j$, since the ideal contains $p^j\mathbb Z[i]$. For independent uniform $x\in A,y\in P$ character orthogonality gives
$$
 \Pr(\mathfrak p^j\mid x-y)
   =\frac1{p^j}+\frac1{p^j}
      \sum_{0\ne\xi\in\Gamma_{\mathfrak p,j}}
             f_A(\xi)\overline{f_P(\xi)}.                                   \tag{6}
$$
We include the diagonal for this upper bound. The sum of the first terms with weights $1/j$ is $O(H)$, by the reciprocal prime estimate and convergence for higher powers.

Let $\Gamma$ be the union of the nonzero frequencies through norm $Y$. There are $O(Y^2)$ of them by summing the sizes of the groups over prime powers. Two distinct frequencies have distance at least $Y^{-2}$ modulo one in some coordinate. Thus
$$
                         \sum_{\xi\in\Gamma}|f_S(\xi)|^2
                                      \ll m^2/|S| .                           \tag{7}
$$
Indeed the Gram matrix of the unnormalized character vectors on the whole square has diagonal $m^2$. Geometric summation in a separating coordinate bounds every off-diagonal by $O(mY^2)$. The absolute row sums are $O(m^2+mY^4)=O(m^2)$ as $m\ge\sqrt n$. Apply the corresponding operator bound to the indicator of $S$ and normalize.

A nonzero frequency belongs to powers of at most one prime ideal. Distinct prime ideals have comaximal powers, so a character trivial on both is trivial everywhere. Along a single ideal the total weight on any frequency in the second term of (6) is at most
$$
                   \sum_{j:p^j>X}\frac1{j p^j}\le 2/X .
$$
By Cauchy–Schwarz and (7) the absolute error after summing is at most
$$
              O\left(\frac{m^2}{X\sqrt{n|A|}}\right)
                          =O(e^T X^{-3/4})=o(1)
$$
uniformly, since $T\le H^2=o(\log X)$. This proves (1) by (4) and §3.

For at least one pin in every eligible $A$, at least $n/2$ other points have representation count at most $e^{C'(H+B)}$ by (1) and Markov's inequality. Each radius accounts for at most this many of these points. Taking $C$ large enough and applying this to a proposed set of bad pins proves (2).

## 5. From pins to labeled drawings

First consider any rooted connected graph with $h\ge1$ bridges, regardless of where they attach. Take $n$ sites in the square of side $\lceil\sqrt n\rceil$ and prescribe any root among them. Each component of order $w$ after deleting the bridges has $O_G(n^{w-1})$ records, by translating one vertex to zero and counting the remaining integer displacement vectors. The [Landau–Ramanujan estimate used in the prescribed-root argument](prescribed-root.md) gives $O(n/\sqrt{\log n})$ possible lengths per bridge. Hence
$$
                     R_G(n,T)\ll_G n^{v-1}(\log n)^{-h/2}.
$$
Together with the rotation construction in [prescribed roots §3](prescribed-root.md), this gives a log loss at least $c_G(H+B)$ for any graph with a bridge. The two upper examples need not be the same set. When $T\ge H^2$, the general tree bound of that note has loss $O_G(H+B)$ since $\log(2+T/H)\gg\log(2+T)$, so only the smaller range remains.

Suppose $T\le H^2$ and the root $a$ is not incident to a bridge. Let $P_0$ be the set of good pins in (2) with $a$ removed. Each of its points still sees at least $n\exp(-O(H+B))$ lengths into $P_0$, since $|P\setminus P_0|\le 1+n X^{-1/2}=o(n\exp(-C(H+B)))$. The same is true after any bounded number of further exclusions.

Root the tree of bridgeless components at the component containing $a$. Draw this first component with every other vertex in $P_0$. By [prescribed roots §4](prescribed-root.md), a component of order $w$ with one given root has at least $n^{w-1}\exp(-O_G(B))$ records. This applies on $P_0\cup\{a\}$ or on $P_0$ itself. Indeed the size $n'$ of either set is $n-o(n)$, and the budget $T+1$ at $n'$ contains the original square and gives comparable $B$. The full bridgeless estimate of that note covers this budget even if it crosses its internal cutoff. For a singleton use its one empty record. For $w\ge2$, forbidding a bounded number of other sites can eliminate at most $O_G(n^{w-2})$ records by counting placements, negligible compared with the lower bound.

Keep one placement per record. Every outgoing bridge starts in $P_0$, by the hypothesis at $a$. Choose any available length into $P_0$ avoiding all occupied sites, keep one endpoint for each such length, and draw the next component with that endpoint prescribed, excluding the earlier sites. Continue in this order. At each step the first different choice distinguishes the final vectors on labeled edges. Since the sum of $w-1$ over the components is $v-1-h$, multiplication yields $n^{v-1}\exp(-O_G(H+B))$ records. This proves (3).

For a bridge starting at $a$ this proof has no good-pin guarantee there. The [prescribed-root examples](prescribed-root.md) show a different loss can occur even for a single edge. This result concerns a specified lattice regime and does not settle the unrestricted pinned or graph questions.

[Finite checks](check_typical_pairs.py) · [Output](typical-pairs-results.txt)
