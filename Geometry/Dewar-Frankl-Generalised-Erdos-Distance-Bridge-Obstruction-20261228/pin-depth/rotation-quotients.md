# Longer cycles at a prescribed root and quotients by a common rotation

**28 December 2026 · Proposed proof for independent review**

[Triangle theorem](ternary-rotations.md) (TR) · [Unequal endpoints](unequal-endpoints.md) (UE) · [Checks](check_rotation_quotients.py) · [Output](rotation-quotients-results.txt)

## 1. Result

In the setting of TR §1, take $n$ sites including a prescribed root in the integer square of side $m$. Write
$$
             N=m^2,\qquad T=\log(N/n),\qquad B=T/\log T.
$$
For a fixed rooted connected simple graph $G$ on $v\ge3$ labeled vertices let $R_G$ minimize the number of labeled edge-length vectors of injective drawings at that root, over the sites and the choice of root. As in TR let $\mathcal L_G=\log(n^{v-1}/R_G)$. All logarithms are natural.

Assume **every other vertex lies on a simple cycle through the root**. This holds for every 2-connected graph and for bouquets of such graphs at their common root. Deleting the root leaves components on $k_1,\ldots,k_b$ vertices, all at least two. Write $\mathbf k=(k_1,\ldots,k_b)$.

**Proposed asymptotic.** For fixed $\epsilon>0$ and $T\to\infty$ with $T\le(1-\epsilon)\log n$,
$$
            \boxed{\mathcal L_G=(C_{\mathbf k}+o(1))B.}                    \tag{1}
$$
The constant has an exact variational formula over finite sets in §2. If each component together with the root can be built from one edge at the root by repeatedly joining a new vertex to two distinct earlier ones, allowing extra edges, (1) holds up to $T=\log n$. This includes complete graphs and graphs obtained by adjoining a universal root to a connected graph.

In particular the cycle of length $k+1$ and the complete graph on $k+1$ vertices with a prescribed root have the same leading coefficient $C_k$. Write $\Phi$ for the standard normal distribution function. We obtain
$$
 \begin{split}
    C_2&=\tfrac12\log(9/5),\\
    \tfrac13\log(64/37)&\le C_3\le \tfrac12\log(5/3)<C_2,\qquad
                      C_{k+1}\le C_k,\\
    \lim_{k\to\infty}\sqrt k\, C_k
       &=\max_{s>0}\frac{-\log(2\Phi(\pi/s)-1)}s
          \ \approx\ 0.15295139.                                         \tag{2}
 \end{split}
$$
This last limit is taken **after** the fixed-graph asymptotic. The proof identifies the constant using a weighted inequality for arbitrary independent integer variables. The lower construction takes many primes with prescribed frequencies for the different exponent choices. Taking all combinations of choices on each prime as in TR §5 gives only order $1/k$ for the coefficient, and already fails to give its correct value at $k=4$.

We have no closed form for $C_3$. Formula (1) gives a common finite-configuration problem for cycles, complete graphs and other graphs with the same $\mathbf k$. In particular any upper bound proved for this configuration problem transfers to all such graphs. We give explicit bounds and solve its large-$k$ limit below.

## 2. The finite variational problem

Use an integer $d\ge1$, a finite nonempty set of labels $s$, and for each label a vector $\mathbf t_s$ of $d$ nonnegative integers with
$$
       \sum_i t_{s,i}\le L
$$
for a common positive integer $L$. Choose nonempty sets
$$
       A_s\subseteq\prod_{i=1}^d\{0,\ldots,t_{s,i}\},\qquad M=\sum_s|A_s|.
$$
For $k$ ordered choices $(s_j,x_j)$ with $x_j\in A_{s_j}$, allowing repetitions, count the distinct outputs
$$
            (s_1,\ldots,s_k,\ x_2-x_1,\ldots,x_k-x_1).
$$
Call their number $D_k$. Thus the labels remain visible, and the vectors are known up to a simultaneous translation. Set
$$
        \boxed{\displaystyle C_{\mathbf k}=
            \sup\frac1L\sum_{j=1}^b\log\frac{M^{k_j}}{D_{k_j}},}            \tag{3}
