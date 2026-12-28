# How many exact rotations can one pin and one bisector predict?

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Consecutive chords](arcs.md) · [Three pins](unit-angles.md) · [Exact checks](check_chord_lists.py) · [Output](chord-lists-results.txt)

## 1. Rotation lists

Write $P\subset\mathbb C$ for $n\ge3$ distinct sites. Let $D_x$ be the number of positive distances from $x$ into $P$, and put
$$
              \rho=\frac1{n^2}\sum_{x\in P}D_x,\qquad N=1/\rho .
$$
For distinct $y,z$ equidistant from $x\in P$, set $\ell=\operatorname{bis}(y,z)$ and
$$
                     u=u_x(y,z)=\frac{z-x}{y-x}.
$$
At **each** pin $x$ and line $\ell$ through it prescribe an arbitrary list of at most $k\ge1$ unit complex numbers. Count a hit if $u$ belongs to the list at $(x,\ell)$. Lists can depend on the full point set. They need not agree across pins on one line.

* Choose a uniform ordered pair of distinct sites $x,y$ and then $z$ uniform on the circle about $x$ through $y$ in $P$. The hit probability is
$$
                          O(k^{1/4}\sqrt\rho).                           \tag{1}
$$
* Take instead the next site counterclockwise on that circle. The hit probability is
$$
                          O\big(\sqrt\rho+(k\rho^3)^{1/5}\big).             \tag{2}
$$
More generally for an integer $1\le j\le N$, on every circle with at least $2j$ sites compare each target with its $d$-th successor for each $j\le d<2j$. The number of hits is
$$
                   O\big(n^2 j(\sqrt\rho+(jk\rho^3)^{1/5})\big).           \tag{3}
$$

