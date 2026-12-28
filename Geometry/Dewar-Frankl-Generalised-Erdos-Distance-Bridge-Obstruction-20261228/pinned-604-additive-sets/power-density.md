# Pinned distances at power density in arithmetic rectangles

**28 December 2026 · AI-assisted proposed proof for independent review**

[Plane guide](README.md) · [Sparse pins](../pin-fibers/sparse-pins.md) · [Middle sieve](../pin-scales/sparse-middle.md) · [Checks](check_power_density.py) · [Output](power-density-results.txt)

## 1. A gain and an inverse statement

Let $P$ be any $n$ sites of a planar arithmetic rectangle
$$
          R=[m_1]v+[m_2]w,\qquad N=m_1m_2,\qquad [m]=\{0,\ldots,m-1\}
$$
with arbitrary real-linearly independent generators. Write
$$
        K=N/n,\quad T=\log K,\quad L=\log(2n),\quad
        \mathcal D=\sum_{x\in P}|\{|y-x|:y\in P,\ y\ne x\}|.
$$
Let $E(P)$ count the solutions of $x+y=x'+y'$ in $P^4$.

**Proposed result.** For some absolute $c>0$, sufficiently large $T$ and
$$
                         T\le c\log N ,
$$
one has for every fixed $\epsilon>0$
$$
         E(P)\le n^3 K^{-\epsilon}
           \quad\Longrightarrow\quad
              \boxed{\displaystyle\mathcal D\gg_\epsilon n^2\sqrt{T/L}.}   \tag{1}
$$
In particular the conclusion is **linear per pin on average** for $n=N^{1-\lambda}$ with fixed $0<\lambda\le c$, allowing dependence on $\lambda$. More generally (1) holds under the same power saving in the geometric alternatives below. This extends a gain from the regime $T\le c'\sqrt{\log N}$ in the [middle sieve](../pin-scales/sparse-middle.md) (SM). Here $c$ is independent of $\epsilon$.

For the more precise estimates normalize the two steps to $1,z$ by similarity. The case requiring attention has $z$ imaginary quadratic with field discriminant of absolute value $\Delta$. In its full integer ring $\mathcal O$ put
$$
    \mathfrak a=\mathcal O+\mathcal O z,\quad
    F=[\mathfrak a:\mathbb Z+\mathbb Z z],\quad
    A=\frac{\max(m_1,m_2|z|)^2}{N|\operatorname{Im}z|},
    \qquad
    \mathcal R=\max\left(\log\frac{n^3}{E(P)},\log\Delta,\log\frac{FA}{K}\right).
$$
There are absolute $C\ge1$ and $\kappa>0$ such that with $r=\min(T,\mathcal R)$,
$$
 \begin{aligned}
     r\ge C T^{1-\kappa}
      &\quad\Longrightarrow\quad
        \mathcal D\gg n^2\sqrt{T/L}\,(r/T)^C ,                         \tag{2}\\
     r\ge C T^{1-\kappa}
      &\quad\Longrightarrow\quad
        \mathcal D\gg n^2\sqrt{r/L} .                                  \tag{3}
 \end{aligned}
$$
We give a simpler argument for (2) before proving (3) in the same range. In particular $\log\Delta\ge\epsilon T$ or $FA\ge K^{1+\epsilon}$ suffices in (1). If the generator ratio is not imaginary quadratic the linear estimate holds outright. All powers, side lengths and coordinates may vary with $N$.

The proof uses [Rank two](rank-two.md) (RT), [Sparse pins](../pin-fibers/sparse-pins.md) (SP), [Two rotations](../pin-fibers/sparse-structure.md) (SA), [Denominator iteration](../pin-fibers/sparse-iteration.md) (SI) and SM as proposed inputs. In particular we use RT's reciprocal prime sum, based on Price §23, and the [one-band sieve](sieve.md). We use no pinned or ordinary distance conjecture.

The key change is in the mean of the small-prime orders. In SP the moment degree is of order $T$, while each modulus can be exponential in $T$. This requires room for products of size $\exp(O(T^2))$. We separate large **individual residue atoms** by a covering argument. For the rest we center the residue functions and use moments of order $O(T/V+1)$ on logarithmic modulus scales $V$. Products now only need size $\exp(O(T))$. The test uses **prime powers** as the scales, even when the prime itself is small.

## 2. The power estimates

Use SP §1. If every length has at most four displacement vectors in the difference rectangle, the linear bound is immediate. Otherwise $z$ is imaginary quadratic, $\Delta\ll N^8$, and
$$
            J(d)=(d)\mathfrak a^{-1}\text{ is integral},\qquad
            \mathrm N J(d)\ll N^{10}\quad(0\ne d\in R-R).
