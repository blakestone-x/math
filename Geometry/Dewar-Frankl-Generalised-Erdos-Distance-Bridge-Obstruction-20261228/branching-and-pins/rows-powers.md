# Thick rows with arbitrary prime powers in the shifts

27 December 2026 · Proposed extension for independent review

The [rational-shift theorem](rows-more.md) holds **without the squarefree assumption**. Keep the bound of $B$ distinct prime factors per horizontal denominator, allowing arbitrarily large exponents. More precisely, on distinct horizontal lines of arbitrary real heights $b_j$, take

$$
 P_j=\{u_j+y+i b_j:y\in A_j\},\qquad A_j\subset\mathbb Z,
 \qquad m_j=|A_j|\ge n^\alpha,\qquad n=\sum_j m_j.
$$

Assume $A_j$ lies in an interval of length $C m_j$, the full horizontal span is at most $n^C$, and each rational $u_j$ has denominator at most $n^C$ with at most $B$ distinct prime factors. Then for fixed $C,\alpha>0$ and $B$,

$$
                  \sum_{x\in P} D_x(P)\gg_{C,\alpha,B} n^2/\sqrt{\log(2n)}.       \tag{1}
$$

Here $P=\bigcup_j P_j$ and $D_x$ counts distinct positive distances. The same subset and graph consequences as in the rational-shift theorem follow with its stated dependencies. The proof uses the quadratic correspondence lemma and the one-band and split-prime estimates cited there. The new ingredient in the rational squared-height case counts collisions by fixing **both targets**. The ratio of the two arms then determines the pin. We use random choices of the padding residues in the sieve to retain the needed logarithmic saving in this reversed count.

## 1. Initial reductions

Use §1 of the rational-shift theorem without change. In particular the rational labels in the correspondence lemma still have polynomial height by clearing the three row denominators. We may therefore work with ordered pin and target row pairs $(j,k)$, $j\ne k$, $m_j\le m_k$, of total weight $\gg n^2$ with weights $m_jm_k$. All $t=(b_k-b_j)^2$ in this family have one common degree $d$ and polynomially bounded height. As there, deletions of a power-saving number of arms ensure each remaining pin-radius class has a common field $K=\mathbb Q(i\beta)$ of degree $2d$, where

$$
 \beta=b_k-b_j,\quad z=y-x=a+i\beta,\quad
 a\in u_k-u_j+\mathbb Z,\quad r=|z|^2.
$$

Here $x\in P_j$ is the pin and $y\in P_k$ the target. These field deletions are taken independently of all later choices. The polynomial bounds for conjugates and ideal norms of $z,r$ in §1 still hold. Put $E_j(p)=\max(0,-v_p(u_j))$, using $v_p(0)=+\infty$, and define $E_{jk}(p)$ similarly for $u_k-u_j$. Its support $S_{jk}$ lies in the union of the two row supports, so has size at most $2B$.

For an integral prime ideal above $p$ write $w$ for its integer-valued order and $e=w(p)$. Put $m=w(r)$, $\lambda=w(z)$ and $\mu=w(\bar z)$. We have $\lambda+\mu=m$. Whenever $\lambda\ne\mu$,

$$
             \min(\lambda,\mu)=w(2a)\ge -e E_{jk}(p).                   \tag{2}
$$

Fix $X=n^\theta$ with $\theta>0$ sufficiently small. For $p>X$ in $S_{jk}$ delete arms with $m\ge0$ at any prime above $p$. At one such ideal the condition puts the integer target index in at most one residue modulo $p$. Indeed two indices differing by $h$ give radii squared differing by $h(2a+h)$, and $w(2a+h)=-e E_{jk}(p)$ for odd $p$. The cost per pin and target row is $O_{d,B,C}(m_k/X+1)$. At all $p>X$ the exponents $E_{jk}(p)$ are bounded in terms of $C,\theta$. Thus at fixed pin and radius there are boundedly many allocations of the orders of $z$ over these primes. At $m=0$ both orders vanish by (2) and the deletion. The total of $|m|$ over all other such ideals is bounded by the polynomial norm bounds, and (2) gives boundedly many choices at each. Group the class by these allocations henceforth.

## 2. Irrational squared heights

For $d>1$ the conclusion strengthens to $\gg n^2$. Make the deletion of §1 for $p\in S_{jk}$ already at $p>H$ with $H$ a sufficiently large fixed constant. This costs an arbitrarily small fixed fraction of each row pair. As in §3 of the rational-shift theorem, for arbitrarily small fixed $\epsilon>0$ and then sufficiently small $\theta$, retain a fixed positive fraction of arms with

$$
         \sum_{\mathfrak p\mid p,\ p\le X}\max(0,w_{\mathfrak p}(z))
                     \log N\mathfrak p\le \epsilon\log n .
