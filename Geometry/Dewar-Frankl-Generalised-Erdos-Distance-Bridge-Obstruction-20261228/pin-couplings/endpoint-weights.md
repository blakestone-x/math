# Endpoint weights for varying conditional widths in Erdős 604

**28 December 2026 · Proposed proof for independent review**

[Project](../README.md) · [Conditional projections](paths.md) · [Arithmetic checks](check_endpoint_weights.py) · [Results](endpoint-weights-results.txt)

## 1. A criterion comparing opposite projections

Let $S$ be a nonempty set of Gaussian integer residues modulo $Q\le m^{1-\epsilon}$ with fixed $0<\epsilon<1$. Take a uniform label from $S$. Reveal the nonsplit part, including 2, jointly, then the split prime powers in decreasing rational prime order. Write $f$ for a conditional probability law of the next symbol given any feasible history. At $p^k\Vert Q$, $p\equiv1\bmod4$, write it in split coordinates $L^2$, $L=\mathbb Z/p^k$. For the identity $I$ and the two projections $+,-$ put
$$
    V_i(f)=\|\pi_i f\|_\infty,\qquad
    W_i(f)=|\pi_i(\operatorname{supp} f)|.
$$
Here $\pi_i f$ is the pushforward. Form
$$
 \begin{aligned}
 J_p&=(\max_f V_I(f))(\max_f W_I(f)),\\
 A_p&=\sqrt{\left(\max_f V_+(f)W_-(f)\right)
                  \left(\max_f V_-(f)W_+(f)\right)},\\
 D_p&=\max(1,\min(J_p,A_p)).
 \end{aligned}                                                            \tag{1}
$$
In each factor under the square root the atom and support are evaluated on the **same history**, in opposite projections. For fixed $C\ge1$ suppose
$$
        D_p\le C p^{1/100},\qquad
        \sum_{\substack{p\mid Q,\ p\le U\\ p\equiv1\bmod4}}D_p/p
                  \le C+10^{-5}\log U\qquad(U\ge2).                       \tag{2}
$$
The joint nonsplit law is unrestricted. Take any fraction $\delta>0$ or more of the available sites of $[0,m)^2$ reducing into $S$, giving a set $P$ of size $n\ge2$. Write $D_x(P)$ for the positive distance count from $x$. We propose
$$
                 \sum_{x\in P}D_x(P)
                     \gg_{\epsilon,\delta,C} n^2/\sqrt{\log(2n)} .         \tag{3}
$$

In particular, a bounded $A_p$ suffices throughout. Suppose both projected laws on each history are uniform on their own supports. Then
$$
       A_p^2=\frac{\max_f (W_+(f)/W_-(f))}
                    {\min_f (W_+(f)/W_-(f))}.
$$
The two projections may be arbitrarily dependent. They may both move from singletons to the full ring in one change of history. The case $A_p=1$ includes arbitrary switches among uniform laws on points, isotropic balls $c+p^j L^2$ of any depth $0\le j\le k$, permutation graphs and planes. Centers may depend on the entire history. With $J_p=1$ we can also switch from a horizontal line to a vertical one of the same size. The option used in (1) may vary with the prime. Section 7 gives a separation from [Conditional projections](paths.md) (P1), even after allowing a partial cover. Conversely (2) retains a reciprocal sum restriction absent in P1.

For the proof we use [Marginals](marginals.md) (M), [Equal branching](global-mask.md) (EB), [One-sided chains](../pin-depth/one-sided-chain.md) (OS) and the selection of scales in P1. The new comparison replaces the two input factors $f(x)g(y)$ by
$$
                          f(x)\sqrt{g(y)h(z)}
$$
for the pin and two endpoint laws. This permits a change of variables in **one coordinate of the endpoint**. A second averaging argument handles a small exceptional part of either endpoint law. No general plane distance preprint is used.

## 2. Optional weights along a label

