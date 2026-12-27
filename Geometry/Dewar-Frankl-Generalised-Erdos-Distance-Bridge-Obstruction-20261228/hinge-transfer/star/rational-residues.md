# A complementary test on ordinary integer residues

**Conditional addendum for review · 27 December 2026.** We use the two stages of [balanced masks](balanced-masks.md) (BM) and the inputs specified there, including the conditional box descent. The estimates here replace the two uses of bounded projection moments. We allow a projected fiber to be very large. The alternative bound measures concentrations modulo an ordinary integer dividing the imaginary part of a primitive Gaussian parameter.

## 1. Statement and two sufficient tests

As in BM take a positive integer $Q\le m^{1-\epsilon}$, a nonempty set $S\subset(\mathbb Z/Q)^2$ of size $s$, and $P$ of size $n\ge2$ containing at least a $\delta$ fraction of the sites with residues in $S$ in the integer square $[0,m)^2$, with no other points. Both $\epsilon$ and $\delta$ are fixed positive constants. Write $M=\lceil m/Q\rceil$, $L=\log(2n)$. All residue probabilities below use a **uniform class of $S$**. For $d\mid Q$ put
$$
 p_d(r)=\Pr(x\equiv r\bmod d),\qquad
 H_2(d)=d^2\sum_r p_d(r)^2,\qquad
 H_3(d)=\left(d^4\sum_r p_d(r)^3\right)^{1/2}.
$$
Here $r$ ranges over both coordinates, and $1\le H_2\le H_3$ by Cauchy–Schwarz. A sufficient test for
$$
                       \sum_{x\in P} D_x(P) \gg n^2/\sqrt L                         \tag{1}
$$
is that for some fixed $B\ge1$ and every $R\ge2$,
$$
       \boxed{\displaystyle \sum_{d\mid Q,\ d\le R} H_2(d)^2/d
                             \le B(\log(2R))^B.}                                    \tag{2}
$$
The constant in (1) may depend on $B,\epsilon,\delta$.

Here is a second test which may include highly concentrated small primes. For a subset $D$ of the prime divisors of $Q$ project away the entire prime powers in $D$. Let $T_D$ be the image, $f_D$ the nonempty fiber sizes. Put
$$
              F_3(D)=\left(\frac1{|T_D|}\sum_{w\in T_D}
                      \left(\frac{|T_D|f_D(w)}s\right)^3\right)^{1/2}.
$$
Parametrize every nonidentity rational Gaussian rotation uniquely by
$$
   u=\frac{a+bi}{a-bi},\quad b>0,\quad (a,b)=1,\qquad
   q=q(u)=\frac{a^2+b^2}{2^{[a,b\ {\rm both\ odd}]}} .
$$
Indeed $a/b=i(u+1)/(u-1)$ is rational. The two Gaussian integers have no common prime away from $1+i$, and when $a,b$ are both odd, exactly one factor of $1+i$ cancels. Thus $q$ is the norm of the reduced denominator. Define
$$
 d(u)=(b,Q),\quad \mathcal E(u)=
 \{D:\{p:p\mid(q,Q)\}\subseteq D\subseteq\{p:p\mid Q,\ p\nmid 2b\}\},
$$
$$
 K(u)=\min\{H_3(d(u)),\ \min_{D\in\mathcal E(u)} F_3(D)\}.
$$
These projection choices exist since $(2b,q)=1$. In particular we may also forget unchanged odd primes, split or inert, away from $b$. Our second sufficient test for (1), for any fixed $0<\xi\le1$, is
$$
  \boxed{\displaystyle\sum_{u\ne1,\ q(u)\le R}\frac{K(u)^{1+\xi}}{q(u)}
                           \le B(\log(2R))^B\quad(R\ge2).}                     \tag{3}
$$
The constant may also depend on $\xi$. Section 7 deduces an explicit class of arbitrary restrictions on blocks of widely separated primes. One may restrict this test to $R\le M^{1/2}$ for all sufficiently large $m$. The tests are alternatives. We suppress dependence on the fixed parameters below. Test (2) will give the needed local condition inside the first arithmetic box. Test (3) permits a separate estimate in each successive box. Section 6 gives a family satisfying (3) with unbounded projection second moments and without the local condition on the original lattice.

## 2. A fixed rotation and two endpoint events