$$
When $\min m_i\le N^{1/3}$, RT's short-side estimate counts $O(N^{2/3+o(1)})=o(n)$ comparisons of displacement vectors with unequal absolute short indices. At a given pin each remaining displacement has at most four partners with equal absolute short index. This gives a linear estimate for every pin. So both sides can be taken larger than $N^{1/3}$.

Put $Y=e^{100T}$ and $H_p=\lceil100T/\log p\rceil$ for split primes $p\le Y$. Treat one ideal side at each such prime, chosen arbitrarily but fixed along its powers. The divisibility conditions $\mathfrak p^j\mid J(y-x)$ are coincidences under nested surjective linear maps $\phi_{p,j}$ from the integer coefficient pairs to $\mathbb Z/p^j$ as in SP. Count all coincidences at $x=y$. For uniform independent $x,y\in P$, set
$$
         f_{p,j}(x)=\Pr_y(\phi_{p,j}(x)=\phi_{p,j}(y)),\qquad
         D_{p,j}=\mathbb E_x f_{p,j}(x).
$$
Extend the functions $f_{p,j}$ to the whole coefficient rectangle by these formulas. They take values in $[0,1]$, with uniform residue mean $1/p^j$. On $P$ they are at most $\sqrt{D_{p,j}}$.

For all sufficiently large $T\le c\log N$ we claim
$$
                  M:=\sum_{p\le Y}(\log p)\sum_{j\le H_p}D_{p,j}\ll T.   \tag{4}
$$
Call $p$ light if on **both** sides $D_{p,1}<p^{-\alpha}$, for a fixed sufficiently small $0<\alpha<1/100$. For $\kappa\le\alpha/32$ we also claim
$$
          \sum_{\substack{\sqrt T<p\le e^U\\p\ {\rm light}}}
                    (\log p)\sum_{j\le H_p}D_{p,j}\ll U
                \qquad(T^{1-\kappa}\le U\le100T).                      \tag{5}
$$
The constants in (4) are independent of $\alpha$, which we choose only later. Both claims hold with any sublists, by nonnegativity.

### Large atoms

Initially $M\ll\log N$ by the ideal norm bound, since the diagonal contributes $O(n^{-1}Y T)$, negligible on decreasing $c$. In fact the same bound holds at every fixed $x$ for the sum defining $M$ with $D_{p,j}$ replaced by $f_{p,j}(x)$.

Fix $\gamma=1/16$. For $q=p^j>\sqrt T$ call the observation at $x$ large if $f_{p,j}(x)>q^{-\gamma}$. There are at most $q^\gamma$ residues giving such an observation, and it is possible only if $D_{p,j}\ge q^{-2\gamma}$. Write $\mathcal H$ for the prime powers satisfying this necessary condition among the powers under consideration. Then
$$
                     \sum_{q\in\mathcal H} q^{-1/2}
                              \ll T^{-3/16}M.                          \tag{6}
$$
Indeed $q^{-1/2}\le T^{-3/16}q^{-2\gamma}$.

For $x\in P$ let $S(x)$ be the sum of $\log p$ over its large observations, counting separately all indicated exponents $j$. Keeping just the highest indicated power per prime gives a product of log size at least $S(x)$. Each such power has log size at most $200T$. Thus if $S(x)\ge t$, some selection, using at most one power per prime, has product $Q$ in $[e^t,e^{t+200T}]$. For $0\le t\le t_0=(\log N)/20$, take $c$ sufficiently small that $Q\le N^{1/10}$. By the Chinese remainder theorem and counting in the rectangle, the fraction of $P$ satisfying all the selected conditions is at most $2e^T Q^{-1+\gamma}$. This uses only the surjections, since the corresponding residue fraction on coefficient pairs modulo $Q$ is at most $Q^{-1+\gamma}$. Summing and using (6) gives
$$
         \Pr(S\ge t)\le 2\exp\big(T+C T^{-3/16} M-(1/2-\gamma)t\big).
$$
At $t=t_0$ this is $O(N^{-c_0})$ for some absolute $c_0>0$ by the initial bound for $M$. Integrating up to $t_0$ and using the pointwise $O(\log N)$ bound on the weighted sum beyond that event yields
$$
      \mathbb E_x \sum_{(p,j)\text{ large at }x}(\log p) f_{p,j}(x)
                        \ll T+T^{-3/16}M.                              \tag{7}
$$
Here the summation is over observations large at $x$. The estimate uses $S(x)$ as an upper bound only on $S(x)\le t_0$. We do not need a uniform bound on $S$ past $t_0$.

### Centered moments on a scale

Consider any sublist of powers $e^V\le p^j\le e^{2V}$ with $\frac12\log T\le V\le200T$. For each prime put
$$
   g_p(x)=\frac{\log p}{V}
          \sum_{j\ {\rm in\ the\ sublist}}
                 f_{p,j}(x)\mathbf1_{\{f_{p,j}(x)\le p^{-\gamma j}\}},
      \qquad \mu_p=\mathbb E_{\rm res}g_p .
