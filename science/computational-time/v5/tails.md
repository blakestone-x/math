# Finite deadlines at exponentially growing sample sizes

**Candidate results on the Stone conjecture.** The conjecture compares the longest chain in an interval of a homogeneous cone with that in the Lorentz cone of the same dimension. Here all deadlines are covered simultaneously whenever the sample size grows at most as $c^D$ for any fixed $c<\sqrt3$ in sufficiently large dimensions. A separate comparison covers upper tails at the natural height scale in every fixed dimension. Section 5 gives an exponential comparison starting at the Lorentz first-moment scale in high dimension. These are finite-sample statements. Their proofs use overlaps of chains for long deadlines and thinning of comparisons for the shortest one.

## 1. Statements

Let $K$ be a proper homogeneous cone of dimension $D\ge3$ as in waiting.md, inequivalent to $L=L_D$. Put $H_n$ equal to the height of $n$ independent uniform sites in a full order interval, and $\mathcal P_K(n,k)=\Pr_K(H_n\ge k)$.

**Theorem.** For $2\le k\le n$, the strict inequality
$$
                   \mathcal P_L(n,k)<\mathcal P_K(n,k)
$$
holds if either of the following conditions holds:
$$
   \begin{aligned}
   n &\le N_D=\frac{3^{D/2}}{140}
                   \exp\{-1-2\sqrt{D\log(64)/6}\},\\
   k &\ge 4 z_D^{-2/D}(n-k)^{1/D},\qquad
   z_D=\begin{cases}
      3/20&D=3,\\ 3/10&D=4,\\1/2&D=5,\\4/5&D=6,\\1&D\ge7.
   \end{cases}
   \end{aligned}                                              \tag{1}
$$
The second condition covers the fully serial event and a growing range of other deadlines. The first condition implies every increasing nonconstant loss has smaller expectation on $L$, including the total expected waiting time. The result leaves open arbitrary sample sizes at fixed dimension and moderate or short deadlines.

Use the notation $\gamma_j=\mathbb E X^{j-1}$ from waiting.md, where $X$ is the fraction of the full interval below a random site. Write $u_j=\prod_{h=1}^j\gamma_h$ with $u_0=1$. A specified ordering of $j$ sites occurs with probability $u_j$, by conditioning successively on the greatest site and using homogeneity. Let $g=35/32$. Section 7 of waiting.md gives, for $j\ge2$,
$$
   \frac{\gamma_j(K)}{\gamma_j(L)}\ge g,\qquad
   \frac{\gamma_j(K)}{\gamma_{j-1}(K)}\le ((j-1)/j)^D,\qquad
   \gamma_j(K)\le j^{-D}.                                    \tag{2}
$$
Indeed the kernel of $K$ is at least that of the orthant, and the difference of (10) in waiting.md at successive arguments integrates the kernel against a positive weight.

## 2. Counting chain pairs without overcounting

Let $Z$ count $k$-element chains in the sample. Then $\mathbb E Z=(n)_k u_k$ with $(n)_k=n!/(n-k)!$. We compare the Lorentz union bound with the second-moment lower bound $\Pr(Z>0)\ge(\mathbb E Z)^2/\mathbb E Z^2$ on $K$. By (2) it suffices to show
$$
                \mathbb E_K Z^2/\mathbb E_K Z< g^{k-1}.       \tag{3}
$$

Here is an exact expression. For each pair of chains sharing $k-l$ labels, mark the shared labels in order, and let $a_i,b_i$ be the numbers of private labels in the gaps between them, including the two endpoint gaps. Both lists sum to $l$, with $k-l+1$ gaps. Then
$$
 \frac{\mathbb E Z^2}{\mathbb E Z}
 =\sum_{l=0}^{\min(k,n-k)}
   (n-k)_l\frac{u_{k+l}}{u_k}
   \sum_{a,b}\prod_{i=1}^{k-l+1}\frac{u_{a_i}u_{b_i}}{u_{a_i+b_i}} .
                                                               \tag{4}
