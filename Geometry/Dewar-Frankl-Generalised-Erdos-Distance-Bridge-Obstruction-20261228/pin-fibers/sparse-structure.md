# Two rotations and a smaller arithmetic rectangle

27 December 2026 · Proposed proof for independent review

We give a structural alternative to [the sparse pinned estimate](sparse-pins.md) (SP). It concerns exactly the same rectangles, including the high-energy case. The argument needs the local sieve estimates in SP, the elementary arithmetic reductions there and its list of low-prime orders. No global inverse theorem for distances is assumed.

## 1. The alternative

Let $P\subset R$ and $N,n,K,T,L,D_x(P)$ be as in SP. Normalize the two generators to $1,z$. Write
$$
 H=\max(m_1,m_2|z|),\qquad h=N|\operatorname{Im}z|/H,\qquad A=H/h.
$$
Thus $h$ is the width perpendicular to a longest side of the continuous parallelogram with sides $m_1,m_2 z$. Fix $0<\beta<\gamma<1/2$ and $0<\epsilon<1/4$.

Suppose $K,n$ are sufficiently large, $T\le c\sqrt{\log N}$ and
$$
                   \sum_{x\in P}D_x(P)\le n^2 T^{1/2-\gamma}/\sqrt L.             \tag{1}
$$
There are constants $c>0$ sufficiently small and $C>0$ sufficiently large depending only on the three fixed parameters, such that all the following assertions hold. Set
$$
                        b=T/\log T,\qquad M=\exp(C b).
$$

* The number $z$ is imaginary quadratic with absolute field discriminant $\Delta\le M$. With $\mathcal O$ the full ring of integers, put $\Lambda=\mathbb Z+\mathbb Z z$, $\mathfrak a=\mathcal O+\mathcal O z$, and $F=[\mathfrak a:\Lambda]$. Then
$$
                                      F A\le K M.                              \tag{2}
$$
* At least $(1-\epsilon)n$ points of $P$ lie together in a disk of radius $M h$ and in a union of at most $M$ cosets of the fractional ideal $F\mathfrak a$. In one coset a subset of size at least $n/M$ fits in a translate of a rank-two rectangle of size at most $MN/(F A)$ whose generators form a basis of $F\mathfrak a$. Thus the logarithm of its inverse density is at most $T-\log(F A)+O(b)$.
* For **every** $X,Y\subset P$ each of size at least $\epsilon n$, there exist at least $T^\beta$ distinct nonreal rotations $u$ with $|u|=1$ in $\mathbb Q(z)$, all realized together at some pair $x\in X$, $y\in Y$, $y\ne x$, in the sense that $x+u(y-x)\in P$. Each has a positive integer $q\le M$ with $qu\in\mathcal O$. For every two distinct rotations $u,v$ of this family,
$$
 \#\{(x,y)\in X\times Y:x+u(y-x),\ x+v(y-x)\in P\}\ge n^2/M .           \tag{3}
$$
Moreover, for $t=\dfrac{u/(u-1)}{v/(v-1)}$ there is a set $B\subset Y$ of size at least $n/M$ with
$$
                              |B-B|+|B-tB|\le M|B|.                           \tag{4}
$$
The set $B$ may depend on the two rotations. The estimate (3) counts simultaneous occurrences of each **pair** of rotations. It makes no density assertion for the entire family acting at once.

In particular the bound of SP, (1), holds without any energy hypothesis when $\log\Delta>C T/\log T$ or $F A>K\exp(C T/\log T)$, taking $\epsilon,\beta$ fixed in terms of $\gamma$. In a sequence with $T=o(\sqrt{\log N})$, $K\to\infty$ and $\sum D_x(P)=O(n^2/\sqrt L)$, the conclusions are hereditary on every fixed positive fraction of the points. Apply this statement to the subset, since $T$ increases by $O(1)$ and the available factor $T^{1/2-\gamma}$ diverges.

