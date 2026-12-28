# Sharp loss for triangles at a prescribed root via three choices per split prime

**28 December 2026 · Proposed proof for independent review**

[Mixed branches](mixed-branches.md) · [Prescribed roots](prescribed-root.md) (PR) · [Unequal endpoints](unequal-endpoints.md) (UE) · [Checks](check_ternary_rotations.py) · [Output](ternary-rotations-results.txt)

## 1. Result

Take $n$ points $P$ in the integer square of side $m$, including a prescribed root $a$. Put
$$
       N=m^2,\qquad W=\log\log N,\qquad
       T=\log(N/n),\qquad 1\le T\le\log n .
$$
For a fixed rooted connected simple graph $G$ on $v$ labeled vertices, let $R_G$ minimize the number of labeled edge-length vectors of injective drawings at $a$, over $P$ and $a\in P$. Write $\mathcal L_G=\log(n^{v-1}/R_G)$. All logarithms are natural. We take $n$ sufficiently large.

List the primes $p\equiv1\bmod4$ in increasing order as $p_1,p_2,\ldots$. Define
$$
       B_s=\sum_{j=1}^s\log(p_j^2/3),\qquad
       s(T)=\max\{s\ge0:B_s\le T\},\qquad
       \kappa=\tfrac12\log(9/5)=0.293893\ldots .
$$

**Triangle theorem.** For the triangle rooted at one vertex,
$$
        \boxed{\displaystyle
        \mathcal L_\triangle=2\kappa s(T)+O(T^{1-1/2000}).}                 \tag{1}
$$
For a bouquet of $b$ triangles sharing only the specified root, multiply the main term by $b$ and allow the error constant to depend on $b$. In particular, as $T\to\infty$,
$$
        \mathcal L_\triangle=
           \kappa\frac{T}{\log T}
          +\kappa\big(1+\tfrac12\log3\big)\frac{T}{(\log T)^2}
          +O\left(\frac{T}{(\log T)^3}\right).                              \tag{2}