For $q\le M^{1/2}$ let $C(u;E,F)$ count $x,y\in P$ with $z=x+u(y-x)\in P$ and residues of $y,z$ in $E,F\subseteq S$, respectively. We claim
$$
 C(u;E,F)\ll_\delta \frac{n^2}q K(u)
                      (\Pr(E)\Pr(F))^{1/4}.                              \tag{4}
$$
With no endpoint conditions we may use $H_2(d(u))$ instead of $K(u)$. Both bounds hold for any further restriction to a subset of $P$, with the same right sides. If, as in the initial step of BM, a sieve on $y-x$ is imposed at primes outside $Qq$, the upper bound gains its product $\Omega$ provided the upper cutoff is sufficiently small as in [CP §4](../../pin-scales/crt-pins.md).

Write $u=\alpha/\beta$ in lowest Gaussian terms. The basic finite count is the number $J$ of triples $(X,Y,Z)\in S\times E\times F$ satisfying
$$
                   \beta(Z-Y)=(\beta-\alpha)(X-Y)\pmod Q.                 \tag{5}
$$
Up to the factor $O_\delta(n^2)$ the upper bound on $C$ is $J/(qs^2)$. In fact given classes $X,Y$ and lifts modulo $Qq$, the displacement is uniform among the $q^2$ lifts of $Y-X$. For a prescribed output $Z$ the congruence
$$
                      \alpha(y-x)\equiv\beta(Z-X)\pmod{Q\beta}
$$
is solvable in those lifts exactly under (5), by cancellation of $Q$ and invertibility of $\alpha$ modulo $\beta$. Its probability is $1/q$ since $(q)\subseteq(\beta)$ and the index of $(\beta)$ is $q$. It implies integrality of the output. Distinct output classes give disjoint events. Counting the lift squares of side $O(m/(Qq))$ proves the bound since $n\asymp_\delta sM^2$. For the sieved version the remaining squares have reference side $\gg M^{1/2}$. Their affine exclusions have unit linear part in at least one variable at each tested prime, giving the stated product by the same upper sieve as CP.

First fix $Y,Z$. Put $d=d(u)$. Since $\beta-\alpha$ is $-2bi$ divided by a divisor of $1+i$, it is a multiple of $d$ in $\mathbb Z[i]$. Also $\beta$ is a unit modulo $d$. Hence $Y\equiv Z\pmod d$. The kernel of multiplication by $\beta-\alpha$ modulo $Q$ has size at most $(2b,Q)^2\le4d^2$, by comparison with multiplication by $2b$. Thus
$$
  J/s^2\le 4d^2\sum_r\Pr(E,x\equiv r\bmod d)\Pr(F,x\equiv r\bmod d).
$$
Without events the right side is $4H_2(d)$. With events, use normalized counting measure on $(\mathbb Z/d)^2$ and densities $g_E(r)=d^2\Pr(E,x\equiv r\bmod d)$. Then
$$
        \|g_E\|_2\le\|g_E\|_1^{1/4}\|g_E\|_3^{3/4}
                  \le \Pr(E)^{1/4} H_3(d)^{1/2}.
$$
Cauchy–Schwarz against $g_F$ gives the $H_3$ part of (4).

For the other part choose any $D\in\mathcal E(u)$. At $p\in D$, $\beta-\alpha$ is a unit since $p\nmid 2b$. Thus $X$ there is determined by $Y,Z$. For projections $v,w$ of $X,Y$ outside $D$, the projected $Z$ is $c=(1-u)v+uw$, a permutation of all projected ambient residues as $w$ varies for fixed $v$. Let $f_E$ be the projected fiber counts of $E$, extended by zero, and define $f_F$ similarly. Hence
$$
     J\le \sum_{v,w\in T_D} f_E(w) f_F(c)
         \le |T_D|\left(\sum f_E^2\sum f_F^2\right)^{1/2}.
$$
Use the same interpolation on normalized counting measure on $T_D$, with densities $|T_D| f_E/s$ and $|T_D| f_F/s$. The resulting $F_3$ bound completes (4).

## 3. The initial denominator tail for either test

For nonnegative weights $H$ on the divisors of $Q$,
$$
 \begin{aligned}
      \sum_{u\ne1,\ q(u)\le R} \frac{H(d(u))^2}{q(u)}
       &\ll\sum_{1\le b\le\sqrt{2R}} \frac{H((b,Q))^2}b\\
       &\ll \log(2R) \sum_{d\mid Q,\ d\le\sqrt{2R}}H(d)^2/d.
 \end{aligned}                                                              \tag{6}