The argument has three steps. A large number of sieve survivors in each occupied group produces two rotations at once. Many simultaneous occurrences of two rotations force a small algebraic denominator, by looking at the successive residue classes of a set of small sumset growth. Small denominators then force the asserted concentration in the plane.

## 2. The sieve transfers two rotations

Use SP with $Y_0=K^{100}$ as the lower cutoff of the high-prime tests. In this note $X,Y$ always denote point sets. We only need to consider the case of SP, §5. Indeed the elementary linear estimates and the large-discriminant estimate of SP, §4, contradict (1) for all large $K$ in their respective cases. In particular the shorter coefficient side exceeds $N^{1/3}$, $\log\Delta\ll T$ and the ideal bound
$$
                 N((d)\mathfrak a^{-1})\ll N^{10}\quad (0\ne d\in R-R)         \tag{5}
$$
holds, where $N(\mathfrak b)$ denotes ideal norm.

Fix a small number $\eta>0$ to be specified in terms of $\epsilon$. Write $U,\mu,\Omega$ as in SP and denote the genuine survival indicator by $W$. Choose the block truncations so the upper and lower sieve means are within $\eta\Omega$ of $\Omega$. This follows by increasing the fixed truncation constant in [the one-band argument](../pinned-604-additive-sets/sieve.md) and decreasing the fixed upper cutoff exponent accordingly. The coefficient and modulus bounds used in SP, §3, are preserved. For all $X,Y\subset P$,
$$
 \sum_{x\in X,y\in Y} W(y-x)
       \ge (1-\eta)\Omega |X||Y| - O_\eta(\Omega N\sqrt{|X||Y|}/Y_0).          \tag{6}
$$
There is the reverse bound with $1+\eta$ for $U$ in place of $W$. These estimates use the Gram argument of SP, (6), applying Cauchy–Schwarz to the two Fourier sums separately. Recall $\Omega\gg\sqrt{T/L}$.

For complex numbers $u,v$ of modulus one let $Q_{u,v}(X,Y)$ be the unweighted count on the left of (3). We claim
$$
 \sum_{x\in X,y\in Y}U(y-x)1_P(x+u(y-x))1_P(x+v(y-x))
  =\mu Q_{u,v}(X,Y)+ O_\eta(\Omega N^2 Y_0^{-1/16}).                     \tag{7}
$$

Here are details for the additional Cauchy–Schwarz step beyond SP. On $G=\mathbb Z/(32m_1)\times\mathbb Z/(32m_2)$ put $f=1_{R-R}(U-\mu)$. Then
$$
                                   \|f\|_{U^4}\ll_\eta\Omega Y_0^{-1/16}.
$$
Use the cube definition in SP, §6. The same tiling works in ten scalar coordinates with 16 vertices. A lifted vertex has each coordinate bounded by $9m_i$ before imposing membership in $R-R$, so there is no wrap. The boundary error over all terms is $O_\eta(N^{32/1000-1/3})=O_\eta(N^{-0.3})$. Within a block, every pair of distinct vertices is still independent at a single prime. For any selection of the 16 vertices, the total absolute error from terms with a repeated prime in the block is at most
$$
                 2\sum_p \frac {2^{16}}{p^2}
                      \prod_{q\ne p}(1+16/q+2^{16}/q^2)\ll\sum_p p^{-2}
$$
with all primes in the block. The lower bounds on the individual block means give relative error $O_\eta(1/Y_0)$ after multiplication over the blocks. Centering gives $\|f\|_{U^4}^{16}\ll_\eta\mu^{16}/Y_0+N^{-0.3}$ as required.

For clarity, let $g$ be any real function on $G$ supported on $R-R$. For $0\le r\le2$, let
$$
 S_r(g)=\sum_{x\in P,d\in R-R} g(d) a(x)b_0(x+d)
                           \prod_{i=1}^r c_i(x+u_i d),
$$
where the other functions are supported on $P$ in the actual plane, with absolute value at most one. Then
$$
                              |S_r(g)|\le |G|^2\|g\|_{U^{r+2}}.