The following extension includes (1)–(3) by taking all weights one. Fix $a=1/8$, $\tau=1/16$. A law is near if within $p^{-a}$ in $\ell^1$ of uniform measure on an additive coset $H_f$. Choose such a coset whenever possible. It is unique for large $p$, since two different uniform cosets have distance at least one. Its core consists of members with relative probability error at most $p^{-\tau}$. Both the omitted probability and the omitted uniform fraction are $O(p^{-\tau})$ as in M §2.

Allow weights $w_f(s)\in[0,1]$ on each transition, with value zero off the support. The subscript remembers the history even for identical laws. In (1) one may use instead
$$
 \begin{aligned}
  V_I(f)&=\|f w_f\|_\infty,\qquad
  W_i(f)=\sum_t\max_{\pi_i s=t} w_f(s)\qquad(i=I,+,-),\\
  V_i(f)&=\max\left\{\|\pi_i(fw_f)\|_\infty,
            \frac{1-p^{-a}}{|\pi_i H_f|}\right\}\qquad(i=+,-),
 \end{aligned}                                                            \tag{4}
$$
omitting the coset term for a far law. For weights one on the support the extra term is redundant, since the original mass on $H_f$ is at least $1-p^{-a}$.

Require (2) for (4) and suppose at least a fixed fraction $\rho>0$ of $P$ has labels satisfying
$$
           \prod_{\substack{p\mid Q,\ p\le U\\p\equiv1\bmod4}}
                  w_f(s_p)\ge C_1^{-1}U^{-\kappa}
                   \quad(U\ge2),\qquad \kappa=1/400 ,                     \tag{5}
$$
where $s_p$ is the actual symbol and each $f$ uses the label's own preceding history. Call such labels admissible. Constants in (3) may now also depend on $\rho,C_1$. All conditional laws are those on the original $S$.

## 3. Local cost at a change

Let $z=x+u(y-x)$ for a Gaussian rational rotation $u$ with reduced denominator norm $q$. Say $p$ changes if $p^r\Vert q$, $r\ge1$. It is split. Suppose $p^k\Vert Q$ here. At this prime call the expanding side 1 and the other side 2, regardless of which side will be used in the sieve. In the local fields $u_1^{-1}=u_2=v$ has order $r$. Fix all three preceding histories with laws $f,g,h$ respectively. Use Haar measures of integral volume one and densities $p^{2k}f$, etc., on lifts of the symbols, extended by zero outside the integral square. We estimate the integral on the graph in variables $x,y$ of the density product with exponents $1,1/2,1/2$, multiplied by the three weights $w_f w_g w_h$.

Fix the pin lift. Use $s=z_1$ and $t=y_2$ as variables. The inverse Jacobian is $p^{-r}$. All of $s,t$ in the integral ring are allowed before the symbol restrictions, with
$$
             y=((1-v)x_1+vs,t),\qquad z=(s,(1-v)x_2+vt).                  \tag{6}
$$
The endpoint integral is exactly $p^{-r}$ times
$$
          \sum_{s,t\in L} w_g(y) w_h(z)\sqrt{g(y)h(z)}.                    \tag{7}
$$
This includes $r\ge k$ by taking $v=0$ in $L$. Cauchy–Schwarz bounds (7) by the square root of the product of
$$
 \begin{aligned}
   \sum_{s,t} g(y) w_g(y) w_h(z)&\le W_1(h)V_1(g),\\
   \sum_{s,t} h(z) w_h(z) w_g(y)&\le W_2(g)V_2(h).
 \end{aligned}                                                            \tag{8}
$$
Indeed fix $s$ in the first line and sum over $t$, taking the maximum weight of $h$ on the indicated fiber. In the second line fix $t$. Their geometric mean is at most $A_p$ in **either** orientation. Integrating against $f w_f$ costs at most one.

For the other estimate substitute $z$ for $x$ with $y$ fixed. The inverse Jacobian is $p^{-r}$ since $1-u$ expands on side 1 by $p^r$ and is a unit on side 2. Bound the pin by its maximum density. The local integral is at most
$$
      p^{-r}V_I(f)\left(\sum_y w_g(y)\sqrt{g(y)}\right)
                       \left(\sum_z w_h(z)\sqrt{h(z)}\right)
          \le p^{-r} J_p.                                                \tag{9}