$$
Indeed $\sum_{a\in\mathbb Z}1/(a^2+b^2)\ll1/b$ by an integral bound. For the second inequality sum over multiples of each $d$. Thus (2) gives (3) with $H_2(d(u))$ replacing $K(u)$ and a changed constant and exponent. Below let $K_0(u)$ stand for that weight in case (2) or $K(u)$ in case (3).

Use BM §§2–3 with $t=\log(3L)$, dropping the term from the projection moment throughout those sections. Put $\sigma=1/t$. Allow only denominators supported on the primes dividing $Q$ or at most $e^t$. Since there are at most $4\cdot2^{\omega(q)}$ rotations at denominator norm $q$ by CP §4,
$$
              \sum_{u\ {\rm allowed}}q^{-1+\sigma}
                  \ll \prod_{p\ {\rm allowed}} (1+2/(p^{1-\sigma}-1))
                  \ll t^{O(1)} .                                            \tag{7}
$$
Through $e^t$, use $p^\sigma\le e$ and the reciprocal prime sum. Above $e^t$ the number of prime divisors of $Q$ is $O_\epsilon(L)$ and each $p^{-1+\sigma}\ll 1/L$. We assume $m$ large enough throughout. Use $\xi=1$ for (2) and put $v=(1+\xi)/\xi\ge2$. On $h<\log q\le2h$, $q\le M^{1/2}$, Hölder with exponents $1+\xi,v$ gives
$$
  \sum_{u\ {\rm allowed\ in\ range}} K_0(u)/q
      \ll_B (1+h)^{O_B(1)} t^{O(1)} \exp(-h/(vt)),
$$
by (3) or (6), and (7). With $h=2^jt^2$, $j\ge0$, this sums to $o(t^{-100})$. By (4) with no endpoint conditions the resulting comparison loss is $o(t^{-100}\Omega n^2)$ with the initial outside sieve. This is the only replacement needed in BM's initial step. In particular retain the small-prime deletion of BM §2 before the large-denominator argument of CP §6 for $q>M^{1/2}$.

## 4. Why the simpler test gives local control

Under (2) one may finish as soon as BM obtains the first Gaussian box on a fixed positive fraction of the points, unless the desired pin sum already holds. To check [the cluster criterion (2)](cluster-lemma.md), at any split $p\mid Q$ and either side the probability of equality modulo that side for independent classes of $S$ is at most
$$
                      p\sum_r p_p(r)^2=H_2(p)/p .
$$
This is Cauchy–Schwarz over the $p$ residues in each line. Restricting to $P$ or a fixed positive fraction thereof increases this upper bound by at most a constant, since each class has at most $M^2$ lifts. Hence the total through $Z$ is at most
$$
              O\left(\left(\sum_{p\mid Q,\ p\le Z}H_2(p)^2/p\right)^{1/2}
                    \left(\sum_{p\le Z}1/p\right)^{1/2}\right)
                         =O_B((\log(2Z))^{O_B(1)}).
$$
For split $p\nmid Q$, $p\le M$, fix one endpoint and a class for the other. At each second coefficient in its lift square there are at most $M/p+1$ first coefficients with the required residue. This gives $O(1/p+1/M)$ and a total $O(1+\log\log(3Z))$. Above $M$ each nonzero squared distance is at most $2m^2$, so each off-diagonal pair contributes at $O_\epsilon(1)$ primes. Using the ideal of differences only decreases these off-diagonal counts from the original Gaussian lattice. The bounds persist under field similarities as in the cluster argument. Thus the local hypothesis holds for every fixed positive exponent there. The box assumption itself is essential for applying that argument and is supplied separately by the initial step.

## 5. The successive box estimates for the mixed test

Under (3) again put $v=(1+\xi)/\xi$ and take $C=J$ from BM §4 and $\sigma=1/(C\log T)$. We detail the replacement estimate so that its use of the lists is explicit. For $\log q\le 4T^2$ we have $q\le M^{1/2}$ by the range of $T$ and $\log M\gg_\epsilon L$. Write $\mathcal R$ for the untreated list $\mathcal U$ in BM §4, called ordinary here. The word exceptional below refers only to changed tested low primes. It suffices that
$$
       \prod_{p\in\mathcal R}(1+2/(p^{1-v\sigma}-1))\le T^{O(1)} .           \tag{8}