$$

That estimate only uses subtraction of two target indices at a given prime ideal, so is unaffected by the horizontal denominators. Subdivide the large-allocation groups by the same archimedean intervals of width $\epsilon\log n$ for all conjugates.

Fix the pin and target **row** $k$. Consider all ratios $u=z'/z$ inside such groups as $y$ varies on this row. Their common field is the fixed $K$ for this row pair. There are only $(\log n)^{O_{B,d}(1)}$ possible lists consisting of the primes at most $X$ in $S_{jk}\cup S_{jl}$ and the orders of $u$ there, where $l$ is the second target row. Indeed each listed prime above $H$ is a denominator prime of $r$ by the additional deletion. As the target varies, these denominators are supported on a fixed set of $O(\log n)$ primes, by $r=t+a^2$ and the polynomial height and denominator bounds for $t,u_k-u_j$. There are at most $4B$ primes to list, and every order is $O(\log n)$ in absolute value.

Away from these lists and at $p\le X$, negative $m$ forces both orders equal, while nonnegative $m$ forces both nonnegative by (2). Thus both the numerator and denominator norm of the part of $(u)$ outside its list are at most $n^\epsilon$. Above $X$ the orders cancel. Two ratios with the same list therefore have quotient of absolute multiplicative height at most $n^{4\epsilon}$ by the archimedean grouping. By the bounded-degree height count used in the rational-shift theorem, the number of possible ratios per list is $O(n^{C_d\epsilon})$, comparing to any fixed member. For each nonreal ratio the rational-real-part argument there permits at most one $a$ at fixed $\beta$. Take $C_d\epsilon<\alpha/2$. The exceptional $a$ cost $o(m_k)$ per pin and target row. This leaves only the two real ratios and proves the claim.

## 3. Preparing the rational case

Assume $d=1$ from now on. We first make a selection of row pairs of weight still $\gg n^2$. It permits comparison of denominator orders even when a pin shift and a target shift have the same large prime power in their denominators.

For each prime $p$ occurring in any row denominator, independently choose a row index $I_p$ with probabilities $m_i/n$. Write $E_j^*(p)$ for the denominator exponent of $u_j-u_{I_p}$ at $p$. When $p$ occurs in **both** row denominators require

$$
                        E_{jk}(p)=\max(E_j^*(p),E_k^*(p)).            \tag{3}
$$

Indeed this holds whenever $u_{I_p}$ lies in the closed $p$-adic ball about $u_j$ of radius $p^{E_{jk}(p)}$, by the ultrametric inequality, including when $E_{jk}=0$. For a fixed $j,p$ the union of such balls of row mass less than $\zeta$ has mass at most $\zeta$ since they are nested. Row mass uses the probabilities $m_i/n$. Thus all pairs failing this mass condition somewhere cost at most $B\zeta n^2$ in weight. Choose $\zeta$ sufficiently small. Each remaining pair passes all conditions (3) with probability at least $\zeta^B$, giving a deterministic choice with the claimed weight. Keep these row pairs.

In each pin-radius class, group by the following additional labels at the at most $B$ primes of the pin row. If the target denominator omits the prime, label the arm by the first option below. Otherwise use (3) to label by one of the last two, resolving ties consistently.
$$
      E_{jk}(p)=E_j(p),\qquad E_{jk}(p)=E_j^*(p),\qquad
      E_{jk}(p)=E_k^*(p).
$$
The number of groups is bounded. Thus two arms in one group at a given $p$ either have a common denominator exponent or both have exponents from the respective target lists $\{E_k(p),E_k^*(p)\}$ and $\{E_l(p),E_l^*(p)\}$. This includes primes outside the pin support.

For split $p$ in the imaginary quadratic field $K$ choose a preferred one of the two ideals. Retain an arm with unequal orders and negative minimum only if the minimum is on the preferred side. This condition is needed only for $p\le X$. At most $2B$ such primes occur per arm by (2). We choose the preferred sides independently and uniformly, **after** the sieve described next, so each arm survives this extra restriction with probability at least $2^{-2B}$. The preferred sides can be different from the sides used in the sieve.

## 4. Sieve and mass

Use the lists of tested split primes and exponents $h_p$ of §4 of the rational-shift theorem, with the same uniform constants. For bounded absolute discriminant $\Delta$ test all split $p\le X$, raising the bounded small primes to fixed powers to achieve minimum modulus $H$. For large $\Delta$ take $Y=\Delta^c$ and test all split $Y<p\le X$ with $h_p=1$. Put
$$
             \Omega_K=\prod_{\rm tested}(1-p^{-h_p})
                          \gg 1/\sqrt{\log(2n)} .
