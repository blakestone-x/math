# Pinned distances with arbitrary local congruence restrictions

27 December 2026 · Proposed proof for independent review

## 1. The statement

Identify the plane with $\mathbb C$ and the integer grid with $\mathbb Z[i]$. Fix $0<\epsilon,\delta<1$. Let $Q\le m^{1-\epsilon}$ be any positive integer. For **each** exact prime power $p^k\Vert Q$ choose an arbitrary nonempty set
$$
               S_p\subset \mathbb Z[i]/p^k\mathbb Z[i].
$$
Let $B$ consist of the Gaussian integers in $[0,m)^2$ satisfying all these restrictions. Take **any** $P\subset B$ of size $n\ge\delta |B|$, $n\ge2$. The moduli, exponents and allowed sets can all vary. They can make $P$ polynomially sparse in the square.

Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$. We propose
$$
       \boxed{\displaystyle
       \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta}
                        n^2/\sqrt{\log(2n)}.}                     \tag{1}
$$
The conclusion is invariant under similarity. There is no additive energy hypothesis. We allow any relation between the two coordinates at each prime. The **product across different primes** is important. For a general set of residues modulo $Q$, the result requires the stated relative density in such a product.

The proof uses the elementary [one-band sieve](../pinned-604-additive-sets/sieve.md), the path and height arguments of [Two rotations, §§4–5](../pin-fibers/sparse-structure.md) and the classical Mertens estimate for primes $1\bmod 4$. It does not need the proposed general ordinary-distance or polylogarithmic pinned theorems. Restrictions close to additive cosets allow a sieve. At restrictions far from cosets most rotations lose a definite fraction, and a rotation changing an ideal order has its own local cost.

## 2. Three facts about a local restriction

At a split prime $p\equiv1\bmod 4$ identify the local ring with two copies of $\mathbb Z_p$ by the two roots of $-1$. One can equivalently count residues at sufficiently high finite powers. An integral displacement has two orders whose sum is the order of its squared length. Multiplication by a Gaussian rational rotation $u$ of absolute value one has multipliers $(a,a^{-1})$ in these coordinates.

Let $S=S_p$ be the allowed residue set modulo $p^k$ and use its full lift at higher powers. All probabilities here use independent uniform $x,y$ in that lift. Put $z=x+u(y-x)$, counting a success only when $z$ is integral and belongs to the lift. Let
$$
             d(S)=\min_H |S\mathbin{\triangle}H|/|S|
$$
where $H$ ranges over additive cosets modulo $p^k$, including singletons.

**Unit action.** When both $u$ and $1-u$ are invertible at $p$, the success probability is at most $1-cd(S)$ for an absolute $c>0$.

Indeed, if it is $1-\eta$, Cauchy–Schwarz applied to the sum of the two independent dilates gives additive energy of $S$ at least $(1-\eta)^2|S|^3$. Here the mixed energy is at most the geometric mean of the two equal energies, by counting differences. Write $w(g)=|S\cap(S+g)|/|S|$. Then $\sum w=|S|$ and $\sum w(1-w)\le2\eta |S|$. For $\eta<10^{-3}$, $D=\{w>0.9\}$ has size at least $(1-20\eta)|S|$ and $D-D\subset\{w>0.8\}$ by the triangle inequality for symmetric difference. Thus $|D-D|<1.5|D|$. This makes $D-D$ a subgroup. Indeed every $a-b$ with $a,b\in D$ has more than $|D|/2$ representations by intersecting $D-a$ and $D-b$ inside $D-D$. Two such differences can be added by choosing a common middle point. On this subgroup $\sum(1-w)\le 2.5\eta |S|$, so its size is at most $(1+2.5\eta)|S|$. At least $1-20\eta$ of all differences of $S$ lie in it. Some coset therefore contains at least $(1-20\eta)|S|$ elements of $S$. This proves the assertion, including larger $\eta$ by $d(S)\le1$.