$$
Primes through $T^C$ meet this by $p^{v\sigma}\le e^v$ and the reciprocal prime sum. Additional primes above $T^C$ with bounded sum of $p^{-1/2}$ also meet it. Each remaining prime of $q$ is $>T^C$ and requires one of the endpoints $y,z$ to lie in an exceptional class there. More precisely for every $w\in S$ let $\mu(w)\le e^{O(T)}$ be a positive integer, and suppose every such prime divides $\mu(y\bmod Q)$ or $\mu(z\bmod Q)$.

Indeed take for $\mu(w)$ the product of the primes in the record of BM §5, putting $\mu=1$ on absent classes. Two passing arms on which a tested low prime changes have distinct nonpositive selected orders. If both endpoints were integral at this side, the two orders would coincide, either zero or the negative order of the pin. Thus at least one endpoint is nonintegral. This is determined by its class since primes with $-\operatorname{ord}_{\mathfrak p}\lambda>\operatorname{ord}_p Q$ were moved to $\mathcal R$. The record product divides the representative's clearing denominator, so is at most $e^{2T}$.

For each $u$ write $C_*(u)$ for the **unsieved** number of comparisons with the stated endpoint divisibilities, counted once per valid assignment of prime powers to endpoints, zero off the permitted support. We claim
$$
             \sum_{\substack{u\ne1\\\log q(u)\le4T^2}}
                      q(u)^\sigma C_*(u) \ll T^{O_B(1)}n^2 .               \tag{9}
$$
Write $q=q_0r$ with $q_0$ supported on $\mathcal R$ and $r$ on the remaining primes. For every factorization $r=ef$ with $(e,f)=1$ put
$$
              P_e=\Pr_{w\in S}(\operatorname{rad}(e)\mid\mu(w)).
$$
Each comparison admits at least one assignment of the exceptional prime powers to $e,f$ witnessed by $y,z$, respectively. By (4),
$$
                 C_*(u)\ll \frac{n^2 K(u)}q
                  \sum_{ef=r,\ (e,f)=1}(P_eP_f)^{1/4}.
$$
Hölder over the rotations bounds the left side of (9) divided by $n^2$ by a constant times
$$
      \left(\sum_{\log q\le4T^2}K(u)^{1+\xi}/q\right)^{1/(1+\xi)}
      \left(\sum_{u\ {\rm permitted}} q^{-1+v\sigma}
                 2^{(v-1)\omega(r)}\sum_{ef=r,\ (e,f)=1}(P_eP_f)^{1/2}\right)^{1/v}.
$$
For the second factor use the power mean inequality over the assignments and $(P_eP_f)^{v/4}\le(P_eP_f)^{1/2}$. The first factor is $T^{O_B(1)}$ by (3). Use $4\cdot2^{\omega(q)}$ for the rotation multiplicity and (8) for the ordinary part. Dropping coprimality after separating the factors, it remains to bound
$$
       \sum_e 2^{v\omega(e)}e^{-1+v\sigma}\sqrt{P_e}
      \le \left(\sum_e2^{2v\omega(e)}e^{-3/2+2v\sigma}\right)^{1/2}
           \left(\sum_e e^{-1/2}P_e\right)^{1/2}.
$$
Here $e$ is the integer index, supported on primes $>T^C$. The first series is bounded absolutely for large $T$. The second is bounded by the average over $w$ of
$$
             \prod_{\substack{p\mid\mu(w)\\p>T^C}}
                           (1+1/(\sqrt p-1))\ll1 ,
$$
since $\log\mu(w)=O(T)$ and $C>2$. This proves (9). In particular beyond $\log q=(\log T)^3$ the total has arbitrary power savings in $T$ in units of $n^2$. Use BM (6) with one output for each endpoint assignment and sum the estimates. There are at most $\exp(O(T^2))$ assignments counting all rotations since $q\le e^{4T^2}$ and each $q$ has $4\cdot2^{\omega(q)}$ or fewer rotations and $2^{\omega(q)}$ or fewer assignments per rotation. Thus the additive errors $\exp(-T^3/100)$ are negligible even after summation. For the main term (9) already counts all assignments, and the high product is at most $O(T^2)$ times the full product. Thus in BM §§5–6 use $b=(\log T)^3$ and log difference doubling $O_B((\log T)^6)$, independently of $A$. Stop at a sufficiently large fixed parameter depending on the data. This gives (1) by the same box descent.

