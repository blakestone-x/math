# Adaptive coordinate restrictions at every split prime power

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Earlier axis argument](axis-switches.md) · [Checks](check_adaptive_axes.py) · [Output](adaptive-axes-results.txt)

## 1. Result

Let $1\le Q\le m^{1-\epsilon}$ and let $S$ be a nonempty set of Gaussian integer residues modulo $Q$. In the Gaussian square $[0,m)^2$ take any fraction at least $\delta$ of the sites reducing into $S$, giving a set $P$ with $n\ge2$ points. Fix $0<\epsilon<1$, $0<\delta\le1$ and $C\ge1$. Reveal a uniform label of $S$ by first giving its joint nonsplit part, including 2, then the split powers in **any one fixed order**.

At each $p^k\Vert Q$, $p\equiv1\bmod4$, use the two split coordinates modulo $p^k$, with one common choice of origin at this prime. For every feasible history specify a subset $J\subseteq\{1,2\}$ of active coordinates of the next symbol. Write $\gamma=1/100$. Assume the following properties of its conditional law.

* Coordinates outside $J$ vanish relative to the origin.
* Each coordinate in $J$ has maximum marginal atom at most $C p^{\gamma-k}$.
* If both coordinates are active, use the following average condition on the first coordinate modulo $p$. The choice of first side is fixed per prime. Write $f$ for this digit's conditional law, $U_p$ for the uniform law on $\mathbb F_p$ and
$$
           b_p(x)=\frac{\|f-U_p\|_1}{p}+\|f-U_p\|_2^2
$$
on the history of $x$, with unnormalized counting norms. Set $b_p(x)=0$ when fewer than two coordinates are active. Require
$$
                 \sum_{p\mid Q,\ p\ {\rm split}}\mathbb E_{x\in S} b_p(x)
                           \le C .
$$
For instance, first digits with every atom $(1+O(p^{-\gamma}))/p$ when both coordinates are active suffice. The average condition also permits a first projection uniform on half of the residues at all split divisors in one dyadic band, with uniform first digits elsewhere.

There are no other conditions on the joint laws, the choices of $J$ or the nonsplit part. In particular all decisions may use the previously revealed split symbols. Write $D_x(P)$ for the number of positive distances to $P$. We propose
$$
                 \boxed{\displaystyle
                  \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,C}
                               \frac{n^2}{\sqrt{\log(2n)}} .}                \tag{1}
$$

For switches among a point and the two lines through it this **removes the adaptive condition** (2) of [Axis switches](axis-switches.md) (AS). It also allows simultaneous use of the full plane, permutation graphs and arbitrary couplings with uniform marginals. All these statements include arbitrarily high prime powers. Section 7 gives a family where AS (2) fails with probability bounded below, even at exponent two.

In AS the list of possible point-to-line changes was taken over *all* paths above a pair of initial residues. Here we compare the two actual paths to a third, fixed path. This splits the denominator primes into two lists, each visible from one input alone. When the lists have comparable weight, the primes where the rotation is close to one matter. The same reference path splits those congruences between the two inputs. A spacing bound then saves enough in at least one of the two counts. To choose the reference path in the presence of the sieve tests we use a weighted cycle of length six.

We use the [one-band sieve](../pinned-604-additive-sets/sieve.md), the two-rotation estimate of [Congruence restrictions §6](../pin-scales/crt-pins.md) (CP), and the grouping and free-digit rules of AS, which come from [Larger sieve §2](../low-patterns.md). The spacing calculation is related to [Widths §2](widths.md). The proof uses no general plane distance preprint.

## 2. Tests and a common reference

Put $M=\lceil m/Q\rceil$, $X=M^\theta$ for sufficiently small fixed $\theta$, and take $H$ sufficiently large and fixed. Work at large $m$. For a split prime write $k=v_p(Q)$, possibly zero, and use $\mathcal P$ for the split divisors of $Q$ in $(H,X]$. Write $\mu$ for uniform probability on $S$. Use $x,y,z$ also for the labels of sites and write $J_x$ at a prime for the active subset on the history of $x$.

For each split $H<p\le X$ make the following test on the two orders of $y-x$.

* At $p\in\mathcal P$ with $J_x=J_y=\{1,2\}$ require the first order to be zero.
* In every other case, if either order is at least $k$, require it to be exactly $k$, choosing the first if both qualify. If neither qualifies give constant weight $1-1/p$.