$$
The two sums are on symbols. For example $(\sum w_g\sqrt{g})^2\le (\sum w_g)(\sum w_g g)\le W_I(g)$. The powers of $p^{2k}$ from the three densities cancel the two atom volumes. Equations (8) and (9) give the bound $p^{-r}D_p$.

### Saving on core omissions

For near laws use the **type** consisting of the depths of both projected cosets. The projection on side $i$ is a single residue modulo $p^{t_i}$, of size $p^{k-t_i}$. Suppose $f,g,h$ are near with equal types and $p$ is large. The cost with any of the three symbols outside its core is
$$
                         O(p^{-r-\tau/2}D_p).                            \tag{10}
$$
Here it is essential to keep the pin law in the integral.

* For the $A_p$ estimate, a pin omission saves $O(p^{-\tau})$ by (8) at fixed pin. Otherwise restrict the pin to its core and suppose $y$ is omitted. Apply Cauchy–Schwarz as in (8), now over $x,s,t$ with the pin measure included. The second line still costs at most $W_2(g)V_2(h)$. In the first line fix $s$, majorize $w_h$ by its maximum at $s$, and sum the pin first coordinate against the omitted mass of $g$. The pin core projects with maximum atom at most $(1+p^{-\tau})/|\pi_1 H_f|$. Since $1-v$ is a unit, for fixed $s$ this bounds the mass at each first coordinate of $y$. Summing over $t$ therefore costs at most
  $$
       \frac{1+p^{-\tau}}{|\pi_1 H_f|}\sum_{y\ {\rm omitted}}g(y)
                   \ll p^{-\tau} V_1(g)
  $$
  by equality of the first depths and (4). Summing over $s$ gives the first line of (8) with the extra saving. For $z$ omitted use the second line and equality of the second depths.
* For $J_p$ an omitted $y$ saves $O(p^{-\tau/2})$ directly in (9) by Cauchy–Schwarz on its restricted sum. The same holds for $z$. If only the pin is omitted, use (8) at fixed pin on the two cores with weights dropped. Projected supports on side $i$ then have size at most $|\pi_i H_g|=|\pi_i H_h|$ and projected maxima at most $(1+p^{-\tau})/|\pi_i H_g|$. Thus (7) is at most $1+p^{-\tau}$, and the pin omission supplies $O(p^{-\tau})$.

This proves (10) using whichever estimate realized the minimum. No comparison of the two full coset sizes is needed.

## 4. Passing arms and unchanged levels

We spell out the reductions to which the local argument applies. Use $M_0=\lceil m/Q\rceil$, $X=M_0^\theta$ with the small fixed $\theta$ of M §2, and let $\mu$ be uniform on $S$. Let $T_0$ consist of admissible classes carrying at least $\rho\delta M_0^2/4$ points of $P$, and $\nu$ be uniform on $T_0$. Each class has between $(M_0-1)^2$ and $M_0^2$ available sites, hence $\mu(T_0)\gg_{\rho,\delta}1$ at large $m$.

Choose a first side at each split prime independently of the rotation. With $b=1/40$ declare a split divisor of $Q$ exceptional if either

1. some first-side residue at depth $1$ through $k$ has $\nu$-mass in $[p^{-b},1-p^{-b}]$, or
2. no near type of §3 accounts for at least $1-p^{-b}$ of the paths under $\nu$.

A mismatch means a far law on either input or different types. In case 2 the mismatch probability under independent $\nu$ paths is at least $p^{-b}$ by summing squares of type masses. The use of **both** depths is legitimate in OS §4 since matched cosets there have equal projection sizes on both sides, under multipliers which are units in both coordinates.

Take $H$ large, fixed and dyadic. As in P1 let $R\ge H$ be the largest dyadic scale with at least $R^{4/5}$ exceptional primes in $[R,2R)$, if any. In this case put
$$
               Y=\exp(R^{9/50}),\qquad \eta=(2R)^{-b},
               \qquad F=R^{9/20}.                                       \tag{11}
