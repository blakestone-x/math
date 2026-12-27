# Congruence restrictions on varying planar lattices

27 December 2026 · Proposed extension for review

We extend [the square congruence theorem](crt-pins.md), denoted CP, to arbitrary ideal lattices in imaginary quadratic fields, with a gain as the discriminant grows. The field, lattice, basis and masks can all vary. We give a more general condition including some nonmaximal lattices. The argument needs the uniform split-prime sum in [Rank two](../pinned-604-additive-sets/rank-two.md), denoted RT, which follows the method of [Price v1, §23](https://hexagonmath.org/2612.03581v1). We do not use the general ordinary-distance or inverse claims there.

## 1. Statement

Let $1,z$ be any real-linearly independent generators, up to similarity. In the coefficient square $0\le a,b<m$ restrict the integer pairs $(a,b)$ to an arbitrary nonempty mask $S_p\subseteq(\mathbb Z/p^k)^2$ for each $p^k\Vert Q$. As in CP impose the product across primes, and take any subset $P$ of the resulting points $a+bz$ with relative density at least $\delta>0$. Put $n=|P|\ge2$, $L=\log(2n)$, and $Q\le m^{1-\epsilon}$ for fixed $\epsilon>0$.

If $z$ is outside imaginary quadratic fields, every pin in $P$ sees at least $(n-1)/4$ positive distances by RT. Otherwise let $\Delta$ be the absolute field discriminant, $\mathcal O$ the full ring of integers, and put
$$
 \Lambda=\mathbb Z+\mathbb Z z,\qquad
 \mathfrak a=\mathcal O+\mathcal O z,\qquad F=[\mathfrak a:\Lambda],
 \qquad F_*=\prod_{\substack{p\mid Q\\p\ {\rm split}}}p^{v_p(F)}.
$$
Assume
$$
                            Q F_*\le m^{1-\epsilon}.                \tag{1}
$$
In particular this is automatic for **any basis of a fractional ideal** after scaling by its first generator, or when $(Q,F)=1$. Define
$$
       D=\min\{\log(3\Delta),L\},\qquad
       g=\sqrt D.
$$
Then
$$
          \sum_{x\in P}D_x(P)\gg_{\delta,\epsilon} n^2 g/\sqrt L.   \tag{2}
$$
All constants are uniform in $z$. In particular the polynomial sparsity of the coefficient square does not enter the bound. The conclusion persists on each fixed positive fraction with the corresponding change in the constant. Thus [the graph argument](graphs.md) applies with this gain, with the same extra input for graphs containing cycles.

## 2. Relative orders and the cutoff

If every positive length has at most four displacement vectors we are done. Otherwise RT gives $\Delta\ll m^{16}$ and $N J(d)\ll m^{20}$ for every nonzero difference, where $J(d)=(d)\mathfrak a^{-1}$ and $N$ denotes ideal norm. Here $\log n\asymp_\epsilon\log m$ for fixed $\delta$. Use split orders of $J(d)$ throughout. A given order being at least $j$ is a surjective linear congruence of modulus $p^j$ on the coefficients, including the kernel convention at zero. Equal lengths fix the sum of the orders at each split prime. The number of rotations of denominator norm $q$ is at most $6\cdot 2^{\omega(q)}$ by ideal factorization, regardless of the class group.

Put $M=\lceil m/Q\rceil$, $X=M^\theta$, $l=\log(3\Delta)$ and
$$
          Y=\max\{H_0,\exp(\lambda l)\}.
$$
Take $\theta$ sufficiently small in terms of $\epsilon,\delta$, then $\lambda>0$ sufficiently small depending on those choices. In particular $Y<X$ for large $m$ and $Y^3$ lies within the auxiliary modulus range of the one-band sieve, by $l\ll\log m$. Perform the CP tests in $Y<p\le X$ in place of $H_0<p\le X$, using the lifted masks described in §3. In particular no test is made for $p\le Y$. The passing scale satisfies
$$
             \Omega\gg \frac{1}{\sqrt{\log X}}\,
                        \frac{\log Y}{\sqrt{\max(l,\log Y)}}
                      \gg_{\epsilon,\delta} g/\sqrt L .            \tag{3}
$$
To see the first inequality, for $Y<p\le\min(X,\max(Y,3\Delta))$ bound the split-prime reciprocal sum by the all-prime sum. Beyond $\max(Y,3\Delta)$ apply RT's uniform half-log bound. Add and exponentiate, using $\sum_p p^{-2}<\infty$. If $X\le3\Delta$, the all-prime product $\gg\log Y/\log X$ suffices. For the second inequality use $l\ll_\epsilon L$ and the definition of $Y$. The lower constant may depend on the final $\lambda$. In particular if $\Delta\ge m^\beta$ for fixed $\beta>0$, (2) gives linear average pinned growth.

## 3. Lifting the restriction at a split prime

Write $\Lambda_p,\mathfrak a_p$ for the $\mathbb Z_p$ lattices. Identify $\mathfrak a_p$ with $\mathbb Z_p^2$ by a local generator over the split ring. Each projection of $\Lambda_p$ is onto $\mathbb Z_p$, by generation of $\mathfrak a$ as in RT. If $p^k\Vert Q$ is split and $f=v_p(F)$, then
$$
            p^{k+f}\mathfrak a_p\subset p^k\Lambda_p .
$$
Replace $S_p$ in CP §2 by the set $\widetilde S_p$ in $\mathfrak a_p/p^{k+f}\mathfrak a_p$ obtained from the allowed coefficient classes in $\Lambda_p/p^k\Lambda_p$ by taking all lifts. A uniform allowed input with free higher coefficient digits is exactly uniform on the lifted set, since the map from $\Lambda_p$ has fibers of equal measure. Compute $d$ and any closest coset in the full finite group of this lift. Formula CP (2) and all three facts of CP §2 hold there.

At a near prime, the minimizing coset $H$ is a union of classes modulo $p^k\Lambda_p$. Indeed $\widetilde S_p$ is such a union. If the subgroup underlying $H$ missed some element of $p^k\Lambda_p$ in the quotient, $H$ could occupy at most $1/p$ of each such class, contradicting nearness. Consequently membership in $H$ is decided on the original classes, and the exponent $t$ of its first projection satisfies $t\le k$ by surjectivity. The row probabilities and means of the tests with $t<k$ are exactly those on the lift. For $t=k$ the extra digit is a surjective congruence on free coefficients. Thus the lower argument of CP §3 gives $\gg_\delta\Omega n^2$ passing arms. No class count with an artificial extra density loss occurs.

At primes $p\le Y$ outside $Q$ trim passing arms as follows. For each split side use the cap $j_p=\lceil 2\log Y/\log p\rceil$ and discard all hits at the cap. Over the remainder require the log norm contribution of these sides to be $\le C_\delta\log Y$. This still leaves $\gg_\delta\Omega n^2$ arms. Indeed a hit at any $j\le j_p$ on one side costs $O_\delta(p^{-j}\Omega n^2)$ by the auxiliary one-band bound on each original class pair with both endpoints allowed, followed by summation. The moduli are at most $Y^3$. For the summation, average the $t=k$ test factors on the class pairs as in CP §4, keeping the $t<k$ restrictions. Thus the cap loss is $O_\delta(\Omega n^2/Y)$, and the mean truncated log weight in units of $\Omega n^2$ is $O_\delta(\log Y)$ by $\sum_{p\le Y}(\log p)/(p-1)\ll\log Y$. Take $H_0$ and the Markov threshold large. These estimates include both sides separately.

## 4. Summing moderate ratios

Group by orders above $X$ as in CP §4. Fix a nonidentity ratio $u$ with denominator norm $q\le m^{\epsilon/3}$. For the upper comparison count take input coefficient classes modulo **$QF_*q$**. At a split prime dividing $Q$, $k+f+r_p$ coefficient digits suffice for the local Jacobian calculation to decide membership of the output in the lift. Indeed a perturbation by $p^{k+f+r_p}\Lambda_p$ changes the output by an element of $p^{k+f}\mathfrak a_p$. At a changed prime outside $Q$ it suffices to require the input displacement to have relative order at least $r_p$ on the denominator side. This costs $p^{-r_p}$ by surjectivity even if $p\mid F$. The free side after fixing these classes is $\gg m^{2\epsilon/3}$ by (1), enough for the upper sieve by choice of $\theta$.

There is a detail for unchanged near tests with $t=k$. If the extra digit is already fixed by $F_*$, average its exclusion within the finer classes, giving exactly the factor $1-1/p$ when both original classes lie in $H$. Otherwise use the upper sieve on the free coordinates as before. All other averaging and the cancellation of class counts against box sizes are as in CP §4. Consequently CP (3) holds, allowing all split primes $\le Y$ as the untested small primes.

For ratios changing a far prime use CP §5 without alteration. In the dyadic interval $[R,2R)$ of the largest changed far prime one has $Y\le 2R$. Thus the small primes in that argument still cost at most a fixed power of $\log(2R)$. The exception count for $\mathcal A(u)$ follows by writing $(u)=\mathfrak i/\mathfrak j$ in lowest terms. Primes where $u$ or $1-u$ fails to be a unit divide
$$
                       q\,N((1-u)\mathfrak j)\le 4q^2
$$
for $u\ne1$, by the norm identity. This avoids a principal-ideal assumption.

Suppose no far prime changes. Write the field as $\mathbb Q(\sqrt{-d})$ with $d$ positive squarefree, so $d\le\Delta\le4d$. The number of **nonreal** rotations of denominator norm at most $Z$ is
$$
                         O(\tau(d) Z/\sqrt d).                      \tag{4}
$$
Indeed write $u=\gamma/\bar\gamma$ with $\gamma=a+b\sqrt{-d}$ and $\gcd(a,b)=1$, $ab\ne0$. One obtains such a representation from $1+u$ by rational scaling. The common divisor ideal of $(\gamma),(\bar\gamma)$ divides $(2)(a,\sqrt{-d})$, since it divides $2a$ and $2b\sqrt{-d}$ and $a,b$ are coprime. The ideal $(2)(a,\sqrt{-d})$ has norm at most $4\gcd(a,d)$, by squarefreeness and ramification at primes dividing $d$. Hence for $h=\gcd(a,d)$,
$$
                        a^2+d b^2\le4 h Z .
$$
The number of nonzero multiples of $h$ possible for $a$ is at most $4\sqrt{Z/h}$, and the number of nonzero $b$ at most $4\sqrt{h Z/d}$. Sum over $h\mid d$ to get (4).

For $q\le\exp(l^2)$ each nonreal ratio in CP (3) costs $O(1/q)$ in units of $\Omega n^2$, since $8p^{-1/3}\le1$ at near primes. The sum over dyadic intervals by (4) is $O((1+l^2)\tau(d)/\sqrt d)=O(1)$ by the elementary divisor bound. For $q>\exp(l^2)$ use $\sigma=1/\log Y\le1/6$ and the Euler bound of CP §5. With near primes and split primes up to $Y$ only, the sum of the weights times $q^\sigma$ is $O((\log Y)^{10})$. In detail the near product is absolutely bounded, while at $p\le Y$ the log factor is at most $2e/p+O(p^{-5/3})$ by $p^\sigma\le e$. This tail therefore costs
$$
                O\left((\log Y)^{10}
                      \exp(-l^2/\log Y)\right)=O_{H_0}(1).
$$
The real ratios $\pm1$ contribute at most twice the number of arms. This controls all moderate comparisons uniformly.

## 5. Larger ratios

The possible ratios form a list of size $m^{O_{\delta,\epsilon}(\lambda)+o(1)}$. Their norms satisfy $q\ll m^{20}$. The part supported on $Q$ is counted by the small-power Euler argument of CP §6. Outside $Q$ only split primes up to $Y$ can change, and the log denominator cost from them is $O_\delta(\log Y)$ by the trimming. Indeed the denominator divides $J(y-x)$ for the input displacement. The resulting integer and all its side choices have at most $Y^{O_\delta(1)}=m^{O_\delta(\lambda)}$ possibilities for sufficiently large $m$.

For a pair of distinct nonreal rotations with the first denominator norm $>m^{\epsilon/3}$, the path and height proof of CP (4) gives a power saving in $m$ as before. In place of $2m^2$ in the separation argument use the bound $N J(d)\ll m^{20}$, taking successive ideal classes relative to $\mathfrak a$. The argument for $|B'|$ is unchanged since $n\gg_\delta m^{2\epsilon}$. The final reconstruction formulas are valid in every imaginary quadratic field. The power saving depends only on $\epsilon$. Choose $\lambda$ sufficiently small that even squaring the list size leaves a power saving. This is possible since the trimming used only estimates relative to $\Omega$, uniform as $\lambda$ decreases. Discard the large comparisons in groups of size at least four by this estimate exactly as in CP. The remaining Cauchy–Schwarz argument gives $\gg\Omega n^2$ pin-radius pairs, proving (2).

The extra factor $F_*$ in (1) accounts for the full precision used in lifting the masks. We have not removed that condition for arbitrary nonmaximal generator lattices. This proof is for independent masks at different primes. We do not combine its nonmaximal lattice step with the separate dependent-block extension.

[Checks on nonmaximal lattices](check_lattice_masks.py) · [Output](lattice-masks-results.txt)
