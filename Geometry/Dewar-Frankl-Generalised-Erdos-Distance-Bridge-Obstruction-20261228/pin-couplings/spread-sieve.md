# A sieve using residue classes of maximum relative density

**28 December 2026 · AI-assisted proposed proof for independent review**

[Grid guide](README.md) · [Application to sharp pin sums](long-lifts.md) · [Checks](check_spread_sieve.py) · [Output](spread-sieve-results.txt)

## 1. Separate the small list from the other primes

Fix $\beta>0$. For $N$ large put
$$
       L=\log(2N),\quad T=L^{3/10},\quad B=T^{2.25},
                      \quad X=N^\theta .
$$
Take $\theta>0$ sufficiently small in terms of $\beta$. Use two integer boxes of dimension two, with sides of cardinality at least $N^{\beta/2}$, and subsets $E,F$ respectively of relative densities at least $e^{-2T}$. At each rational prime $B<p\le X$ allow two observations of each input in $\mathbb Z_p$. These are affine linear forms in the integer indices, each with at least one unit coefficient. They can differ across the two boxes. Write them as $\pi_{p,i}$, $i=1,2$, using the appropriate function for each input. No independence of the two forms at the same prime is required.

For any set $\mathcal P$ of primes in that range let $W$ test that $\pi_{p,1}(x)\ne\pi_{p,1}(y)\bmod p$ for all $p\in\mathcal P$. Put $\Omega=\prod_{p\in\mathcal P}(1-1/p)$. For an integer $q$ supported on $(B,X]\setminus\mathcal P$, let $A_q$ test agreement of $x,y$ modulo each $p^r\Vert q$ on **one** specified side per prime. Set $A_1=1$. All draws here are uniform and independent between the two inputs.


**Proposed sieve.** One can partition $F$ up to a remainder of at most $|F|/100$ into classes $F'$ of density at least $e^{-8T^2}$ in the second box. Each class has a set $J$ of at most $5T^2$ primes in $(B,\exp(200T^2)]$. The construction is independent of $E$ and $\mathcal P$. On $E\times F'$ define $W'$ to be the test $W$ with the additional exclusion of agreement on **either** side modulo each $p\in J$. Both observations of $y$ modulo each $p\in J$ are constant on $F'$. Let $D_{F'}$ be the event on $x$ that **any** of these additional agreements occurs. Then
$$
         \mathbb E W'\ge \Omega\left(\frac34-\Pr_E(D_{F'})\right).
                                                                         \tag{1}
$$
For any fixed $C_*>0$ and $1\le q\le e^{C_* T}$ as above we have
$$
                  \mathbb E W'A_q\ll_{C_*}\Omega/q .                       \tag{2}
$$
In fact the product is zero when $q$ meets $J$. We only need the loss in (1) small **on average**. This matters because there can be many different lists $J$. No estimate in this note requires the union of the lists to be short.