$$
Here $c>0$ is sufficiently small and the discriminant threshold sufficiently large, so $H\le Y\le X$ and $Y^2\le n^{\alpha/20}$ in the latter case. The split-prime bound, one-band estimates and auxiliary estimates used below are those in §4 there. Take $H>2$.

For each tested prime perform one residue exclusion modulo $p^{h_p}$ on the difference of the integer indices. Local integrality of $z$ on either side is fixed by the row pair. If both sides are integral, exclude order at least $h_p$ on the sieve side chosen just as a function of $K,p$. If exactly one side is integral, exclude order at least $h_p$ there. If neither side is integral, exclude a **uniform random** residue, independently for each row pair and prime, also independently of the preferred sides. For every fixed choice the one-band estimates apply. At tested primes with $m\ge0$ and $h_p=1$ the allocations are forced, since one negative order would leave the other positive. At bounded tested primes with $h_p>1$ and $m\ge0$ group by the two orders at bounded cost. If both are nonnegative the sieve-side order is in $[0,h_p-1]$, and if one is negative the other is at most $h_p-1$ and the negative one at least $1-h_p$.

For large $\Delta$ perform the same auxiliary small-prime deletions as in §4 there, retaining arms with
$$
       \sum_{p\le Y,\ p\ {\rm split}}\ \sum_{\mathfrak p\mid p}
           \max(0,w_{\mathfrak p}(z))\log p\ \le C_4\log Y .
$$
These estimates use only that positive-order tests are empty or single congruences. In each row pair the remaining mass is bounded below by a constant times $\Omega_K m_jm_k$ before the preferred-side restriction and the power-saving deletions of §1. Take $4cC_4<1/3$.

Let $M_K$ be the final number of retained arms in field $K$. The selections and the preferred-side expectation give
$$
               \sum_K\frac{\mathbb E M_K}{\Omega_K}\gg n^2.             \tag{4}
$$
The power-saving deletions remain negligible even with the reciprocal weights. The number of groups per pin-radius class is bounded independently of $n$ and of all random choices.

## 5. A bounded list of rotations for two target rows