$$
The mean is under uniform coefficient residues, using the highest selected power at this prime. We have $0\le g_p\le 2e^{-\gamma V}=b_V$ and
$$
          \mu=\sum_p\mu_p\le \frac1V
                        \sum_{p^j\ {\rm selected}}\frac{\log p}{p^j}
                          \ll1 .
$$
For this last inequality sum the powers of exponent at least two by convergence, and use Chebyshev for the first powers.

Take $l=\lceil C_0 T/V\rceil$ with $C_0\ge4/\gamma$ fixed. In the independent uniform residue model, set $X_p=g_p-\mu_p$. For any integer $a\ge2$,
$\mathbb E|X_p|^a\le b_V^{a-2}\operatorname{Var}(g_p)\le b_V^{a-1}\mu_p$.
In the expansion of $(\sum X_p)^{2l}$ any term with a singleton prime vanishes. For $s\le l$ distinct primes the sum of absolute expectations is at most $s^{2l} b_V^{2l-s}\mu^s/s!$, by choosing an unordered set and assigning the positions. For large $T$ this gives
$$
          \mathbb E_{\rm res}\left|\sum_p X_p\right|^{2l}
                            \le (C l)^{2l}e^{-\gamma Vl}.               \tag{8}
$$

Every monomial uses a product of highest powers at most $e^{4lV}\le N^{1/10}$ if $c$ is small. For each, the signed difference of rectangle and independent means is $O(e^{4lV}N^{-1/3})$ by counting residue classes, since $|X_p|\le1$. There are at most $e^{4lV}$ monomials. Because $lV\le(C_0+200)T$ we may take $c$ small enough for their total error to be $\le e^{-2\gamma Vl}$. Restricting the nonnegative even power to $P$ now costs $e^T$. Taking roots and using $T/(2l)\le\gamma V/8$ gives
$$
      \mathbb E_P\sum_p Vg_p(x)
              \le \sum_{p^j\ {\rm selected}}\frac{\log p}{p^j}
                         +O\big((T+V)e^{-\gamma V/4}\big).             \tag{9}
$$
The deterministic threshold defining each $g_p$ depends on $P$, but is fixed before the residue averaging.

### Summing up

Use disjoint ranges of successive doubled $V$ from $\frac12\log T$ through $200T$, intersected with the actual powers. The errors in (9) sum to $O(T^{1-\gamma/8})$. For (4) the main terms cost $O(T)$ and powers up to $\sqrt T$ cost $O(\sqrt T\log T)$ even at unit probability. Add (7) and absorb $O(T^{-3/16})M$.

For (5) the main terms cost $O(U)$ including all higher powers. At a light prime above $\sqrt T$ every $f_{p,j}\le T^{-\alpha/4}$. Thus on $S\le t_0$ the contribution in (7) for these primes improves by the factor $T^{-\alpha/4}$, since the same integration bounds $\mathbb E[S\mathbf1_{\{S\le t_0\}}]$ by $O(T)$ after (4). The exceptional event still costs $O(N^{-c_0}\log N)$. This proves (5).

## 3. A first comparison, using only the high sieve

We detail the uniformities needed when $T$ can be a fixed fraction of $\log N$. Take a small absolute loss allowance $\eta<10^{-6}$. At every split prime $Y<p\le X=N^\theta$ forbid positive order of $J(y-x)$ on one fixed side, writing $W_h$ for passage and $\Omega_h=\prod(1-1/p)$ on this range. Use SP §3 and SA §§2–3 with this accuracy, choosing $\theta$ sufficiently small then $c$ so $Y\le X$ and $Y^2\le N^{1/100}$. We recall three estimates. Write $\mathbb E$ for averages over $P^2$, and $U_h$ for the nonnegative upper sieve polynomial with independent mean $\mu_h\le(1+\eta)\Omega_h$.

* For $I,J\subseteq P$, the number of passing pairs in $I\times J$ is at least $(1-\eta)\Omega_h |I||J|-O_\eta(\Omega_h N\sqrt{|I||J|}/Y)$. There is a corresponding upper estimate with $1+\eta$ for $U_h$.
* For any nonnegative sum $G$ of weighted order tests below or at $Y$, with individual moduli at most $Y^2$ and independent mean $g_0$,
$$
                 \mathbb E U_h G
                  \le \mu_h\mathbb E G+O_\eta(\Omega_h g_0 K/Y).       \tag{10}
$$
* For $u,v$ rotations, let $Q_{u,v}(I,J)$ count pairs $(x,y)\in I\times J$ with both $x+u(y-x),x+v(y-x)$ in $P$. The sum of $U_h$ over those pairs is at most
$$
              \mu_h Q_{u,v}(I,J)+O_\eta(\Omega_h N^2 Y^{-1/16}).       \tag{11}