At a test of the first kind write $f,g$ for the two conditional first-digit laws and let $a,b$ be the actual first digits of $x,y$. Put
$$
        c_g(a)=\min\left(1,\frac{1-1/p}{1-g(a)}\right)
$$
with value one for $g(a)=1$. Give a passed test of this kind weight $c_g(a)c_f(b)$. The other passed requirements have weight one. Give any failed requirement weight zero. Let $W(x,y)$ be the product and put
$$
 \Omega=\prod_{H<p\le X,\ p\ {\rm split}}(1-1/p)
     \asymp_{\epsilon,\theta,H}(\log(2n))^{-1/2}.
$$
On **labels** use the symmetric kernel $K=\prod_{p\in\mathcal P}K_p$. In the first case $K_p$ is its full weight divided by $1-1/p$. Otherwise it is one. For fixed labels the genuine tests of the second case are affine exclusions of density $1/p$ on the free differences after division by $p^k$. Thus as in AS §2, the full-box upper bound on arm weight is $O(\Omega M^4 K(x,y))$. The lower bound is $\gg_\delta\Omega M^4 K(x,y)$ on pairs of dense classes, those containing at least $\delta M^2/4$ points of $P$. The one-band sieve applies in both estimates. The set $T$ of dense classes has $\mu(T)\ge\delta/2$ for large $m$, and $n\asymp_\delta |S|M^2$.

### Kernel estimates

All kernel products denoted by powers use the measure $\mu$. We need
$$
 \int_{T\times T} K\,d\mu^2\gg_{\delta,C}1,\qquad
 \sup_x\|K^j(x,\cdot)\|_{L^4(\mu)}\ll_C1\quad(j=2,3).                       \tag{2}
$$

For fixed $x$ and any feasible past of $y$ the conditional mean of $K_p$ in the next symbol of $y$ is at most one, since $c_g(a)(1-g(a))\le1-1/p$. This also holds in reverse. In particular all rows of any initial product and of the remaining product conditional on the two pasts have integral at most one, by successive conditioning.

Write $\bar K_p$ for the local mean given just the two pasts under independent labels. Then
$$
                  1-O(b_p(x)+b_p(y))\le\bar K_p\le1 .
$$
In fact before the two factors $c$ the mean differs from one by at most $2|\sum_t f(t)(g(t)-1/p)|$. Also $1-c_g(a)\le 2|g(a)-1/p|$. Now
$$
 \sum_t f(t)|g(t)-1/p|
 \le p^{-1}\|g-U_p\|_1+\|f-U_p\|_2\|g-U_p\|_2
 \le b_p(x)+b_p(y),
$$
and similarly with the laws reversed. In particular $\bar K_p\ge1/2$ for large $H$, since each first-digit atom on a tested pair is at most $Cp^{-1+\gamma}$.

Normalize by $\widehat K_p=K_p/\bar K_p$ and put $\widehat K=\prod_{p\in\mathcal P}\widehat K_p$. This normalization will be used only for the lower bound. On every pair of pasts the kernel $\widehat K_p-1$ has mean zero and all absolute row and column sums are $O_C(p^{-1+\gamma})$ under the conditional laws. Indeed the forbidden digit has mass at most $Cp^{-1+\gamma}$ in either direction and the relative change on the remaining entries is $O_C(p^{-1+\gamma})$. The same bound holds for its operator norm by Cauchy–Schwarz.

As in [Equal branching §3](global-mask.md), $\widehat K$ therefore differs from averaging by $O_C(H^{-1/2+\gamma})$ in operator norm. For clarity take $B_*$ the largest operator norm of an initial product, including the empty one. Against two unit $L^2$ functions telescope a product minus one, keeping the earlier factors at each term $\widehat K_p-1$. Replace each function by its conditional mean through this level. The product of the two old conditional means contributes zero. The rest splits into two terms with one martingale difference each, the other factor being an old or current conditional mean. By the local operator norm, nonnegativity of the earlier factors, and $B_*$ applied to the conditional $L^2$ norms, their total absolute size is bounded by
$$
          O_C(B_*p^{-1+\gamma})
                (\|\Delta_p F_1\|_2+\|\Delta_p F_2\|_2)
