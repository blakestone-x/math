# Pinned distances on sparse planar arithmetic rectangles

27 December 2026 · Proposed proof for independent review

Let $P$ be an arbitrary subset of size $n$ in
$$
 R=\{a v+b w:0\le a<m_1,\ 0\le b<m_2,\ a,b\in\mathbb Z\},\qquad N=m_1m_2,
$$
where $m_1,m_2$ are positive integers and $v,w$ are independent over $\mathbb R$. Write $K=N/n$, $T=\log K$, $L=\log(2n)$, and
$$
 E(P)=\#\{(a,b,c,d)\in P^4:a+b=c+d\}.
$$
The generators, aspect ratio and density may all vary. The results below concern sufficiently large $n$ and $K$. For bounded $K$ use the [dense argument](../pinned-604-additive-sets/rank-two.md). Let $D_x(P)$ count the different positive distances from $x$ into $P$.

**Sparse theorem.** For each fixed $0<\gamma<1/2$ there are constants $c_\gamma>0$ and $C_\gamma$ such that if
$$
  T\le c_\gamma\sqrt{\log N},\qquad
  E(P)\le n^3\exp\left(-C_\gamma\,\frac{T}{\log T}\right),
$$
then
$$
 \boxed{\displaystyle \sum_{x\in P}D_x(P)\gg_\gamma
                 n^2\frac{T^{1/2-\gamma}}{\sqrt L}.}                 \tag{1}
$$
In particular this applies if $K\to\infty$, $T=o(\sqrt{\log N})$ and $E(P)\le n^3/K^\epsilon$ for **any** fixed $\epsilon>0$. The conclusion gains an unbounded factor over the conjectured universal pinned scale in this regime.

**Large discriminant.** Normalize by a similarity to $v=1$, $w=z$. If $z$ is imaginary quadratic with absolute field discriminant $\Delta$ satisfying $\log\Delta\ge C_* T$ for a sufficiently large absolute constant $C_*$, then
$$
                   \sum_{x\in P}D_x(P)\gg n^2\sqrt{T/L}              \tag{2}
$$
without any energy hypothesis, provided $T\le c_*\sqrt{\log N}$ with a sufficiently small absolute $c_*$. For $z$ outside imaginary quadratic fields, all pins in $R$ already have a linear count into $P$.