$$
Then $2R<Y<X$ since $\log m\ge R^{4/5}\log R$. Otherwise take $Y=H,\ \eta=1$. Delete classes in $T_0$ having a prefix before some split $p>Y$ with conditional $\mu$-probability of $T_0$ less than $p^{-1/400}$. This loses at most $Y^{-1/400}$ in $\mu$ by disjoint maximal deficient prefixes. Write $T$ for the survivors.

Use exactly the arm tests of M §2 at split primes $Y<p\le X$. In $Q$, if the two near projected cosets on the first side coincide, exclude agreement of core symbols through the next digit, using a free digit at full depth. Give the weights of M §2 on other pairs, including the constant $1-1/p$ on pairs without matching near first projections. Outside $Q$ require first-side order zero. Let $W$ be the arm weight, $\Omega\asymp\sqrt{\log Y/\log X}$ the product of $1-1/p$ over tested primes. None of the optional weights from (4) enter the tests. For tested $p\mid Q$ let $K_p$ denote its averaged test divided by $1-1/p$, and $K_{>U}$ the product of these for $p>U$. The mean and correlation estimates of M (3) apply. In particular
$$
 \mathbb E_{\mu\times\mu} K_{>U} l_1(x)l_2(y)
       =\mu(l_1)\mu(l_2)+O(U^{-\tau})\|l_1\|_2\|l_2\|_2 \quad(U\ge Y).     \tag{12}
$$
Only agreement of **first** projected cosets enters the nonconstant test. Their uniform next digits agree with probability $1/p$ and the core row and column bounds give the same $O(p^{-1-\tau})$ mean error as in M, regardless of the two full sizes.

If $R$ exists, take one kind of exception occurring at least $R^{4/5}/2$ times there. At each such prime a success is the pin missing a specified witnessing residue and the endpoint hitting it for kind 1, or a mismatch for kind 2. By (12) each success on $T\times T$ has normalized mass $\gg\eta$. For kind 2 subtract the matching type rectangles, whose errors sum to $O(Y^{-\tau})$ by disjointness. The lower sieve of M §3 on the successful class pairs and averaging give weight $\gg\eta\Omega n^2$ on arms succeeding at a fraction at least $c_0\eta$ of these primes, for a suitable $c_0>0$. Without $R$ use all passing arms in $T\times T$.

Use the exterior order cutoff of M (4), $C_0\eta^{-1}\log Y$, and group by pin, squared length and orders above $X$. The cutoff is $o(\log m)$ for growing $R$ and bounded otherwise. Thus M §3 still gives $m^{o(1)}$ possible ratios and the large-denominator deletion there preserves a reserve $\gg\eta\Omega n^2$. Each pin and length has boundedly many groups. In groups originally of size at least four all remaining comparisons have $q\le M_0^{1/2}$. In such comparisons every prime of $q$ above $Y$ divides $Q$ and is at most $X$.

### The two tests in a comparison

Work in units of $\Omega n^2$ with weight $W(x,y)W(x,z)$ on distinct arms. Fix a rotation. First use the full-box upper sieve of EB §4 on classes of $x,y$ modulo $Qq$, imposing integrality and allowed labels on $z$. At an unchanged tested prime in $Q$ we may upper bound the normalized local factor by
$$
                           \sqrt{K_p(x,y)K_p(x,z)}.                       \tag{13}
$$
Indeed deterministic test factors lie in $[0,1]$ before division. If a full-depth free test is active on either arm, its forbidden agreement is the same congruence on $y-x$ since $u$ is a unit on the tested side. If both are active impose that congruence exclusion just once. Thus the sieve factor including constants is at most either one-arm average before normalization. Outside $Q$ the unchanged tests likewise coincide. All active free tests together use one upper sieve on side $\gg M_0^{1/2}$, so only one absolute sieve constant is needed. At changes discard the tests at normalization cost at most $(1-1/p)^{-1}$ each, keeping any necessary passing conditions on the symbols. In particular, if two core symbols with matching projections at depth $k$ must pass, their actual first order must be $k$. Impossibility of an order change given these forced orders excludes a class pair even before the free digits are exposed.