$$
for the two functions $F_1,F_2$. Cauchy–Schwarz and orthogonality give $B_*\le1+O_C(B_*H^{-1/2+\gamma})$, proving the assertion.

The subset of $T$ with $\sum_p b_p(x)\le4C/\delta$ has mass at least $\delta/4$ by Markov. On pairs from this subset $K\ge\exp(-O(C/\delta))\widehat K$ by the bounds on $\bar K_p$. Taking $H$ sufficiently large now gives the first estimate in (2).

To bound $K^2(x,w)$ integrate over the intermediate label $y$. At a given level the conditional mean of $K_p(x,y)K_p(y,w)$ is at most one unless $x,w$ both have two active coordinates and their first residues modulo $p$ agree. Indeed when both tests occur and their forbidden digits $a,a'$ differ, the numerator $1-g(a)-g(a')$ is at most $(1-g(a))(1-g(a'))$. The two corresponding factors $c_g$ thus suffice. If the digits coincide use the row bound on one factor and $(1-1/p)^{-1}$ on the other. Consequently
$$
                    K^2(x,w)\le\prod_{p\in\mathcal P}(1+2I_p(x,w)/p),
$$
where $I_p$ indicates the stated coincidence. At fixed $x$ its conditional probability in $w$ is $O_C(p^{-1+\gamma})$. Integrating the fourth power of the product gives a bound $\prod_p(1+O_C(p^{-2+\gamma}))\ll_C1$. Averaging rows of $K^2$ against a row of $K$ gives the $j=3$ case by the triangle inequality.

### Six labels

For $d_p=k\log p$ define the weighted Hamming distance
$$
                   R(x,y)=\sum_{p\in\mathcal P:J_x\ne J_y}d_p.
$$
It satisfies the triangle inequality, even when it vanishes on distinct labels. Write
$$
 L(x)=\sum_{p\in\mathcal P}d_p
     \left(1_{J_x\ne\varnothing}+\tfrac1{100}1_{J_x=\{1,2\}}\right).
$$
There is a fixed label $w$ such that dense ordered pairs of total $K\,d\mu^2$ mass $\gg_{\delta,C}1$ satisfy
$$
       L(x)\ge L(y),\qquad R(x,w),R(y,w)\le3R(x,y).                         \tag{3}
$$

Indeed integrate the product of the six edge kernels over a cycle of six independent labels in $T$, with unnormalized restrictions of $\mu$. This is the trace of the sixth power of the symmetric operator $1_T K1_T$, at least $(\int_{T\times T}K\,d\mu^2/\mu(T))^6$ by the Rayleigh quotient and the spectral theorem. Some edge maximizes $R$ on every cycle. By symmetry, cycles with the first edge maximal and oriented by $L(x)\ge L(y)$ have at least a twelfth of this mass, allowing ties. Take the vertex $w$ at distances two and three from the endpoints along the remaining path. It satisfies (3) by the triangle inequality.

Drop all other restrictions, including membership of the four other vertices in $T$. Integrating out the three intermediate labels gives
$$
                     K(x,y)K^2(x,w)K^3(w,y).
$$
By (2) the product of the last two factors has bounded $L^2(d\mu(w))$ norm uniformly in $x,y$, by Cauchy–Schwarz. Since $\int K\,d\mu^2\le1$, it also has bounded $L^2$ norm under $K(x,y)d\mu(x)d\mu(y)d\mu(w)$. Cauchy–Schwarz against the indicator of the two dense labels and the restrictions in (3) shows that this event has mass $\gg_{\delta,C}1$ under that measure. Average in $w$ to conclude.

## 3. The retained arms

For an oriented pair put
$$
 \begin{aligned}
 D(x,y)&=\sum_{p\in\mathcal P:J_x\setminus J_y\ne\varnothing}d_p,\\
 A(x,y)&=\sum_{p\in\mathcal P:J_x=\varnothing,\ J_y\ne\varnothing}d_p .
 \end{aligned}
$$
The orientation in (3) implies
$$
          A(x,y)\le1.01D(x,y),\qquad R(x,y)\le102 D(x,y).                  \tag{4}
$$
Indeed a strict increase of the active set costs at least $0.01d_p$ in $L$, and at least $d_p$ for an increase from the empty set. All decreases together can supply at most $1.01D(x,y)$. Equal-sized changes are already counted in $D(x,y)$.

At a mismatch $J_x\ne J_y$ in $\mathcal P$ take
$$
           e_p(x,y)=\max_{i\in J_x}\min(k,v_p(y_i-x_i)),
$$
using zero for an empty maximum or outside the mismatches. The orders are taken in split coordinates. Keep only arms satisfying (3) and
$$
           E(x,y)=\sum_{p\in\mathcal P}e_p(x,y)\log p
                           \le 10^{-5}R(x,y)+B\le D(x,y)/500+B             \tag{5}
$$
for large fixed $B$. The lost $K\,d\mu^2$ mass is $O(e^{-B/2})$. At a mismatch the conditional tail at integer $1\le j\le k$ is at most $2C p^{\gamma-j}$ by the active atom bounds and independent inputs. There $K_p=1$, and
$$
       \mathbb E[p^{e_p/2}\mid\text{pasts}]
                  \le 1+\frac{2C p^\gamma}{\sqrt p-1}
                  \le p^{10^{-5}k/2}
$$
for sufficiently large $H$. At a match use the usual conditional mean of $K_p$. Thus the integral of $\exp((E-10^{-5}R(x,y))/2)$ against $K\,d\mu^2$ is bounded, proving the claim.

The dense class lower bound now gives $\gg\Omega n^2$ total arm weight after removing the diagonal. As in AS §2, at each split $p\le H$ keep orders on both sides in $[0,J_0)\cup[k,k+J_0)$ for sufficiently large fixed $J_0$. On either side an order in $[J_0,k)$ requires at least one active coordinate. It costs $O(Cp^{\gamma-J_0})$ in $K\,d\mu^2$ mass, by the same conditional atom bound at this untested prime with bounded integrals of the earlier and remaining products. For orders at least $k+J_0$ use the auxiliary free sieve per class pair at cost $O(p^{-J_0}\Omega M^4 K(x,y))$. This also covers $k=0$. These exclusions lose arbitrarily little of the reserve.

Group by pin, length and both orders through $H$ and above $X$ at split primes. There are boundedly many groups per pin and length, since above $X$ the sum of orders is at most $\log(2m^2)/\log X=O_{\epsilon,\theta}(1)$ and the squared length fixes the two-side sum at each prime.

### Changes of order

Write $z=x+u(y-x)$ for a comparison of distinct retained arms in a group, with $u=\alpha/\beta$ in reduced Gaussian terms, $|u|=1$ and $q=N\beta$. Every $p^r\Vert q$ corresponds to a change of orders by $r$ in opposite directions on the two sides. Only $\mathcal P$ can contribute, since outside $Q$ the tested first order is zero. On a positive-weight arm using the second test in §2 the first order is at most $k$. Indeed if both orders are at least $k$ the first is exactly $k$, and otherwise both are at most $k$. On an arm using the first test the first order is zero. Thus $r\le k$.

Split the denominator $q=q_0 q_1$ by whether $J_x$ is empty or nonempty, respectively. At a prime of $q_0$, neither endpoint has empty active set. Otherwise one displacement has both orders at least $k$, and the common sum forces both displacements into that case, with first order $k$ on both. Thus
$$
                        \log q_0\le\min(A(x,y),A(x,z)).
$$

At a prime of $q_1$ we have $r\le e_p(x,y)+e_p(x,z)$. To see this, if $J_x$ has size two then at least one endpoint differs in designation from $x$, since two first tests would prevent the change. That arm has order at least $r$ on one of the two active sides. If $J_x$ has size one, both arms use the second test. The arm with the higher order on the active side has order at least $r$ there. Its endpoint must differ in designation from $x$. Otherwise the inactive order on this arm is at least $k$, and on the other arm it is even higher, impossible since sums at least $2k$ prevent changes and in the smaller sums both orders are at most $k$.

Use $z$ for the endpoint maximizing $D$ by inverting the comparison if necessary (at most a factor two in counting), and put $D=D(x,z)\ge D(x,y)$. We have proved
$$
     \log q_0\le1.01D,\qquad
     \log q_1\le D/250+2B,\qquad
     \log q\le1.02D+2B.                                                   \tag{6}
$$

## 4. Two estimates, fixing different inputs

The denominator divides $y-x$ in $\mathbb Z[i]$, so its norm is at most $2m^2$ and is supported on primes of $Q$ by the grouping. Hence there are $m^{o(1)}$ candidate rotations by CP §6. There, any two distinct nonreal rotations, one of denominator norm above $M^{1/2}$, have at most $n^2 m^{-\xi}$ common base pairs for some fixed $\xi>0$, using $n\gg_\delta m^{2\epsilon}$. As in AS §4, remove in groups of size at least four the arms admitting such a large denominator. Each has a second nonreal comparison available since at most two rotations are real. This loses $o(\Omega n^2)$ weight. Leave smaller groups alone.

Use weight $W(x,y)W(x,z)$ for the remaining comparisons in originally large groups. For a fixed $u\ne1$, $q\le M^{1/2}$, apply the full-box upper sieve as in [Equal branching §4](global-mask.md), in units of $\Omega n^2$. This gives a constant times the probability integral on two independent uniform labels $x,y$, with uniform lifts modulo $Qq$. Require $z$ integral and in the mask and retain the necessary label events of §3, including the divisibility conclusions for each changed prime. Indeed these labels of $z$ are determined on the lifts, one power at a time, and the remaining free boxes have side comparable to $m/(Qq)\gg M^{1/2}$. Take $\theta$ sufficiently small for this upper sieve. At unchanged primes use the first arm only. Free and constant tests recover their exact sieve factors and the remaining normalized integrand includes $K_p$ there. At changed primes drop tests at normalization cost $\prod_{p\mid q}(1-1/p)^{-1}$.

At each prime counted in $D$ choose a side $i\in J_x\setminus J_z$ by the same deterministic rule, say the first available. The necessary condition is
$$
                  (1-u_i)x_i+u_i y_i\in p^k\mathbb Z_p                      \tag{7}
$$
in coordinates relative to the common origin. At an unchanged prime let $\ell_p$ be the order of $1-u$ on either side. These two orders coincide since the multipliers are reciprocal units. Put
$$
  T_*=\sum_{\substack{p\ {\rm in}\ D\\p\nmid q}}\min(k,\ell_p)\log p,
    \qquad
  S_*=\sum_{\substack{p\ {\rm in}\ D\\p\nmid q,\ i\notin J_y}}
                                         \min(k,\ell_p)\log p .
$$
Since $p^{2\ell_p}\mid N(\beta-\alpha)$ and $0<N(\beta-\alpha)\le4q$,
$$
                   S_*\le T_*\le0.51D+B+\log 2.                          \tag{8}
$$

At any tested level a row or column average of $K_p$ is at most one. On a level where we impose (7) we can instead pay $(1-1/p)^{-1}$ pointwise. Choose $H$ large enough that
$$
        \frac{C p^\gamma}{1-1/p}\le p^{0.02},\qquad
                     (1-1/p)^{-1}\le p^{0.01}.
$$
We give bounds on the probability integral for each fixed value of one input, including its lift digits. All designations are known from the three pasts before the current two symbols are exposed.

**Fix $y$ and vary $x$.** At an unchanged level counted in $D$, (7) prescribes $x_i$ through $(k-\ell_p)_+$ digits. At a changed level $1-u_i$ is a unit or expanding, so all $k$ digits are prescribed if feasible. The conditional atom bound for $x_i$ gives a total product bound
$$
                 O_C(1)\exp(-D+T_*+0.02D+0.01\log q).
$$
The final term pays for dropping changed tests. All other levels cost a bounded product by the row estimates.

**Fix $x$ and vary $y$.** At levels counted in $D$ where $i\in J_y$, (7) prescribes $y_i$ through at least $k-r$ digits with $r=v_p(q)$, using $r=0$ at unchanged primes. The loss $r\log p$ here totals at most $\log q_1$ since $x$ has an active side. If $i\notin J_y$, then $y_i$ is zero modulo $p^k$. At unchanged levels (7) implies $e_p(x,y)\ge k-\min(k,\ell_p)$. At changes it implies $e_p(x,y)=k$, dividing (7) by $u_i$ if $u_i$ expands. In both cases $J_y\ne J_x$. Thus levels with $i\notin J_y$ cost at most $S_*+E(x,y)$ in missing logarithmic savings. The product bound is
$$
        O_C(1)\exp(-D+S_*+E(x,y)+\log q_1+0.02D+0.01\log q).
$$

These product bounds are valid on restricted paths. More explicitly, integrate the unfixed input in the given order. At each step divide the weighted conditional law on that input, with feasibility and (7) when required, by its mass to obtain a probability kernel. At zero mass take any continuation and assign contribution zero. Then the product of the masses remains inside the expectation under those kernels. All further restrictions may be imposed at the end, where each product satisfies the indicated bound. The unfixed input at the nonsplit level costs at most one. These estimates are uniform in the lift digits of the fixed label. We may average over those digits separately for each rotation, leaving the same marginal $\mu$ on the fixed label in every estimate. By (5)–(6), for fixed $x$ and fixed $y$ respectively the resulting bounds on the retained paths simplify to
$$
                     O_{B,C}(1)e^{-0.95D+S_*},
                 \qquad O_{B,C}(1)e^{-0.95D+T_*}.                         \tag{9}
$$

## 5. Counting the possible rotations

Use the reference $w$ chosen in (3). At every prime of $q_0$ the designations $J_x,J_y$ differ. They also differ at every positive term of $S_*$, since the chosen coordinate is absent at $y$. Assign each of these primes to $x$ if $J_x\ne J_w$, and to $y$ otherwise. Write
$$
                a+b=\log q_0,\qquad s+t=S_* ,
$$
using $a,s$ for the portions assigned to $x$, and $b,t$ for those assigned to $y$. In particular both assigned lists for $x$ lie in the known list $J_x\ne J_w$ once $x$ is fixed. The analogous fact holds for $y$. Each known list has weight at most $3R(x,y)\le306D$ by (3)–(4).

Place $D,a,b,s,t$ in unit intervals with nonnegative integer lower endpoints. Denote the lower endpoint for $D$ by $N$, and for ease of notation keep the letters $a,b,s,t$ for the other lower endpoints. Rounding in the following log bounds costs $O(1)$. Each $N$ gives only $O((1+N)^4)$ choices of the other intervals by (6) and (8).

For fixed $x$ the number of different rotations that can contribute in these intervals is
$$
                  \ll_B \exp(0.02N+(b-s)_+).                             \tag{10}
$$
If the known list has weight exceeding $306(N+1)$ the count is zero. Otherwise specify which of its primes occur in the two assignments to $x$, with the signed exponent for a denominator prime or the exponent $\min(k,\ell_p)$ for a congruence prime. This costs at most
$$
              \prod_{p\ {\rm on\ list}}(1+3k)
                  \le\exp\left(\frac{306\log4}{\log H}(N+1)\right)
                  \le\exp(0.01(N+1))
$$
for sufficiently large fixed $H$, since $1+3k\le4^k$.

For one specification let $f$ be the product of the indicated congruence powers, so $f\ge e^s$. The rotations are all one modulo $f$ on both sides. Peel off the specified signed denominator factors, using products of the corresponding Gaussian prime divided by its conjugate or the reciprocal. The remaining denominator norm is at most
$$
                          \exp(b+N/250+O_B(1))
$$
by (6). For two distinct candidates $u,u'$ the common peeled factors cancel, so the denominator norm $q(u/u')$ is at most the square of this bound. At each prime of $f$ the quotient has multiplier one through the indicated digits on both sides. Therefore
$$
                    f^2\le q(u/u')\,|u-u'|^2 .
$$
Spacing on the unit circle gives $O_B(1+\exp(b+N/250-s))$ candidates. This proves (10). Fixing $y$ instead gives the count
$$
                  \ll_B \exp(0.02N+(a-t)_+).                             \tag{11}
$$
No knowledge of the other label or the output is needed to enumerate a superset in either bound.

## 6. Summation

For one choice of intervals, integrate the fixed input last in (9) and sum first using (10) or (11). These are two upper bounds for exactly the same comparisons. Up to constants, their smaller value is at most
$$
  \exp\left(-0.90N+
         \min\{s+t+(b-s)_+,\ 0.51N+(a-t)_+\}\right)                       \tag{12}
$$
by (8). The minimum is at most $0.85N+O_B(1)$. Indeed $a+b\le1.01N+O(1)$ and $s+t\le0.51N+O_B(1)$. If $\min(a,b)\le N/3$, use the bound containing that smaller part. Otherwise $\max(a,b)\le0.68N+O(1)$. Use
$$
             (b-s)_++(a-t)_+=\max(0,b-s,a-t,a+b-s-t)
$$
to see that the sum of the two entries in the minimum is at most
$$
                0.51N+\max(0.51N+0.68N,1.01N)+O_B(1)
                       =1.70N+O_B(1).
$$
Thus (12) is summable even after the polynomial cost of the intervals. This step uses both the congruence spacing and the separate counts with the two different fixed inputs.

Restoring the normalization bounds the total weighted off-diagonal comparisons in originally large groups by $O(\Omega n^2)$. The diagonal and originally small groups cost at most three times the total arm weight, which is $O(\Omega n^2)$ by the class-pair estimates and the row integral. The reserve $\gg\Omega n^2$ and Cauchy–Schwarz now give $\gg\Omega n^2$ occupied groups. There are boundedly many per pin and length, proving (1).

## 7. Sparse adaptive changes outside the earlier condition

Take the split primes in $[R,2R)$ for $R$ tending to infinity. Choose $d$ maximal with $d(d+1)$ no larger than their number, so $d\asymp \sqrt{R/\log R}$. Use $d(d+1)$ of them, all squared in $Q$, with no nonsplit part and $m=Q^2$. In descending order form $d$ groups of $d+1$ primes. The first prime $p$ of each group uses a horizontal line and its symbol selects one of the other $d$ primes and one of two directions. Split $2d\lfloor p^2/(2d)\rfloor$ horizontal symbols equally between these $2d$ possibilities. Use a full line of the selected direction at that one prime, with just the origin elsewhere in the group. All combinations are allowed. The assignment of the equally sized parts may be permuted according to all earlier groups.

The number of completions of each group is independent of earlier groups. At the first prime the maximum atom is at most $8/p^2$ for large $R$, since the completion counts per symbol are proportional to squares of primes within a factor two. Thus (1) applies. Only the line or point cases are needed here.

For the full interval in AS (2), the unique selector pair has $G\gg d^2 R^{-1/16}$. Indeed each of the $d^2$ selectable primes can be a point on one path and a line on another. But the weight of all line steps on either path is $O(d\log R)=o(G)$. The earlier condition fails for every fixed $K$ since at least half the ordered pairs have its required orientation.

This last failure also persists under comparable masks in a precise sense. Let $S'$ be any mask at the same modulus, with any fixed order and the point and line hypotheses of AS, with its own common origins. Suppose $B'=S\cap S'$ has size at least $\lambda |S|$ and $\delta'|S'|$ for fixed $\lambda,\delta'>0$. Then $S'$ fails AS (2) at density $\delta'$ for all sufficiently large $R$ with fixed parameters.

To verify this, discard from $B'$ any label on which the point or line statuses disagree at some prime. A point step of $S'$ prescribes its own common origin, which at a line step of $S$ has probability $O(R^{-2})$ under $S$ even with the earlier history of $S$ fixed. Conversely at a line step of $S'$ hitting the common origin of $S$ costs $O(R^{-2+1/100})$ under $S'$. Union bounds discard $o(|B'|)$, regardless of the orders.

At each group the conditional probability under $S$ of selecting a particular prime is at most $4/d$. Thus among the remaining common labels at least $\lambda d/8$ distinct primes are selected in each group. At most one of them can be selected on every such label. Consequently $\gg_\lambda d^2$ primes admit both statuses under $S'$ and its corresponding $G$ is still $\gg_\lambda d^2 R^{-1/16}$. For both labels in the retained intersection, the $D$ of AS is at most $O(d\log R)$. At least half these ordered pairs have the correct orientation, so the failure probability in AS (2) exceeds $(\delta')^2/1000$.

## 8. Scope

The hypotheses refer to the original mask, so (1) persists in every positive fraction with changed density constant. This gives the almost-all-pins and tree conclusions of [Graph assembly](../pin-scales/graphs.md). Cyclic graphs retain the additional assumptions specified there. Arbitrary planar [Erdős 604](https://www.erdosproblems.com/604) remains open here.

The common origin allows a simultaneous missing coordinate in (7) to force a singularity or a large order on the input arm. Translated coordinate lines with incompatible fixed coordinates need another argument. The first-digit assumption when both coordinates are active is used to obtain the first inequality in (2). Can the result be extended to both-active laws with only the maximum marginal atom bound?

Run the [exact diagnostic](check_adaptive_axes.py) with Python 3.10 or later and compare with the [saved output](adaptive-axes-results.txt). These tests concern finite identities and estimates. The asymptotic argument has not been formally verified.