The proof uses the [one-band sieve](../pinned-604-additive-sets/sieve.md) and the elementary reductions and uniform reciprocal sum in [rank two](../pinned-604-additive-sets/rank-two.md), abbreviated RT. The latter sum uses the argument of [Price v1, §23](https://hexagonmath.org/2612.03581v1). The global ordinary-distance claim, its inverse theorem and the large-scale compression arguments are unnecessary here.

A [second argument](sparse-structure.md) shows that failure of (1) forces $\log\Delta=O_\gamma(T/\log T)$ and additional restrictions on the lattice and the point set.

The main issue is that excluding every small split prime can lose almost all pairs in a sparse set. We bound the information needed to describe the low-prime orders of typical displacements. The surviving rotations then form a small list. A third-order uniformity bound for the sieve majorant allows the cost of these rotations to be estimated from additive energy even when the sieve density is very low.

## 1. Reduction and residue model

Use the initial reductions of RT. If each length has at most four displacement vectors, counting directly suffices. Otherwise $z$ is imaginary quadratic, $\Delta\ll N^8$, and
$$
 \mathfrak a=\mathcal O+\mathcal O z,\qquad
 J(d)=(d)\mathfrak a^{-1},\qquad N J(d)\ll N^{10}
$$
for every nonzero displacement $d$, where $\mathcal O$ is the full ring of integers of $\mathbb Q(z)$ and $N J$ denotes ideal norm. If the shorter side is $\le N^{1/3}$, the factorization argument for short rectangles in RT bounds the collision count of **all** displacement vectors by $O(N+N^{2/3+o(1)})$. In fact, the contributions from different absolute second coordinates alone cost $N^{2/3+o(1)}=o(n)$ under our density assumption. At any fixed pin the remaining comparisons cost at most $4n$, so all such pins have a linear count. We may therefore take $\min m_i>N^{1/3}$.

Identify the coefficient rectangle with a subset of $\mathbb Z^2$. Use the same notation for points and coefficient pairs. For each split rational prime $p$, each of its two prime ideals $\mathfrak p$, and $j\ge1$, the condition $\mathfrak p^j\mid J(d)$ means that $d$ belongs to the kernel of a surjective linear map
$$
                  \phi_{\mathfrak p,j}:\mathbb Z^2\to\mathbb Z/p^j .
$$
At zero use the kernel condition itself. The kernels are nested in $j$. These facts hold for nonmaximal generator orders as well, by the fractional ideal argument of RT. We will always treat the two prime ideals separately when invoking independence at distinct primes.

At fixed length all ideal orders are fixed outside split primes. At a split prime the two orders have fixed sum, because $J(d)\overline{J(d)}$ is fixed. The ratio of two equal-length vectors has modulus one and is determined up to at most six units by the difference of the orders. All comparisons of arms below are at the same pin.

## 2. A low-prime mean bound at decreasing density

For a list of primes $p\le Z$ with one chain of the above maps per prime, write
$$
 H_p=\lceil\log Z/\log p\rceil,\qquad
 f_{p,j}(x)=\Pr_{y\in P}(\phi_{p,j}(x)=\phi_{p,j}(y)),\qquad
 D_{p,j}=\mathbb E_{x\in P}f_{p,j}(x).
$$
These are functions on residues and probabilities for independent uniform points of $P$. In particular $f_{p,j}\le f_{p,1}\le\sqrt{D_{p,1}}$. Put $g_p(x)=\log p\sum_{j=1}^{H_p}f_{p,j}(x)$ and $M_p=\mathbb E_P g_p$.

Here and below all constants in an $O(\ )$ bound on a mean are numerical unless stated otherwise. For any fixed $B\ge1$ assume $\log Z\le B T$. For $T\le c_B\sqrt{\log N}$ with sufficiently small $c_B$ we claim
$$
                       \sum_{p\le Z} M_p\ll T+\log Z .                \tag{3}
$$
Further, suppose $a\ge1$ and for every listed prime
$$
                      a(\log p)\sqrt{D_{p,1}}\le 1/4.
$$
Then, provided $a\log Z\le BT$ and with the same convention on $c_B$,
$$
                        \sum M_p\ll T/a+\log Z .                     \tag{4}
$$
We give the details to control the dependence on the density.

Under uniform residues modulo $p^{H_p}$ in each coefficient, $\mathbb E f_{p,j}=p^{-j}$. If $b(\log p)\sqrt{D_{p,1}}\le1/4$ then
$$
          \mathbb E_{\rm unif} e^{b g_p}\le 1+C b\log p/p .
$$
Indeed telescope the product of the exponentials through $j$, using $e^x-1\le xe^x$ for $x\ge0$. The $j$-th contribution is at most $b(\log p)e^{j/4}p^{-j}$. This proves the local bound for (4) with $b=a$.

For (3) take $b=1/4$. If the smallness condition fails, the same telescoping with $p^{j/4}$ in place of $e^{j/4}$ gives an excess at most $C b(\log p)p^{-3/4}$. Here $D_{p,1}>1/(\log p)^2$, so this excess is at most $b M_p/8$ for all sufficiently large $p$. Absorb the bounded primes by increasing $C$. In both applications, for a set $I$ of primes and fully independent uniform residue variables we have
$$
   \log\mathbb E_{\rm ind} \exp(b\sum_{p\in I}g_p)
        \le C_0 b\log Z+\frac b8\sum_{p\in I}M_p,                    \tag{5}
$$
using the elementary bound $\sum_{p\le Z}(\log p)/p\ll\log Z$. For (4) the last term can be omitted.

If the asserted estimate fails, choose a shortest initial list $I$ whose $b\sum M_p=W$ reaches $C_1(T+b\log Z)$, for a sufficiently large numerical $C_1$. Since $M_p\le2\log Z$, we still have $W\le(C_1+2)(T+b\log Z)$. Put $k=\lfloor W\rfloor$. Every monomial of $(b\sum_{p\in I}g_p)^k$ is nonnegative and involves a product of distinct moduli at most $Z^{2k}\le N^{1/10}$ by choosing $c_B$ small. Uniform averaging on the whole rectangle therefore bounds the mean of each monomial by twice its independent-residue mean, by direct counting in the two coordinates and the Chinese remainder theorem. Restriction to $P$ costs at most $K$. Jensen and (5) yield
$$
 W^k\le 2K\,k!\exp(C_0 b\log Z+W/8).
$$
Since $\log(W^k/k!)\ge W-O(\log(W+2))$ by Stirling, this is impossible for $C_1$ sufficiently large. This proves (3) and (4).

## 3. Sieve at the high primes and joint moment transfer

Write $Y_0=K^{100}$ and fix $X=N^\theta$, with sufficiently small absolute $\theta>0$. Use a cutoff $Y_0\le Y\le X$ and at every split $Y<p\le X$ forbid positive order at a fixed one of the two ideals. Let
$$
        \Omega=\prod_{\rm tested}(1-1/p)
$$
and use the upper polynomial $U$ and lower polynomial from the one-band sieve. The high-prime indicators are applied to the difference $d$. We record the precise bounds used here.

* The minorant has mean at least $0.9\Omega$, and $U$ has mean $\mu\in[\Omega,2\Omega]$ under uniform independent residues. All nonconstant Fourier coefficients of either polynomial are $O(\Omega/Y)$. Every frequency denominator divides a product of tested primes of size at most $N^{1/1000}$.
* In expanding $U$ as a signed sum of products of bad-event indicators, there are at most $N^{1/1000}$ terms with coefficients of absolute value one. Indeed there is at most one term per squarefree product, and the blockwise Bonferroni degree bounds in the cited sieve give this product cutoff by choosing $\theta$ small. The cutoffs in the minorant can be met simultaneously.

For a nonnegative trigonometric polynomial $B(d)$ of mean $b_0$ on the low primes $p\le Y$, with individual frequency denominators at most $N^{1/100}$, we have
$$
 \mathbb E_{x,y\in P}U(y-x)B(y-x)
    = \mu\,\mathbb E_{x,y\in P}B(y-x)+ O(\Omega b_0 K/Y).             \tag{6}
$$
Indeed all coefficients of $B$ are bounded by $b_0$ and the two prime supports are disjoint. After subtracting $\mu B$, all remaining coefficients are $O(\Omega b_0/Y)$ by uniqueness of frequency decomposition. The squared Fourier sums of $P$ over the distinct frequencies, of denominators at most $Q=N^{1/50}$, sum to $O(Nn)$ by the Gram calculation of RT. In detail, there are $O(Q^3)$ frequencies separated in some coordinate by $Q^{-2}$, and off-diagonal Gram entries on the rectangle are $O(NQ^2/\min m_i)$ by geometric sums. This proves (6). The minorant with $B=1$ yields at least $0.8\Omega n^2$ passing nonzero arms for large $n,K$, whenever $\Omega\gg 1/\sqrt L$.

Use both ideals over all split $p\le Y$, truncated at $H_p=\lceil\log Y/\log p\rceil$. First remove arms hitting either side to order at least $H_p$. The unweighted probability for one such event is $O(K/p^{H_p})$ by holding one endpoint fixed, then using the full rectangle for the other. As $\sum_{p\le Y}p^{-H_p}\ll Y^{-1/2}$ by splitting at $\sqrt Y$, (6) on the sum of the indicators shows that this deletion costs $o(\Omega n^2)$ as $K\to\infty$. Here $p^{H_p}\le Y^2\le N^{1/100}$, as required.

On the remaining arms let the small-part score be the total log norm of the split part of $J(d)$ over $p\le Y$. Its unweighted expectation, with orders truncated at $H_p$, is $O(\log Y)$. To see this, first take $p^j\le Y_0$ and use (3) at $Z=Y_0$, once per side. For all terms $Y_0<p^j\le Y^2$, the mean under independent uniform residues of the weighted sum is $O(\log Y)$. At any nontrivial frequency its coefficient is at most
$$
                    \sum_{j:p^j>Y_0} O(\log p/p^j)
                           \ll (\log Y_0)/Y_0 ,
$$
because that frequency is supported at a single prime, the local kernel has density $p^{-j}$, and $\log p/p$ decreases for $p>e$. The Gram calculation above gives a total error $O(K(\log Y_0)/Y_0)$. Finally (6) applied to the whole truncated score gives
$$
        \mathbb E_{x,y\in P} U(y-x)\cdot\text{truncated score}
                          \ll\Omega \log Y .                          \tag{7}
$$
The constant here is independent of $Y$ in its stated range. This joint estimate avoids a factor $K$ on all the small-prime tests.

## 4. Growing discriminant

Let $\xi>0$ be an absolute constant sufficiently small that $Y=\Delta^\xi\le X$ and the Markov bound below holds. Choose $C_*$ so $Y\ge Y_0$ whenever $\log\Delta\ge C_*T$. By the uniform split-prime sum in RT,
$$
                        \Omega\gg_\xi\sqrt{\log Y/L}.
$$
After the high tests and the preceding deletions, (7) leaves $\gg\Omega n^2$ pairs with small-part score at most $(\log\Delta)/3$, since its threshold is $(\log Y)/(3\xi)$. At any given radius group by the orders above $p>X$ at bounded cost, as the total number of those prime factors with multiplicity is bounded by the ideal norm bound. The high-prime orders are determined by the fixed sum and the test. For two surviving displacements $d,d'$ of a group, the ratio $u=d'/d$ thus has denominator ideal norm $b\le\Delta^{1/3}$. Then $bu$ is integral, of absolute value $b<\sqrt\Delta/2$ for large $\Delta$. A nonreal integer of this field has imaginary part of absolute value at least $\sqrt\Delta/2$, so $u=\pm1$. Dividing by bounded multiplicity proves (2).

## 5. Compressing the low-prime order lists

Now $\log\Delta<C_*T$ and we take $Y=Y_0$. Again $\Omega\gg\sqrt{T/L}$ with an absolute constant. By (7) retain $\gg\Omega n^2$ passing arms of small-part score $\le C_2 T$ with $C_2$ absolute. Put
$$
        a=\log T,\qquad Z=\exp(BT/\log T)
$$
where $B$ is a sufficiently large constant depending on $\gamma$. In particular $Z<Y$ for large $K$. At a fixed radius the total number of order allocations over $Z<p\le Y$ is at most $2^{C_2T/\log Z}\le T^\gamma$, choosing $B\ge C_2(\log2)/\gamma$. Include the orders above $X$ in this grouping, at a further bounded factor. Thus in each pin-radius class there are $O_\gamma(T^\gamma)$ groups, within which **all** orders over $p>Z$ coincide. For the intermediate primes the count uses that each sum $h$ of two orders permits at most $1+h\le 2^h$ allocations.

We claim that a further deletion leaving $\gg\Omega n^2$ arms ensures that the number of different order lists over the split $p\le Z$ **over all arms together** is
$$
                  \le \exp\left(C_3 \frac{T}{\log T}\right),           \tag{8}
$$
where $C_3$ can depend on $\gamma$. For the next estimates use the shorter truncation $H_p=\lceil\log Z/\log p\rceil$.

Handle each ideal side separately. For $p\le T^{1/2}$ the number of possible lists is already $\exp(O(\sqrt T\log T))$ by the score bound. For larger $p\le Z$ call a side heavy if $D_{p,1}\ge p^{-1/4}$. On those sides write $D_p=D_{p,1}$ and use
$$
 g'_p=(\log p) f_{p,1}/\sqrt{D_p},\qquad M'_p=(\log p)\sqrt{D_p}.
$$
We have $\sum_{\rm heavy} M'_p\ll T$ by the moment argument of §2. Indeed $g'_p\le\log p$, and for $b=1/4$ the uniform exponential moment has excess at most
$$
 b(\log p)p^{-3/4}/\sqrt{D_p}\le b M'_p p^{-1/2},
$$
using $e^x-1\le xe^x$ and the uniform mean of $f_{p,1}$. This gives (5) with $M'_p$, so the identical positive-moment comparison applies. Consequently $\sum_{\rm heavy}\sqrt{D_p}\ll T/\log T$.

Now charge $\log(1/D_p)$ whenever a heavy side is hit at least once. The unweighted expected charge is
$$
                \sum_{\rm heavy} D_p\log(1/D_p)\ll T/\log T .
$$
The independent-residue mean is $O(\log Z)$ since $\log(1/D_p)\le(\log p)/4$. Apply (6) and Markov, keeping the charge of each remaining arm at most $O_B(T/\log T)$. The possible sets of positive entries have cardinality at most
$$
             \exp(O_B(T/\log T))\prod_{\rm heavy}(1+D_p)
                      \le\exp(O_B(T/\log T)),
$$
by summing the exponential of minus the charge. The sum of all the heavy orders is $O(T/\log T)$ by the score bound and $p>\sqrt T$. The number of ordered compositions of that many units costs another factor $\exp(O(T/\log T))$.

On the remaining sides, $a\log p\sqrt{D_{p,1}}\le(\log T)\log p\, p^{-1/8}\le1/4$ for large $T$. The maximum of the latter expression over this range occurs at the lower end. By (4), the sum of the truncated mean scores on those sides is $O_B(T/\log T)$. Apply (6) with the corresponding truncated score. Its independent-residue mean is $O(\log Z)$, so Markov leaves $\gg\Omega n^2$ arms whose truncated score on these sides is $\le C_4\log Z$, for a fixed $C_4$.

If an order reaches $H_p$ here, the truncation counts at least $\log Z$ for that prime. Thus at most $C_4$ entries can reach the threshold. Their names and actual orders can be specified in $\exp(O_B(\log Z+\log T))$ ways, by the full score bound. No deletion of these entries is needed. Every other order on this side can be specified by a single integer $\prod p^{j_p}\le Z^{C_4}$. This proves (8).

For any two arms in the same group, their displacement ratio is determined up to at most six choices by their two lists. Thus there is a common set $\mathcal U$ of ratios of size at most six times the square of (8). To prove the claim on pins we now charge each nonidentity ratio to a triple in $P$.

## 6. The sieve in three-term correlations

This step prevents any loss of the factor $\Omega$ when counting triples. We include the uniformity argument explicitly. Set
$$
 G=\mathbb Z/(32m_1)\times\mathbb Z/(32m_2),\qquad
 F(d)={\bf1}_{R-R}(d)(U(d)-\mu)
$$
using integer representatives of differences. For a real function $f$ on $G$ write
$$
 \|f\|_{U^r}^{2^r}
   =\mathbb E_{d,h_1,\ldots,h_r\in G}
                 \prod_{\nu\in\{0,1\}^r} f(d+\nu\cdot h).
$$
We use $r=2,3$. The second norm to the fourth power equals the sum of fourth powers of moduli of the probability-normalized Fourier coefficients, by orthogonality. The third norm to the eighth power equals the mean over $h$ of $\|f(\cdot)f(\cdot+h)\|_{U^2}^4$. We claim
$$
                           \|F\|_{U^3}\ll \Omega Y^{-1/8}.          \tag{9}
$$

Only cubes having every vertex in $R-R$ contribute. They lift uniquely to integer cubes with $d\in R-R$, $h_i\in 2(R-R)$ and $d+\nu\cdot h\in R-R$ as integer vectors, since the ambient sides are $32m_i$. The condition on the eight integer scalar coordinates is membership in a fixed-complexity polytope of side scales $O(m_i)$. Replace the average of each expanded term on this region by the fraction occupied by the region times its independent-residue mean at the primes of the term. The error for a term of modulus $q$ and absolute value at most one is $O(q/\min m_i)$. Indeed tile by coordinate cubes of side $q$ in $\mathbb Z^8$. Only boundary cubes contribute error. Each lies in a strip of width $O(q)$ at one of boundedly many faces, of relative size $O(q/\min m_i)$ by counting along a coordinate with coefficient one. One may use the region's actual lattice count for the common fraction. The expansion of the product of eight copies of $U-\mu$ has $O(N^{8/1000})$ terms with bounded coefficients and moduli at most $N^{8/1000}$. The total error is $O(N^{-0.3})$.

In the independent model, at one tested prime the eight bad-event indicators are pairwise independent. The forms $d+\nu\cdot h$ for two different vertices are jointly uniform by a coordinate in which the two vertices differ, and the local test is surjective. In a block of the Bonferroni polynomial, for any $t\le8$ specified vertices the expectation of their product of upper block polynomials is
$$
                \mu_j^t + O\left(\sum_{p\ {\rm in\ block}}p^{-2}\right),
$$
where $\mu_j$ denotes the upper block mean. To see this, compare to a model with independent copies at the different vertices. In the expanded products every prime used at a single vertex contributes $1/p$ in either model, and one used at two or more vertices contributes at most $1/p^2$ in either. The sum of absolute costs of terms having a repeated prime is at most
$$
     2\sum_p (2^8/p^2)\prod_{q\ne p}(1+8/q+2^8/q^2)
                      \ll \sum_p p^{-2}
$$
within the block, because its reciprocal sum is bounded. Discarding all degree restrictions here is an upper bound.

The upper block means are bounded below by an absolute constant, since they majorize the block survival indicator. Multiplication over the blocks gives $\mu^t(1+O(1/Y))$ for the joint expectation on any $t$ vertices. In the centered product the constant terms cancel. The resulting upper bound $O(\mu^8/Y+N^{-0.3})$ proves (9).

**Transfer to triples.** For any fixed complex $u$ of modulus one let
$$
     T_u=\#\{x,y\in P:x+u(y-x)\in P\}.
$$
Then
$$
 \sum_{x,y\in P} U(y-x)\,{\bf1}_P(x+u(y-x))
          =\mu T_u+O(\Omega N^2 Y^{-1/8}).                           \tag{10}
$$
The multiplication by $u$ acts on the actual plane. It need not induce a map on $G$.

For the error $S$ insert $F(y-x)$ and apply Cauchy–Schwarz in the third point $b=x+u d$ with $d=y-x$, obtaining
$$
 |S|^2\le n\sum_{b\in\mathbb C}
     \left|\sum_{d\in R-R} 1_P(b-u d)1_P(b+(1-u)d)F(d)\right|^2 .
$$
Only finitely many $b$ occur. Expand with $d'=d+h$. For a nonzero contribution, $h\in 2(R-R)$ and $uh\in R-R$. Write $x=b-u d$. For such fixed $h$ the inner correlation is
$$
       \sum_{x,d\in G} f_h(x) g_h(x+d) F(d) F(d+h),
$$
where $f_h(x)=1_P(x)1_P(x-u h)$ and $g_h(y)=1_P(y)1_P(y+(1-u)h)$. These may be defined on the finite group by taking zero off $P$ in their first argument and using actual translations in the other. There is no wrap on the relevant differences by the choice of the ambient sides. Distinct $h$ in this sum are distinct in $G$. By Fourier expansion and Cauchy–Schwarz on the two functions of absolute value at most one, the last expression has absolute value at most $|G|^2\|F(\cdot)F(\cdot+h)\|_{U^2}$, since the largest Fourier coefficient is bounded by this norm. Extend the nonnegative bounds to all $h\in G$ and use the fourth moment identity. We obtain $|S|^2\le n|G|^3\|F\|_{U^3}^2$, proving (10). This argument works equally for very unequal side lengths.

## 7. Conclusion

For $u\ne1$, given the output of $(1-u)x+uy$ in $P$, Cauchy–Schwarz gives
$$
                  T_u^2\le n E(P).
$$
Indeed the squared representation sum of this two-term linear form is the mixed difference energy of $(1-u)P$ and $uP$, bounded by $E(P)$ by Cauchy–Schwarz and invariance under both nonzero complex scalars.

Count paired surviving arms at a common pin within a group of §5. The diagonal has size $O(\Omega n^2)$ by (6). Every other ordered comparison has a unique $u\in\mathcal U\setminus\{1\}$, so by (10) their total is at most
$$
      C\Omega n^2 |\mathcal U|
                  \left(\sqrt{E(P)/n^3}+K^2 Y^{-1/8}\right)
                      =o(\Omega n^2)
$$
when $C_\gamma$ in the hypothesis is chosen sufficiently large compared with $C_3$. All these comparisons count at most once for a given $x,y,u$, since the second target is determined. Thus $\gg\Omega n^2$ pin-radius-group triples are attained, by Cauchy–Schwarz or deletion. There are at most $O_\gamma(T^\gamma)$ group labels for each pin and radius. This proves (1).

**Scope and consequence.** In a sequence violating the conjectured pinned order in these rectangles with $T=o(\sqrt{\log N})$ and $K\to\infty$, every subset of fixed positive relative size would have normalized additive energy at least $\exp(-O(T/\log T))$. Indeed take any fixed $\gamma$ in (1) and use the subset as the point set, noting that its $T$ increases only by a bounded amount. This lower bound can still tend to zero. The argument does not establish the sharp pinned result on sparse subsets having this much additive energy. For a sequence with $T=o(\sqrt{\log N})$, $K\to\infty$ and a fixed power saving $E(P)/n^3\le K^{-\epsilon}$, (1) holds on every fixed positive-density subset with the same $\gamma$ for large $K$. The [standard assembly argument](../pinned-604-additive-sets/extensions.md), §4, then yields the corresponding gain $T^{(1/2-\gamma)b}$ over the universal scale for any fixed tree with $b$ edges, and for any fixed connected simple graph with $b$ bridges using the additional bridgeless drawing input. In the same range $T=o(\sqrt{\log N})$ the hereditary conclusion holds in (2) with large-discriminant hypothesis strengthened, for instance to $\log\Delta\ge2C_* T$.