**Change of orders.** Suppose $|\operatorname{ord}_p a|=r>0$. For any restriction $S$, success costs a factor at most $p^{-r}$. More precisely its probability equals
$$
      p^{-r}\Pr_{y,z\in S}\{x=A y+(1-A)z\in S\},
        \qquad A=-u/(1-u),                                       \tag{2}
$$
where the new inputs are uniform and independent. Both coefficients of $x$ are integral, and $\det(1-u)$ has $p$-adic absolute value $p^r$. For fixed $y$, changing $x$ to $z$ gives (2) by Haar measure. In finite residues, in the coordinate where $1-u$ expands by $p^r$, prescribing $z$ to $k$ digits fixes $x$ to $k+r$ digits. In the other coordinate the coefficient is a unit. This also proves the formula with any extra conditions on $x,y,z$ modulo $p^k$.

**Change near a coset.** Suppose $d=d(S)$ is small, with minimizing coset $H$. In (2) the part with at least one of $x,y,z$ outside $H$ is at most $4d p^{-r}$ for $d\le 1/4$. For $y$ or $z$ outside, use a union bound. For $x$ outside but in $S$, extend $y,z$ to $H$. On independent uniform inputs in $H=h+J$, $x$ is uniform in $h+AJ+(1-A)J$, which contains $H$. Multiplying by $(|H|/|S|)^2$ gives a contribution at most $(1+d)d$ before the Jacobian factor.

## 3. The passing pairs

Put $M=\lceil m/Q\rceil$, $s=\prod |S_p|$. Each allowed class modulo $Q$ has between $(M-1)^2$ and $M^2$ points. Thus $n\asymp_\delta s M^2$ and $\log M\asymp_\epsilon \log m\asymp_\epsilon\log n$ for large $m$. We may assume $m$ sufficiently large throughout. Fix a large constant $H_0$ and small $\theta>0$, and write $X=M^\theta$. Test one side at split primes $H_0<p\le X$ by the following rules.

* For $p\nmid Q$, require the first order of $y-x$ to be zero.
* For $p^k\Vert Q$ with $d(S_p)>p^{-1/3}$ make no test. Call these primes **far**.
* For $p^k\Vert Q$ with $d(S_p)\le p^{-1/3}$ call the prime **near** and choose a minimizing coset $H_p$. Its first projection is a coset modulo $p^t$ in $\mathbb Z/p^k$ for some $0\le t\le k$. When both endpoints are in $H_p$, require first order **exactly** $t$. With either endpoint outside, impose no condition.

Put
$$
  \Omega_0=\prod_{\substack{H_0<p\le X,\ p\ {\rm split}\\p\nmid Q}}(1-1/p)
       \ \prod_{\substack{p\ {\rm near}\\t=k}}(1-1/p),\qquad
  \Omega_1=\prod_{\substack{p\ {\rm near}\\t<k}}(1-1/p),
       \qquad \Omega=\Omega_0\Omega_1.
$$
Then $\Omega\gg 1/\sqrt{\log m}$ by the classical prime product in the two odd classes modulo four. We claim that at least $c_\delta\Omega n^2$ ordered pairs of distinct points pass.

First take the near tests with $t<k$ on the uniform product of the allowed classes. The forbidden kernel $F_p$ has row sums at most $(1+p^{-1/3})/p$ in probability normalization, since $H_p$ projects uniformly and the row is zero off $H_p$. The mean $b_p$ of $F_p$ is $(1+O(p^{-1/3}))/p$. For the lower bound on its mean, the common mass in $H_p$ is at least $1-p^{-1/3}$, partitioned over $p$ digits, so use Cauchy–Schwarz. The symmetric operator $K_p=(1-F_p)/(1-b_p)$ differs from averaging $J_p$ by $O(1/p)$ in operator norm by the row sum bound, with $\langle 1,K_p1\rangle=1$.