On every feasible triple of complete labels replace the conditional factors $f(x)g(y)$ by $f(x)\sqrt{g(y)h(z)}$ throughout the chain, including the joint level. This preserves the product exactly since each of the three labels has probability $1/|S|$. Extra lift digits keep their original uniform weights, equivalently one uses the lifted densities of §3. Conditional estimates follow by summing from the final levels, with zero assigned to any infeasible history. At an unchanged tested prime, Cauchy–Schwarz with (13) bounds the local integral by
$$
  \left(\int f(x)g(y)K_p(x,y)\,dx\,dy
        \int f(x)h(z)K_p(x,z)\,dx\,dz\right)^{1/2}
                  \le 1+O(p^{-1-\tau}),                                 \tag{14}
$$
since $y\mapsto z$ is an affine bijection preserving measure at fixed pin there. Here and below integrals denote lifted laws. At any untested unchanged level, including the joint level, the same argument gives at most one. No invertibility of $1-u$ is needed in (14).

Suppose all prime factors of $q$ are at most $2U$. Insert the weights of (4) on **all three paths at changes in $Q$ only**, paying at most $C_1^3(2U)^{3\kappa}$ once by (5). This pointwise comparison precedes discarding the admissibility restriction. Apply §3 at changes in $Q$ and the integrality cost $p^{-r}$ at changes outside. Thus the total cost per rotation is at most a constant times
$$
         (2U)^{3\kappa}B(q),\qquad
         B(q)=\frac1q\prod_{p\mid q}\frac{D_p}{1-1/p},                    \tag{15}
$$
where $D_p=1$ outside $Q$. All estimates are upper bounds on the original nonnegative comparison weight.

If $p>Y$ is the largest change and we also require an event $E$ on the histories of $(x,y)$ strictly before $p$, (15) gains a factor at most
$$
                   O\left((\mathbb E_{\mu\times\mu}
                                  K_{>p}{\bf1}_E)^{1/2}\right).           \tag{16}
$$
Indeed use the bounds on levels from $p$ down first. On the earlier levels apply Cauchy–Schwarz to the **whole prefix** in (13)–(14), keeping $E$ on the first pair only. The two product measures are the true independent prefix laws of $(x,y)$ and $(x,z)$ respectively after the bijection. Enlarge the domains on each side to drop feasibility restrictions on the unused endpoint. The second integral is bounded by (12). For an event on $(x,z)$ interchange the two integrals.

## 5. Largest changes and summation

The Euler estimate M (6) follows verbatim from (2). For split-supported $q$ with prime factors at most $2U$, writing $v_U=1/\log(2U)$, it gives
$$
             \sum_q 2^{\omega(q)}B(q)q^{v_U}\ll_C U^{1/1000}.             \tag{17}
$$
Indeed for large $U$ the local excess is at most $20D_p/p$. Requiring one specified $p\in[U,2U)$ gains $O_C(U^{-99/100})$. There are at most $4\cdot2^{\omega(q)}$ rotations per $q$.

Consider the largest change $p>Y$ in such a dyadic interval. Fewer than $U^{4/5}$ exceptional primes occur, so (15) and (17) give cost $O(U^{3\kappa+1/1000+4/5-99/100})$ for them. For other $p$ we gain $O(U^{-9/800})$ over (15), as follows.