$$
Indeed, given the first ordered list of $k$ labels, $a$ fixes which labels are shared. The other ordered list is determined by $b$ and the ordered choice of $l$ additional labels. No contradictory ordering of shared labels contributes. For given lists, condition on the positions of the shared labels. In each gap the two individual orderings have probability $u_{a_i}u_{b_i}$ after requiring all private labels in that gap to fall there. For a particular merged ordering the conditional probability is instead $u_{a_i+b_i}$. Integrating the merged probability gives $u_{k+l}$, proving (4). This works as well for no shared labels and for identical chains.

For the combined product the ratio inequality in (2) gives
$$
 \frac{u_{k+l}}{u_k}\prod_i\frac{u_{a_i}u_{b_i}}{u_{a_i+b_i}}
 \ \le\ \left(\frac{k!}{(k+l)!}\prod_i\binom{a_i+b_i}{a_i}\right)^D.
$$
Indeed add the $l$ labels private to the second chain gap by gap. For the $h$th such label at local rank $m$ in gap $i$, the factor on the left is $\gamma_{k+h}\gamma_m/\gamma_{a_i+m}$. Since $a_i+m\le k+h$, (2) bounds it by $((a_i+m)/(m(k+h)))^D$. Multiplying proves the inequality. It is essential to combine the factors before applying (2).

Define $F_D(x,y)=\sum_{a,b\ge0}\binom{a+b}a^D x^a y^b$. For $l\ge1$ the coefficient of $x^ly^l$ in $F_D^{k-l+1}$ is at most the same coefficient in $F_D^k$, since the constant term is one. The $l=0$ term of (4) is one. Thus with $w=\sqrt{(n-k)/k^D}$,
$$
             \frac{\mathbb E Z^2}{\mathbb E Z}\le F_D(w,w)^k. \tag{5}
$$
This retains the entire diagonal sum at one evaluation of the series.

For $0\le z\le1$,
$$
 F_D(z/2^D,z/2^D)=1+\sum_{m\ge1} z^m
       \sum_{i=0}^m\left(\binom mi/2^m\right)^D.
$$
For $m=2j-1$ or $2j$ the inner sum is at most $(3j+1)^{-(D-1)/2}$. The largest binomial probability at either index is $\binom{2j}j/4^j\le1/\sqrt{3j+1}$ by induction, and the probabilities sum to one. For $D\ge7$ bound the series by its value at $D=7$. For $D=3,4,5,6,7$ evaluation at $z_D$ gives respective strict upper bounds
$$
             1.042,\quad 1.0453,\quad 1.043,\quad 1.041,\quad 1.031 .
$$
Here the first 100 terms can be summed as rationals. Beyond them use $z^{101}/(1-z)$ for $z<1$ and $2\int_{50}^\infty (3x+1)^{-3}\,dx$ for $D=7$. The script waiting_check.py gives exact checks. Each upper bound must lie below $\sqrt g$ for (3). Since $k/2\le k-1$, (5) proves the second condition in (1) whenever $w\le z_D/2^D$.

## 3. Simultaneous control from three batches upwards

For $k\ge3$ we can use a different bound on (4). Vandermonde's identity bounds $\prod\binom{a_i+b_i}{a_i}\le\binom{2l}l$. There are $\binom kl^2$ choices of the two lists. Write $s=6^{-1/3}$ and
$$
           q_{kl}=\left(\frac{k!}{(k+l)!}\binom{2l}l\right)^{1/l}
                \le \min\{4/(k+1),s\}.
$$
The first inequality follows by bounding the central binomial coefficient by $4^l$. For the second, $l=1,2$ give at most $1/2,\sqrt{3/10}$ using $k\ge3$. For $l\ge3$, substitute $k=l$ for the largest value at fixed $l$, obtaining $(l!)^{-1/l}\le s$. Therefore
$$
       \mathbb E Z^2/\mathbb E Z
        \le\sum_{l\ge0}(16 n s^{D-2})^l/(l!)^2
        \le\exp(16n s^{D-2}).