For clarity, the tensor product of the $K_p$ differs from global averaging in operator norm by $o_{H_0\to\infty}(1)$ uniformly in the prime list. On the orthogonal complement of constants each compressed block has norm $O(1/p)$ and the off-diagonal block has norm $O(1/p)$. The top eigenvalue is between 1 and $1+O(1/p^2)$ by the two-block Rayleigh quotient, its positive-oriented unit eigenvector has inner product $1-O(1/p^2)$ with 1, and every other eigenvalue has absolute value $O(1/p)$. Tensor the eigenbases, using averaging on all untested coordinates. The top eigenvalue and eigenvector errors tend to zero by $\sum_{p>H_0}p^{-2}=o(1)$ and the remaining eigenvalues are $O(1/H_0)$. Also $\prod(1-b_p)\asymp\Omega_1$ by the summable errors.

Apply this to the indicator of classes with at least $\delta M^2/4$ points of $P$. These classes have positive density depending only on $\delta$. For large $H_0$ at least $\gg_\delta \Omega_1 s^2$ ordered class pairs remain. On each such pair write endpoints as fixed representatives plus $Q$ times coordinates in $[0,M)^2$. For $p\nmid Q$ the exclusion is now one affine linear congruence on the difference of the coordinates. At a near $t=k$ test with both classes in $H_p$, divide by $p^k$ in the first projection to get another such congruence modulo $p$. If one class is outside, impose a dummy exclusion for this lower bound. All linear maps are surjective. The one-band sieve gives $\gg_\delta \Omega_0 M^4$ passing pairs per class pair for small fixed $\theta$ and large $H_0$. Removing the diagonal costs at most $n$. This proves the claim.

## 4. A bound for each rotation of moderate denominator

Group passing arms at each pin and radius by the two orders at every split $p>X$. There are $O_{\epsilon,\theta}(1)$ groups per pin and radius since the squared length is a positive integer at most $2m^2$ and the sum of these orders is at most $\log(2m^2)/\log X$. For two arms in the same group write $u=(z-x)/(y-x)$. The denominator ideal of $u$ has norm
$$
                          q=\prod_p p^{r_p},
$$
where $r_p$ is the absolute change in first order. Only split primes contribute, since $u\bar u=1$. Only near, far or bounded split primes $p\le H_0$ can occur. In particular there are at most $4\cdot 2^{\omega(q)}$ rotations of a given denominator norm, by choosing a side at each prime and a Gaussian unit. Also $q\le2m^2$ since the denominator ideal divides $(y-x)$.

For fixed $u\ne 1$ with $q\le M^{1/2}$, let $C(u)$ count such ordered arm comparisons. Let $\mathcal A(u)$ be the far primes where $u$ and $1-u$ are both units. We show
$$
      C(u)\ \ll_\delta\ \Omega n^2\, q^{-1}
       \prod_{\substack{p\mid q\\p\ {\rm near}}}(8 p^{-1/3})
         \exp\left(-c\sum_{p\in\mathcal A(u)}p^{-1/3}\right).        \tag{3}
$$
The implied constant can also depend on the fixed sieve parameters.

For an upper bound enlarge to the ambient restrictions on $x,y,z$, ignoring the position of $z$ in the square. At each changed prime use (2). For a changed near prime at least one of $x,y,z$ must be outside $H_p$, since otherwise both passing arms would have first order $t$. Apply the third fact in §2. For an unchanged far prime in $\mathcal A(u)$ use the first fact. At all other primes keep just the test on $x,y$ if present. At an unchanged near prime with $t<k$ this costs $1-b_p$.

Take residues of $x,y$ modulo $Qq$. Under uniform independent choices subject to the original masks, these have exactly the local distributions of §2 by the Chinese remainder theorem. At changed primes the extra $r_p$ digits decide integrality and membership of $z$ in its mask. At bounded changed primes outside $Q$ use (2) with the whole ring and $k=0$. At unchanged far primes all the needed tests are defined modulo $p^k$. There are $(s q^2)^2$ candidate residue pairs before the extra conditions.