$$

These are the estimates inside the cited proofs. For (10) and the first estimate the two frequency blocks have disjoint prime supports and the individual denominators after multiplication stay below $N^{1/50}$, as required by the rectangle Gram bound. For (11) the four-dimensional cube calculation in SA uses at most $O(N^{16/1000})$ terms with moduli at most $N^{16/1000}$, giving the negligible boundary error there also for $Y=e^{100T}$ on reducing $c$. Those proofs have no further need of $T^2\ll\log N$.

If $\log\Delta\ge C_* T$ with $C_*$ a sufficiently large absolute constant, use SP §4 with its higher sieve cutoff $Y'=\Delta^\xi$, where $\xi$ is small enough and $C_*\xi\ge100$. Here and in this paragraph $Y'$ denotes the **lower** end of the sieved prime range. To see the mean estimate for that argument, for powers at most $Y$ use (4), and for terms with powers above $Y$ the nonconstant coefficients of the sum of order tests weighted by $\log p$ are $O((\log Y)/Y)$ on either side as in SP §3. Indeed a nonzero frequency belongs to just one prime and the powers that can generate it have geometric weights $p^{-j}$. Their uniform main terms cost $O(\log Y')$ and the Gram error is $O(K(\log Y)/Y)$. The caps up to $(Y')^2$ are within the modulus budget by $\Delta\ll N^8$ and small $\xi$. Applying (10) at $Y'$ and deleting cap hits as in SP leaves $\gg n^2\sqrt{\log Y'/L}$ passing arms with small part of norm $\le\Delta^{1/3}$. Grouping the orders above $X$ costs a bounded factor. Ratios of the remaining equal-length displacements have denominator norm $\le\Delta^{1/3}$ and hence are real, by the imaginary part bound in RT. Thus $\mathcal D\gg n^2\sqrt{T/L}$. Fix $C_*$ and henceforth assume $\log\Delta<C_* T$. Then
$$
                             \Omega_h\gg\sqrt{T/L}                     \tag{12}
$$
by RT's uniform reciprocal estimate.

Discard the diagonal and every pair reaching a cap $H_p$ on either side. This costs $o(\Omega_h n^2)$ by (10), since $\sum_{p\le Y} p^{-H_p}\ll Y^{-1/2}$ and each congruence has probability $O(K/p^{H_p})$ by counting in the rectangle. By (4), (10) and Markov discard at most $\eta\Omega_h n^2$ more to make the total log score
$$
           \sum_{p\le Y}\log p\,
                \big(v_{\mathfrak p}(J(d))+v_{\bar{\mathfrak p}}(J(d))\big)
                         \le C_2 T ,                                  \tag{13}
$$
summed over split primes for $d=y-x$. All the independent means in this step are $O(T)$ or smaller. Fix $C_2$ before choosing $\alpha$.

We need one consequence of SI §2 with a check on its range. For distinct nonreal rotations $u,v$ in $\mathbb Q(z)$ suppose
$$
                  Q_{u,v}(I,J)\ge n^2 e^{-4s},\qquad
                          1\ll s\le T/2 .
$$
Then the log norms of their denominator ideals, denoted by $H(u),H(v)$, are at most $C_1 s$ and $\log\Delta\le C_1 s$, with $C_1$ absolute. Indeed the alternating path argument of SA §4 gives $B\subset P$, $|B|\ge n e^{-O(s)}$, with $|B-B|+|B-tB|\le e^{O(s)}|B|$ for $t=[u/(u-1)]/[v/(v-1)]$. In SA §5 for the numerator or denominator ideal of $t$ of norm $d_0>1$, the distinct digit argument gives
$$
             \frac{\log |B|}{1+\log(C N^{10})/\log d_0}\ll s .
$$
For $c$ sufficiently small $\log|B|\ge(\log N)/2$ and the alternative $s\gg\log N$ is impossible, so $\log d_0\ll s$. The formulas in SA §5 then give the stated rotation and discriminant estimates, including positive clearing integers of size $\exp(O(s))$. This replaces the use of $s=o(\log N)$ in SI.

## 4. Groups and the inverse bound

Choose $\alpha$ with $2\alpha C_2\le 1/8$, $2\alpha C_1\le 1/2$, and choose $\kappa\le\alpha/32$ sufficiently small. In addition to (5) we take $\kappa$ small enough for the middle sieve in §5. We will use any parameter
$$
                         T^{1-\kappa}\le b\le c_2 T
$$
with $c_2$ sufficiently small. At the light primes $\sqrt T<p\le e^b$ the total log score on both sides has mean $O(b)$ by (5). On light primes $e^b<p\le Y$ the mean number of prime factors with multiplicity is $O(1+\log(T/b))$ by (5) over bands $U/2<\log p\le U$ starting from $U=100T$ and halving down to $b$. In these averages cap all orders. Independent-residue means obey the same bounds. Apply (10) and Markov and make deletions costing at most $2\eta\Omega_h n^2$ to enforce these bounds pointwise with larger fixed constants.