$$
over the finite data above. The same data are used in every summand. They can have arbitrarily many coordinates. This is an exact supremum with no claimed effective cutoff on $d,L$ or the number of labels.

Given an output for $k$ choices, fix a representative. Appending another choice then gives $M$ different outputs, so $D_{k+1}\ge M D_k$. Also at most $2^L$ input tuples produce one output, since specifying the first vector fixes all the rest. This proves monotonicity for single components and finiteness. Repeating the same component $b$ times multiplies its coefficient by $b$.

### Realization on the square

Fix the finite data. Take
$$
          r=\left\lfloor\frac{T-20}{L\log(CT)}\right\rfloor
$$
and choose $rd$ different split primes ($1\bmod4$) in $[T,CT]$, grouped into $r$ blocks of $d$. This is possible for sufficiently large fixed $C$ by the prime number theorem in this progression. Repeat the finite data independently across the blocks. Each resulting word consists of a label sequence $\mathbf s$ and a vector of exponents $e_p$ between $0$ and the prescribed $t_p$ in the corresponding block. For a chosen Gaussian prime $\pi_p$ above each $p$ form
$$
     \alpha=\prod_p\pi_p^{e_p}\bar\pi_p^{\,t_p-e_p},\qquad
     |\alpha|^2\le (CT)^{rL}=:q_* \le e^{T-20}.
$$

For each label sequence choose a separate list of
$$
                  J=\lceil(n-1)/M^r\rceil
$$
nonzero Gaussian integers of modulus at most $m/(4\sqrt{q_*})$, avoiding both Gaussian sides of every chosen prime. We can make the lists disjoint. Indeed $M^r=n^{o(1)}$ for $T\le\log n$, so we need at most $(1+o(1))n$ base points. The disk contains $(\pi/16+o(1))N/q_*$ lattice points by area and boundary. Each forbidden side removes a proportion $(1+o(1))/p$ uniformly by scaling, and $\sum 1/p\le rd/T=o(1)$ on the chosen primes.

For each word use all products of its $\alpha$ with the base points in its list. They are distinct over all choices, since the valuations recover every $e_p,t_p$, then division recovers the base point and hence the labels. Include zero as root, keep any $n$ sites including it, and translate into the square.

In a component of size $k$ record the $k$ indices in the lists and the $r$ outputs from §2. These determine all base points and all ratios of the $\alpha$'s, as well as the modulus of the first one. They determine the component up to rotation about zero. Hence the total number of labeled length vectors is at most
$$
                        \prod_j J^{k_j} D_{k_j}^{\,r}.
$$
Since $r\sim B/L$, taking the supremum proves $\liminf\mathcal L_G/B\ge C_{\mathbf k}$. This direction uses no cycle condition.

## 3. Reduction of every square to finite data

Translate the root to zero. Write $Q(x)=|x|^2$ and $e_p(x)=v_p(Q(x))$ for split $p$. First choose $x$ uniformly among the $n-1$ nonzero sites. For any finite set of requirements $e_p(x)\ge j_p$ with positive integers $j_p$,
$$
      \Pr(\text{all requirements})\ll e^T\prod_p (j_p+1)p^{-j_p}.           \tag{4}
$$
Indeed sum over the $j_p+1$ allocations between the two Gaussian sides at each $p$. Each resulting ideal has norm $h=\prod_p p^{j_p}$ and lattice spacing $\sqrt h$, with $O(N/h)$ nonzero points in the disk of radius $\sqrt{2N}$, including the case $h>2N$ when there are none. The same estimate holds after restriction to any fixed positive fraction of the targets.

Take
$$
             Y=T/(\log T)^3,\qquad H=\exp((\log T)^2).
$$
All but $o(n)$ sites satisfy
$$
      \sum_{p<Y} e_p(x)\le 10T,\qquad
      \sum_{Y\le p\le H}e_p(x)
           \le L_T:=\left\lceil\frac{T+T/\log T}{\log(Y/2)}\right\rceil
                           =(1+o(1))B .                                    \tag{5}