For each remaining residue pair the two free coordinates at each endpoint range in boxes of side at most $\lceil m/(Qq)\rceil$. This reference side is $\gg M^{1/2}$. Apply the one-band upper sieve on full boxes of this size to the primes outside $Q$ in $\Omega_0$ and to unchanged near primes with $t=k$ when both endpoints belong to $H_p$. The latter exclusions are affine congruences after dividing the first projection by $p^k$, since $p\nmid q$. The upper bound is a constant times $(m/(Qq))^4$ times the corresponding product. Choose $\theta$ from the beginning small enough for this smaller side. Averaged over the mask at each such unchanged near prime the factor is
$$
                  1-\frac{\Pr\{x,y\in H_p\}}p
                       =1-\frac1p+O(p^{-4/3}).
$$
This averaging factors because all conditions retained on other primes are local. The summable errors here and for $1-b_p$ cost a bounded factor. At a changed near prime replacing the missing $1-1/p$ costs at most 2. Finally $(s q^2)^2(m/(Qq))^4\ll_\delta n^2$. This proves (3).

## 5. Summing the rotations

The right hand side of (3) sums to $O_\delta(\Omega n^2)$, uniformly in the prime list. Include the bound for the number of rotations by setting
$$
  a_p=\begin{cases}16p^{-1/3}&p\text{ near},\\
                    2&p\text{ far or bounded split},\\
                    0&\text{otherwise},\end{cases}
  \qquad W(q)=q^{-1}\prod_{p\mid q} a_p .
$$
The sum with no far prime dividing $q$ converges uniformly by the Euler product. For the rest, group by the largest far prime dividing $q$, in $[R,2R)$ with $R$ dyadic. Write $J$ for the number of far primes in that interval. Allow all near and bounded split primes and all far primes below $2R$ in the following majorants.

For $R$ sufficiently large (depending on $H_0$), put $\sigma=1/\log(2R)\le1/6$. Then
$$
  \sum_q W(q)q^\sigma
       \le\prod_{p\ {\rm allowed}}\left(1+\frac{a_p}{p^{1-\sigma}-1}\right)
       \ll_{H_0} (\log(2R))^{C}.
$$
Indeed the near part is absolutely bounded and $p^\sigma\le e$ on the far part. Hence $q>\exp((\log(2R))^2)$ costs at most $O((\log(2R))^C/R)$ in the interval. For $J\le R^{2/3}$, requiring one prime from this interval already costs at most $O((\log(2R))^C J/R)$ by extracting its geometric series with $\sigma=0$.