The support cutoff for Fourier analysis in the [one-band sieve](../pinned-604-additive-sets/sieve.md) alone would normally require primes larger than the inverse density. Here a bound for moments of the low frequencies on a full input box makes the small-prime threshold much smaller. The high frequencies still use the character Gram bound of that note and [Rank two](../pinned-604-additive-sets/rank-two.md). Those sieve arguments use the one-sided idea of [Price §§26–27](https://hexagonmath.org/2612.03581v1).

## 2. Extracting the classes

With at least $|F|/100$ sites remaining, call their set $F_0$. For moduli $l\le e^{200T^2}$ supported on $(B,X]$, prescribe the full vector of **both raw indices** modulo $l$. Include $l=1$. Let $C_l$ denote such an event. Maximize

$$
                   l^{2-1/T}\Pr_{F_0}(C_l).
$$
The maximum is at least one. The full box probability is at most $2/l^2$, by the Chinese remainder theorem (CRT) and direct counting of complete residue vectors modulo $l$. The bound for $F_0$ is at most $200 e^{2T}/l^2$. Thus $\log l\le 3T^2$ for large $N$. Output $F'=F_0\cap C_l$ with $J$ the prime divisors of $l$ and remove it. Its density meets the stated lower bound. Continue until the remainder is small enough.

For $s\le e^{150T^2}$ supported on $(B,X]\setminus J$ the comparison with $ls$ gives $\Pr_{F'}(C_s)\le s^{-2+1/T}$ for any full residue vector. Prescribing a single observation on one side per exact prime power of $s$ defines an event $A$ consisting of exactly $s$ such vectors by primitivity. Hence
$$
                       \Pr_{F'}(A)\le s^{-1+1/T}.                          \tag{3}
$$
An important feature is that $1/T$ tends to zero. In particular this bound costs only a constant factor on **any** modulus up to $e^{C_*T}$. The reserved range up to $e^{150T^2}$ is for controlling the sieve itself.

## 3. Fourier supports of the one-band polynomials

Apply the one-band sieve to $\mathcal P\setminus J$ with upper and lower polynomials $U,V$. Its normalized constant coefficients (means in the independent residue model) are between $0.9\Omega$ and $2\Omega$, as $\sum_{p\in J}1/p=o(1)$. Choose the fixed truncation parameter so the lower polynomial has mean at least $0.95$ times the independent passing probability. By decreasing $\theta$, the denominators are at most $N^{\beta/100}$.

For either polynomial $G$ expand in the scalar differences of the first observations. If $S$ is a nonempty prime support, $d_S=\prod_{p\in S}p$, the **whole** component at that support is

$$
           c_S\prod_{p\in S}
                 \left(1_{\pi_{p,1}(x)=\pi_{p,1}(y)\bmod p}-1/p\right),
                       \qquad |c_S|\le \Omega C^{|S|}.                     \tag{4}
$$
Indeed expand the bad event indicators as $1/p$ plus the centered terms. In a block meeting $S$, summing over supersets in that block costs at most $\prod(1+1/p)=O(1)$ by the bounded reciprocal sum of the block. The block mean of its upper polynomial is bounded below by a positive constant. For the error polynomial in the lower bound the replacement block can be one of the at most $|S|$ met blocks or an unmet block. In the latter case sum the bounded total ratios of block error means to upper means as in the one-band proof. This proves (4) and the bound $\Omega C^{|S|}/d_S$ on each individual Fourier coefficient. All constants are independent of the prime list.

We first treat the mean of $G A_q$ with $(q,\prod_{p\in J}p)=1$. We also treat $G1_D$ where $D$ is any fixed event on **$x$ alone**. For the latter application we will bound after taking the absolute value of the mean over $y\in F'$ of the low-frequency sum, and use a Gram estimate for $E$ with the extra indicator for high frequencies. We need no regularity of $D$.

### Supports with $d_S>e^{100T^2}$

Every individual coefficient of $G$ here is $O(\Omega e^{-50T^2})$ since $B\to\infty$. Multiplying by $A_q$ adds disjoint scalar frequencies with coefficients $1/q$. The projections of the joint frequency set onto **each** input block are injective, by primitivity and prime decomposition. Affine constants only give phases. All denominators are at most $N^{\beta/50}$ for large $N$ at fixed $C_*$.


For each projected frequency list the sum of squared Fourier averages of the uniform probability on a subset of relative density $\delta$ is $O(1/\delta)$. This still holds if a factor bounded by one is inserted in the averages. Indeed the Gram matrix of characters with the full-box probability normalization has diagonal one and absolute off-diagonal row sums $o(1)$, by $O(N^{3\beta/50})$ possible frequencies, separation at least $N^{-2\beta/50}$ in some coordinate and geometric summation in that coordinate. Apply the dual bound to the subset density function times the factor. Thus by Cauchy–Schwarz these supports contribute $O(\Omega e^{-40T^2}/q)$ in the mean of $G A_q$, or $O(\Omega e^{-40T^2})$ for $G1_D$.

## 4. Centered moments on small supports

For $1<d_S\le e^{100T^2}$ take the $y$-average of the product in (4) times $A_q$ and multiply by $c_S/\Omega$. Call the resulting function of $x$ alone $g_S$. By expanding the centered factors and using (3) on $q$ times each subproduct, we have
$$
               |g_S|\le C^{|S|}q^{-1+1/T} d_S^{-1+1/T}.                  \tag{5}
$$
For independent uniform residue vectors of $x$, it has mean zero at each $p\in S$ even fixing all other primes. The extra $q$ does not involve those primes.

Take $h=\lceil T\rceil$. We claim
$$
          \left\|\sum_{1<d_S\le e^{100T^2}} g_S\right\|_{L^{2h}(E)}
                             \ll T^{-0.12}q^{-1+1/T}.                       \tag{6}
$$
We give the moment count to make explicit the uniformity for growing support sizes. First work with independent uniform residue vectors. For a fixed $j=|S|\ge1$ expand the $2h$ moment of the sum at size $j$. In a surviving term each prime used among the $2hj$ slots occurs at least twice.

Order the $j$ distinct primes of each support, dividing by $(j!)^{2h}$. There are at most $(2hj)^{2hj}$ equality patterns of the slots. For a block of $b\ge2$ equal primes the sum of the prime weights in (5), even ignoring all distinctness and product restrictions, is
$$
             \sum_{p>B}p^{-b(1-1/T)}
                   \le C^b B^{-b(1/2-1/T)}
$$
by comparison with the integral over real numbers. Consequently the $2h$ norm at size $j$ is at most
$$
          \frac{q^{-1+1/T}}{j!}\left(C(2hj)B^{-1/2+1/T}\right)^j
            \le q^{-1+1/T}\left(C' h B^{-1/2+1/T}\right)^j .
$$
The final base is $O(T^{-1/8})$. Sum over $j$ by the triangle inequality.

Pass to the full box of $x$ before restricting to $E$. Each monomial before cancellation uses a modulus at most $q e^{200hT^2}=\exp(O(T^3))$. The joint law modulo this modulus differs from uniform in total variation by $N^{-\beta/2+o(1)}$, by counting residue vectors. There are at most $\exp(O(T^3))$ monomials since the squarefree product identifies each support. Their sup norms are at most $q^{-2h(1-1/T)}\exp(O(T^3))$. Thus the moment error, even after the $2h$ root, is negligible on the scale in (6). The restriction to $E$ costs at most $e^{2T/(2h)}$ in norm. This proves (6).

### Completion of the sieve

By (6) the nonconstant small supports in $\mathbb E G A_q$ cost $O(\Omega T^{-0.12}q^{-1+1/T})$. The constant support contributes at most $2\Omega q^{-1+1/T}$ in absolute value by (3) on fixing $x$. Taking $G=U$ proves (2), since $q^{1/T}\le e^{C_*}$.


With $q=1$ use $G=V$ multiplied by $1_{D_{F'}^c}$. This polynomial times the indicator minorizes $W'$ pointwise. The constant term contributes at least $0.9\Omega(1-\Pr_E(D_{F'}))$. The small supports still cost $O(\Omega T^{-0.12})$ by (6) and Hölder, and the large ones satisfy the estimate with the indicator in §3. This proves (1) without a separate analytic error for each prime of $J$.

## 5. A log score below the sieve

Suppose $B<Y\le e^{C_* T}$, all tests in $\mathcal P$ are above $Y$, and sum over any set of primes in $(B,Y]$. At each prime let $h_p=\lceil 2\log Y/\log p\rceil$ and count each side once. We have
$$
  \mathbb E_{E,F'} W'\sum_{p,i}(\log p)
       \sum_{j=1}^{h_p}
      1_{\pi_{p,i}(x)=\pi_{p,i}(y)\bmod p^j}
                     \ll_{C_*}\Omega\log Y.                               \tag{7}
$$
Also the $W'$-weighted probability of reaching any cap $h_p$ is $O_{C_*}(\Omega/Y)$.

Indeed the primes of $J$ contribute nothing. Apply (2) with $3C_*$ to the other powers and sum using $\sum_{p\le Y}(\log p)/p\ll\log Y$ and $p^{-h_p}\le Y^{-2}$. The constants in these bounds are uniform in any further decrease of $\theta$ with the sieve truncation parameter held fixed.

For using only an upper bound without imposing any new exclusions, note that the mean of $W$ on $E\times F'$ is $O(\Omega)$ by $U$ at $q=1$. The stronger test in (2) is important to handle auxiliary moduli that might contain an exposed prime. Dense residue classes can invalidate the naive estimate without this precaution. The [application](long-lifts.md) controls the cost of (1) using entropy over changes in the global label set.

[The script](check_spread_sieve.py) and [saved output](spread-sieve-results.txt) test the extraction inequality, the support cancellation and the agreement tests in small product models. They do not verify the asymptotic bounds.