At fixed pin and radius group the retained arms by their two orders at all split $p>X$ and at light $e^b<p\le Y$. There are at most
$$
                                 C(T/b)^{C_3}
$$
groups per pin and radius for some absolute $C_3$, since the sum of the two orders is fixed, $1+h\le 2^h$, and the total order above $X$ is bounded by the norm bound. In each group the high sieve fixes all other orders above $Y$.

The list of possible ratios of two displacements in a group, taken over **all** groups but restricted to $H(u)\le h$, has size at most
$$
                            \exp(C_4 b+2\alpha h).                    \tag{14}
$$
The low primes $p\le\sqrt T$ cost $O(\sqrt T\log T)$ in log count by the caps. At light primes between $\sqrt T$ and $e^b$, use the two products of prime powers per arm from the retained log score. For all remaining split primes that can change, called heavy here, (4) gives
$$
                    \sum_{\rm heavy}p^{-\alpha}\log p\ll T,\qquad
               \sum_{\rm heavy}p^{-2\alpha}\ll T^{1-\alpha/2}=o(b).
$$
A signed change of $j$ orders on one side determines the opposite change and contributes $|j|\log p$ to $H(u)$. Thus the changes have at most $e^{2\alpha h}\prod_{\rm heavy}(1+2\sum_{j\ge1}p^{-2\alpha j})$ possibilities. The unit ambiguity is at most six. This proves (14), and (13) gives the initial bound $h_0=C_2 T$.

Suppose
$$
                 \mathcal D\le c_3 n^2\sqrt{T/L}\,(b/T)^{C_3}.         \tag{15}
$$
With $c_3$ small, discarding groups with fewer than five arms costs at most $\eta\Omega_h n^2$ by (12). Freeze the others. For any $I,J\subset P$ consider the base arms in $I\times J$. At step $l$ put
$$
              s_l=C_4 b+2\alpha h_l,\qquad h_{l+1}=C_1 s_l.
$$
Taking $c_2$ small gives $s_l\le T/2$ throughout and $s_l=O(b)$ after $O(\log T)$ steps. Delete base arms admitting two simultaneous nonreal rotations from the current list in (14) with $Q_{u,v}(I,J)<n^2 e^{-4s_l}$, where the rotations are distinct. By (11) the cost is
$$
       O_\eta\!\left(\Omega_h n^2 e^{2s_l}
                  (e^{-4s_l}+K^2 Y^{-1/16})\right)
                       =o(\Omega_h n^2/\log T).
$$
Use the **original** frozen targets at every stage. Each retained base arm has at least two nonreal rotations to its group. Pairing each with one of the others puts it in the next list by §3. Include a last deletion at $s_l=O(b)$. The remaining count is at least
$$
                  \Omega_h((1-\eta)|I||J|-10\eta n^2).                \tag{16}
$$
Every remaining base arm carries a pair of distinct nonreal rotations with simultaneous count $\ge n^2 e^{-O(b)}$ in $I\times J$ and clearing integers at most $e^{O(b)}$.

Taking $I=J=P$ gives $\log\Delta\ll b$ and $\log(n^3/E(P))\ll b$, the latter since the occurrence count of even one nonidentity rotation is at most $\sqrt{n E(P)}$ by SP §7. For clarity we spell out the use of SA §§6–7 for $FA$. Write $h_*=N|\operatorname{Im} z|/\max(m_1,m_2|z|)$ for the perpendicular width. Each retained arm and one of its rotations have perpendicular component bounded by $h_*$. The sine of the angle is at least $e^{-O(b)}$ by clearing the rotation, so the arm has length at most $e^{O(b)}h_*$. Also its displacement in $(\mathbb Z+\mathbb Z z)/F\mathfrak a$ is annihilated by a nonzero integer of magnitude at most $e^{O(b)}$, using the integral-basis coefficient of the cleared rotation as in SA §6. This gives a set of at most $e^{O(b)}$ possible coset differences.

For $I=J=P$ sum the high sieve upper estimate over pairs of cosets with these differences. Its total error is $O_\eta(\Omega_h N n e^{O(b)}/Y)=o(\Omega_h n^2)$ by decreasing $c_2$, since at each difference the sum of the square roots of products of class sizes is at most $n$. By (16) a union of $e^{O(b)}$ cosets contains at least $0.95n$ points. Use (16) again on the first and last $\lfloor n/50\rfloor$ sites along the longest side to fit the intermediate sites into a disk of radius $e^{O(b)}h_*$. Intersecting, at least $0.9n$ sites meet both conditions.