$$
For $n\le N_D$ the exponent is less than $0.009$ because $s\sqrt3<1$ and $D\ge3$. This is less than $\log g$.

## 4. Short deadlines and rare high-degree sites

At $k=2$ a direct second moment loses control when there are many comparisons. Instead compare the logarithms of the avoidance probabilities. Let $p_K=2\gamma_2(K)$ and $p_L=2\gamma_2(L)$. For a fixed site $x$ let $d(x)$ be its fraction of comparable partners, equal to the sum of the fractions below and above. We have $n p_L\le1/1024$ for $n\le N_D$ by $p_L\le2^{1-D}$.

Independently keep each comparable pair of $K$ with probability $q=g p_L/p_K\le1$. Further discard a pair when either of its endpoint fractions exceeds $\theta=1/(64nq)$. Write $G_{ij}$ for the event that pair $i,j$ survives both operations. These auxiliary choices enter only the proof. For any $t>0$, the fraction of the initially kept mass lost by truncation is at most
$$
 \frac{2\mathbb E[d^{1+t}]}{p_K\theta^t}
 \le 2(2/\theta)^t\frac{\gamma_{2+t}(K)}{\gamma_2(K)}
 \le 2(140n)^t\frac{\gamma_{2+t}(L)}{\gamma_2(L)} .           \tag{6}
$$
Reflection exchanges upper and lower volumes, giving the middle inequality by convexity. The last uses $128g=140$ and the concavity in $u$ of $\log(\gamma_{1+u}(K)/\gamma_{1+u}(L))$, which vanishes at zero by (10) of waiting.md with the nonnegative kernel difference.

For $y\ge0$ the Lorentz gamma formula (9) of waiting.md gives
$$
   \gamma_{2+y}(L)
    =\frac{\Gamma(D)\Gamma((1+y)D/2+1)}
           {(2+y)\Gamma((3+y)D/2)}.
$$
The logarithmic derivative is at most
$$
 \frac D2\log\frac{1+y+2/D}{3+y}
 \ \le\ -\frac D2\log3 +1+\frac D3 y .
$$
For the first bound use $\psi'(x)=\sum_{j\ge0}(x+j)^{-2}\ge1/x$ between the two gamma arguments and drop the negative derivative of $\log(2+y)^{-1}$. For the second, adding $2/D$ in the numerator costs at most one and the derivative of $\log((1+y)/(3+y))$ is at most $2/3$. Integrate to $t=\sqrt{6\log(64)/D}$. In (6), for $n\le N_D$ the upper bound is at most $2\exp(-\log64)=1/32$. Consequently
$$
    (31/32)g p_L\le\Pr(G_{ij})\le g p_L .
$$
For a fixed edge event $G_i$ (now using one index per pair), denote by $j\sim i$ a distinct event incident to it. Conditional on its endpoints and retention coin, each adjacent edge survives with probability at most $q\theta$ on $G_i$. Hence
$$
              \sum_{j\sim i}\Pr(G_i G_j)\le\Pr(G_i)/32.       \tag{7}
$$

Here is the conditional probability argument in detail. Consider either these survival events or the unmodified Lorentz comparable-pair events. In either family write $E_i$ for an event and $B_S$ for avoidance of a set of other events. Then
$$
          \Pr(E_i\mid B_S)\le 1.01\Pr(E_i).
$$
Induct on $|S|$. Separate $S$ into $S_0$ disjoint from the endpoints of $i$ and $S_1$ incident to them. If $S_1$ is empty use independence. Otherwise condition first on $B_{S_0}$, and divide by a probability at least $1-2n(1.01)g p_L$ by the union bound and induction. Its inverse is less than $1.01$. All avoidance events have positive probability, also seen by successively inserting disjoint small neighborhoods of incomparable sites in a common level section.