$$
For $r=0$ this is Fourier expansion as in SP. For the induction step, apply Cauchy–Schwarz at the last output $w=x+u_r d\in P$ and extend the outer squared sum to every possible $w$ by nonnegativity. Compare $d$ with $d+k$ at the same output, which changes $x$ to $x-u_r k$ and each other argument $x+u_i d$ to $x+u_i d+(u_i-u_r)k$. Each remaining function is replaced by a product with the conjugate of a translate, still supported on $P$ and bounded by one. Distinct $k\in 2(R-R)$ are distinct in $G$. There is no wrap in $g(d+k)$ since the magnitude of each coordinate of $d+k$ is below $3m_i$. The induction bound gives
$$
 |S_r(g)|^2\le n |G|^2\sum_{k\in G}\|g(\cdot)g(\cdot+k)\|_{U^{r+1}}
             \le n |G|^3\|g\|_{U^{r+2}}^2
$$
by the cube identity and the power mean inequality. The translates of the output functions are always taken in the actual plane. This proves (7) with $g=f$.

## 3. Many simultaneous occurrences

Use the good arms from SP, §§3 and 5, with the grouping exponent there replaced by $\rho=(\gamma-\beta)/2$. By increasing the fixed Markov thresholds, all deletions together cost at most $\eta\Omega n^2$ passing arms, including the diagonal for large $n$. Take the constant in the definition of the cutoff $Z$ in SP large enough for this choice of thresholds and $\rho$, then $c$ small enough for the moment estimates. There are $O(T^\rho)$ groups per pin and radius. All ratios of displacements in a group belong to a common list $\mathcal U$ of size $\le e^{C_0 b}$ by SP, (8), with $C_0$ fixed.

Delete arms in groups of cardinality less than $2T^\beta+4$. The number lost is at most
$$
                   O(T^{\rho+\beta})\sum_x D_x(P)=o(\Omega n^2)
$$
by (1). For fixed $X,Y\subset P$, call a pair of distinct nonreal rotations $u,v\in\mathcal U$ rare if $Q_{u,v}(X,Y)<e^{-C_1 b}n^2$ for $C_1>2C_0+1$. Delete from $X\times Y$ any remaining arm on which a rare pair of these rotations has its two outputs in $P$. By $W\le U$ and (7), the number lost is at most
$$
 O_\eta(\Omega n^2)e^{2C_0 b}\big(e^{-C_1 b}+K^2 Y_0^{-1/16}\big)
                          =o(\Omega n^2).
$$
Here $b=o(T)$. Thus for each $X,Y$ the retained arms number at least
$$
               (1-\eta)\Omega |X||Y|-2\eta\Omega n^2.                    \tag{8}
$$
For $|X|,|Y|\ge\epsilon n$ this is positive once $\eta$ is small enough. Use a retained arm as the base displacement. The other members of its group **before** the last deletion supply at least $T^\beta$ distinct nonreal rotations because at most two real rotations are possible. Every pair among these rotations satisfies (3) with $M=e^{C_1 b}$.

In particular, for $X=Y=P$ all but a loss as in (8) of the passing arms carry at least two such rotations. We will use this stronger count for the geometric assertions.

## 4. From two rotations to a small sumset

Let $\delta=e^{-C_1 b}$. Form the bipartite graph on $X,Y$ of all simultaneous outputs for a pair $u,v$ satisfying (3) with $n^2\delta$ edges or more. We give a quantitative form of the usual path argument behind the Balog–Szemerédi–Gowers theorem.

Discard left vertices of degree below $\delta n/2$ and pad both sides with isolated vertices to size $n$. There are still at least $\delta n^2/2$ edges. Call an ordered pair of left vertices bad if its number of common neighbors is less than $c_0\delta^4 n$ for a small absolute $c_0>0$. For the neighborhood $X_0$ of a uniformly chosen right vertex, $\mathbb E |X_0|\ge\delta n/2$ and the number $J$ of bad pairs in it has expectation at most $c_0\delta^4 n^2$. For $c_0\le1/8192$ there is a choice with
$$
                    |X_0|-1024 J/(\delta^3 n)\ge\delta n/4 .