$$
At $T\sim W\log W$ the leading term is $\kappa W$. For bridgeless graphs the coefficient in [Mixed branches (1)](mixed-branches.md#1-statement) is zero, with an error reaching order $W$ here. PR gave order $T/\log(2+T)$ for the triangle. The proof of (1) is independent of the proposed general graph estimates.

There is a bound for **every fixed bridgeless graph**. Suppose $T\le(1-\epsilon)\log n$ for fixed $\epsilon>0$. If deleting the root leaves $b$ components on $k_1,\ldots,k_b$ vertices, then
$$
 \begin{split}
  s(T)\sum_{j=1}^b-\log(1-(2/3)^{k_j})-O_G(T^{1-1/2000})
       &\le\mathcal L_G\\
       &\le 2b\kappa s(T)+O_{G,\epsilon}(T^{1-1/2000}).
 \end{split}                                                               \tag{3}
$$
Section 7 gives a stability statement for near-minimal triangle counts. The example for the left side of (3) works up to $T=\log n$, with a further [optimization in §5](#optimizing-the-exponent-for-larger-components). The two main terms agree for the bouquets. The right side uses UE §§2–3.

For fixed radii, the angle in a triangle determines a difference of Gaussian prime exponent vectors up to reflection. A weighted difference-set inequality will force many angles even if each circle is only partially occupied. The local loss is largest per unit of valuation at exponent **two**, giving three ways of splitting the two factors. We then need a sharp estimate for how often *both* radii can have these valuation gains. The entropy calculation in §4 charges almost the full cost of imposing a common factor on the whole set, even if the factor is optional.

## 2. A weighted sumset inequality

For nonnegative arrays $a_0,\ldots,a_t$ and $b_0,\ldots,b_u$, put $c_j=\max_{i+l=j}a_i b_l$. Then
$$
        \sum_{j=0}^{t+u}c_j\ \ge\
          \frac{t+u+1}{(t+1)(u+1)}
                          \sum_i a_i\sum_l b_l .                          \tag{4}
$$
Equality holds for constant arrays. The same inequality holds for $i-l=j$ with the corresponding index range, by reversing one array.

To prove it, first rearrange each array in decreasing order. This can only decrease the left side. Indeed, for $w\ge0$ and any $i,l$ with the two sorted values having product $>w$, the original arrays have at least $i+1,l+1$ entries at least as large, respectively. The sums of their indices give at least $i+l+1$ distinct integers by following a monotone path from the least indices to the greatest. Hence the original count of $j$ with $c_j>w$ is at least the sorted count. Integrate in $w$.

Now draw $q$ uniformly on $[0,1]$. Conditional on $q$ take independent binomials $I,L$ with $t,u$ trials respectively and success probability $q$. Unconditionally $I,L,I+L$ are each uniform on their respective index ranges, by integrating the binomial probabilities. The conditional means of $a_I,b_L$ are both decreasing in $q$ by coupling the trials with uniform random numbers. Two such functions of the same variable have nonnegative covariance, by differencing against an independent copy. Therefore
$$
       \frac{\sum c_j}{t+u+1}=\mathbb E c_{I+L}
                 \ge \mathbb E(a_I b_L)\ge\mathbb E a_I\,\mathbb E b_L ,
$$
proving (4).

For finite sets $A,B$ in the respective boxes $\prod_i\{0,\ldots,t_i\}$ and $\prod_i\{0,\ldots,u_i\}$, this gives
$$
           |A-B|\ge |A||B|\exp\left(-\sum_i g(t_i,u_i)\right),\qquad
           g(t,u)=\log\frac{(t+1)(u+1)}{t+u+1}.                           \tag{5}
$$
Indeed slice both sets by the first coordinate. For each first-coordinate difference the resulting slice contains every corresponding difference set on the remaining coordinates. Apply induction there and then (4) to the slice sizes. The zero-dimensional statement is immediate.

## 3. From a triangle to common prime factors

Translate the root to zero, and take a set $P_*$ of $M\gg n$ nonzero targets among the translated sites. We use $M=n-1$ for one triangle and permit any fixed positive fraction for the graph argument. Write $Q(x)=|x|^2$ on $\mathbb Z[i]$ and $e_p(x)=v_p(Q(x))$. Unless specified otherwise $p$ ranges over the split primes above.

Use the finite list of split primes through $2N$. At a fixed positive squared radius $d$, encode a target $x$ by the vector of its orders at one chosen Gaussian prime above each $p$. Its entry there is between zero and $v_p(d)$. Inert and ramified orders are determined by $d$, and the order on the other split side is complementary. Thus at most four targets have one vector, by unique factorization and the four units. Denote the set of vectors by $A_d$ and the number of targets at that radius by $M_d$.

For ordered targets $x,y$ at squared radii $d,e$, the third length determines $y/x$ up to conjugation since it determines both its real part and modulus. Each quotient determines its whole difference vector of orders. The number of records at these two radii is therefore at least $|A_e-A_d|/2$. Apply (5) and $|A_d|\ge M_d/4$. Summing over the radii, and removing the at most $M$ records from $x=y$, gives at least
$$
       \frac{M^2}{32}\exp(-\mathbb E G)-M,\qquad
         G=\sum_p g(e_p(x),e_p(y)),                                       \tag{6}
$$
records by Jensen, where $x,y$ are independent uniform targets in $P_*$. Collinear triples with three distinct points are allowed.

Put
$$
            F(t)=\frac{g(t,t)}{\kappa},\qquad
            r_p=\Pr(e_p(x)>0).
$$
Since $1+t+u\ge\sqrt{(1+2t)(1+2u)}$, and $g(t,0)=0$, independence gives
$$
                   \mathbb E G/\kappa\le
                                 \sum_p r_p\,\mathbb E F(e_p(x)).          \tag{7}
$$
For integer arguments we use the elementary bounds
$$
 \begin{gathered}
    F(0)=0,\quad F(2)=2,\quad
    1/2\le F(t)\le 0.99t\quad(t\ge1,\ t\ne2),\\
                       F(t)\ll\log(1+t).
 \end{gathered}                                                            \tag{8}
$$
Indeed $g(1,1)=\log(4/3)$, $g(3,3)=\log(16/7)$ and the derivative of $g(t,t)$ is $2t/((t+1)(2t+1))$, positive and at most $6/28<0.99\kappa$ for $t\ge3$.

## 4. A budget for the common factors

We prove as $T\to\infty$ that
$$
                    \mathbb E G\le 2\kappa s(T)+O(T^{1-1/2000}).          \tag{9}
$$
Constants can depend on the lower bound for $M/n$. We use the prime number theorem in the fixed progression $1\bmod4$, in particular $U=p_{s(T)+1}\sim T$ from $B_s\le T<B_{s+1}$. Put $Y=e^{3T}$.

**Counting divisibility.** Requiring $e_p(x)\ge j_p$ at finitely many split primes costs at most
$$
                         O\left(e^T\prod_p(j_p+1)p^{-j_p}\right)
$$
in target probability. Each local requirement is a union of $j_p+1$ ideal divisibilities. The combined ideals have norm $d=\prod p^{j_p}$ and lattice spacing $\sqrt d$. For $d\le2N$ they have $O(N/d)$ points in the disk of radius $\sqrt{2N}$, and for $d>2N$ none except zero, which is excluded. In particular $r_p\ll e^T/p$ and $\mathbb E F(e_p(x))\ll e^T/p$ by (8). The primes $p>Y$ contribute $O(e^{-T})$ in (7).

For *any* real functions $f_p$ on the nonnegative integers with $f_p(0)=0$, summing over exact valuation vectors and applying Jensen gives
$$
       \sum_{p\le Y}\mathbb E f_p(e_p(x))
           \le T+O(1)+\sum_{p\le Y}
             \log\left(1+\sum_{j\ge1}(j+1)p^{-j}e^{f_p(j)}\right).         \tag{10}
$$
Here we use only functions for which the series converge. No restriction on the product of the moduli is needed. Taking $f_p(j)=1_{j>0}$ shows that only $O(T)$ of these primes have $r_p>1/2$, using $\sum_{p\le Y}1/p\ll \log(2T)$.

Put $\theta=\log(U/\sqrt3)$ and
$$
                  Q_p=\sum_{j\ge1}(j+1)p^{-j}e^{\theta F(j)} .
$$
For primes $p<U^{0.999}$ use $f_p=\theta F$. Their total contribution on the right of (10), apart from the common budget, is $O(U^{0.999}\log U\log\log U)$. Indeed $\log(1+Q_p)=O(\log U\log\log U)$ by (8), splitting at $j=(\log U)^2$ above which $e^{\theta F(j)}\le p^{j/2}$ for large $U$.

At primes $U^{0.999}\le p\le Y$ with $r_p\le1/2$ use $f_p=\theta r_p F$. The series inside the logarithm after the initial one is $O(\sqrt U/p)$ by (8) and geometric summation. Thus the total cost here is $O(\sqrt U\log(2T))$.

**Primes with frequent hits.** For each remaining $p$ use $f_p(j)=\theta F(j)+z_p 1_{j>0}$ with $z_p$ a real parameter. To bound $\theta r_p\mathbb E F(e_p(x))$ in place of the left summand of (10), the corresponding right summand becomes
$$
      \log(1+e^{z_p} Q_p)-r_p z_p
                     -\theta(1-r_p)\mathbb E F(e_p(x)).
$$
Minimize the first two terms in $z_p$ to get $H(r_p)+r_p\log Q_p$, where $H(r)=-r\log r-(1-r)\log(1-r)$, with endpoint values by continuity. For $r_p=1$ take a limit. Since $r_p>1/2$, the subtracted last term has magnitude at least $\theta(1-r_p)/4$ by (8). Thus the expression after minimization is at most
$$
        [\log Q_p]_+ +\log(1+e^{-\theta/4}),                              \tag{11}
$$
using the elementary maximum of $H(r)-\theta(1-r)/4$ and $[a]_+=\max(a,0)$. This step removes the extra cost of allowing an optional common divisor at primes near $U$.

By (8) the term $j=2$ gives
$$
           Q_p=(U/p)^2+O(U^{-0.009})
                 \qquad(p\ge U^{0.999}).
$$
Indeed the other terms are bounded by $\sum_{j\ge1}(j+1)(U^{0.99}/p)^j$. The function $x\mapsto[\log x]_+$ is $1$-Lipschitz on the positive axis. There are only $O(T)$ primes in (11). Consequently (7) and (10), using $r_p\le1$ for the small primes, imply
$$
 \begin{aligned}
   \theta\,\mathbb E G/\kappa
       &\le T+\sum_{p\le U}2\log(U/p)+O(T^{1-1/2000})\\
       &=2\theta s(T)+T-B_{s(T)}+O(T^{1-1/2000}).
 \end{aligned}
$$
The term for $p=U$ vanishes. Since $0\le T-B_{s(T)}<2\theta$, this proves (9).

Equations (6) and (9) give the upper bound on the loss in (1) because $T/\log T=o(\log n)$ on the stated growing range, so deleting $M$ is harmless. For bounded $T$ the direct estimate $\mathbb E G\ll e^{2T}\sum_p p^{-2}$ suffices. All estimates persist with a bounded number of additional forbidden sites. For the bouquet construct one triangle at a time, retaining one placement per record and forbidding used sites. The first different triangle changes an actual labeled edge. This proves the corresponding bound with factor $b$.

## 5. A construction using ternary allocations

Let $T\to\infty$. Use the primes $U^{0.9}<p<U$, numbering $s'=s(T)+O(U^{0.9})$, and put $q=\prod p^2$ over them. Choose a Gaussian prime $\pi_p$ on one side of each. For every vector $e$ with entries $0,1,2$ on these primes, set
$$
               \alpha_e=\prod_p\pi_p^{e_p}\bar\pi_p^{\,2-e_p},
                        \qquad Q(\alpha_e)=q .
$$
In the disk $0<|z|\le m/(4\sqrt q)$ choose a set $Y_0$ of
$$
                       J=\left\lceil(n-1)/3^{s'}\right\rceil
$$
lattice points avoiding both sides of every chosen prime.

To verify existence, $N/q\ge n/3^{s'}=n^{1-o(1)}$ and in fact $(N/q)/(n/3^{s'})\to\infty$ by omitting all the primes through $U^{0.9}$ from $B_{s(T)}$. The disk has $\asymp N/q$ points. A chosen side contains a proportion $(1+o(1))/p$ uniformly by lattice scaling and the disk boundary estimate, since $p\le U=O(\log n)$. By Mertens in this progression the excluded proportion is at most
$$
             \sum_{U^{0.9}<p<U}2/p+o(1)=\log(10/9)+o(1)<1/2.
$$
This proves the assertion.

The $3^{s'}$ copies $\alpha_eY_0$ are disjoint by the chosen valuations. Adjoin the origin, keep any $n$ sites including it, then translate into the prescribed square with the origin at its central site. This scaling uses no common congruence on the base points beyond avoiding the chosen primes.

To count the records of a rooted graph, take a component of $G$ minus its root with $k$ vertices. Record its $k$ base points and the $k-1$ ratios of the factors $\alpha_e$ to the factor at the first of the $k$ vertices. These specify the entire placement up to a common rotation about the origin, hence all edge lengths of the component and its edges to the root. The choices per prime for the differences of the $k$ exponents number $3^k-2^k$, since we can subtract their common minimum, leaving at least one zero. Different components have no edge between them. Consequently the total number of records is at most
$$
         \prod_{j=1}^b J^{k_j}(3^{k_j}-2^{k_j})^{s'}
             \le (1+o(1))n^{v-1}\prod_{j=1}^b(1-(2/3)^{k_j})^{s'} .
$$
This proves the left side of (3), including for bounded $T$ by adjusting the constant. With $k_j=2$ throughout, the loss per triangle per prime is $\log(9/5)$, proving the matching bound of (1).

For (2) write $\pi_1$ and $\vartheta_1$ for prime counting and the sum of log primes in the progression $1\bmod4$. The usual fixed-progression prime number theorem gives
$$
 \begin{aligned}
       2\vartheta_1(U)&=U+O(U/(\log U)^3),\\
       2\pi_1(U)&=U/\log U+U/(\log U)^2+O(U/(\log U)^3).
 \end{aligned}
$$
Since $B_{s(T)+1}=T+O(\log U)$, the first two sums give $U=T+(\log 3)T/(2\log T)+O(T/(\log T)^2)$. Substitute into $s(T)=\pi_1(U)-1$ and use (1).

### Optimizing the exponent for larger components

For any fixed integer $t\ge1$ put
$$
 s_t=\max\left\{s:\sum_{i\le s}\log\frac{p_i^t}{t+1}\le T\right\},
 \qquad A_G(t)=\sum_{j=1}^b-\log\left(1-\left(\frac{t}{t+1}\right)^{k_j}\right).
$$
The same construction gives $\mathcal L_G\ge s_t A_G(t)-O_{G,t}(T^{0.9})$ with or without bridges. Indeed take $U_t=p_{s_t+1}\sim 2T/t$, use $U_t^{0.9}<p<U_t$ with $q=\prod p^t$, and replace the two exponents at each prime by $e_p,t-e_p$ for $0\le e_p\le t$. The disk argument applies with $t+1$ choices and the per-component difference count is $(t+1)^{k_j}-t^{k_j}$. Since $s_t=T/(t\log T)+O_t(T/(\log T)^2)$ by the same prime number theorem,
$$
      \mathcal L_G\ge
            \frac{T}{\log T}\max_{t\ge1,\ t\in\mathbb Z}\frac{A_G(t)}t
                    - O_G\left(\frac{T}{(\log T)^2}\right).
$$
Here one exponent serves all components. The maximum is attained since $A_G(t)/t\le b\log(t+1)/t\to0$. For a single component of size three the maximizing exponent is $t=3$. This gives $\log(64/37)/3$, strictly larger than $\log(27/19)/2$ at $t=2$. Indeed for $t\ge16$ the decreasing bound $\log(t+1)/t$ is already smaller than the value at three, and the [checks](check_ternary_rotations.py) compare the first fifteen by integer powers.

## 6. Passing the upper loss bound to other bridgeless graphs

Assume now $m\le n^{1-\epsilon/2}$. We use UE §2, namely at fixed lattice endpoints $A,B$ of unequal norm the number of pairs $x,y$ in a box of side $O(m)$ about zero satisfying
$$
                 |x|=|y|,\qquad |x-A|=|y-B|
$$
is $O(m\log(2m))$. Also at a fixed lattice point each positive distance in our square allows $n^{o(1)}$ choices by the elementary divisor bound as in UE §3.

First consider a fixed cycle of length $j$ at any prescribed site. Its other vertices can use any common pool of size $\gg n$ with a bounded number of further exclusions. We claim at least
$$
                n^{j-1}\exp(-2\kappa s(T)-O_{j,\epsilon}(T^{1-1/2000}))      \tag{12}
$$
records, with constants also allowed to depend on the pool proportion and exclusions. Start at $j=3$ using (6)–(9). Translate the root to zero. For $j\ge4$ choose one realization per record of the shorter cycle of length $j-1$, then replace its final edge $A,0$ by $A,x,0$ with $x$ a fresh site. There are $\gg n$ such extensions per old realization. A competing extension with the same new record but a different old record must have unequal $|A|,|B|$ at the two corresponding old endpoints. There are at most $n^{j-2+o(1)}$ pairs of prefixes from zero to $A,B$ with corresponding edge lengths equal, by taking the first freely and following its lengths for the other. Thus at most
$$
                n^{j-2+o(1)}O(m\log(2m))=O(n^{j-1-\epsilon/3})
$$
extensions have such a competitor. This is negligible because $s(T)+T^{1-1/2000}=o(\log n)$ as $n\to\infty$ in our range. Once the old record agrees, the representative was fixed and at most two choices for $x$ are possible from the last two edges. This proves (12) by induction.

The same argument gives $\gg_{j,\epsilon} n^{j-1}$ records on an open path of $j$ edges with both distinct endpoints prescribed, again allowing any common pool of size $\gg n$ and bounded exclusions. Use the terminal point as zero, and the fixed first point as the common start of all prefixes. Start with $j=2$ by intersecting two circles. The inequality on competing extensions is identical for $j\ge3$.

We explain why we pay (12) only once per component after removing the root. For each such component, since $G$ is bridgeless, at least two edges join it to the root. Use a simple path inside the component between two neighbors of the root, obtaining a cycle at the root. After taking this cycle, any connected component of the still unused vertices here has an edge to a used **nonroot** vertex by connectedness inside the original component. It has at least one further edge to a used vertex by absence of bridges. Join the two attachment points by a simple path through this unused component, allowing one new vertex. This adds an open path or a cycle based at a nonroot vertex. Continue until all vertices are placed. We may ignore extra edges for lower bounds.

To obtain full counts on cycles starting at nonroot vertices, prepare nested pools $P=P_0\supseteq P_1\supseteq\cdots\supseteq P_v$ of size at least $n/2$. In $P_d$ keep only pins from $P_{d-1}$ admitting $\gg_{G,\epsilon} n^{j-1}$ cycle records into $P_{d-1}$ for each required size $j$, also with any $v$ further exclusions. This is possible by UE §3 with sufficiently small fixed exceptional fraction, since $m\le |P_{d-1}|^{1-\epsilon/3}$ eventually. Start with the root, taking new sites from $P_v$ at the first step and successively larger pools thereafter. Only the specified root can lie outside the preceding pools. For cycles at that root use (12), for other cycles the pool property, and for open paths the fixed-endpoint bound. At each step choose one extension per record, excluding all old sites. Distinct choices at the first differing step distinguish the final records. This proves the right side of (3).

## 7. Near equality at the second scale

Suppose $T\to\infty$ and a particular $P,a$ has triangle record count $D$ satisfying
$$
                  \log(n^2/D)\ge 2\kappa s(T)-o(T/(\log T)^2).
$$
Take $P_*=P\setminus\{a\}$ translated by $-a$, and use uniform $x$ on $P_*$. Put $\mathbf e=(e_p(x):p\le Y)$ with $Y$ as in §4, let $I=I(\mathbf e)$ consist of the primes $p<U$ with $e_p(x)=2$, and let $V$ be the vector of the orders of $x$ on one chosen side at the primes in $I$. Then with Shannon entropy in natural units,
$$
     \mathbb E|I|=s(T)-o(s(T)),\qquad
                   H(V\mid\mathbf e)=s(T)\log 3-o(s(T)).                   \tag{13}
$$
In particular most of the earliest split primes are genuinely used with exponent two. The second assertion controls the entropy of all their choices together.

To see the entropy gain, (10) remains true with
$$
                    \mathbb E|I|\log3-H(V\mid\mathbf e)
$$
added to the left. Indeed for each valuation vector $e$ of positive probability let $\pi_e$ be the conditional law of $V$. In the exponential moment insert the factor $3^{|I|}\pi_e(V)$. Its expected logarithm is the proposed addition. For vectors of probability zero use any probability law on the corresponding ternary box. In the ideal count in §4 each exact allocation on $I$ replaces a factor $3$ per prime by one. Summing the inserted factor over all allocations restores exactly $3^{|I|}$, so the upper estimate on the moment is unchanged.

Repeat §4 with this strengthened (10). At the frequent primes in (11) also add
$$
             0.003\log U\,1_{\{j>0,\ j\ne2\}}
$$
to $f_p(j)$. This changes the $O(U^{-0.009})$ error for $Q_p$ to $O(U^{-0.006})$, still admissible. The sum of the expectations of these bonuses is an additional nonnegative term on the left. Retain $r_p\log Q_p$ in (11) in place of $[\log Q_p]_+$ whenever $p<U$, using the modified series. For $U^{0.999}\le p<U$ this term is bounded above by $2r_p\log(U/p)+O(U^{-0.006})$. At primes in that interval with $r_p\le1/2$ the rare-prime estimate already pays for the full cost in the error. It follows that
$$
 \begin{aligned}
 \theta\,\mathbb E G/\kappa
   &+\mathbb E|I|\log 3-H(V\mid\mathbf e)\\
   &+0.003\log U\!\!\sum_{\substack{U^{0.999}\le p<U\\ r_p>1/2}}
                     \Pr(e_p(x)>0,\ e_p(x)\ne2)\\
   &+\sum_{U^{0.999}\le p<U}2(1-r_p)\log(U/p)\\
   &\le 2\theta s(T)+O(T^{1-1/2000}).
 \end{aligned}
$$
By (6) and the assumed loss, the first term is at least $2\theta s(T)-o(s(T))$. Indeed $D\gg n^{2-o(1)}$ by the uniform bound already proved. Thus each other displayed quantity is $o(s(T))$. The last line of positive terms forces $\sum_{p<U}(1-r_p)=o(s(T))$ by first restricting to $U^{0.999}\le p\le(1-\delta)U$ for any fixed $\delta>0$, then using the prime number theorem and letting $\delta$ tend to zero. This also bounds the number of primes below $U$ with $r_p\le1/2$ by $o(s(T))$. The bonus term now gives the first claim of (13), and the entropy term gives the second.

## 8. Scope and checks

The proof concerns prescribed roots of lattice drawings. It uses neither a general plane distance bound nor the bridge variational formula. It leaves open the exact coefficient in (3) when some $k_j>2$, and the effect of the same prime budget on long paths rooted at a leaf at $T\asymp W\log W$. In particular a simultaneous common rotation preserves one angle at a triangle, whereas repeated path lengths can use different rotations along the path. Unrestricted [Erdős #604](https://www.erdosproblems.com/604) remains open.

Run [check_ternary_rotations.py](check_ternary_rotations.py) with Python 3.10 or later and assertions enabled and compare its output with [the saved output](ternary-rotations-results.txt). The checks test the weighted inequality and its binomial averaging, products of allocations, the valuation cost, the conditional entropy weight, the choice of exponent in §5 and the relation between differences and triangle records. They are finite diagnostics. They do not verify asymptotic estimates or the cited theorems.