Fix distinct target rows $k,l$ and compare arms in the same group, with targets $y\in P_k$, $y'\in P_l$. Write
$$
           u=\frac{y'-x}{y-x},\qquad y'-y=(u-1)z,\qquad |u|=1 .
$$
Since $i(b_k-b_l)$ is a nonzero purely imaginary element of the common imaginary quadratic field, $K=\mathbb Q(i(b_k-b_l))$ is fixed by the two rows. We claim there are only boundedly many candidates for $u$ for these rows, even taking the union over all padding and preferred-side choices after fixing the reference rows $I_p$ in §3.

Here is the valuation check. Above $X$ the orders agree, and primes fixed by conjugation need no consideration. At a split prime below or equal to $X$, read $z,z'$ on the preferred side, with orders $\lambda,\lambda'$. Write $\lambda^-=\min(0,\lambda)$, and similarly for $\lambda'$. The difference $\lambda'^--\lambda^-$ vanishes outside the original supports of the two target denominators. Indeed there the horizontal exponents are common, and at common exponent the two negative parts agree. To see this, an unequal pair of orders with negative minimum forces that minimum to be $v_p(2)-E_{jk}(p)$, on the preferred side. An equal allocation of the same sum would then have both orders strictly larger than that minimum, impossible by the order of $2a$ with this same exponent. For $m\ge0$ a second allocation with no negative order is likewise impossible.

At the at most $2B$ primes in those two target supports the negative-part difference has only boundedly many possible values. Common exponents again cost nothing. Otherwise the exponents are in the two target lists of §3. Each unequal negative minimum is therefore one of at most two specified values per target. If both allocations are equal within their respective pairs, the difference vanishes. If one pair is equal with negative order $m/2$ and the other unequal, the order of $\overline{y'-y}$ at the preferred ideal is exactly $m/2$, since the other conjugate order is strictly larger. This **negative** order is fixed by the target rows alone, because changing either integer index adds an integer. Either preference can be included, at bounded cost. The remaining possibility of a nonnegative preferred-side order contributes zero to its own negative part. This proves the count of possible differences.

Record the indicated negative-part differences as a signed order vector, using the opposite sign on the conjugate ideal. At tested primes with $m<0$ this gives the exact orders of $u$, since both preferred-side orders are negative. At tested primes with $m\ge0$ the actual orders of $u$ vanish by §4, so allow zero as well at each prime of the target supports. At untested split primes the error relative to the recorded vector is the difference of the two positive parts on the preferred side, with the opposite sign on the other side. Its denominator norm and numerator norm are each at most $Y^{2C_4}$ in the large-discriminant case. For bounded discriminant there is no error. These statements allow both signs at every recorded prime, giving a bounded list independent of all the random choices.

Two candidate rotations with the same vector thus have quotient of denominator norm at most $Y^{4C_4}\le\Delta^{1/3}$ for large discriminant. Its modulus is one, so the imaginary quadratic integer argument of §4 of the rational-shift theorem gives quotient $\pm1$. In the bounded case the quotient is a unit, with at most six choices. This proves the claim.

## 6. Counting target pairs with the logarithmic saving

For fixed target rows and one candidate $u\ne1$, the two targets determine the pin uniquely by
$$
             x=\frac{y'-uy}{1-u}.
$$
Its horizontal coordinate has the form
$$
      \operatorname{Re}x=\tfrac12(\operatorname{Re}y+\operatorname{Re}y')
                             +c_u(b_l-b_k)
$$
for a fixed real $c_u$, since $\operatorname{Re}(1/(1-u))=1/2$. Hence if any pin is possible, the odd prime support of its horizontal denominator is fixed independent of the two integer indices, of size at most $B$. Ignore $2$, every tested prime with $h_p>1$, all bounded tested primes, the primes of both target denominators and those of this pin denominator. Their removal costs a bounded factor in $\Omega_K$. At each remaining tested prime the two horizontal displacements and the horizontal target difference are locally integral, and $u$ is a unit on both sides by §5.

Write $D=\operatorname{Re}(y'-y)$, an integer difference plus a fixed rational offset locally integral at these primes. For each candidate on this fixed list, without conditioning on its occurrence, and for a fixed ordered pair of targets, consider the probability of surviving on the first arm alone, dropping every other condition except the following necessary tests. The pin and its row are already determined, so the padding choices at different primes are independent.

* If $u-1$ is a unit at both ideals, then $z=(y'-y)/(u-1)$. If $y'-y$ is nonintegral on either side it is nonintegral on both, since $D$ is integral there. This is independent of the integer indices. The padding then costs a factor $1-1/p$ in probability. Otherwise the chosen sieve-side exclusion on $z$ forbids one residue of $D$ modulo $p$.
* Otherwise $u-1$ has positive order on both sides, since $\bar u=u^{-1}$. If $D\not\equiv0\bmod p$, $y'-y$ cannot have positive order on both sides. Hence $z$ cannot be integral on both sides, and the integrality of $a$ implies it is nonintegral on both. The random padding gives the upper weight
$$
                  1-\tfrac1p\,1_{\{D\not\equiv0\bmod p\}} .
$$
At $D\equiv0$ this allows everything.

The product of these weights sums over all target index pairs to $O(\Omega_K m_km_l)$. Indeed the constant factors come out directly. For the other factors use the upper one-band sieve on the two intervals, now allowing a fractional exclusion function of values in $[0,1]$. Its uniform mean is $1/p$ or $(1-1/p)/p$, so the product of the mean survival factors differs by at most an absolute factor from the ordinary one, since $\sum_p p^{-2}<\infty$. The same upper polynomial applies pointwise by taking independent Bernoulli indicators with those exclusion probabilities at each fixed difference and averaging Bonferroni. Uniform means of distinct prime products still factor by the Chinese remainder theorem. The upper polynomial is nonnegative, so all Fourier coefficients are bounded by its mean. Its frequency denominator bound is unchanged. The unequal-interval Gram estimate of the common-origin proof therefore gives the stated sum.

## 7. Completing the count

Let $T_K$ be the sum of $m_km_l$ over **all** ordered pairs of distinct rows with $\mathbb Q(i(b_k-b_l))=K$, for the imaginary quadratic fields used here. Then $\sum_K T_K\le n^2$. Write $C_K$ for the number of ordered comparisons within retained groups. Comparisons into a common target row cost at most $2M_K$, by circle-line intersection. We have $\mathbb E M_K\ll\Omega_K T_K$ by the ordinary sieve upper bound on the original row pairs. Sections 5–6 count the remaining comparisons, giving
$$
                       \mathbb E C_K\ll\Omega_K T_K .
$$

Let $F_K$ count possible pin-radius classes in field $K$ after the deterministic field deletions, before the random choices. These classes are disjoint across fields. Cauchy–Schwarz over the boundedly many groups per class gives $M_K^2\ll F_K C_K$. Taking expectations and using (4) now gives
$$
 n^2\ll\sum_K\frac{\mathbb E M_K}{\Omega_K}
     \ll\left(\sum_K F_K\right)^{1/2}
        \left(\sum_K\frac{T_K}{\Omega_K}\right)^{1/2}
     \ll \left(\sum_K F_K\right)^{1/2} n(\log(2n))^{1/4}.
$$
This proves (1). The bound on the number of distinct denominator primes is still used in choosing the row pairs, keeping the preferred sides, grouping and enumerating rotation candidates.