* The surviving histories outside the prevalent near type at $p$ have $\mu$-mass $O(p^{1/400-b})$. Indeed their continuations in $T_0$ have $\nu$-mass at most $p^{-b}$, and their prefixes survived the deficiency test. If any of the three histories fails, pair it with an arbitrary partner and apply (12) and (16).
* For three prevalent histories with any omitted symbol use (10), gaining $O(p^{-\tau/2})$.
* Otherwise let $t$ be the common first depth. The two passing arms have different first orders, both at most $t$. Write $j<t$ for the smaller. Let $l$ be the deepest level through $k$ with a residue of $\nu$-mass $>1-p^{-b}$, including level zero. If $j<l$, one of the two histories on the smaller-order arm disagrees with this residue through $\min(t,l)$. All its core continuations are outside the heavy residue at depth $l$. Such histories have $\mu$-mass $O(p^{1/400-b})$ by the prefix bound, since at least $p^{-1/400}-O(p^{-\tau})$ of their $\mu$-continuations are in $T_0$ and on the core. If $j\ge l$, the larger-order arm has two equal history labels through $l+1\le t$. Each such label has $\nu$-mass below $p^{-b}$ on actual symbols by nonexceptionality. The same prefix argument gives $\mu$-mass $O(p^{1/400-b})$ for each corresponding history label event. Summing (12) over these disjoint matching rectangles costs $O(p^{1/400-b}+p^{-\tau})$ since the sum of squared masses is at most their maximum. Use (16) on the indicated arm in either case. The events only concern the histories, and the two possible choices of arm cost a bounded factor.

Thus the total on this interval is $O(U^{-1/400})$ by (17), since
$$
                 3\kappa+1/1000-9/800=-11/4000<-1/400.
$$
This sums to $O(Y^{-1/400})$. With no $R$ all remaining comparisons cost a bounded amount by (15)–(17) for fixed $H$, including nonidentity units. Small groups and the diagonal cost at most a constant times the arm weight. Cauchy–Schwarz on group weights gives (3).

## 6. When the exceptional interval exists

Now $O(Y^{-1/400})=o(\eta)$ as $R$ grows. With all changes through $Y$ and $\log q\ge F$, (15) and (17) give
$$
                       O(Y^{3\kappa+1/1000}\exp(-F/\log(2Y)))=o(\eta)
$$
by (11), since $9/20-9/50>9/50$. For $\log q<F$ use the remaining argument of P1 §7, which does not use its transition hypothesis.

For kind 1 join arms with overlap on at least $(c_0\eta)^2/2$ of the specified primes. The second moment argument M §6 gives independence number $O(\eta^{-2})$. At each shared success the two endpoints agree beyond the first order of $y-x$, so $u-1$ has positive valuation there. In reduced terms $u=\alpha/\beta$, the product of the shared primes divides $N(\beta-\alpha)\le4q$. This forces $\log(4q)\gg\eta^2 R^{4/5}\log R>2F$ for large $R$.

