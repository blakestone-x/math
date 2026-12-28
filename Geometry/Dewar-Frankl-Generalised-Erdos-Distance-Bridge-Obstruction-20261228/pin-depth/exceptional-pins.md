# How many pins can miss the square-root logarithm?

**28 December 2026 · Proposed proof and matching examples for review**

For a dense subset of a square grid, the answer depends on the allowed loss. We give two estimates. At the scale of the [arithmetic core argument, §3](../separated-bridges/inverse-upgrade.md), we decrease the exponent bounding the exceptional count from $1/2$ to $(1-\log 2)/2$. Examples inside the grid recover this exponent and the order of the first correction on the log scale. For larger families of pins in the grid we gain one iteration of the logarithm in the loss. A common congruence class gives examples for that estimate too.

[Section 9](#9-the-leading-loss-for-any-rooted-graph-in-a-dense-square) uses these estimates to separate the effects of bridges incident to the chosen root and bridges elsewhere. For a dense square the resulting worst-case logarithmic loss has leading coefficient $\log 2$ per incident bridge and $1/2$ per other bridge. The second term depends on a normal quantile of the density.

## 1. Statements

Work in $\mathbb C$ with a fixed nonreal number field $K$ stable under complex conjugation $\tau$. Let $d=[K:\mathbb Q]$, $B=n^{1/d}$, and
$$
 U\subset\mathcal O_K,\qquad |U|\ge c n,\qquad
 |\sigma x|\le A B\quad (x\in U,\ \sigma:K\hookrightarrow\mathbb C).
$$
Here $c,A$ are positive constants. A dense subset of a square of $n$ Gaussian integers has this form after translation. For $z$ anywhere in the plane let $D_z$ count the distinct positive distances from $z$ into $U$. Write
$$
 L=\log n,\quad W=\log L,\quad R=n/\sqrt L,\quad
 h=\log 2,\quad \alpha=h-1/2,\quad b=(1-h)/2,
 \qquad G_C(s)=s^\alpha\exp(C\sqrt{\log s})\quad(s>1).
$$

Put $H=\sqrt W\,(\log W)^{1/4}$.

**Across the plane.** For a sufficiently large constant $C$, some $c_0>0$ and all large $n$,
$$
 \#\{z\in\mathbb C:D_z<R/G_C(W)\}
                \ \ll\ L^b\exp(-c_0 H).                                    \tag{1}
$$
For $1/2<t<1$ let
$$
 J(t)=1-t+t\log t,\qquad I(t)=J(t)+ht.
$$
For fixed such $t$ and any fixed $\epsilon>0$,
$$
 \#\{z\in\mathbb C:D_z\le n L^{-I(t)-\epsilon}\}
             \ \ll_t\ \sqrt W\,(L/W)^{J(t)}.                       \tag{2}
$$
In particular for $1/2<r<h$ the sharp exponent of $L$ in the maximum number of pins with $D_z\le n L^{-r}$ is $J(t)$ where $I(t)=r$. Take $t$ slightly smaller in (2) and slightly larger in the construction of §6. The function $I$ increases strictly on $(1/2,1)$. At $t=1/2$ we have $I=1/2$, $J=b=0.153426\ldots$. For every fixed $C$ there are examples with at least $L^b\exp(-C_0 H)$ pins in $U$ below the threshold of (1), for some $C_0$ depending on $C$. Thus for large fixed $C$ in the square grid the log of the maximum count is $bW-\Theta(H)$, allowing a fixed positive target density as in §7. [Section 8](#8-the-correction-term-for-a-fixed-grid-density) determines the coefficient of $H$ at each fixed grid density in a stated range of $C$.

**Within an integral box.** For $M_0\le M\le n$ put $s=\log\log M$. A pin set of the following size and height must contain a pin with
$$
 \begin{aligned}
  D_z &\ \ge\ R/G_C(s),\\
  Z&\subset K,\qquad |Z|\ge n/M+C' L^b\exp(-c_0 H),\\
  QZ&\subset\mathcal O_K,\qquad
       1\le Q\le M,\quad Q\in\mathbb Z,\qquad
       |\sigma(Qz)|\le A M B\quad (z\in Z,\ \text{all }\sigma).
 \end{aligned}                                                      \tag{3}
$$
The constants $C,C',M_0$ may depend on $K,c,A$. For $Z$ in the same box as $U$ use $Q=1$. In particular, for every fixed $0<\theta<1$ the exceptional count in $U$ is $O(n/M)$ for $M_0\le M\le n^{1-\theta}$. For $M$ growing in this range, §7 gives dense subsets of the square with $\gg n/\sqrt M$ pins in the set satisfying
$$
                      D_z\ll R\,s^{-\alpha}\exp(-c_1\sqrt{\log s})   \tag{4}
$$
for some $c_1>0$. Thus an estimate with only $O(n/M)$ exceptions requires the full exponent $\alpha$, and in general a further loss exponential in $\sqrt{\log s}$. Even with $M=n^{1/2}$ the example puts a power of $n$ pins below any fixed multiple of $R$.

We use standard number field arithmetic and the prime ideal Mertens estimate for a fixed field. The proof adapts the sampling over pin pairs in [the arithmetic core argument](../separated-bridges/inverse-upgrade.md) and exact hit counts as in [the tilted sieve](../hinge-transfer/star/tilt.md). It does not need a general distance theorem or a hinge assumption. The results do not establish a large pin on arbitrary planar point sets.

## 2. Congruence tests and the passage to lattice points

Write $F=K^\tau$. Each prime of $F$ split in $K$ gives a pair $\mathfrak P,\tau\mathfrak P$ of equal norm $q$. Call the two ideals the sides. The sum of $1/q$ over pairs up to $X$ is $\tfrac12\log\log X+O_K(1)$, by the prime ideal Mertens estimate in $K$ since the inert contributions are summable and ramification is finite. In particular any integer $q$ occurs only $O_K(1)$ times.

In (1)–(2) each candidate pin sees $o(n)$ radii so has three distinct targets on one circle. They are noncollinear. Solving two independent equations for $z,\tau z$ gives $z\in K$ and an integer $1\le b_z\le n^{O(1)}$ with $b_z z$ integral of conjugates $n^{O(1)}$. Indeed the row of coefficients for $x_i,x_0$ is $(\tau(x_i-x_0),x_i-x_0)$ with right side $x_i\tau x_i-x_0\tau x_0$. Take the absolute norm of the determinant as $b_z$. This also makes the set of candidate pins finite.

Use the range $Y<q\le n^\eta$ with $Y=L^4$ for the plane, where $\eta>0$ is a sufficiently small fixed constant. In (3) we will also use smaller $Y$. For $x\in\mathcal O_K$, a hit at a side means $v_{\mathfrak P}(x-z)\ge1$, using integer valuations and $v(0)=+\infty$. Omit both sides of any pair at which $z$ is nonintegral on at least one side. Each other hit is a single residue class of density $1/q$. In the independent model take independent uniform residues at distinct prime ideals, using the **same** residue for both pins when comparing a pair of pins. Higher powers at a prime use a uniform residue modulo the highest power needed.

Choose an integral basis and a coefficient cube $\mathcal A$ of side $\asymp B$ containing $U$, with $a=|\mathcal A|\asymp n$. The following lattice comparison will be used for one or two pins. Split the tests into blocks
$$
       2^{-j-1}\eta L<\log q\le2^{-j}\eta L,\quad j\ge0,
 \qquad k_j=k_0+j.
$$
We may count **any** prescribed pattern of hits and misses with at most $2k_j$ hit sites per block. A site is a single prime ideal. If two pins are tested there, specify which of them hit. We may also impose one further residue class at one prime ideal outside the test range, of modulus norm $\le Y^5$ with $Y\le L^4$. On $\mathcal A$ the probability of such a pattern is within a factor $1\pm\delta$ of the independent probability, uniformly, for any fixed $\delta>0$ on taking $k_0$ sufficiently large and then $\eta$ sufficiently small. The same holds for a translate of a fixed nondegenerate parallelepiped of scale $B$, using volume for the count. We allow sums of these estimates with nonnegative weights.

Indeed, fix the marked sites and their hit categories exactly. The remaining sites require avoidance, with local excluded proportions at most $2/q$, having sum at most a constant $C_0$ per block. Take $Y$ sufficiently large. In each block let $V_j$ be the inclusion-exclusion sum through order $2k_j$, and $E_j$ the unsigned term of order $2k_j+1$ on the remaining sites. By Bonferroni and telescoping, the avoidance indicator lies between
$$
    \prod_j V_j-\sum_j E_j\prod_{i\ne j}V_i
                  \quad\text{and}\quad\prod_j V_j .
$$
The upper polynomials are nonnegative. Local avoidance has probability $\gg 1$ per block and $\mathbb E E_j\le C_0^{2k_j+1}/(2k_j+1)!$. Thus both means approximate the local probability to relative error $\delta/2$. Multiply by the indicators on the fixed sites, which are independent of the rest. Impossible site categories have zero count in both models.

Each term uses moduli whose product of norms is at most $Y^5 n^{\eta\sum_j(4k_j+1)2^{-j}}\le n^{1/(2d)}$. Tile in coefficient coordinates by cubes of side this product. On complete cubes the Chinese remainder proportions are exact since every ideal norm annihilates its residue group. Boundary cubes contribute a relative error $O(n^{-1/(2d)})$ per term by bounding them by full cubes. The sum of unsigned local means divided by the pattern probability is at most $L^{O(1)}$, by expanding the products of $1+2/q$ on the remaining sites and dividing by the avoidance density. This proves the comparison, including for very rare fixed patterns. When using a nonnegative function of the residues at small primes, one can also include two small prime power classes of combined norm at most $Y^{10}$ by the same argument.

## 3. Weighted counts for sparse pin sets

For the whole plane take $Y=L^4$ and
$$
 \mu=2\sum_{Y<q\le n^\eta}\frac1q
                   =W-\log W+O(1)
$$
with the sum over split pairs before omissions. At a pin let $N$ count all hits on both sides together. Assign weight zero if any block has more than $k_j$ hits. Otherwise for (1) take
$$
       w_z(x)=2^{-N}\,1_{\{a_0\le N\le a_0+\sqrt\mu\}},\qquad
       a_0=\mu/2+\sqrt\mu\,(\log\mu)^{1/4}.
$$
and for (2) take $w_z(x)=2^{-N}1_{\{N=\lfloor t\mu\rfloor\}}$. Let $p$ be the independent mean **before** omissions, with the block restrictions. Then
$$
 \begin{array}{c|cc}
        &p&\max w_z\\ \hline
 (1)& e^{-\mu/2-O(\sqrt{\log\mu})}\ \le p\le 2e^{-\mu/2}&\le 2^{-a_0}\\
 (2)&\asymp \mu^{-1/2}e^{-I(t)\mu}&\le 2^{1-t\mu}.
 \end{array}                                                       \tag{5}
$$

To check this, replace each independent Bernoulli variable by a Poisson variable of the same mean, with total error in variation $O(\sum_{q>Y}q^{-2})=O(1/Y)$ by coupling one site at a time. Under the Poisson model the weight $2^{-N}$ changes the means by a factor of $1/2$ and contributes $e^{-\mu/2}$. For a Poisson variable of mean $\mu/2$, every integer $j$ in the stated interval has probability $\gg \mu^{-1/2}\exp(-O(\sqrt{\log\mu}))$ by Stirling's formula, since $j\log(2j/\mu)-j+\mu/2=O((j-\mu/2)^2/\mu)$. Sum over $\asymp\sqrt\mu$ integers. For the second row use Stirling's formula on $2^{-\lfloor t\mu\rfloor}\Pr(\mathrm{Pois}(\mu)=\lfloor t\mu\rfloor)$. In both cases, conditional on any allowed total, every block has a binomial count of bounded mean. The probability of any cap failure is at most $\sum_j C_2^{k_j+1}/(k_j+1)!$ by factorial moments, as small as desired. The errors $O(1/Y)$ are negligible in (5).

For distinct pins the independent mean of $w_z w_{z'}$ equals $p^2+O(L/Y)$ uniformly. The single mean is $p+O(L/Y)$. Indeed omitted sites have total reciprocal weight $O(L/Y)$ since they lie over divisors of $b_z$ or $b_{z'}$. Among tested sites, coincident residues require divisibility of the nonzero algebraic integer $b_z b_{z'}(z-z')$ of absolute norm $n^{O(1)}$, with the same bound on their total weight. At other shared sites two mutually exclusive Bernoulli hits differ from independent hits by $O(1/q^2)$ in variation. The total error is $o(p^2)$ since $I(t)\le h$. This argument permits any dependence among the actual locations of distinct pins.

For a family $Z$ let $f(x)=|Z|^{-1}\sum_{z\in Z} w_z(x)$. By §2 and the preceding estimates, its mean on $\mathcal A$ is at least $(1-2\delta)p$ and its second moment at most $(1+3\delta)p^2$ if $|Z|\ge C_\delta \max w_z/p$. Indeed the diagonal uses $w_z^2\le(\max w_z)w_z$. By (5) the first ratio $\max w_z/p$ is at most
$$
       \exp\big(b\mu-h\sqrt\mu\,(\log\mu)^{1/4}+O(\sqrt{\log\mu})\big)
              \le L^b e^{-c_0 H}
$$
for any fixed $0<c_0<h$ eventually. The second ratio is $O_t(\sqrt W(L/W)^{J(t)})$. The shift above the mean of the changed Poisson law improves the diagonal term while costing only an extra $\exp(O(\sqrt{\log W}))$ in the final distance estimate. With $\delta$ small in terms of the density $|U|/a$, Cauchy–Schwarz yields
$$
                      \sum_{x\in U} f(x)\ge |U|p/2.                 \tag{6}
$$

## 4. Larger pin families and a shorter initial prime range

We prove (3). If $M\ge n^{1/4}$ then $s=W+O(1)$, so (1) suffices with enlarged constants. Suppose $M<n^{1/4}$, so $|Z|\ge n^{3/4}$. Use
$$
                           Y=C_3\log M
$$
with $C_3$ sufficiently large. For large $n$ this is at most $L^4$. Take one designated side at each pair, chosen the same way for every pin. Let $w_z$ be the indicator that **no** designated side is hit, subject to the omissions of §2. Its independent mean before omissions is
$$
               p=\prod_{Y<q\le n^\eta}(1-1/q)\asymp\sqrt{\log Y/L}.
$$
The omitted pairs have reciprocal sum $O(\log M/Y)$ since $Qz$ is integral. Thus the mean after omissions is between $p$ and $(1+\delta)p$ on increasing $C_3$. For two distinct pins let
$$
   S(z,z')=\sum_{\substack{\text{designated sides}\\
                   \mathfrak P\mid Q(z-z')}}1/q .
$$
At a common active site equal residues require such divisibility. Distinct residues only decrease the joint avoidance probability relative to independence. The joint probability is therefore at most $(1+\delta)^2p^2 e^{2S(z,z')}$.

The key point is an exponential moment with parameter $Y$. Fix $z$. For every nonzero integral ideal $\mathfrak a$, at most
$$
                        O(nM^d/\mathrm N\mathfrak a)
$$
other pins have $Q(z-z')\in\mathfrak a$. Indeed these differences have all conjugates $O(MB)$. Nonzero elements of $\mathfrak a$ have maximum conjugate at least $(\mathrm N\mathfrak a)^{1/d}$ by the norm. Pack in the $d$ real embedding coordinates, using real and imaginary parts once per complex pair. If the ideal norm exceeds a fixed multiple of $nM^d$, the count is zero. Otherwise the spacing gives the displayed estimate, including its boundary term.

Expand the product for $e^{YS}$. A selected subset of sides imposes divisibility by their product ideal. Using $|Z|\ge n/M$,
$$
 \frac1{|Z|}\sum_{z'\ne z}e^{YS(z,z')}
 \ \ll\ M^{d+1}\prod_{\mathfrak P}
             \left(1+\frac{e^{Y/q}-1}{q}\right)\ll M^{d+1}.
$$
The product is bounded since $Y\sum_{q>Y}q^{-2}\ll 1$. Hölder's inequality now bounds the corresponding average of $e^{2S}$ by $(C_4 M^{d+1})^{2/Y}\le 1+\delta$ on increasing $C_3$. A direct estimate with a factor $M^{d+1}$ outside the first moment of $S$ would require a much larger cutoff.

The lattice comparison of §2 applies with no marked sites. The diagonal costs $O(p/|Z|)=o(p^2)$ in the mean square of $f$. As in §3, taking $\delta$ small gives (6) with these new weights.

In particular the same improvement applies to the first line of [the earlier estimate (6)](../separated-bridges/inverse-upgrade.md) **assuming** the tail bound (5) there. For $M_0\le M\le L$ and at least $n/M$ proposed bad pins, discard $O(n/M^4)$ with $Q(z)h(z)>M$ in that note's notation. Some common integer denominator $Q\le M$ leaves at least $n/(2M^2)$ pins of conjugate size $O(MB)$ after clearing. Use (3) with parameter $4M^2$ to replace the earlier argument's $\log M$ inside $G_C$ by $\log\log M$ with a change of constants. This application inherits the hypotheses used to obtain that tail bound.

## 5. From weighted arms to radii

We supply details of the multiplicity estimate for both weight choices. We may discard a total weight at most $|U|p/4$ **per pin** in the following reductions. Constants in the lattice comparisons can be chosen in order, first the desired tolerances and slab widths, then $k_0,\eta$, and finally the lower cutoffs and $n$.

* Require $|\sigma(x-z)|\asymp\max(B,|\sigma z|)$ at every embedding. The upper estimate holds throughout the cube. For $|\sigma z|\gg B$ the lower bound is automatic. Otherwise failure with small constant $r$ forces one real linear coordinate in a slab of width $O(rB)$ inside the cube. Enclose the slab in a translate of a fixed parallelepiped of volume $O(rn)$. Section 2 bounds the discarded weight by $O(rnp)$ per embedding, made arbitrarily small. This excludes $x=z$.
* Over both sides of all split pairs $q\le Y$ at which $z$ is integral on both sides, require
$$
         \sum v_{\mathfrak P}(x-z)\le
                   \log\log Y+C_5\sqrt{\log\log Y}.                 \tag{7}
$$
To justify this, truncate each order at $u_q=\lceil4\log Y/\log q\rceil$. In the independent model the truncated sum has mean at most $\log\log Y+O(1)$ by summing $1/(q-1)$ and variance $O(1+\log\log Y)$ by summing $\sum_{e\ge1}(2e-1)q^{-e}$ per site. The probability of reaching any cutoff is $O(Y^{-3})$. To apply these estimates with the middle-range weights, multiply the **same** upper polynomial of §2 for each middle pattern by the nonnegative square. The independent mean factors exactly. In the boundary error expand the square termwise, using that the indicators through order $u_q$ each have modulus norm at most $Y^5$. There are only $L^{O(1)}$ terms with coefficients $L^{O(1)}$, and their combined error is $O(n^{-1/(2d)} L^{O(1)})$. The upper estimate on the weighted centered square is thus $O(p(1+\log\log Y))$ in probability units. The sum of the last indicators similarly costs $O(pY^{-3})$ up to a negligible error. Chebyshev with $C_5$ sufficiently large proves the reduction.
* For the weights in §3 exclude any case of order at least two on an active side in the test range. This costs $O(n/Y)$ even without weights, by summing the single congruence counts of density $1/q^2$ on the cube. Here $2\eta<1/d$ suffices for the boundary error and $1/Y=o(p)$. This exclusion is unnecessary for §4.

By (6) some $z$ has retained weight at least $|U|p/4$. At a fixed positive distance the element $(x-z)\tau(x-z)$ is fixed. Hence nonsplit valuations and the sums on split pairs are fixed. If $z$ is nonintegral at either side of a pair, that side has prescribed order for every integral target, so both orders are determined. Orders on the other pairs are nonnegative. For $q>n^\eta$ they sum to $O(1/\eta)$ by the norm bound on $b_z(x-z)$, taking $b_z=Q$ in §4. Thus these pairs cost only a constant in the number of allocations. For $q\le Y$ the number is bounded by
$$
  \prod_{\text{such pairs}} (1+j_q)
       \le 2^{\sum j_q}
       \le (\log Y)^h\exp(O(\sqrt{\log\log Y})),
$$
where $j_q$ denotes the total on that pair in (7).

On the middle range, §4 fixes one order to zero at each active pair. In §3 each active order is zero or one, so the number of allocations is at most $2^N$ and $N$ itself is fixed by the radius. The weight $2^{-N}$ pays for every such allocation. For any fixed list of orders the ratios of the nonzero displacements are units of bounded conjugates by the slab restriction. There are only boundedly many such units by lattice counting. The total weight of any one radius is therefore $\ll(\log Y)^h\exp(O(\sqrt{\log\log Y}))$.

Dividing the retained weight by this bound gives
$$
                  D_z\gg n p\,(\log Y)^{-h}
                                       \exp(-O(\sqrt{\log\log Y})).
$$
Using §4 and $\log Y=s+O(1)$ proves (3) in the remaining range. For §3 use $\log Y=4W$ and (5). The first row gives (1), and the second gives a lower bound $nL^{-I(t)}W^{I(t)-h-1/2}\exp(-O(\sqrt{\log W}))$ up to a fixed factor, enough for (2).

## 6. Sharp exponents for sparse families in a square

Take $n=m^2$ and the grid $\mathcal B=\{0,\ldots,m-1\}^2$. For $v\in\mathbb Z^2$ let $N(v)$ count the distinct rational primes $p\equiv1\bmod 4$ in $L^4<p\le n^\eta$ dividing $|v|^2$, with all tests positive at zero. For any translate of a lattice square of side $\asymp m$, and $1/2\le u\le 1$,
$$
       \mathbb E_v u^{N(v)}\ll \exp((u-1)\lambda),\qquad
       \lambda=\sum_p (2/p-1/p^2)=W-\log W+O(1).                    \tag{8}
$$
Here the test at $p$ is the union of two lines modulo $p$. Formula (8) follows by the upper Bonferroni product in §2 with each local hit indicator multiplied by $1-u$, or by independently keeping each test with probability $1-u$ and averaging. The tile side for a selected prime is just $p$. The local factors are $1+(u-1)(2/p-1/p^2)$. The estimate holds also with any sufficiently large lower cutoff $Y$ and $\lambda=\log(L/\log Y)+O(1)$.

Choose $1/2<t<1$, allowing dependence on $n$, and prescribe
$$
                   \left\lfloor c_6 e^{J(t)\lambda}\right\rfloor
$$
arbitrary distinct grid pins. Keep all grid points $x$ with $N(x-z)\ge t\lambda$ for every prescribed pin. For each pin the discarded fraction is $O(e^{-J(t)\lambda})$ by (8) with $u=t$. Thus a sufficiently small fixed $c_6$ leaves at least half the grid, or any prescribed fixed fraction $\rho<1$ on decreasing $c_6$ in terms of $\rho$. Add the prescribed pins back to form $U$.

For each retained positive radius from $z$ before adding pins, every Gaussian representation of its squared radius belongs to $[-2m,2m]^2$, has the same $N\ge t\lambda$, and there are at least $2^N$ representations by unique factorization. Therefore the number of such radii is at most
$$
 \sum_{v\in[-2m,2m]^2\cap\mathbb Z^2}2^{-N(v)}1_{\{N(v)\ge t\lambda\}}
 \ \le\ (2t)^{-t\lambda}\sum_v t^{N(v)}
 \ \ll\ n e^{-I(t)\lambda}.
$$
The added pins cost at most their number in extra radii. For fixed $t$ these examples have $L^{J(t)+o(1)}$ pins with $D_z\ll n L^{-I(t)} W^{I(t)}$, giving the asserted sharp limiting exponents in (2). For the sharper assertion at the endpoint we combine these tests with small prime restrictions next.

## 7. Many exceptional pins in one congruence class

Use the same square. Let $M$ tend to infinity with $M\le n^{1-\theta}$ for fixed $\theta>0$. Put $Y=c_7\log M$ and $Q=\prod_{p\le Y,\ p\equiv1\bmod4} p$. The prime number theorem for the fixed progression $1\bmod4$ gives $\log Q=(1/2+o(1))Y$. Take $c_7>0$ sufficiently small that $M^{c_8}\le Q\le M^{1/4}$ for some $c_8>0$. Put $Z=\mathcal B\cap Q\mathbb Z^2$, so $|Z|\gg n/\sqrt M$.

For a displacement $v$ count the distinct split primes up to $Y$ dividing $|v|^2$ by $N_0(v)$. Keep the grid points satisfying
$$
              N_0(x)\ge \log s+\sqrt{\log s},\qquad s=\log\log M.
$$
This leaves a positive fraction. Indeed on complete squares of side $Q$ the summands are independent Bernoulli variables of means $2/p-1/p^2$, with total mean and total variance both $\log\log Y+O(1)=\log s+O(1)$. The bounded summands satisfy the Lindeberg condition, so the qualifying probability tends to the positive upper standard normal tail at one. The incomplete boundary is negligible. All of $Z$ is included, with the same convention at zero.

For $z\in Z$ the small tests on $x-z$ are identical to those on $x$. As in §6 count representations in the enlarged square. Taking $N$ on the disjoint range $Y<p\le n^\eta$ gives at least $2^{N_0+N}$ representations for each positive radius. By (8),
$$
 D_z\ll n\,2^{-\log s-\sqrt{\log s}}\sqrt{\log Y/L}
       \ll R\,s^{-\alpha}e^{-h\sqrt{\log s}} .
$$
This proves (4). The same construction makes every one of these pins support at most $D_z^k$ ordered length records of the star with $k$ leaves, even when injectivity is dropped for the leaves and all arms must have positive length.

### The matching correction in (1)

Set $M=n^{1/2}$ in the construction just given. Thus $s=W+O(1)$, and $Z$ has at least a power of $n$ points. The retained set has density bounded below by an absolute constant. For the middle tests of §6 use the lower cutoff $Y=c_7\log M$ of this construction and put
$$
 \lambda=W-\log W+O(1),\qquad
 t=1/2+D\,(\log W)^{1/4}/\sqrt W ,
$$
where $\lambda$ is the exact sum in (8) for the new range and $D>0$ is fixed. As in §6 choose $\lfloor c_6\exp(J(t)\lambda)\rfloor$ arbitrary pins **from $Z$**. This is possible since
$$
       J(t)\lambda=bW-(hD+o(1))H .
$$
Discard every point failing the middle test for any chosen pin. By (8) over the full square this costs at most $O(c_6 n)$ points, so a sufficiently small absolute $c_6$ leaves a positive density. Add back the chosen pins.

The small tests coincide at all the chosen pins. For each of them, the representation count in §6 before adding back pins now gains a further factor $2^{-\log s}$ in the upper bound. Since $I(t)=1/2+(D^2+o(1))\sqrt{\log W}/W$, this gives
$$
 D_z\ll n\,2^{-\log s}e^{-I(t)\lambda}+L^{O(1)}
      \ll R\, W^{-\alpha}\exp\big(-(D^2+o(1))\sqrt{\log W}\big).
$$
Taking $D^2>C$ proves the lower example for (1), with $C_0$ any constant greater than $hD$. The implied fixed density in this construction can be kept unchanged when varying $C$.

## 8. The correction term for a fixed grid density

In the square grid there is a sharper version of (1). Fix a density $0<\rho<1$, put $q_\rho=\Phi^{-1}(1-\rho)$ for the standard normal distribution function $\Phi$, and take $C>h q_\rho$. With $n=m^2$ as in §6, let $E_\rho(C)$ be the maximum over $U\subseteq\mathcal B$ of size at least $\rho n$ of the number of pins $z$ with $D_z<R/G_C(W)$. Then
$$
          \log E_\rho(C)=bW-
            \big(h\sqrt{C-hq_\rho}+o(1)\big)H.                       \tag{9}
$$
The formula holds both for pins restricted to $U$ and for pins anywhere in the plane. We give the details because simply applying Chebyshev in (7) obscures the dependence on $\rho$.

For the upper estimate take $\mathcal A=\mathcal B$ and $K=\mathbb Q(i)$. In §3 replace the shift of the lower endpoint $a_0$ above $\mu/2$ by $D\sqrt\mu\,(\log\mu)^{1/4}$, for fixed $D>0$, keeping interval width $\sqrt\mu$. Now
$$
 p=\exp(-\mu/2-(D^2+o(1))\sqrt{\log\mu}),\qquad
 \max w_z/p\le\exp(bW-(hD+o(1))H).
$$
Indeed throughout the interval the Poisson cost $j\log(2j/\mu)-j+\mu/2$ equals $(D^2+o(1))\sqrt{\log\mu}$ by Taylor expansion. Stirling's factor of order $1/\sqrt\mu$ cancels the interval width and the conditional block restrictions cost at most a constant factor. For any fixed $\gamma>0$, for sufficiently large constant $C_\gamma$ the argument of (6) gives total weight on $U$, averaged over the pins, at least $(\rho-\gamma)np$ when $|Z|\ge C_\gamma\max w_z/p$. Choose the lattice tolerance in terms of $\gamma$.

We show that for any fixed $\epsilon>0$ the discard in (7), with the new cutoff
$$
                   \log W+(q_\rho+\epsilon)\sqrt{\log W},
$$
has weight at most $(\rho-3\gamma)np$ per pin for sufficiently small $\gamma>0$. First count just the order-one indicators on individual sides up to $Y_0=c_9 L$ for a small fixed $c_9>0$, omitting pairs where the pin is nonintegral as before. **All** those indicators may be tested jointly with any of the middle patterns. In fact the rational product of primes up to $Y_0$ is at most $n^{1/20}$ on taking $c_9$ small, by the prime number theorem. Include this factor in the tile side in §2, leaving a power saving since the middle product is at most $n^{1/4}$. The local probabilities for any pattern therefore multiply by the independent probability of the chosen small-prime event, with the same arbitrarily small relative tolerance. This remains true for a residue set of any size at the small primes, by counting on complete tiles.

In that model the small count is dominated by the sum of independent Bernoulli variables on **all** these sides, with respective means $1/p'$ for split rational primes $p'\le Y_0$. The mean and variance are $\log W+O(1)$. By the central limit theorem its upper tail above $\log W+(q_\rho+\epsilon/2)\sqrt{\log W}$ tends to $1-\Phi(q_\rho+\epsilon/2)<\rho$. Take $\gamma$ smaller than one tenth of the gap between this limit and $\rho$, then make the lattice tolerance sufficiently small. The other contributions through $Y=L^4$, namely additional orders and the order-one indicators above $Y_0$, have weighted sum $O(np)$ per pin after truncation as in (7). Indeed their local means sum to $O(1)$ by the convergent prime power series and $\log\log Y-\log\log Y_0=O(1)$. Reaching any truncation costs $o(np)$ as before. Markov's inequality on the remaining margin $(\epsilon/2)\sqrt{\log W}$ costs $o(np)$. This proves the claimed discard on choosing $\gamma$ and the tolerance small enough.

The Gaussian units are finite so no slab condition is needed. The zero displacement, if present, costs at most one. After the other negligible exclusions of §5, some pin retains at least $\gamma np$ weight, yielding
$$
              D_z\gg R\,W^{-\alpha}\exp\left(
               -(D^2+h(q_\rho+\epsilon)+o(1))\sqrt{\log W}\right).
$$
Choose $D^2+h(q_\rho+\epsilon)<C$. This rules out a family of bad pins of the size used above. Letting $\epsilon$ decrease to zero and $D$ increase to $\sqrt{C-hq_\rho}$ gives the upper side of (9).

Conversely use the final construction of §7 with the small-prime condition $N_0(x)\ge \log s+(q_\rho-\epsilon)\sqrt{\log s}$. The surviving density before the middle tests tends to $1-\Phi(q_\rho-\epsilon)>\rho$. Choose $c_6$ small enough that the union bound still leaves at least $\rho n$ targets. Each prescribed pin now has
$$
 D_z\ll R\, W^{-\alpha}\exp\left(
                 -(D^2+h(q_\rho-\epsilon)+o(1))\sqrt{\log W}\right).
$$
Take $D^2+h(q_\rho-\epsilon)>C$ and approach the limiting value of $D$ from above. This proves (9).

## 9. The leading loss for any rooted graph in a dense square

The [prescribed root note](prescribed-root.md) and [typical pairs](typical-pairs.md) determine orders of logarithmic losses for several ranges of the square size. In the fixed positive density range we can give the leading coefficient for every graph, and transfer the exceptional count.

Fix a connected simple labeled graph $G$ with marked root, $v$ vertices, $k$ bridges, of which **$j$ have the root as an endpoint**. For $z\in U$, write $D_{G,z}$ for the number of ordered edge-length vectors of injective drawings on $U$ with root at $z$. Suppose $U$ is a positive-density subset of the square grid $\mathcal B$ of §6. Then
$$
 \begin{aligned}
 A_z&=n^{v-1}L^{-(k-j)/2}(D_z/n)^j,\\
 A_z\,(\log W)^{-O_G(1)} &\ll_G D_{G,z}\ll_G A_z.
 \end{aligned}                                                      \tag{10}
$$
Constants may also depend on the fixed density. The upper bound uses translation of each bridgeless component separately. After deleting all bridges, a component of size $u$ has $O_G(n^{u-1})$ records by recording differences from one of its vertices. The components have total exponent $v-1-k$. Each bridge at the root gives at most $D_z$ labels. Every other bridge gives $O(R)$ by the [Landau–Ramanujan estimate](https://mathworld.wolfram.com/Landau-RamanujanConstant.html), or (8) with a fixed lower cutoff and the representation count of §6.

For the lower bound first observe that at every grid pin
$$
                   D_z\gg n \exp(-h W-O(\sqrt W)).                   \tag{11}
$$
We give a normal approximation that will also determine the second term in the worst case. On the full grid, for $x\ne z$, let $V$ be the total number of rational split prime factors of $|x-z|^2$ with multiplicity. Let $N$ count its **distinct** split prime factors up to $T=n^{1/W^{1/4}}$. Uniformly over grid pins, both
$$
                 (N-W)/\sqrt W,\qquad (V-W)/\sqrt W
$$
converge in distribution to the standard normal.

Indeed $N$ is a sum of indicators with local probabilities $2/p-1/p^2$ for $p\equiv1\bmod4$ up to $T$. Their independent sum has mean and variance $W+O(\log W)$. For each fixed moment of order $\ell$, raw moments on the square agree with the independent ones to error $O_\ell(T^\ell n^{-1/2}(1+W)^\ell)$. Expand and tile for each term with side the product of its distinct primes, as in §2. The estimate holds if zero displacement is included with all hits, and dropping it costs at most $O(T^\ell/n)$ in the raw moment. The same comparison works after centering at $W$ and scaling by $\sqrt W$. Independent centered normalized moments tend to the Gaussian ones. In the expansion about the exact mean only terms with no singleton survive, each distinct index costs $O(1/p)$, and just the pairings contribute at leading order. Repeated indices between different pairs are negligible by $\sum p^{-2}<\infty$. This proves convergence by the method of moments since the normal law is moment determinate.

For $V-N$, primes above $T$ contribute $O(W^{1/4})$ deterministically by the norm bound. Below $T$ both Gaussian sides can occur together, at total expected cost $O(1)$ by summing $O(1/p^2)$. Additional powers of each side up to norm $n^{1/10}$ also have expected total $O(1)$ by summing $O(1/p^e)$ for $e\ge2$. A side reaching the first higher power has probability $O(n^{-1/10})$ since that modulus norm is at most $T n^{1/10}$ and can be tiled as before. A union bound over at most $2T$ sides gives $o(1)$ probability of any such event. Thus $(V-N)/\sqrt W$ tends to zero in probability. All error bounds hold for any sequence of pins.

If $|U|\ge\rho n$ for fixed $\rho>0$, a positive fraction of $U$ has $V\le W+O_\rho(\sqrt W)$ by the normal estimate. Each positive radius has at most $4\cdot2^V$ representations, proving (11).

Use (3) with $M=L^2$ to get $U_*\subset U$ missing $O(n/L^2)$ points such that every pin of $U_*$ sees $\gg R(\log W)^{-O(1)}$ radii into $U_*$. Here $s=\log(2W)$, and deleting the missing points costs at most their number of radii. By (11) even an arbitrary $z\in U$ sees at least $D_z/2$ radii into $U_*$.

Place the component containing the root and then proceed along the tree of components. For each component of size $u$ use the [prescribed bridgeless estimate](../separated-bridges/core-root.md) with all free positions in $U_*$, giving $\gg_G n^{u-1}$ internal records with the attachment vertex fixed and all previously occupied sites forbidden to the other vertices. Equivalently, in this grid one may use [prescribed root §4](prescribed-root.md) with bounded density loss, deleting the finitely many forbidden sites first and adjoining the attachment vertex. For each new bridge choose an unused target in $U_*$ in one way per distinct length. There are $\gg D_z$ lengths at the root, and $\gg R(\log W)^{-O(1)}$ elsewhere since all other vertices lie in $U_*$. At every stage distinct partial records remain distinct. Multiplication proves (10). The lower bound uses the cited bridgeless input, independently of the upper examples.

Two consequences follow.

* For fixed $0<\rho<1$ let $q_\rho=\Phi^{-1}(1-\rho)$ where $\Phi$ is the standard normal distribution function. For $n=m^2$, the minimum over $|U|\ge\rho n$ in the square and $z\in U$ satisfies
$$
 \log\left(\frac{n^{v-1}}{\min_{U,z}D_{G,z}}\right)
      =\left(\frac{k-j}{2}+jh\right)W+jh q_\rho\sqrt W+o(\sqrt W).     \tag{12}
$$
For every fixed $\epsilon>0$, at any pin at least a fixed positive fraction of $U$ has $V\le W+(q_\rho+\epsilon)\sqrt W$ by the full square estimate. This bounds the loss from above via (10) and the representation upper bound. Conversely, take $z=0$ and keep all points with $N\ge W+(q_\rho-\epsilon)\sqrt W$, adjoining zero. The normal approximation leaves at least $\rho n$ points. Each positive squared radius has at least $2^{W+(q_\rho-\epsilon)\sqrt W}$ representations in the enlarged square. Hence (10) bounds the loss from below with $q_\rho-\epsilon$ in place of $q_\rho$. Let $\epsilon$ decrease to zero. The logarithmic error in (10) is $O_G(\log\log W)=o(\sqrt W)$.
* If $j\ge1$, the log of the maximum number of pins in the set with
$$
   D_{G,z}< n^{v-1}L^{-k/2}W^{-j\alpha}\exp(-C_G\sqrt{\log W})
$$
is
$$
        bW-\big(h\sqrt{C_G/j-hq_\rho}+o(1)\big)H
$$
for $|U|\ge\rho n$ and $C_G/j>h q_\rho$. Indeed $(\log W)^{O_G(1)}=\exp(o(\sqrt{\log W}))$, so (10) transfers (9) with constants $C_G/j\pm\epsilon$ and one may let $\epsilon$ decrease to zero. Likewise for fixed $1/2<r<h$ the maximum count at threshold $n^{v-1}L^{-(k-j)/2-jr}$ is $L^{J(t)+o(1)}$ with $I(t)=r$, using nearby exponents as in §1.

These conclusions include a root incident to a bridge whose opposite endpoint has higher degree. Equation (10) applies at fixed positive density. See [the two-edge path argument](rooted-path.md) for the separate question of logarithmic orders in sparse squares.

## 10. Scope and checks

The exponents concern prescribed pins into a dense target in a fixed algebraic lattice. In particular the exceptional sets can be far too small to contradict any assertion about a positive proportion of the pins. The transition at $C=h q_\rho$ in §8 deserves further study. Can the optimum count be determined at this critical value? A second question is whether the pin bound for large families can be extended beyond fixed fields with the same dependence on the family size.

[Finite checks](check_exceptional_pins.py) · [Recorded output](exceptional-pins-results.txt). These test the weights, the two-site comparison, the exponential moment expansion, the simultaneous grid constructions and the upper product bound for rooted graphs. They cannot certify asymptotic estimates.