$$
Thus $|X_0|\ge\delta n/4$ and $J\le\delta^3 n^2/1024$. At least half of $X_0$ have fewer than $\delta |X_0|/8$ bad partners in $X_0$. Call these vertices $A_0$. At least $\delta n/4$ right vertices have at least $\delta |X_0|/4$ neighbors in $X_0$, by the minimum left degree on $X_0$. Call this latter set $B$.

Every $x\in A_0$, $y\in B$ has at least $c_2\delta^6 n^2$ walks $x,y',x',y$ of length three. Indeed choose $x'$ among the neighbors of $y$ in $X_0$ good with $x$, and then $y'$ among the common neighbors of $x,x'$. For
$$
              \lambda=u/(u-1),\qquad \nu=v/(v-1)
$$
the values of $x-\lambda y$ on edges lie in $(1-u)^{-1}P$. The alternating sum of the three edge values on a walk equals $x-\lambda y$. For fixed endpoints the first and third edge values recover the intermediate vertices. Choose one pair of endpoints representing each distinct value on $A_0\times B$. The walks give disjoint collections of triples of values for distinct endpoint values. Since there are at most $n^3$ triples, the same argument for both rotations gives
$$
                 |A_0-\lambda B|+|A_0-\nu B|\ll\delta^{-6} n .
$$
The difference triangle inequality $|D-E||C|\le |D-C||C-E|$ follows by choosing one representation of each difference and inserting any middle element of $C$. Apply it with middle set $A_0$ to $\lambda B,\nu B$, then to $\lambda B,\lambda B$. This proves (4) with $M=e^{O(b)}$, $t=\lambda/\nu$. Both $\lambda$ and $\nu$ have real part $1/2$ since $|u|=|v|=1$. Thus $t$ is nonreal, as equality of the two rotations was excluded.

## 5. A height bound by successive ideal fibers

We include the algebraic argument. It works without a progression inside $B-B$. Suppose $B\subset P$ has $|B|\ge n e^{-O(b)}$ and
$$
                      |B-B|+|B-tB|\le D|B|,\qquad D=e^{O(b)}
$$
for any nonzero $t\in\mathbb Q(z)$. Write $(t)=\mathfrak i\mathfrak j^{-1}$ with coprime integral ideals. We claim
$$
                  N(\mathfrak i),\ N(\mathfrak j)\le e^{O(b)}.                   \tag{9}
$$

First set $C'=-B\cup(-tB)$, so $|B+C'|\le D|B|$. We will use
$$
                      |rC'-sC'|\le D^{r+s}|B|
$$
for all nonnegative integers $r,s$, with $rC'$ denoting an iterated sumset. For a short proof, minimize $\kappa=|B'+C'|/|B'|$ over nonempty $B'\subset B$. Then for every finite $H'$ one has $|B'+C'+H'|\le\kappa|B'+H'|$. In fact add the elements of $H'$ one at a time. If a subset $W'$ of $B'$ corresponds to the points of the new translate already covered by previous translates, then all of the corresponding translate of $W'+C'$ is also covered on the left. The increment there is at most $|B'+C'|-|W'+C'|\le\kappa(|B'|-|W'|)$. Iteration bounds $|B'+rC'|$ by $D^r|B'|$. Use the difference triangle inequality with middle set $-B'$ to obtain the displayed estimate.

For $V=B-B$ this gives $|V+tV+B|\le D^5|B|$, since $V+tV+B\subset 2C'-3C'$. A maximal disjoint family of translates of $B$ by elements of $V+tV$ has at most $D^5$ members. Writing $J'$ for their translation vectors, maximality yields $V+tV\subset J'+V$. Substitution from the last two terms in a sum gives
$$
               |V+tV+\cdots+t^{r-1} V|\le |V|D^{5(r-1)}\qquad(r\ge1).          \tag{10}