## 6. A separation example

Let $Y\to\infty$, let $Q_0$ be the product of the split primes through $Y$, and take residues $\{0,1\}$ in Gaussian coordinates at each of those primes. Add a growing number of pairs of new distinct split primes $(a_j,b_j)$ with
$$
               \log b_j\ge Q_0^3+j,\qquad a_j>b_j^3.
$$
Here $a_j,b_j$ denote primes, independently of the rotation parameters. Take $Q=Q_0\prod_j a_j b_j$, $m=Q^2$. At pair $j$ allow all residues $(u,v)$ such that
$$
              v\in V_j\quad\text{or}\quad u\in U_j ,
$$
where $V_j$ has $\lfloor b_j^{2-\gamma}\rfloor$ of the $b_j^2$ residues and $U_j$ has $\lfloor a_j^2 b_j^{-\gamma}\rfloor$ of the $a_j^2$ residues, with $\gamma=1/10$. Use the product of these conditions and take all lifts.

For a rotation whose denominator uses no new prime, taking $D=\{p:p\mid(q,Q)\}$ gives $F_3(D)=1$ by the product structure. The contribution of such rotations to (3) is $O(\log(2R))$ by (6) with the constant weight one. For all other rotations, $R\ge\exp(Q_0^3)$. The $H_3(d)$ multiply across blocks by independence. Within one new pair any projection has density relative to uniform bounded by $O(b_j^\gamma)$ since the pair density is $\asymp b_j^{-\gamma}$. Thus the corresponding $H_3$ is $O(b_j^\gamma)$ by bounding two powers of that density by its maximum and averaging the third. The contribution of all new pairs to the divisor sum of $H_3(d)^2/d$ is bounded by
$$
         \prod_j(1+O(b_j^{2\gamma-1}))=O(1).
$$
Within $Q_0$ use $H_3(d)\le d^2$, giving a sum $\le Q_0^4$. This is $\le(\log R)^{4/3}$ in the remaining range, so (6) proves (3) with $\xi=1$ and fixed constants.

At any $p\mid Q_0$ the two distinct labels on each side are equally frequent. The difference ideal has order zero there. Hence the sum in the cluster criterion through $Y$ is $\gg Y/\log Y$ by the classical prime number theorem in fixed progressions, and (2) fails already at single large primes of $Q_0$.

Forgetting the $a_j$ coordinate alone gives fibers of size $a_j^2$ on $V_j$ and $\asymp a_j^2 b_j^{-\gamma}$ elsewhere. Each of these regions carries probability bounded below. Consequently the normalized projection second moment is $\asymp b_j^\gamma$. This obstruction even persists on every fixed positive fraction of the classes. Indeed for uniform classes the events $v_j\in V_j$ are independent with probabilities bounded away from zero and one. Their centered, variance-normalized indicators are orthonormal. By Bessel's inequality against the indicator of any subset of relative size $\rho>0$, all but $O_\rho(1)$ regions still have both alternatives carrying $\gg_\rho 1$ of the subset mass. For any such $j$, its projection must have $\gg_\rho s b_j^\gamma/a_j^2$ occupied labels from the small fibers, while the large fibers use $O(s/a_j^2)$ labels. Cauchy–Schwarz on those large labels gives normalized second moment $\gg_\rho b_j^\gamma$. This separates the hypotheses and makes no claim of necessity for any of them.

## 7. Arbitrary dependence within blocks of widely separated primes

Here is an explicit consequence of (3) with no moment condition to check on the allowed sets themselves. Partition the prime divisors of $Q$ into blocks and take the product of **arbitrary nonempty** conditions within the blocks. Singletons can have any prime-power exponent. In every nonsingleton block suppose all primes are odd, occur to exponent one in $Q$, and in increasing order obey
$$
                    p_j\ge (p_1\cdots p_{j-1})^\lambda
                   \quad(j\ge2),\qquad \lambda>7/2                         \tag{10}