For the surviving events we also have
$$
 \Pr(G_i\mid B_S)
 \ge \Pr(G_i)-1.01\sum_{j\in S_1}\Pr(G_i G_j).
$$
Indeed after conditioning on $B_{S_0}$, subtract the probability of intersections with incident events and drop the final denominator, which is at most one. For each such intersection, avoid first all edges in $S_0$ disjoint from its three vertices, independently of the intersection. The remaining edges in $S_0$ touch only the third vertex among those three. Their conditional union probability is at most $n(1.01)g p_L$, proving the factor $1.01$ for that intersection.

By (7) the last lower bound is at least $(1-1.01/32)(31/32)g p_L>1.01p_L$. Thus conditional on every prefix of avoided edges, each next surviving comparison has strictly larger probability than its Lorentz counterpart. Multiply the conditional avoidance probabilities in any fixed order. Avoiding every original comparison on $K$ implies avoiding the survivors, so the probability of height one on $K$ is strictly smaller than on $L$. This completes (1).

## 5. All upper deadlines from the Lorentz first-moment scale

There is a stronger comparison for large $D$, using the slab construction of waiting.md and exact thinning from larger samples. Set $b_K=\mathrm e\,a(K)^{1/D}$, with the cap factor $a(K)$ defined there. It can depend on the chosen interval for nonhomogeneous cones. Here $h$ denotes a height threshold.

**Theorem 2.** For every sufficiently large $D$, every $n\ge h\ge D^8$ and every proper cone with any full order interval, write
$$
 Q_K=(n)_h\left(\frac{b_K}{h}\right)^{Dh}.
$$
There is an absolute constant $C$ such that
$$
 e^{-C h/(D\log^2 D)}\min(1,Q_K)
 \ \le\ \mathcal P_K(n,h)\ \le\ \min(1,Q_K).                 \tag{8}
$$
In particular if $K$ is homogeneous and inequivalent to $L_D$ and
$$
                         h\ge b_L n^{1/D},
$$
then $\mathcal P_K(n,h)/\mathcal P_L(n,h)\ge \exp(c h/(D\log^2 D))$ for some absolute $c>0$. If $h\ge e^{\delta/D} b_L n^{1/D}$ for any fixed $\delta>0$, this ratio is at least $\exp(c_\delta h)$ for some $c_\delta>0$ and sufficiently large $D$ depending on $\delta$. Since $b_L$ tends to two, the comparison here starts much closer to the natural Lorentz height than the factor four in (1). This proof uses a growing dimension and has no assertion that a specific small dimension is sufficiently large.

**Constructing a likely chain with a controlled sample size.** Normalize interval volume to one at endpoint $v$. The cap counting proof of (4) in waiting.md bounds the mean number of $h$-chains by $Q_K$ since the actual intensity on ordered distinct labels is $(n)_h$. For the lower bound set
$$
                r_D=1/(D^2\log^2 D),\qquad N_0=(h/b_K)^D.
$$
The centroid bound (3) of waiting.md places the minimizing cap inside the closed interval up to $Dv$. Therefore $C_{\rm cap}\le D^D$, $a(K)\le D!$, and $N_0\ge(h/(\mathrm e D))^D$.

Use the slabs from Sections 4–6 of waiting.md, at intensity $\lambda=\lambda_0 e^\tau$ with $\lambda_0=b_K^{-D}$, $\tau=O(D r_D)$, $k\asymp D\log^3 D$ and width $T=k+1/D$. Take
$$
              s=\left\lceil(1+4r_D)h/k\right\rceil
$$
independent successive blocks. The expected fraction of failures is $O(D^{-20})$. By Markov's inequality, with probability $1-o(1)$ at most a fraction $r_D$ fail, so the concatenated chain has at least $h$ sites.