For kind 2 join every pair. Return to the original comparison with no weights from (4). Use only the first arm for the upper sieve and the symmetric replacement $(fgh)^{2/3}$ of OS §4 on all levels. That replacement again preserves the product on successful triples. At unchanged nonsingular primes the stability estimate there gives a factor $\exp(-c p^{-2a})$ at a mismatch, because matched near cosets must agree in **both** projected depths. The indicators are known before the current symbol. Thus the compensated conditional estimates of OS §4 apply. Changes and singularities together cost $O(q^4)$ by the determinant bound there, and number $O(1+\log q)$ by the bounds on $q$ and $N(\beta-\alpha)$. The first arm has $\gg\eta R^{4/5}$ mismatches in the interval, so the cost per rotation is
$$
                            O(q^4)\exp(-c'\eta R^{4/5-2a}).
$$
Summing through $\log q<F$ costs $o(\eta)$ since $4/5-2a-b=21/40>9/20$ and there are at most $\exp(O(F))$ rotations.

Consequently for large fixed $H$ the joined weight in originally large groups is below half the reserve. Select each arm independently with probability its arm weight. Delete at most one per induced edge in those groups and keep selected arms of originally small groups. The expected remainder is $\gg\eta\Omega n^2$ with $O(\eta^{-2})$ arms per group. There are boundedly many groups at a pin and length, so
$$
          \sum_x D_x(P)\gg\eta^3\Omega n^2
               \gg R^{3/200}n^2/\sqrt{\log(2n)} .
$$
This proves (3) under the stated inputs.

## 7. A selector and a limit of the method

Take all split primes in $[L_0,2L_0)$, $L_0\to\infty$, with exponent one, and call their number $d$. Include one nonsplit power $3^k$ in $Q$. For each bit string $\sigma$ indexed by the split primes reserve
$$
                           \prod_{\sigma_p=0}p^2
$$
distinct joint labels modulo $3^k$, disjoint between strings. Take $k$ large enough to do this. On these histories require the symbol $(0,0)$ at each zero bit and allow the whole plane at each one bit, with no other restrictions. All strings have the same number of completions **including the choice of joint label**. Thus the bits under the uniform law on $S$ are independent fair bits, and conditional on the joint label the symbols are independent with the specified laws. Take $m=Q^2$, for example. Here $A_p=1$ and $J_p=p^2$. This proves the claimed inclusion even for arbitrary positive fractions of these sites.

### No comparable cover by the path criterion of P1

Fix the same modulus and order. Suppose $S'$ has $|S'|=O(|S|)$ and satisfies the transition inequalities of P1 (2)–(3) with fixed parameters. We show that the labels in $S\cap S'$ admissible for P1 (4) have size $o(|S|)$. Denote these labels by $B$. Any transition used on $B$ has P1 weight at least
$$
                  w_0=C_1^{-1}(2L_0)^{-\kappa'},\qquad \kappa'<9/1600 .
$$
At each prime choose one projection $i$ for which the weighted P1 inequality holds, using $I$ if the joint alternative holds. Call a prime narrow if at every history at most $p^{1/2}$ values of this projection occur on $B$.

If there are $d_0$ narrow primes, the proportion of $B$ in $S$ is at most
$$
                            ((1+L_0^{-1/2})/2)^{d_0}.
$$
Indeed, condition on the entire joint label. At each narrow prime with bit one a surviving prefix can keep at most a $p^{-1/2}$ fraction of continuations, as the projection is uniform on at least $p$ values. Apply these bounds successively, then average over strings. Thus a fixed positive proportion requires bounded $d_0$.

At each of the remaining $d_1=d-d_0$ primes the weighted support maximum of P1 for projection $i$ is at least $w_0p^{1/2}$. Under the uniform law of $S'$, at **every** prefix the probability of the zero symbol with weight at least $w_0$ is then at most
$$
                         C p^{10^{-5}-1/2}w_0^{-2}=o(1).
$$
This follows by bounding the projected weighted atom at zero and dividing by $w_0$. Hence $o(|S'|)$ labels have that event at $d_1/4$ or more of these primes, by expectation. But when $d_0$ is bounded we have $d_1\to\infty$. All but $o(|S|)$ labels in $S$ have at least $d_1/4$ zero bits on those primes by independence. On $B$ all such bits give the required zero symbols with sufficient weight. This contradicts a positive proportion since $|S'|=O(|S|)$. The separation concerns this modulus and representation.

### Opposite directions

For a point pin at zero with $k=r=1$, take $g$ uniform on $\{0\}\times L$ and $h$ uniform on $L\times\{0\}$. In (6) every $s,t$ is allowed. The sum in (7) equals $p$, so the local integral equals **one** despite the change. If point and both line laws occur at the same level, both $A_p$ and $J_p$ are $p$. Thus a universal $p^{-r}$ estimate on individual conditional triples fails. Without the point law and with equal full sizes, (9) still covers the two line directions. More generally, whether switches of both width and aspect can be controlled by summing over the earlier histories remains open here.

For the unweighted theorem (3) applies on every fixed positive fraction with adjusted constants, giving the almost-all-pins and tree consequences of [graph assembly](../pin-scales/graphs.md). With (5) this argument applies on the admissible part. Cyclic graph applications retain their additional hypotheses. The result concerns congruence masks satisfying (2). Unrestricted [Erdős 604](https://www.erdosproblems.com/604) remains open here.

Run `python3 -I check_endpoint_weights.py` with Python 3.10 or later. The [checks](check_endpoint_weights.py) compare actual lift counts with (6), test the two bounds and the restricted Cauchy–Schwarz argument in both orientations, and verify the selector counts and exponent arithmetic. The [recorded output](endpoint-weights-results.txt) is finite evidence. The asymptotic argument is not formally verified.