$$

Suppose $d=N(\mathfrak i)>1$. Choose $j_0$ to be the least positive integer with $d^{j_0}>C_3 N^{10}$ for an absolute $C_3$ dominating the constant in (5). All points of $B$ are distinct modulo $\mathfrak i^{j_0}\mathfrak a$ by (5), and all are in one class modulo $\mathfrak a$. At some $0\le j<j_0$ the number of occupied classes therefore increases by a factor at least $|B|^{1/j_0}$ between levels $j$ and $j+1$. Some class at level $j$ has at least this many occupied children. Pick one point of $B$ in each such child and subtract a fixed one of the chosen points, obtaining $D'\subset V$.

All sums $\sum_{\ell=0}^{r-1} t^\ell d_\ell$ with $d_\ell\in D'$ are distinct as the digit string varies. In fact, divide the difference of two such sums by the power of $t$ at their first differing entry. At some prime ideal dividing $\mathfrak i$, the first differing digit difference has valuation strictly below that of $\mathfrak i^{j+1}\mathfrak a$. Every later term has valuation at least that of $\mathfrak i^{j+1}\mathfrak a$ there, because the digits differ by elements of $\mathfrak i^j\mathfrak a$ and the denominator ideal is coprime to $\mathfrak i$. Thus cancellation is impossible.

By (10), $|B|^{r/j_0}\le |V|D^{5(r-1)}$ for arbitrarily large $r$. Hence
$$
 \frac{\log|B|}{j_0}\le 5\log D=O(b).
$$
Since $\log|B|\asymp\log N$ and $j_0\le 1+\log(C_3 N^{10})/\log d$, the left side is $\gg\min(\log N,\log d)$. This proves the first half of (9), including the trivial case $d=1$. The other half follows by replacing $t$ with $1/t$, using $|B-t^{-1}B|=|B-tB|$.

For the rotations in §4 put $a=N(\mathfrak j)$, $\alpha=at\in\mathcal O$. We have $|\alpha|^2=N(\mathfrak i)N(\mathfrak j)$ and $\alpha$ is nonreal. It follows that $\Delta\le 4|\alpha|^2\le e^{O(b)}$. From $\lambda=t\nu$, $\bar\lambda=1-\lambda$, $\bar\nu=1-\nu$ we find
$$
       \nu=\frac{1-\bar t}{t-\bar t},\qquad
       v=\frac{a-\bar\alpha}{a-\alpha},\qquad
       u=\frac{\alpha(a-\bar\alpha)}{\bar\alpha(a-\alpha)}.
$$
The denominators are nonzero algebraic integers of squared absolute value at most $e^{O(b)}$. Multiplication by those squared absolute values clears the denominators. This proves the height assertion in §1 for every rotation from §3, since each occurs in a pair.

## 6. Geometric and lattice concentration

Apply (8) with $X=Y=P$. For each arm counted there, write $d=y-x$ and choose a nonreal rotation $u$ from the preceding argument, so $d,ud\in\Lambda\cap(R-R)$ and $qu\in\mathcal O$ for some $1\le q\le D_0=e^{O(b)}$. Relative to a longest side of the continuous parallelogram, the perpendicular components of $d$ and $ud$ have absolute values $\le h$. Since $|\operatorname{Im}u|\ge\sqrt\Delta/(2q)$, we obtain
$$
                                |d|\le 6 D_0 h.                                  \tag{11}
$$
Here one solves for the long component of $d$ from the perpendicular component of $ud$.