If $J>R^{2/3}$ and $\log q\le(\log(2R))^2$, all but $O(\log R)$ of these primes lie in $\mathcal A(u)$. Indeed write $u=\alpha/\beta$ in lowest Gaussian terms. Then $N\alpha=N\beta=q$ and $0<N(\beta-\alpha)\le4q$, so the excluded primes divide $qN(\beta-\alpha)$. The exponential in (3) is at most $\exp(-c'R^{1/3})$ on this part. All three estimates sum over dyadic $R$, and finitely many initial intervals cost a constant by the Euler product at $\sigma=0$. This proves the asserted sum. The identity rotation will be kept separately.

## 6. Large denominators

The set of all possible ratios in these groups has size $m^{o(1)}$. In fact the denominator norms are supported on primes dividing $Q$ or bounded by $H_0$. For any fixed $\tau>0$ the number of ratios is at most
$$
           4(2m^2)^\tau \prod_{p\mid Q\ {\rm or}\ p\le H_0}
                        (1+2/(p^\tau-1)).
$$
The logarithm of this product is $o_\tau(\log m)$, since there are $O(\log m)$ distinct primes in it and each summand tends to zero. Let $\tau$ tend to zero.

We need the following consequence of [Two rotations, §§4–5](../pin-fibers/sparse-structure.md). If $u,v$ are distinct nonreal Gaussian rational rotations and $q(u)>M^{1/2}$, then for some $\xi=\xi(\epsilon)>0$,
$$
 \#\{(x,y)\in P^2:x+u(y-x),x+v(y-x)\in P\}
                         \le n^2m^{-\xi}.                         \tag{4}
$$
For the parameter check, suppose instead that the density is at least $m^{-\xi}$. The length-three walk argument in §4 of that note applies with this density. It gives $B'\subset P$ of size $\gg n m^{-\xi}$ and
$$
    |B'-B'|+|B'-tB'|\le D|B'|,\quad D\ll m^{C\xi},
      \qquad t=\frac{u/(u-1)}{v/(v-1)}
$$
for an absolute $C$. The ratio is nonreal since the two fractions have equal real part $1/2$ and are distinct. For $V=B'-B'$ the covering argument of §5 gives
$|V+tV+\cdots+t^{j-1}V|\le |V| D^{5(j-1)}$ for all $j\ge1$.

For clarity, let $d>1$ be the norm of the reduced numerator ideal of $t$. Take $l$ least with $d^l>2m^2$. Its $l$-th power separates $B'$, so at some level a residue class has at least $|B'|^{1/l}$ children. Choose one representative per child and subtract one fixed representative to obtain digits in $V$. Distinct digit strings give distinct sums in base $t$, by the valuation at a numerator prime distinguishing the first different digits, as in that §5. Letting $j$ grow gives $\log |B'|/l\le 5\log D$. The same holds for the denominator using $1/t$. Since $n\gg_\delta m^{2\epsilon}$, both reduced norms are $\le m^{O(\xi/\epsilon)}$ for sufficiently small $\xi$ and large $m$. Norm one is automatic.

Write $a$ for the norm of the denominator ideal of $t$ and $\alpha=at\in\mathbb Z[i]$. The formulas
$$
 v=(a-\bar\alpha)/(a-\alpha),\qquad
 u=\alpha(a-\bar\alpha)/(\bar\alpha(a-\alpha))
$$
give $q(u)\le m^{O(\xi/\epsilon)}$, contradicting $q(u)>M^{1/2}$ for small enough $\xi$. This use of the walk and height lemmas needs only the separation bound and $\log n\gg_\epsilon\log m$. It does not require the sparse rectangle density range of the theorem surrounding those lemmas.

In groups of at least four arms, discard any arm from which a comparison of denominator norm larger than $M^{1/2}$ is possible. Such a rotation is nonreal. There is a second distinct nonreal rotation from the same arm since at most two rotations are real. By (4) and the subpolynomial list the total discarded is $o(\Omega n^2)$. Keep smaller groups unchanged. If $A$ is the number of arms left and $a_g$ their group sizes, then
$$
          A\gg_\delta \Omega n^2,\qquad
          \sum_g a_g^2\le 3A+O_\delta(\Omega n^2)
$$
by §§4–5, using the term $3A$ for small groups and diagonal comparisons. By Cauchy–Schwarz there are $\gg_\delta\Omega n^2$ nonempty groups. This proves (1), and in fact the stronger bound with $\Omega$.

## 7. Consequences and limits

* For any fixed $\rho>0$, all but at most $\rho n$ points see $\gg_{\epsilon,\delta,\rho} n/\sqrt{\log(2n)}$ distances into $P$. Otherwise apply (1) to a subset of bad pins of size $\lceil\rho n\rceil$. More generally the proof applies inside every fixed positive fraction of $P$.
* The factor $\Omega$ retains the product $\prod_{p\ {\rm far}}(1-1/p)^{-1}$ above the usual pinned scale. For instance choose $Q$ the product of the split primes up to $c_\epsilon\log m$ with $c_\epsilon$ small, and let each allowed set have size $\lfloor p^2/2\rfloor$. It is far for all large $p$ by comparing with the possible coset sizes $1,p,p^2$. The prime number theorem in the fixed classes modulo four and Mertens' estimate give a gain $\gg\sqrt{\log\log m}$ over (1). The density $|B|/m^2$ here is $\exp(-\Theta_\epsilon(\log m/\log\log m))$.
* [Tree and graph consequences](graphs.md) explain how to apply these hereditary estimates. The general pinned problem is still open in this work. In particular the product structure used in the summation of (3) has no justification for arbitrary sparse planar sets.

[Finite checks](check_crt_pins.py) · [Output](crt-pins-results.txt)