$$
for a fixed $\lambda$. There is no bound on the number of primes in a block. Then (1) follows conditionally, with constants depending only on $\lambda,\delta,\epsilon$ and the inputs of BM. For instance pairs $(p,r)$ with $p\ge r^4$ can carry arbitrary bipartite graphs. These sizes complement the [earlier paired-prime estimate](../../pin-scales/paired-crt.md) for comparable primes.

For a rotation as in §1 mark, in each nonsingleton block, the primes dividing $q$ and those dividing $b$, with different marks. Call a block crossed if both kinds occur. Write $A_j,B_j$ for the products of primes with the first and second marks in crossed block $j$. Since $F_3$ multiplies across independent blocks, we get
$$
                         K(u)\le\prod_{j\ {\rm crossed}}\min(A_j,B_j)^2 .   \tag{11}
$$
Indeed for a block with no first marks forget nothing. If there are first marks and no second marks, forget the entire block. Singletons also contribute one. In a crossed block forget just the first marks or forget all but the second marks. Both choices are allowed. In the first case every fiber has size at most $A_j^2$, with mean at least one. In the second the projection has at most $B_j^2$ labels, so the maximum fiber is at most $B_j^2$ times the mean. Bounding two of the three normalized powers by the maximum gives (11).

To sum (11), for a chosen collection of crossed blocks and a specified nonempty pair of disjoint marked sets in each, put $A=\prod A_j$, $B'=\prod B_j$. The conditions $A\mid q$, $B'\mid b$ imply
$$
                 b\equiv0\pmod {B'},\qquad a\equiv t b\pmod A,\quad
                         t^2\equiv-1\pmod A .                               \tag{12}
$$
In fact $(b,q)=1$ and $A$ is odd and squarefree. There are at most $2^{\omega(A)}$ choices of $t$. For one choice the integer pairs in (12) form a lattice of determinant $AB'$. On primitive pairs with $b>0$ its reciprocal weight obeys
$$
          \sum_{\substack{q(u)\le R\\(a,b)\ {\rm as\ in}\ (12)}} \frac1{q(u)}
          \ll \frac{\log(2R)}{AB'}+\frac1{\max(A,(B')^2)}
          \ll \frac{\log(2R)}{(AB')^{2/3}}.                                 \tag{13}
$$
To prove this, take a shortest nonzero lattice vector of length $\ell$. It is primitive in the lattice and extends to a lattice basis. Lines parallel to this vector are spaced $AB'/\ell$ apart. In a disk of radius $r\ge\ell$, excluding the line through zero, there are at most $2r\ell/(AB')$ such lines with at most $1+2r/\ell$ points on each. For $r<\ell$ there are no nonzero lattice points. Dyadic summation of $1/q\le 2/(a^2+b^2)$ gives the first term. On the line through zero there is at most one primitive integer pair with $b>0$, and its squared norm is at least both $A$ and $(B')^2$. Finally $\max(A,(B')^2)\ge(AB')^{2/3}$.

Choose $0<\xi\le1$ so that $\theta=2(\lambda+1)/3-2(1+\xi)>1$. On raising (11) to $1+\xi$ we may sum over all subsets of crossed blocks and all their marks, requiring only (12) for the chosen marks. The full choice already dominates the target. By (13) the resulting upper bound for the left side of (3) is $O(\log(2R))$ times the product over nonsingleton blocks of one plus
$$
     \sum_{\rm marks} 2^{\omega(A_j)}
                  \frac{\min(A_j,B_j)^{2(1+\xi)}}{(A_jB_j)^{2/3}}.           \tag{14}
$$
These increments have bounded sum. In one marking let $p$ be the largest marked prime and $d$ the product of all other marked primes. Thus $d>1$, $\min(A_j,B_j)\le d$ and $p\ge d^\lambda$. For fixed $d$ there is at most one possible block by disjointness. The possible larger $p$ there grow at least by squaring by (10), so $\sum_p p^{-2/3}\ll d^{-2\lambda/3}$. For each $d,p$ there are at most $2^{1+\omega(d)}$ choices of the two marks and the factor $2^{\omega(A_j)}$ costs at most as much. Consequently the total of (14) is bounded by
$$
                    O\left(\sum_{d>1}4^{\omega(d)}d^{-\theta}\right)<\infty .
$$
This proves (3) and hence the claimed consequence. This use of primitivity in (13) is important for the possible single short line in each lattice.

[Finite comparison and lattice checks](check_rational_residues.py) · [Output](rational-residues-results.txt)