One coset therefore has at least $n e^{-O(b)}$ of these sites. The lattice $F\mathfrak a$ has minimum spacing at least $\sqrt{2F|\operatorname{Im}z|/\sqrt\Delta}$ by ideal norms. Packing gives $n e^{-O(b)}\le e^{O(b)}(1+N/(FA))$, using the discriminant conclusion. The additive one is harmless after decreasing $c_2$ and $c$, giving $\log(FA/K)\ll b$.

We have proved $\mathcal R\le C_5 b$ under (15). Take $b=\min(c_2 T,r/(2C_5))$, adjusting the threshold constant in (2). This proves (2) and hence (1) once $T$ is sufficiently large in terms of $\epsilon$. For the remaining bounded range in (1), apply RT at the corresponding fixed positive density. The same inverse implication gives the simultaneous-rotation conclusion even if the small value of $\mathcal R$ alone poses no obstruction.

## 5. The sharper gain on the intermediate range

Assume just $T^{1-\kappa}\le b\le c_2 T$ as in §4. We claim $\mathcal R\le C_7 b$ already follows under
$$
                           \mathcal D\le c_4 n^2\sqrt{b/L}.             \tag{17}
$$
A single moment degree $\asymp T/b$ in the first version of SM §5 would require room for log moduli of order $T^2/b$. Splitting according to the largest prime alone still loses a factor from the block truncation degrees. We instead group **centered supports** by their total log modulus. For this we need simultaneous control on residue probabilities, obtained by adapting the [spread sieve](../pin-couplings/spread-sieve.md) (SS) with a fixed exponent. We also shorten the score in each moment.

In the case $\log\Delta<C_* T$ take
$$
                        B=\max(b,\xi\log\Delta)\le T
$$
with $\xi$ sufficiently small. Besides the high tests, use the SM middle tests forbidding one side at each light $e^B<p\le Y$. Write $W_m$ for passage, $\Omega_m$ for the product of $1-1/p$ there and $\Omega=\Omega_m\Omega_h$. Then $\Omega_m^{-1}\ll T/B\le T^\kappa$ and $\Omega\gg_\xi\sqrt{B/L}$ by the ordinary Mertens product and RT, respectively.

### A shorter score and spread classes

The only score $G$ besides the constant one that we use in this step is the total of the $\log p$ order tests on both sides at light $\sqrt T<p\le e^B$, keeping only
$$
                         p^j\le e^{C_8 B}, \qquad C_8=4/\gamma
$$
and $j\le H_p$. Thus its ordinary mean is $O(B)$ by (5), and its prime support is disjoint from both sieve ranges.

Use the two middle sieve polynomials of SM §3, upper and error. We allow any sublist of the middle primes, with the tolerance fixed sufficiently small in terms of $\eta$. In particular each polynomial $U$ has an expansion
$$
           U-\mu(U)=\sum_{S\ne\varnothing} c_S\prod_{p\in S}g_p,
             \qquad g_p=1_{\{\text{tested residue agrees}\}}-1/p ,
$$
where $\mu$ denotes independent mean. The coefficients are bounded by $T^{O_\eta(1)}$, and $d_S=\prod_{p\in S}p\le e^{D T}$ with $D$ fixed. Indeed the blocks in SM have bounded reciprocal sums, log endpoints $100T/2^j$ and degrees $O_\eta(j+1)$. The modulus bound follows by summing degree times log endpoint, and for the coefficients one sums reciprocal weights over possible supersets as in SM.

Partition the **targets** up to $e^{-T}n$ discarded sites. With at least $e^{-T}n$ sites remaining in $P_0$, use the SS §2 maximization
$$
     \max_{l,C_l}\ l^{3/4}\Pr_{P_0}(C_l)
$$
over squarefree $l\le e^{(D+12)T}$ supported on middle primes and prescribed residues on the tested sides there, including $l=1$. Each such event $C_l$ has probability $\le 2 e^{2T}/l$ by rectangle counting, taking $c$ sufficiently small. The maximizing $l$ therefore satisfies $\log l\le9T$. Extract $F=P_0\cap C_l$ as a target class and continue with the remaining sites. Each $F$ has size $\ge n e^{-9T}$. On middle primes outside $J_F=\{p:p\mid l\}$ we have
$$
          \Pr_F(C_d)\le d^{-3/4}\qquad (d\le e^{D T})                   \tag{18}
$$
with the same squarefree convention, by comparing with $ld$. The exponent $3/4$ keeps all moduli within $e^{O(T)}$.

Omit $J_F$ from the middle tests on target class $F$ for now. Their reciprocal sum is $\le(9T/B)e^{-B}$. The cost of restoring them **even using just the high tests** is negligible. In fact, for a fixed target the discarded sources are in a union of $|J_F|$ prescribed residues, the same union throughout $F$, of total $P$-mass at most $(9T/B)e^{-\alpha B/2}$ by lightness. Apply the first estimate of §3 with this source set and $F$, and sum. Even bounding the Gram error once per class by $O_\eta(\Omega_h n^2 K/Y)$ costs $o(\Omega n^2)$ since there are at most $e^{9T}$ classes. The omitted target remainder also costs $o(\Omega n^2)$ by that estimate.