$$
For the first estimate take the moment $2^{\sum e_p}$. By summing (4) over the exact exponent vectors its mean is at most
$$
             O(e^T)\prod_{p<Y}(1-2/p)^{-2}=\exp(T+o(T)).
$$
For the second use $(Y/2)^{\sum e_p}$ on the indicated primes. Its mean is at most
$$
       O(e^T)\prod_{Y\le p\le H}(1-Y/(2p))^{-2}
           \le \exp(T+O(Y\log\log H))=\exp(T+o(T/\log T)),
$$
using the elementary prime reciprocal sum. Markov's inequality gives (5).

Restrict to these $M=(1-o(1))n$ sites. For two independent choices $x,y$ among them,
$$
        \sum_{p>H}\min(e_p(x),e_p(y))\le 10T/(\log T)^2                    \tag{6}
$$
except with probability $O(e^{-3T})$. Indeed take the moment with base $\sqrt H$ of this sum. A pair of applications of (4), summed over the vectors of minima, gives an upper bound
$$
      O(e^{2T})\prod_{p>H}\left(1+\sum_{j\ge1}
                (j+1)^2(\sqrt H/p^2)^j\right)=O(e^{2T}).
$$
The logarithm of the product is $O(H^{-1/2})$ by summing over all integers above $H$. This treatment of high primes is necessary when many such factors occur individually, even if few are shared.

### The labels

Choose once and for all a factorization convention in $\mathbb Z[i]$. For each site take as label its squared radius, its unit and its exponent at one chosen Gaussian side of each split prime **outside** $[Y,H]$. Exponents at inert and ramified primes follow from the radius. The remaining vector consists of the exponents on the chosen sides **inside** $[Y,H]$, with coordinate limits given by $e_p(x)$. These are data for (3) with $L=L_T$. They distinguish the sites by unique factorization.

Before imposing injectivity or other exclusions, the number of combined outputs for the components is at least
$$
                  \prod_j D_{k_j}\ge M^{v-1}\exp(-C_{\mathbf k}L_T).       \tag{7}
$$
Discard tuples repeating a site and tuples failing (6) on the first two vertices of any component, in a fixed ordering. This loses $O_G(n^{v-2}+e^{-3T}n^{v-1})$ outputs at most, negligible in (7) since $B=o(T)$ and $B=o(\log n)$.

Suppose all squared radii and all complex ratios to the first vertex in each component are given. This determines the exponent differences at **every** split prime. At a prime outside $[Y,H]$, the number of possible common shifts of the exponents is at most $1+\min_i e_p(x_i)$ in that component. Above $H$ the log of the product of these counts is $o(B)$ by (6). Below $Y$ its log is at most
$$
              Y\log(1+10T/Y)=o(B)
$$
by (5) and concavity, using even the first vertex alone. The possible units cost at most $4^{v-1}$. Thus the radii and ratios together can correspond to only $\exp(o(B))$ outputs counted in (7).

### Recovering the radii

In the construction by successive attachments to two earlier vertices, take a first edge at the root of the component and fix its direction. Each subsequent vertex has at most two choices from its distances to distinct earlier vertices. Thus the edge lengths give $O_G(1)$ possibilities for all the radii and ratios. This works throughout $T\le\log n$.

For the general cycle hypothesis we show that at a prescribed root, outside a negligible set, the recorded cycle lengths determine **every** radius on that cycle. More precisely, on a cycle of length $j$ the number of injective tuples admitting any competing drawing in the same site set at the same root with the same lengths and a different radius is
$$
                       O_j(n^{j-2+o(1)}m\log(2m)).                         \tag{8}
$$
Induct from $j=3$, where there are no such tuples. For a longer cycle, remove the final vertex, temporarily closing the prefix to zero. Compare two prefixes ending at $A,B$ respectively. If $|A|=|B|$ then their temporary edges agree. A difference of any radius must be in these shorter cycles since the deleted vertex was a neighbor of the root. Use induction with at most $n$ choices to extend the original prefix.