The diagonal $z=y$ is omitted throughout, including on singletons. Counting it as a hit adds at most $2\rho$ in either probability. Thus on a sequence failing the sum bound in [Erdős 604](https://www.erdosproblems.com/604), even the best lists of size $O(\log(2n))$ in the uniform experiment and $O(\log^{3/2}(2n))$ in the consecutive experiment have vanishing success. [Three pins](unit-angles.md) deals with a different restriction allowing entire cosets of multiplicative groups.

There is an additional height gain when $u\in\mathbb Q(i)$. Use the reduced rational parameter and its height
$$
          i\frac{1+u}{1-u}=\frac pq,\qquad q>0,\qquad H(u)=\max(|p|,q).
$$
This parametrizes all Gaussian rational rotations other than $1$. For any fixed $\epsilon>0$, as $\rho\to0$ the following events have probability $o(1)$.

* In the uniform experiment, $u\in\mathbb Q(i)$ and $H(u)\le N^{9/7-\epsilon}$.
* In the consecutive experiment, $u\in\mathbb Q(i)$ and $H(u)\le N^{16/7-\epsilon}$.

More generally in the window of (3) there are $o(n^2j)$ comparisons with $H(u)\le N^{16/7-\epsilon}/j$ and $u\in\mathbb Q(i)$, uniformly in $j$. The exponents refer to the **half-angle parameter**. A common denominator of the two coordinates of $u$ can grow quadratically in this height. The height gain uses a count of rational triples with prescribed affine ratio in §§4–5.

## 2. A second incidence problem on one bisector

Set $h_\ell=|P\cap\ell|$. Identify $\ell$ with the real axis by an orientation-preserving similarity, writing a pin on it as $t$ and an ordered reflected chord as $a+ib,a-ib$ with $b\ne0$. Its rotation has
$$
                      i\frac{1+u}{1-u}=\frac{a-t}{b}.                      \tag{4}
$$
Each ordered chord gives a different nonvertical line in the plane with coordinates $(t,(a-t)/b)$. The prescribed rotations other than $1$ give at most $kh_\ell$ points there. If $s_{yz}$ counts hitting pins on the ordered chord $(y,z)$, Szemerédi–Trotter gives
$$
      \sum_{\operatorname{bis}(y,z)=\ell,\ s_{yz}\ge m} s_{yz}
                    \ll k^2 h_\ell^2/m^2+k h_\ell\qquad(m\ge2).           \tag{5}
$$
Indeed for $v$ points there are $O(v^2/r^3+v/r)$ lines containing $r$ or more, for $r\ge2$. With $r=m$ apply Szemerédi–Trotter once to all these lines and the $v$ points. The number of incidences is $O(v^2/m^2+v)$ since the mixed term is $O(v^2/m^2+v^{4/3}/m^{2/3})$ and the latter summand is bounded by weighted AM–GM. We can use (5) for any subset of the hits, counting $s_{yz}$ just on that subset.

Returning to the original plane, the same incidence theorem gives
$$
 \sum_{h_\ell\ge T}h_\ell\ll n^2/T^2+n,\qquad
 \sum_{T\le h_\ell\le B}h_\ell^2\ll n^2/T+nB\qquad(T\ge2).              \tag{6}
$$
For the first bound apply the point-line incidence theorem to the whole family of rich lines after bounding its size by the rich-line estimate. The second follows by dyadic summation. In particular if $T\ge m\ge2$, (5) bounds the hits with $s_{yz}\ge m$ and $T\le h_\ell\le\sqrt n$ by
$$
                     O\big(n^2(k^2/(m^2T)+k/T^2)\big).                     \tag{7}
$$

## 3. Probability bounds

We have $\rho\gg n^{-1/2}$. For large $n$ choose two pins with $D_x\le2\rho n$. Their positive circles intersect in at most two sites per pair, so $n-2\le 8\rho^2n^2$. Also the maximum line population is at most $2\rho n+1$, since each circle meets a given line at most twice.

First assume $k\le N^2$ and take $m=\max(2,\sqrt k)$. Ordered chords with fewer than $m$ hitting pins give at most $mn^2$ hits. Sum (5) using (6) with $T=m$ and $B=2\rho n+1$. Since $m\ll1/\rho\ll\sqrt n$ this gives
$$
         \#\{\text{hits among all comparisons}\}
           \ll n^2(m+k^2/m^3+k/m^2)\ll n^2\sqrt k .                      \tag{8}
$$
In the uniform experiment each ordered triple on an $s$-site circle has mass $1/(n(n-1)s)$. Summing squared masses over all triples, including the diagonal, gives $\rho n^2/(n(n-1))^2$. Cauchy–Schwarz with (8) proves (1). For $k>N^2$ the probability bound is automatic.

For later use, lines with $h_\ell>\sqrt n$ cost $O(\sqrt\rho)$ probability in the uniform experiment or $O(n^2j\sqrt\rho)$ comparisons in the window. In fact, let $g_x$ count these lines through $x$, so $\sum_x g_x\ll n$ by (6). At one pin and radius a given line pairs each target with at most one other, so the uniform mass before division by $n(n-1)$ is at most one. In a window at each fixed step there are at most two such ordered chords per line and circle by the nesting argument of [Consecutive chords §2](arcs.md). Hence either cost after normalization by $n(n-1)$ in the uniform calculation or by $n^2j$ in the window is
$$
            \ll n^{-2}\sum_x\min(n,D_x g_x)
            \le n^{-2}\sqrt{n\sum_x D_x\sum_x g_x}\ll\sqrt\rho .         \tag{9}
$$

For (3) we may assume $jk\rho^3\le1$ and increase $k$ if needed to $\max(k,\rho^{-1/2}/j)$. This adds at most $O(\sqrt\rho)$ to the desired normalized bound. Put
$$
                    m=k^{3/5}j^{-2/5}\rho^{-1/5}\le k .
$$
If $m<2$, then $k\ll j^{2/3}\rho^{1/3}\ll N^{1/3}$. For small $\rho$ use (8) and $\sqrt k/j\ll(jk\rho^3)^{1/5}$, since the ratio of the two sides is $m^3/k^{3/2}$. For $\rho$ bounded below the assertion is automatic.

Suppose $m\ge2$. Count $s_{yz}$ only in the window and only among hits. The crossing estimate [Consecutive chords (3)](arcs.md) bounds the comparisons on bases with $s_{yz}<m$, as a fraction of $n^2j$, by
$$
                   O\big(m/n+(mj\rho^2)^{1/3}\big).
$$
Here $m/n\ll mj\rho^2\le1$ up to absolute constants. Use (9) and (7) with $T=m$ on the rest. Both $(mj\rho^2)^{1/3}$ and $k^2/(jm^3)$ equal $(jk\rho^3)^{1/5}$, and $k/(jm^2)$ is no larger. This proves (3), whose $j=1$ case gives (2).

## 4. Affine ratios in a rectangle of reduced fractions

Write
$$
 A=A(U,V)=\{p/q:\ |p|\le U,\ 1\le q\le V,\ (p,q)=1\},
                      \qquad U,V\ge1 .
$$
For a finite real set $X$ let $t_X(r)$ count ordered triples of distinct elements with
$$
                    (x_1-x_2)/(x_1-x_3)=r .
$$
For reduced $r=a/b\ne0,1$ with $b>0$ put $R=\max(|a|,b)$. We claim for every $\eta>0$ that
$$
       t_A(r)\ll_\eta (UV)^\eta \big(U^2 V/R+U V^{4/3}\big).             \tag{10}
$$

We need only treat $t_A(r)>0$, so $R\le2UV^2$ by taking the indicated differences. Write $c=(b-a,-b,a)$, a triple of pairwise coprime nonzero integers. For any counted triple, $\sum_i c_i p_i/q_i=0$. Define
$$
        l_i=q_i/\gcd(q_i,c_i),\qquad L=\operatorname{lcm}(l_1,l_2,l_3),
            \qquad C_i=L c_i/q_i .
$$
The integral normal $C$ is primitive. At each prime the maximum of the differences between the orders of $q_i$ and $c_i$ is nonnegative since at least two $c_i$ are units there. This maximum is the order of $L$ and some $C_i$ is a unit. If the order of $L$ is positive there must be **at least two** indices attaining that maximum. Otherwise the one unit $C_i$ would have $p_i$ a unit too, contrary to $\sum C_i p_i=0$. Consequently $L^2\mid l_1 l_2 l_3$, so $L\le V^{3/2}$.

At fixed $L$ the possible denominator triples number $\ll_\eta (UV)^\eta$ by $q_i\mid Lc_i$ and the elementary divisor bound. Throughout this proof the divisor bound may use any smaller exponent depending on $\eta$, since all the integers factored are bounded by fixed powers of $2UV$. For completeness, $\tau(m)\ll_\alpha m^\alpha$ for any $\alpha>0$ follows by bounding $e+1\le p^{\alpha e}$ for each prime power $p^e$ with $p^\alpha\ge2$ and allowing a fixed multiplicative constant for each of the finitely many smaller primes. We use $\|C\|\ge RL/V$.

Fix the denominator triple. If the admissible numerator vectors span the plane $C^\perp$, include the origin and triangulate their convex hull using all these points. Each nondegenerate triangle has area at least $\|C\|/2$ since the cross product of two integer side vectors is a nonzero integer multiple of the primitive $C$. The hull has area $O(U^2)$ by its diameter, and each point occurs in some triangle. The number of vectors is therefore $O(U^2 V/(RL))$. Sum over $L$, absorbing a harmonic sum into $(UV)^\eta$, to obtain the first term of (10).

The remaining nonempty denominator triples have all admissible numerator vectors on one line through the origin. They are integer multiples of a primitive vector $v$ on that line, determined up to sign. Write $W=\max_i|v_i|$ and $Z=V^{1/6}$. When $W>Z$, the bound $O(U/Z)$ per denominator triple costs $O_\eta((UV)^\eta U V^{4/3})$ in total.

When $W\le Z$ we count the denominator triples separately for each $v$. If $v_i=0$, then $q_i=1$ by reduction and the other two denominators have fixed ratio. This leaves $O(V)$ possibilities. If no entry vanishes, put $d_i=c_i v_i$ and fix $q_1$. Clearing the three fractions gives
$$
             (d_1 q_2+d_2 q_1)(d_1 q_3+d_3 q_1)=d_2 d_3 q_1^2 .
$$
The right hand side is nonzero, so again there are $O_\eta(V(UV)^\eta)$ choices including $q_1$. On the shell $W=w$ there are $O(w^2)$ candidate vectors $v$, each giving at most $2U/w$ nonzero multiples. The total for $W\le Z$ is thus $O_\eta((UV)^\eta U V Z^2)$, proving (10).

### Combining with arbitrary pin coordinates

Let $h=|X|\ge3$. The count of ordered collinear triples with distinct first and distinct second coordinates in $X\times X$ equals $\sum_r t_X(r)^2$. Every nonvertical line contains at most $h$ points, so the rich-line estimate in §2 gives
$$
                   \sum_r t_X(r)^2\ll h^4\log(2h).
$$
Indeed in each dyadic range $s\le h$ the bound is $O(s^3(h^4/s^3+h^2/s))$. For rational $r$ of height at most $2UV^2$, $\sum_r R^{-2}\ll\log(2UV)$ since there are $O(R)$ fractions of height $R$. Cauchy–Schwarz and $\sum_r t_X(r)\le h^3$ now give
$$
        \sum_r t_X(r)t_A(r)
           \ll_\eta (hUV)^\eta
                       \big(U^2 V h^2+U V^{4/3}h^3\big).                  \tag{11}
$$
Use (10) with a smaller exponent when absorbing logarithms. The left side counts matches between ordered triples of pins and ordered triples of parameters by a nonconstant affine map. Two matched positions already determine that map. In particular (4) implies that on this one bisector, hits with parameters in $A$ and with $s_{yz}\ge m\ge4$ number at most $O(m^{-2})$ times (11). Each such chord contributes $s_{yz}(s_{yz}-1)(s_{yz}-2)$ distinct ordered matches, and different ordered chords cannot share a match.

## 5. The height exponents

Suppose the asserted decay in §1 fails along a subsequence with $N\to\infty$. We treat the two sampling rules together. In a window use its actual $1\le j\le N$ and suppose at least $\delta n^2j$ comparisons pass the height test, for fixed $\delta>0$. For the uniform experiment write $j=N$ just as an accounting parameter and suppose probability at least $\delta$ passes. Set
$$
                    H=N^{16/7-\epsilon}/j .
$$
In the uniform case this is exactly the test with exponent $9/7-\epsilon$. We can decrease $\epsilon$ to lie in $(0,1/10)$.

First discard the lines with $h_\ell>\sqrt n$ by (9). In the uniform experiment discard all circles with fewer than $c_0 N$ sites, costing probability at most $2c_0$ since the expected reciprocal occupancy is $\rho n/(n-1)$. Thus a positive fraction of the probability still passes for small fixed $c_0$, and each remaining triple has mass $O_\delta(1/(n^2N))$. This gives $\gg_\delta n^2j$ passing comparisons.

In the window case restrict to chords with $|1-u|\le C_0j/N$ at a loss of at most $\delta n^2j/4$ comparisons for sufficiently large $C_0$. Indeed at step $d$ the sum of the angles traversed on each circle is $2\pi d$, and the sum on all circles and steps is $O(\rho n^2j^2)$. Each $|1-u|$ is at most the angle traversed. For reduced parameter $p/q$,
$$
                    |1-u|=2q/\sqrt{p^2+q^2}.
$$
In both cases we are left with $\gg_\delta n^2j$ comparisons with parameters in $A(U,V)$ for
$$
                          U=H,\qquad V=C_1 jH/N
$$
with fixed $C_1\ge1$ depending only on $\delta$.

Now count $s_{yz}$ on the remaining comparisons. Discard those on ordered chords with
$$
                          s_{yz}<m=c_1 N^2/j .
$$
In the uniform case these cost at most $n^2m=c_1 n^2j$. In the window the crossing estimate used for (3) gives cost $O(n^2 j(c_1+c_1^{1/3}))$ since $N^2\ll n$. Fix $c_1>0$ sufficiently small depending on $\delta$. We still have $\gg_\delta n^2j$ comparisons and $m\ge4$ for large $N$.

The very rich lines with $N^9<h_\ell\le\sqrt n$ cost $o(n^2j)$ by (7) with $T=N^9$ and $k=|A|\ll_\delta H^2\le N^{32/7}$, since $m\gg_\delta N$. This cutoff keeps all subsequent losses in powers of $N$, even when $n$ is extremely large compared with $N$.

On each remaining line apply (11) with $X$ its pin coordinates and the $O(m^{-2})$ factor. For $m\le h_\ell\le\min(N^9,\sqrt n)$ we have
$$
             \sum h_\ell^2\ll n^2/m,\qquad
             \sum h_\ell^3\ll n^2\log(2N)
$$
by (6) and dyadic summation. Divide by $n^2 j$. For arbitrarily small fixed $\xi>0$, choosing $\eta$ sufficiently small in (11), the surviving fraction is
$$
 \begin{aligned}
     &\ll_{\delta,\xi} N^\xi\left(\frac{U^2 V}{jm^3}
                             +\frac{U V^{4/3}}{jm^2}\right)\\
     &\ll_{\delta,\xi} N^\xi\left(\frac{(jH)^3}{N^7}
                             +\frac{(jH)^{7/3}}{N^{16/3}}\right)
       = N^\xi\,O_{\delta,\xi}\big(N^{-1/7-3\epsilon}
                                          +N^{-7\epsilon/3}\big).
 \end{aligned}
$$
Taking $\xi=\epsilon$ contradicts the lower bound. This proves the two height assertions and their uniform window form.

## 6. Scope and checks

The argument imposes no arithmetic conditions on the sites or on the pin coordinates along the bisectors. It bounds the frequency of small rational parameters and of successful finite predictions. It does not force either type of prediction in an unrestricted configuration. In particular the sharp pin problem remains open.

The [exact checks](check_chord_lists.py) with [saved output](chord-lists-results.txt) test pin-dependent lists, the affine chord correspondence and its ordered triple counts, both sampling rules, the denominator and numerator branches of (10), and the exponent substitutions. These checks do not prove the incidence estimates or the asymptotic conclusions.