### Centering by total log modulus

On $F$ expand the two polynomials with $J_F$ omitted. Group the supports by $V\le\log d_S<2V$ over successive doubled $V$ starting at $B$. Write $U_V$ for that part of the centered expansion. Take $k=2\lceil C_9 T/V\rceil$ and
$$
            f(x)=\mathbb E_{y\in F} 1_I(y)G(y-x) U_V(y-x)
$$
for any $I\subset P$. Expand the moment of $f^k$ over $k$ shifts. The cost of replacing uniform $x$ in the rectangle by independent residues is at most $e^{O_\eta(kV)}N^{-1/3}$ by counting residue classes. Indeed each support is specified by an integer below $e^{2V}$, the coefficients are polynomially bounded, and $G$ has term count, individual moduli and sup norms bounded by $e^{O(V)}$. As $kV\ll_{C_9,D} T$, take $c$ small enough for error $\le e^{-10kV}$.

For the independent mean over $x$, the auxiliary score product contributes at most $(CkT)^k$ uniformly in the shifts, by Hölder and the bounded exponential moment at scale $400T$ on either side as in SM §3. It separates from the centered factors. Any prime occurring just once among $S_1,\ldots,S_k$ makes the latter mean zero. For the rest take absolute values after the separation and average the centered products in the independent shifts. For fixed $x$ and one support $S$,
$$
         \mathbb E_{y\in F}\prod_{p\in S}|g_p(y-x)|
                          \le 2^{|S|}d_S^{-3/4}
$$
by expanding the upper bounds $1_{\{\text{residues agree}\}}+1/p$ and using (18) on each subproduct. Thus with $m=\sum |S_i|$, the absolute cost averaged over shifts for the centered factors is at most
$$
              2^m e^{-Vk/4}\prod_{p\in\cup_i S_i}p^{-1},
$$
since each prime occurs at least twice.

Here $k\le m\le 2k V/B$. The choices of support sizes, partitions of the $m$ positions and assignments of primes with reciprocal weights cost at most $2^m m^m(C\log T)^m$ as in SM. With the coefficients and auxiliary scores included this costs $\exp(O_\eta((kV/B)\log T))=\exp(o(kV))$. Consequently the rectangle moment is at most $e^{-Vk/5}$ for large $T$. After the restriction loss $e^T$ and taking roots, $\mathbb E_P|f|\le e^{-V/10}$ on taking $C_9\ge10$. The sum over the scales is $o(\Omega_m)$ uniformly in $F$.

### Transfer to the full tests