Take $\mathcal O=\mathbb Z+\mathbb Z\tau$ with $|\operatorname{Im}\tau|=\sqrt\Delta/2$. Write $qu=s+\ell\tau$ with $s,\ell\in\mathbb Z$, $1\le|\ell|\le2D_0$. Then $\ell d$ and $\ell\tau d$ both lie in $\Lambda$. Consequently $\ell d$ lies in the largest $\mathcal O$-ideal contained in $\Lambda$, which is $F\mathfrak a$. Here is an elementary verification. The set
$$
                  J=\{w\in\Lambda:\tau w\in\Lambda\}
$$
is an $\mathcal O$-ideal since $\tau$ satisfies a monic integral quadratic. The map $w\mapsto \tau w+\Lambda$ from $\Lambda$ onto $\mathfrak a/\Lambda$ has kernel $J$, because $\mathfrak a=\Lambda+\tau\Lambda$. Thus $[\Lambda:J]=F$ and $[\mathfrak a:J]=F^2$. On the other hand $F\mathfrak a\subset\Lambda$ and $F\mathfrak a\subset J$, with $[\mathfrak a:F\mathfrak a]=F^2$. This proves the equality.

In the group $\Lambda/F\mathfrak a$ let $S$ consist of elements annihilated by some positive integer $\le 2D_0$. Its cardinality is at most $\sum_{j\le 2D_0} j^2\ll D_0^3$ by the rank-two lattice description. All differences covered by (8) for $X=Y=P$ have image in $S$. Denote the portions of $P$ in the cosets by $P_i$. By the upper version of (6), the total number of passing arms with coset difference in $S$ is at most
$$
 (1+\eta)\Omega\sum_{s\in S}\sum_i |P_i||P_{i+s}|
       + O_\eta(\Omega N n |S|/Y_0)
$$
using $\sum_i\sqrt{|P_i||P_{i+s}|}\le n$. The error is $o(\Omega n^2)$. Comparison with (8) shows that at least $(1-5\eta)n^2$ ordinary pairs have coset difference in $S$. Some translate of $S$ therefore contains the cosets of at least $(1-5\eta)n$ points.

Finally order $P$ by projection along the longest side. Take the first and last $\lfloor\epsilon n/8\rfloor$ points as $X,Y$ in (8). For $\eta<\epsilon^2/1000$ the bound is positive. A retained pair satisfies (11) because the rotation proof from (3) needs only the number of edges and works for these smaller subsets as well. All intermediate projections thus fit in an interval of length $6D_0 h$, with the perpendicular component confined to an interval of length $h$. This gives the asserted disk after intersection with the chosen cosets, increasing $C$ in the definition of $M$ as needed.

## 7. Converting concentration into a rectangle

The covolume of $J=F\mathfrak a$ is $F|\operatorname{Im}z|$. Every nonzero element has length at least
$$
                  r_0=\sqrt{N(J)}
                    =\left(\frac{2F|\operatorname{Im}z|}{\sqrt\Delta}\right)^{1/2}
$$
since its principal ideal is contained in $J$. A shortest vector extends to a lattice basis because it is primitive. Reduce the other basis vector by an integer multiple of the shortest so the absolute value of its parallel component is at most half the shortest length. Both vectors then have length at least $r_0$ and the sine of the angle between them is at least $\sqrt{3}/2$.

In each coset the points in the disk fit in a translated coefficient rectangle in this basis with side cardinalities $O(1+D_0 h/r_0)$, by projecting perpendicular to each basis vector. Its cardinality is
$$
           O(1+D_0^2 h^2/r_0^2)\le e^{O(b)}\left(1+\frac{N}{F A}\right)
$$
since $\Delta\le e^{O(b)}$ and $h^2=N|\operatorname{Im}z|/A$. One coset contains at least $n e^{-O(b)}$ points, and $b=o(\log n)$, so the additive one is absorbed. This proves the rectangle assertion and (2).

The saving is substantive when $\log(F A)$ dominates $T/\log T$. For a well-shaped ideal lattice with $F A=O(1)$ it gives no density increase. Even when the rectangle shrinks, the subset can lose an unbounded factor in cardinality. These limitations prevent an iteration here from establishing the unrestricted pinned conjecture.