Otherwise there are at most $n^{j-2+o(1)}$ ordered prefix pairs with corresponding path lengths equal. Choose the first freely and follow the path from zero for the second, using the elementary $n^{o(1)}$ circle bound by Gaussian divisors at each step (UE §3). By [UE §2](unequal-endpoints.md#2-two-equalities-of-lengths), at fixed such $A,B$ with $|A|\ne|B|$ only $O(m\log(2m))$ lattice pairs $x,y$ can satisfy
$$
                     |x|=|y|,\qquad |x-A|=|y-B|.
$$
This proves (8) without choosing representatives of the shorter records.

Take one cycle through zero witnessing each vertex. Under $m\le n^{1-\epsilon/2}$ we thus lose at most $O_G(n^{v-1-\epsilon/3})$ further tuples and outputs by discarding the exceptions in (8), negligible in (7). Now the edge lengths give all radii, and along a spanning tree in each component the length between neighbors of known radii gives their complex ratio up to conjugation. Hence there are $O_G(1)$ choices for all relative ratios. Together with the preceding bounds on lost and merged outputs this gives $\mathcal L_G\le(C_{\mathbf k}+o(1))B$, finishing (1).

## 4. A weighted inequality and the cost of uniform allocations

For independent variables $X_i$ with laws $p_i$ on $\{0,\ldots,t_i\}$ define
$$
       R(p_1,\ldots,p_k)=
         \sum_{\Delta}\max_{x:\,\Delta(x)=\Delta}\prod_{i=1}^k p_i(x_i),
       \qquad
       \Delta(x)=(x_2-x_1,\ldots,x_k-x_1).
$$
The sum uses just differences present in the box. This is the maximum probability of a set containing at most one point per diagonal parallel to $(1,\ldots,1)$. It equals one if any $t_i=0$. Write $\bar t=k^{-1}\sum_i t_i$. Then
$$
 \boxed{\displaystyle
   \sup_{t\ge1,\,p}\frac{-\log R(p,\ldots,p)}t
     \ \le C_k\le\
   \sup_{t_1,\ldots,t_k\ge1,\,p_1,\ldots,p_k}
                           \frac{-\log R(p_1,\ldots,p_k)}{\bar t}.}         \tag{9}
$$
All widths here are integers. The lower side uses the same law on the same interval for all $k$ choices. We do not assume the two suprema equal.

**Upper side.** Denote the right supremum by $c$, finite since $R$ is at least the largest atom of any one variable and so at least $1/(1+\bar t)$. Fix a tuple of labels and slice their sets by the first coordinate. For each first-coordinate difference output choose the slices maximizing the product of their sizes. Distinct outputs from those slices on the remaining coordinates give distinct full outputs. The sum of these maximum products is at least the product of the original sizes times $e^{-c\bar t}$ by taking the normalized slice sizes as the $p_i$. Induction over coordinates gives at least
$$
              \prod_{i=1}^k |A_{s_i}|
                  \exp\left(-\frac c k\sum_{i=1}^k\sum_j t_{s_i,j}\right)
$$
outputs. Sum over labels and apply (3).

**Lower side.** Take rational probabilities $p$ and a single label with $r$ coordinates of width $t$. In $A$ take all words with exactly $rp(j)$ occurrences of each symbol $j$, with $r$ a multiple of all denominators. Stirling's formula gives $\log |A|=r H(p)+O_t(\log(2r))$, where $H(p)=-\sum_j p(j)\log p(j)$ with $0\log0=0$. Every tuple from $A^k$ has probability $e^{-krH(p)}$ under independent symbols. On the full box the sum of the maximum probabilities over difference outputs is exactly $R(p,\ldots,p)^r$, by coordinate independence. Hence
$$
                      D_k e^{-krH(p)}\le R(p,\ldots,p)^r.
$$
Use $L=rt$ in (3), take $r\to\infty$ and extend by continuity. This proves (9). For $k=2$, the two-variable weighted inequality TR (4) and the optimization in TR (7)–(8) give $C_2$ in (2), with equality from the uniform law at $t=2$.

### Uniform choices can fail

Uniform $p$ yields $R=1-(t/(t+1))^k$ by subtracting the minimum exponent. This gives the stated lower bound for $C_3$ at $t=3$. Taking a single label with a full box, even with variable widths, gives a rate bounded above by the best uniform rate since the output counts multiply. The best such rate has order $1/k$ as $k$ grows. Indeed $t=k$ gives this order, and $(t/(t+1))^k\le e^{-k/(2t)}$, with $-x\log(1-e^{-x/2})$ bounded for $x>0$.

For $k=3$, $t=5$ the weights $(50,52,53,53,52,50)$ divided by their sum give
$$
                  R=404837/961000<91/216.
$$
Thus already in dimension three one cannot generalize TR (4) by inserting the uniform fraction. For $k=4$, $t=4$ the weights $(14,17,18,17,14)$ divided by $80$ give
$$
                  R=96339/163840<369/625 .
$$
Here $t=4$ **optimizes** the uniform rate over all $t$. To verify, compare $(1-(t/(t+1))^4)^4$ with $(369/625)^t$ by integer powers for $1\le t<32$ as in the [checks](check_rotation_quotients.py). Beyond this use the decreasing bound $\log(t+1)/t\le\log(33)/32<\log(625/369)/4$. By (9) the best uniform rate is strictly smaller than $C_4$.

### A strict gain over the triangle for all longer cycles

Take $k=3$ and order the widths $1\le a\le b\le c$. Write $R$ for the weighted quantity. Ignoring the third variable gives
$$
                 R\ge \frac{a+b+1}{(a+1)(b+1)}
$$
by TR (4), since a set meeting each two-variable diagonal at most once can be extended freely in the third coordinate.

When $b=c$, condition on the difference $d$ of the last two variables. The common shift of this pair ranges over $b+1-|d|$ integers. Apply TR (4) to its conditional distribution and the independent first variable. This gives
$$
 \begin{aligned}
     R&\ge \frac1{a+1}+\frac a{a+1}\mathbb E\frac1{b+1-|d|}\\
      &\ge 1-\frac{ab}{(a+1)(b+1)}
                    +\frac{a(1-R)}{(a+1)b(b+1)} .
 \end{aligned}
$$
Indeed $\Pr(d=0)$ is at most the largest atom of one of the two variables, itself at most $R$ by fixing that coordinate. Rearranging gives
$$
                      R\ge 1-\frac{ab^2}{(a+1)b(b+1)+a}.
$$
These bounds give $R^6\ge(3/5)^{a+b+c}$. For $1\le a\le b\le10$ check the two rational bounds at $c=b$ and $c=b+1$, respectively, by the [110 exact comparisons](check_rotation_quotients.py). For $b\ge11$ already
$$
      -\log R\le\log\frac{(b+1)^2}{2b+1}\le b\log(5/3)/3
$$
by the value at eleven and the derivative bound $1/b$ for the middle expression. This proves the upper bound for $C_3$ by (9), and establishes strict improvement for all $k\ge3$.

## 5. Many vertices and a bound for arbitrary weights

We prove the upper bound on the limit in (2) using the right side of (9). We include the details because the laws can be different at every vertex and need not be close to uniform, unimodal or even supported on intervals without holes.

### Restricting the scale

For $t_i\ge1$ put $Q=\sum_i t_i^{-2}$ and $Z=Q^{-1}\sum_i X_i t_i^{-2}$. Independence gives $\operatorname{Var}(Z)\le1/(4Q)$. Conditional on $\Delta$, the possible values of $Z$ have spacing at least one. If $m_\Delta$ is the maximum conditional point mass, adding an independent uniform on $[-1/2,1/2]$ gives a density at most $m_\Delta$. Its variance is at least $1/(12m_\Delta^2)$, since a density bounded by $m$ has mass at most $2mr$ within distance $r$ of its mean, and integrating the tail gives this lower bound. Consequently
$$
  R=\mathbb E m_\Delta\ge
    \mathbb E(1+12\operatorname{Var}(Z\mid\Delta))^{-1/2}
       \ge (1+3/Q)^{-1/2}\ge(1+3\bar t^2/k)^{-1/2}.                        \tag{10}
$$
Here we used Jensen twice and the law of total variance. Thus with $s_k=\bar t/\sqrt k$,
$$
        \frac{-\sqrt k\log R}{\bar t}\le\frac{\log(1+3s_k^2)}{2s_k},
$$
which vanishes both at zero and at infinity.

### Selecting at most one point on each diagonal

Consider any sequence with $s_k\to s\in(0,\infty)$. We claim
$$
                     \liminf R\ge 2\Phi(\pi/s)-1.                           \tag{11}
$$
Fix $\eta>0$, and extend each interval by $\eta\sqrt k$ on both sides. On this enlarged open interval use the increasing function
$$
       w_i=\frac{\pi}{t_i+2\eta\sqrt k},\qquad
       f_i(x)=-w_i\cot(w_i(x+\eta\sqrt k)),\qquad
       f_i'(x)=w_i^2+f_i(x)^2 .
$$
On $[-1/2,t_i+1/2]$ for large $k$, the magnitudes of $f_i,f_i',f_i''$ are bounded respectively by
$$
                O_\eta(k^{-1/2}),\quad O_\eta(k^{-1}),\quad
                O_\eta(k^{-3/2}).
$$
Indeed $\sin u\ge (2/\pi)\min(u,\pi-u)$ for $0\le u\le\pi$, and $f_i''=2f_if_i'$.

For any integer point $x$ in the box put
$$
            F_x(h)=\sum_i(f_i(x_i+h)-\mathbb E f_i(X_i)).
$$
Keep $x$ if $F_x(-1/2)<0<F_x(1/2)$. Strict monotonicity along diagonals ensures that at most one point per diagonal is kept. For random $X$ let
$$
          S=F_X(0),\qquad \sigma_k^2=\operatorname{Var}(S),\qquad
          A_k=\mathbb E F_X'(0).
$$
Both $\sigma_k^2$ and $A_k$ are bounded at fixed $\eta$, and
$$
           A_k=\sum_i(w_i^2+\mathbb E f_i(X_i)^2)
                \ge\frac{\pi^2}{(s_k+2\eta)^2}+\sigma_k^2                   \tag{12}
$$
by Jensen and independence. The variance of $F_X'(0)$ is $O_\eta(1/k)$ by the derivative bounds and independence. Taylor's theorem therefore gives
$$
                      F_X(\pm1/2)=S\pm A_k/2+o_{\Pr}(1).
$$
Pass to any subsequence where $A_k\to A$ and $\sigma_k\to\sigma$. If $\sigma=0$ the kept probability tends to one by (12). Otherwise $S$ converges in distribution to a centered normal of variance $\sigma^2$ by the Lindeberg central limit theorem for independent triangular arrays, since each centered summand is uniformly $O_\eta(k^{-1/2})$. The limiting kept probability is
$$
               2\Phi(A/(2\sigma))-1
                    \ge 2\Phi(\pi/(s+2\eta))-1
$$
by (12) and the arithmetic-geometric mean inequality. The probability of the kept set is at most $R$. Compactness and then $\eta\downarrow0$ give (11).

It follows from (10)–(11) by taking nearly maximizing sequences in (9) that
$$
           \limsup_{k\to\infty}\sqrt k\,C_k
                    \le \max_{s>0}\frac{-\log(2\Phi(\pi/s)-1)}s .
$$
The continuous function on the right tends to zero at both ends by the Gaussian tail bound and the density at zero, so its maximum exists.

## 6. A matching law from squared sines

Fix $s>0$ and take integer $t$ with $t/\sqrt k\to s$. Write $l=t+2$, $a=\pi/l$, and use the same law for each coordinate,
$$
             p(j)=\frac2l\sin^2((j+1)a),\qquad 0\le j\le t.
$$
The normalization follows by summing the cosines of twice the angles. This law is log-concave by concavity of $\log\sin$ on $(0,\pi)$. Thus the product probabilities are unimodal along every diagonal. On a finite unimodal sequence extended by zeros, the sum of the positive increments is its maximum. With $P=p^{\otimes k}$ extended by zeros this gives
$$
              R=\sum_x(P(x)-P(x-\mathbf 1))_+.                            \tag{13}
$$
Here $\mathbf 1$ is the all-ones vector and $u_+=\max(u,0)$.

Take independent $X_i$ with law $p$ and write
$$
           g(j)=\log\frac{p(j-1)}{p(j)}\quad(j\ge1),\qquad g(0)=0 .
$$
By (13), $R$ differs from $\mathbb E[(1-\exp(\sum_i g(X_i)))_+]$ by at most $k p(0)=O(k/l^3)=o(1)$, the bound on the probability of any zero coordinate. We will use
$$
 \begin{aligned}
       \mathbb E g&=-2a^2+O(l^{-3}\log l),\\
       \mathbb E g^2&=4a^2+O(l^{-3}\log l),\qquad
       \mathbb E|g|^3=O(l^{-3}\log l).                                    \tag{14}
 \end{aligned}
$$
For $\theta=(j+1)a$ with $j\ge1$, Taylor expansion gives
$$
          g(j)=-2a\cot\theta-a^2\csc^2\theta+O(a^3\csc^3\theta).
$$
Indeed the sine on $[\theta-a,\theta]$ is at least half the sine at $\theta$, by concavity. Also $a\csc\theta=O(1)$, so $g(j)^2=4a^2\cot^2\theta+O(a^3\csc^3\theta)$. The missing endpoint $j=0$ affects all these expectations by $O(l^{-3})$. For the full distribution,
$$
       \mathbb E\cot\theta=0,\qquad
       \mathbb E\csc^2\theta=2-2/l,\qquad
       \mathbb E\cot^2\theta=1-2/l,\qquad
       \mathbb E\csc^3\theta=O(\log l)
$$
by symmetry, cancellation with the weights, and the harmonic sum from the two ends. This proves (14).

With $\tau=2\pi/s$, the sum of the $g(X_i)$ thus converges in distribution to $\tau Z-\tau^2/2$ for a standard normal $Z$. Indeed its mean and variance have the required limits and the sum of the centered absolute third moments is $o(1)$, so the Lyapunov central limit theorem applies. Testing with the bounded continuous function $(1-e^x)_+$ gives
$$
            R\ \longrightarrow\
           \mathbb E[(1-\exp(\tau Z-\tau^2/2))_+]
                         =2\Phi(\tau/2)-1 .
$$
The last equality follows by completing the square in the normal density. Apply the lower side of (9) and maximize over $s$. This proves (2).

## 7. Scope, checks and questions

Run [the Python 3.10+ checks](check_rotation_quotients.py) with assertions enabled and compare with the [saved output](rotation-quotients-results.txt). They include exact comparisons for the finite inequalities in §4, examples with several labels, a test of the diagonal selection and the shift identity, and numerical illustrations of the limiting constant. They do not establish the limit theorems or certify the proof.

The arithmetic inputs are Gaussian unique factorization, the prime number theorem for the fixed progression $1\bmod4$ and the prime reciprocal bound. We also use the elementary bilinear count from UE, the two-variable inequality from TR and the classical Lindeberg and Lyapunov central limit theorems. The claims here are for subsets of square lattices with a prescribed root. They leave unrestricted [Erdős #604](https://www.erdosproblems.com/604) open.

An immediate question is whether $C_3=\log(64/37)/3$. The weighted counterexample at width five rules out an inequality with the uniform fraction valid for all widths. Its rate after division by the width is still below the candidate. Another question concerns a cycle attached at a cut vertex other than the prescribed root. Its radii from that vertex need not determine its radii from the root, so (8) does not directly give the same coefficient for arbitrary bridgeless graphs.