For a high upper or error polynomial $U'$ and a middle one $U$ on class $F$, the Gram estimate SM §4 gives
$$
 \mathbb E 1_I(x)1_{I'\cap F}(y)G U (U'-\mu(U'))
                       \ll_\eta \Omega_h T K/Y
$$
in absolute value, with $I,I'\subseteq P$. Indeed $GU$ is nonnegative of independent mean $O_\eta(T)$ with individual moduli $\le e^{O_\eta(T)}\le N^{1/100}$ for small $c$. The error is summable over the $\le e^{9T}$ classes at cost $o(\Omega)$. For the remaining term with factor $\mu(U')$, replace $U$ by its independent mean by the preceding moment estimate. The errors here are $o(\Omega)|F|/n$ and the means on the different classes use middle products $(1+o(1))\Omega_m$.

Apply the upper and lower polynomial inequalities as in SM §4. Restore the omitted primes for the lower bound and retain only the partitioned targets throughout. Writing $W$ for $W_m W_h$ with the target remainder discarded, we obtain
$$
 \mathbb E 1_I(x)1_{I'}(y)W\ge(1-\eta)\Omega |I||I'|/n^2-o(\Omega),
                    \qquad \mathbb E WG\ll\Omega B .                    \tag{19}
$$
For the upper score bound we used the ordinary mean over all pairs, by nonnegativity. No uniform bound for the ordinary score conditional on $F$ is required.

### Recovering the rest of the score

At cost $o(\Omega n^2)$ delete the cap hits as in §3, even using only the high tests. Discard sources with $S(x)>C_{10}T$ on either side, using the large-observation score of §2. For $C_{10}$ sufficiently large these have fraction $O(e^{-T})$ by (4), (6) and the tail proof, decreasing $c$ so the threshold stays below $t_0$. The high upper estimate gives cost $o(\Omega n^2)$. Thus the log score of all large observations on each remaining source is $O(T)$ deterministically.

We can also use (10) for a sum of order tests in which each term has its own restriction on $x$. Apply the estimate separately to each, restricting the first Fourier sum to the indicated subset of $P$. The error only decreases in the Gram bound, so it suffices to use the sum of the unrestricted independent means in the error. For all terms below this is $O(T)$.

* At untested primes $p\le\sqrt T$ and heavy primes above $\sqrt T$, the log score of observations that are not large has ordinary mean
$$
             \ll\sqrt T\log T+
                    \sum_{\rm heavy,\ p>\sqrt T}p^{-\gamma}\log p
                      \ll \sqrt T\log T+T^{1-(\gamma-\alpha)/2}.
$$
The powers up to $\sqrt T$ cost $O(\sqrt T\log T)$ even at unit probability. Above this cutoff a nonlarge atom has mass at most $p^{-\gamma j}$, and the heavy sum follows from (4). By (10) with the source restrictions, this costs $o(\Omega T)$ in normalized weighted mean, since $\Omega_m^{-1}\ll T^\kappa$.
* At the light primes $\sqrt T<p\le e^B$ beyond the shorter score cutoff, nonlarge observations have ordinary mean score $\ll B e^{B-\gamma C_8 B}$ by summing the geometric tails. For large observations the mean is $O(T^{1-\alpha/4}+N^{-c_0}\log N)$ as in the proof of (5). Applying (10) again to both parts gives $o(\Omega B)$ since $\kappa\le\alpha/32$.

Consequently, after a further loss of at most $3\eta\Omega n^2$ using Markov, the full **untested** score is $\le C_2 T$ and the light score through $e^B$ above $\sqrt T$ is $O(B)$, now including every retained power. One may enlarge $C_2$ before choosing $\alpha$, since (4), the large-observation bound and the constant in the main term of (9) are absolute. The lower order errors can then be made small by taking $T$ large.

### Finishing the sharper estimate

The middle tests fix the allocations at light primes above $e^B$ through $Y$. Only a bounded number of groups per pin and radius is needed. Equation (14) holds with $B$ in place of $b$. Consequently (17) discards only a small fraction of passing arms in groups below size five, by the lower bound on $\Omega$ and sufficiently small $c_4$. In (11) discard the middle tests for the upper bound. The factor $1/\Omega_m\ll T$ is absorbed by the exponentially small errors. We obtain (16) with $\Omega$ in place of $\Omega_h$, with clearing integers, reciprocal pair frequencies and discriminant bounded by $e^{O(B)}$. Take $c_2,\xi$ sufficiently small for the iteration.

For the cosets use the tail argument of SM §6. If $S$ is the set of possible differences, $|S|\le e^{O(B)}$, take the largest $\lceil T^3(1+|S|)\rceil$ classes, or all classes if fewer exist. For targets in the tail the high sieve upper estimate summed over coset pairs at those differences is
$$
                 O_\eta(\Omega_h n^2/T^3+\Omega_h N n |S|/Y)
                                  =o(\Omega n^2).
$$
This contradicts (16) if the tail has at least $n/20$ points. There are still only $\exp(O(B))$ retained cosets. The disk and packing arguments apply as before, giving $\mathcal R\le C_7 B$. The constant $C_7$ is independent of decreasing $\xi$, which affects only the comparison of (17) with $\Omega$ and hence the choice of $c_4$. Take $C_7\xi<1/2$ to get $B=b$. This proves the asserted inverse implication. Choosing $b=\min(c_2 T,r/(2C_7))$ gives (3).

## 6. Scope, checks and next question

For example, let $n=N^{1-\lambda+o(1)}$ with fixed $0<\lambda<c$, and $E(P)\le n^{3-\delta}$ for fixed $\delta>0$. The linear pin sum holds on every fixed positive fraction of the sites by using a smaller fixed power saving there. Thus outside any prescribed fixed exceptional fraction the pins each see $\gg n$ radii. The [graph assembly](extensions.md) gives $\gg_G n^{v-1}$ distinct labeled length records for each fixed connected graph, with constants also depending on $\lambda,\delta$, using the additional rooted bridgeless result for graphs with cycles. In this example the energy bound is compatible with arbitrary patterns inside the ambient rectangle.

The estimates concern point sets in a specified rank-two arithmetic rectangle. They leave sparse sets with $\mathcal R$ small relative to the threshold untreated. In particular the gap between the energy restriction here and the bounded doubling case remains real. The centered estimate (9) only bounds a first moment of orders. At smaller scales the deterministic count of heavy-prime choices in (14) and the large-atom part of (5) can both exceed the available budget. Can one keep the gain in (3) below this threshold?

The [diagnostic](check_power_density.py) and [its output](power-density-results.txt) exercise the simultaneous large observations, the centered residue moments and their finite rectangle errors, the extraction in (18), the changes of order and examples of pinned counts. They do not establish the limiting estimates or the cited inputs.