To control direction, the displacement $Y$ of a single block satisfies $0\preceq Y/T\preceq Dv$ and $\mathbb E(Y/T)\preceq(1+O(D^{-9}))v$. Use the norm $\|z\|_v=\sup_{f\ge0,\ f(v)=1}|f(z)|$ with positive linear functionals on the cone. The normalized positive functionals have a $1/2$-net in the dual norm of size at most $5^D$ consisting of such functionals, by disjoint-ball packing in the dual unit ball. This net estimates the norm to a factor two. For each net functional, $f(Y/T)$ lies in $[0,D]$ and has variance at most $2D$ by its mean bound. Bernstein's inequality and a union bound show that the norm of the deviation of the sample mean from its expectation exceeds $2r_D$ with probability at most
$$
             2\cdot 5^D\exp(-s r_D^2/(6D))=o(1),
$$
since $s\ge c' D^7/\log^3 D$. Hence with probability $1-o(1)$ the endpoint lies strictly below $L'v$ where $L'=sT(1+4r_D)$. These probability bounds are uniform over the cones and the stated sample range. Although the slab exploration can inspect points outside this interval, on the stated event the selected chain itself lies inside, which suffices for a lower bound on existence.

The Poisson mean in the interval is $\nu=\lambda (L')^D=N_0\exp(O(D r_D))$, since $L'/h=1+O(r_D)$ including rounding and $T/k-1$. With $M=\lceil (1+r_D)\nu\rceil$, the count exceeds $M$ with probability $o(1)$ by Chebyshev's inequality. Scaling back to the unit interval and using monotonicity thus yields $\mathcal P_K(M,h)\ge1/2$ uniformly for large $D$, with
$$
           h\le M\le N_0\exp(C_1 D r_D).
$$

**Thinning keeps the full falling factorial.** For $n\ge M$ the probability is already at least $1/2$. Otherwise draw $M$ sites and choose a uniform $n$-subset independently. On the event of an $h$-chain choose a particular one before thinning. All its sites survive with probability $(n)_h/(M)_h$. Therefore
$$
            \mathcal P_K(n,h)\ge \frac{(n)_h}{2(M)_h}
                 \ge \tfrac12 Q_K e^{-C_1 hD r_D}.
$$
This proves (8), absorbing the constant into the exponent. For the homogeneous comparison, if $n<M$ for the competitor $K$, the Lorentz upper bound $Q_L$ and the cap gap $a(K)/a(L)\ge9/8$ give ratio at least $\tfrac12(9/8)^h e^{-C_1 h D r_D}$.

For $n\ge M$, use $\mathcal P_K\ge1/2$. Under the stronger margin condition $Q_L\le e^{-\delta h}$. For the remaining boundary region, use the distinct-endpoint bound of waiting.md, Section 2, on the Lorentz cone at intensity $b_L^{-D}$ up to endpoint $b_L n^{1/D}v$ (Poisson mean $n$). Take $m=\lceil D\log^2 D\rceil$, $j=\lfloor h/m\rfloor$. Since $b_L n^{1/D}\le h$ the probability of an $h$-chain is at most
$$
  e^{D(h-jm)}(1-\eta)^j
   \le \exp\{-c_2 h/(D\log^2 D)\}
$$
with absolute $\eta,c_2>0$ for sufficiently large $D$. Indeed $Dm=o(h/m)$ in this range. The probability for exactly $n$ sites is at most a constant times the Poisson bound by monotonicity, since a Poisson count with mean $n$ exceeds or equals $n$ with probability tending to $1/2$. This completes both comparisons.

## Context

For the orthant, thresholds for a fixed chain size in high dimension have a long history, including B. Bollobás and G. Brightwell, [Random high-dimensional orders](https://www.cambridge.org/core/journals/advances-in-applied-probability/article/abs/random-high-dimensional-orders/DD0F2E931DEE90622F444BC565C0CFAD). The comparisons here are between different homogeneous cones. The proofs are candidates for independent review.
