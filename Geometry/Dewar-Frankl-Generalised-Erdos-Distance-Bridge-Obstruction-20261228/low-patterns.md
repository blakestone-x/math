# Correlated residue classes and pinned distances via the larger sieve

27 December 2026 · Proposed proof for review

## 1. A squarefree example and the general theorem

Let $S$ be **one arbitrary nonempty subset** of $(\mathbb Z/Q)^2$, with $Q\le m^{1-\epsilon}$. Take all integer coefficient pairs $(a,b)$ in $[0,m)^2$ reducing into $S$. From their images $a+bz$ for $z\in\mathbb C\setminus\mathbb R$ keep any fraction at least $\delta$, obtaining $P$ of size $n\ge 2$. Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$. We fix $0<\epsilon,\delta,\kappa<1$ and $C\ge 1$. All implicit constants can depend on these parameters.

First take $z=i$ and $Q$ squarefree. At each prime $p\mid Q$ with $p\equiv 1\bmod 4$, choose $h^2=-1$ in $\mathbb F_p$ and form the image
$$
                 S_p=\{(a+hb,a-hb):(a,b)\in S\}.
$$
At every point of $S_p$ let $R$ and $T$ be the sizes of its row and column in $S_p$. Our sufficient condition is
$$
                              RT\le C p^{1-\kappa}.                 \tag{1}
$$
There are no restrictions at the other primes, or on correlations. Then
$$
             \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)} .            \tag{2}
$$
For instance, one can take a subset of a product of sets of size $\lfloor p^{0.49}\rfloor$ on each split side, and couple all these choices arbitrarily. The subset can have vanishing density in the product. One can also allow large projections on both axes, for example a union of disjoint square blocks of that side length with disjoint row sets and disjoint column sets. The [second-moment condition](pin-scales/correlated.md) on projection fibers is unnecessary here.

For general $z$ outside imaginary quadratic fields every pin sees at least $(n-1)/4$ distances by [Rank two](pinned-604-additive-sets/rank-two.md), denoted RT. In the quadratic case write $K=\mathbb Q(z)$, $\Delta=|\operatorname{disc} K|$, $\mathcal O=\mathcal O_K$ and $\mathfrak a=\mathcal O+z\mathcal O$. At each split $p^k\Vert Q$, identify $\mathfrak a\otimes\mathbb Z_p$ with $\mathbb Z_p^2$ by a local ideal generator and the two split factors. Take $S_p$ to be the image of $a+bz$ from $S$ in these coordinates modulo $p^k$. This definition allows a noninjective map on coefficient classes. Either individual coordinate map on unrestricted coefficients is surjective, since $1,z$ generate $\mathfrak a$. Which generator is chosen makes no difference to the following tests.

For each $w\in S_p$ and each choice of coordinate $s$, write $t$ for the other coordinate. Require that there exist $\alpha,\beta\ge0$, allowed to depend on $p,w,s$, with $\alpha+\beta\le 1-\kappa$ and the following properties.

* Restrict $c\in S_p$ to $c_t=w_t\bmod p$. For each $0\le j<k$ the values $c_s$ agreeing with $w_s$ modulo $p^j$ occupy at most $C p^\alpha$ classes modulo $p^{j+1}$.
* Fix any $c_s$ agreeing with $w_s$ modulo $p$. Among the corresponding $c\in S_p$, the values of $c_t$ in **any** class modulo $p^j$ occupy at most $C p^{\beta d}$ classes modulo $p^{j+d}$ whenever $0\le j<j+d\le k$.

These two bounds control, respectively, the residue of a unit rotation and the free digits in the coordinate expanded by a nonunit rotation. At $k=1$ the quantities bounded are the row and column sizes through $w$. Condition (1) implies the bounds, by using exponents $\log_p\max(1,R/C)$ and $\log_p\max(1,T/C)$ in the appropriate order. A simpler sufficient condition at arbitrary depth is that on each side every occupied class has at most $p^{\eta_s}$ children at the next digit at every level, with $\eta_1+\eta_2\le 1-\kappa$.

**Claim.** Under these hypotheses, with $L=\log(2n)$,
$$
                \sum_{x\in P}D_x(P)
                   \gg n^2 \sqrt{\frac{\min(\log(3\Delta),L)}{L}}.   \tag{3}
$$
No bound on the index of the generator lattice in $\mathfrak a$ is imposed. All statements persist inside each fixed positive fraction of $P$ by changing $\delta$. The argument uses the elementary [one-band sieve](pinned-604-additive-sets/sieve.md) and the arithmetic and split-prime estimate of RT. It uses neither an inverse theorem for distances nor additive energy. The main new step in the argument is the summation in §5.

## 2. Passing arms

Assume $m$ sufficiently large. Put $M=\lceil m/Q\rceil$. Each class has between $(M-1)^2$ and $M^2$ sites and $n\asymp_\delta |S| M^2$, so $\log M\asymp_\epsilon L\asymp_\epsilon\log m$ for large $m$. We work with the classes containing at least $\delta M^2/4$ points of $P$, of which there are $\gg_\delta|S|$. In counting arms $(x,y)$ use only points in these classes, and $x\ne y$.

If each positive length has at most four displacement vectors, (3) follows directly. Otherwise RT gives $\Delta\ll m^{16}$ and
$$
              J(v)=(v)\mathfrak a^{-1}\text{ integral},\qquad
              N J(v)\ll m^{20}
$$
for every nonzero displacement $v$. At a split rational prime $p$ write $v_1,v_2$ for the orders of $J(v)$ on its two sides. These are exactly the valuations of the two local coordinates of $v$. Equal lengths determine their sum.

Set $\ell=\log(3\Delta)$, $X=M^\theta$ and $Y=\max(H,\exp(\lambda\ell))$. Choose $H$ sufficiently large and $\theta<1/8$ sufficiently small for the one-band sieve, including upper estimates on boxes of side $\gg M^{1/2}$. Then choose $\lambda>0$ sufficiently small. We need $Y<X$, $Y^3$ within the auxiliary modulus range of the sieve, and two smallness conditions below. The constants in the trimming step are independent of any further decrease in $\lambda$.

At each split $Y<p\le X$, put $k=v_p(Q)$, possibly zero. If either side of $v=y-x$ has order at least $k$, require that side's order to be **exactly** $k$, choosing the first if both qualify. If neither qualifies make no test. In particular when $p\nmid Q$ the first order must vanish. With two endpoint classes fixed, each test excludes one affine linear congruence on the difference of the free coefficient vectors, of density $1/p$. Indeed one divides the selected local coordinate by $p^k$, and $Q/p^k$ is a unit. Write $\Omega_{a,b}$ for the product of $1-1/p$ over the tests used on the two classes $a,b\in S$. Uniformly,
$$
             \Omega_{a,b}\ge\prod_{Y<p\le X,\ p\ {\rm split}}(1-1/p)
                    \gg_{\lambda}\sqrt{\log Y/\log X}
                    \gg \sqrt{\min(\ell,L)/L}                      \tag{4}
$$
by RT's uniform split-prime estimate.

For each of our dense ordered class pairs the one-band bounds give $\asymp_\delta\Omega_{a,b} M^4$ passing arms. The diagonal is negligible. Also require, on **each arm**,
$$
        \sum_{p\le Y,\ p\ {\rm split}}\sum_{i=1}^2
                (v_i-v_p(Q))_+\log p\le B\log Y                    \tag{5}
$$
for a sufficiently large fixed $B$. Indeed for $1\le j\le j_p=\lceil 2\log Y/\log p\rceil$ a hit $v_i\ge v_p(Q)+j$ costs $O(\Omega_{a,b} M^4 p^{-j})$. It is impossible if the classes disagree on the first $v_p(Q)$ digits, and otherwise the auxiliary one-band estimate applies after dividing them out. Since $p^{j_p}\le Y^3$, deleting cap hits costs $O(\Omega_{a,b}M^4/Y)$. The sum of the truncated weights costs $O(\Omega_{a,b}M^4\log Y)$ by $\sum_{p\le Y}(\log p)/(p-1)\ll\log Y$. Take $H$ and then $B$ large. The same order of passing arms therefore remains per class pair.

At a fixed pin and radius group the remaining arms by the orders at all split $p>X$. There are boundedly many groups, since the sum of the orders there is $O(\log m/\log X)$. A comparison within a group is described by
$$
                       u=\frac{z'-x}{y-x},\quad |u|=1,\quad z'\in P.
$$
Write $q$ for the norm of its reduced denominator ideal. At a changed prime $p$ the multiplier on side $s$ has valuation $r>0$ and that on side $t$ has valuation $-r$. We call $s$ the contracted side and $t$ the expanded side. Since $u\bar u=1$, only split primes change, and $q=\prod p^r\ll m^{20}$ because the denominator divides $J(y-x)$. For any specified prime powers and side choices there are at most six rotations, by ideal factorization and the unit bound in imaginary quadratic fields.

## 3. The two local estimates

Fix the ordered input classes $a,b$ throughout. At each split prime write $w$ for the image of $a$ when $k>0$. On the first arm $v=y-x$, call a change **exceptional** if the contracted side has $v_s\ge k$. Otherwise call it ordinary.

An exceptional change can occur only at $p\le Y$. In the tested range, if both orders are at least $k$, the total is at least $2k$ and every passing arm of this length has both orders at least $k$. Indeed exactly one such order would be forced to equal $k$, giving total below $2k$. The first order is thus fixed at $k$ on all arms in this case. If exactly one order is at least $k$, it is $k$ and cannot increase. This proves the assertion, including $k=0$. Moreover each exceptional change contributes at least $r\log p$ to (5) for the second arm. Hence the part $q_0$ of $q$ from these changes satisfies
$$
                              q_0\le Y^B.                          \tag{6}
$$

For an ordinary change we have $k>0$, $v_s=j<k$ and $v_t\ge1$. These last two requirements depend only on $a,b$ and the ordered sides. Make a list of all such **possible** $(p,s)$ at $p\le X$, regardless of whether a change occurs. Attach the exponents $\alpha,\beta$ from §1 to each entry using $w$. Two facts hold.

1. At this prime, **every** comparison with $p\nmid q$ has its multiplier on side $s$ in a set of at most $C p^\alpha$ residues modulo $p$ determined by the input classes. In fact $z'_t=w_t\bmod p$ and $z'_s=w_s\bmod p^j$ in the local coordinates. Dividing $z'_s-w_s$ by $p^j$ and then by the nonzero digit of $(y_s-x_s)/p^j$ determines the multiplier modulo $p$.
2. For an ordinary change of size $r$, at most a fraction $C p^{-(1-\beta)d}$ of independent uniform input lifts through $d$ free digits can give an allowed output, for **any** $1\le d\le r$. Precisely, we impose only the necessary conditions decidable on these digits. The contracted output coordinate is fixed modulo $p^k$ and agrees with $w_s$ modulo $p$. If $r\le k$ the expanded output is fixed modulo $p^{k-r}$, and its next $d$ digits are uniform. This follows from $z'=x+u(y-x)$ and surjectivity onto the expanded side, even with $x$ fixed. There are at most $C p^{\beta d}$ allowed choices by the second hypothesis. If $r>k$, the first $r-k$ free digits must first give integrality, each at cost $1/p$, assuming the already fixed digits allow it. Any remaining digits are uniform starting at level zero and the same bound follows. Incompatible fixed digits give no outputs.

The last argument only needs uniformity on **one** side of the free lifts. In particular it requires no invertibility of the two-coordinate map on coefficient residues.

## 4. From local estimates to comparisons

For $q\le M^{1/2}$ fix the two coefficient classes modulo $Qq$ extending $a,b$. The ordinary changes in §3 with $d=r$ impose necessary restrictions of combined proportion at most $\prod C p^{-(1-\beta)r}$ by the Chinese remainder theorem. Ignore requirements at exceptional changes. For every remaining residue pair the free endpoint vectors lie in boxes of side at most $\lceil m/(Qq)\rceil\gg M^{1/2}$. Apply the upper one-band bound to the tests of §2 at primes not dividing $q$, after the corresponding affine shifts. Dropping the other tests costs at most $2$ per changed tested prime, all of which are ordinary. The $q^4$ choices of the four new coefficient residues cancel the decrease in box volume. Thus each rotation costs at most
$$
                  O(\Omega_{a,b}M^4)
                      \prod_{\rm ordinary}2C p^{-(1-\beta)r}.        \tag{7}
$$

For $q>M^{1/2}$ choose $\lambda$ small enough that $Y^B\le M^{1/8}$ for large $m$. The ordinary part of $q$ exceeds $M^{3/8}$. By multiplying its prime factors one at a time, with repetition, choose a divisor $D$ of that part between $M^{1/4}$ and $M^{1/2}$, since every prime is $\le X$. Apply the preceding count modulo $QD$ with $d=v_p(D)$ at its prime factors, using only the partial restrictions of §3. Keep every test at primes not dividing $D$. The cost per rotation is at most
$$
             O(\Omega_{a,b}M^4)\,(2C)^{\omega(D)}D^{-\kappa}
             \ll \Omega_{a,b}M^4 M^{-\kappa/8}.
$$
Here $\omega(D)$ counts distinct prime factors and $(2C)^{\omega(D)}\ll D^{\kappa/2}$ follows by separating finitely many small primes.

The list of all ordinary denominator parts with side choices has size $m^{o(1)}$. Indeed for any fixed $\tau>0$ their number is bounded by
$$
             (O(m^{20}))^\tau\prod_{p\mid Q}(1+2/(p^\tau-1)).
$$
The product has log $o_\tau(\log m)$ by $\omega(Q)=O(\log m)$ and the terms tending to one. Let $\tau$ decrease. The exceptional part has $O(Y^{2B})$ choices including sides by (6) and $2^{\omega(q_0)}\le q_0$. Decrease $\lambda$ so $Y^{2B}\ll M^{\kappa/16}$ as well. The large rotations therefore contribute $o(\Omega_{a,b}M^4)$ in total.

## 5. Summing the ordinary changes by the larger sieve

We prove that the weights in (7) sum to $O(1)$ for each fixed pair of input classes. The real rotations contribute at most two, so consider only nonreal rotations. Group $q$ in dyadic intervals $N\le q<2N$, writing $h=\log(2N)$. The algebraic integer $qu$ has nonzero imaginary part and absolute value $q$. Thus $q\ge\sqrt\Delta/2$ and $\ell\ll h$. In particular, for any fixed small $\sigma>0$, by taking $\lambda$ sufficiently small we have
$$
               q_0\ll (2N)^{\sigma/16},
           \qquad \#\{\text{exceptional parts with sides}\}
                         \ll (2N)^{\sigma/8}.                      \tag{8}
$$
These bounds use (6), with constants allowed to depend on $H,B$.

Round each $\alpha$ *up* to a multiple of $\kappa/4$, preserving zero. Let the resulting ordered values be $a_1<\cdots<a_b$. The notation $a_i$ here indexes exponents, independently of the two input classes. There are boundedly many. For a list entry of type $i$ we have
$$
           1-\beta\ge a_i+\gamma,\qquad \gamma=\kappa/2.
$$
Take $\sigma=\gamma/4$ in (8). Give an ordinary prime power of type $i$ the weight $2C p^{-(a_i+\gamma)r}$, which majorizes its factor in (7). For each rotation let $q_i$ be the product of the ordinary prime powers of type $i$. Subdivide the interval further by $N_i\le q_i<2N_i$ with $N_i$ dyadic, including $N_i=1$. This costs $O((1+h)^b)$ subdivisions.

For each $i$ use the list of possible entries of that type, including **all** entries whether changed or unchanged. Let $J_i(R)$ count distinct primes of this list in $[R,2R)$ for dyadic $R\ge2$, choosing one eligible side per prime for this count. Declare type $i$ dense for the current subdivision if for some $R\le2N_i$,
$$
                     J_i(R)\log R\ge A R^{a_i}h                    \tag{9}
$$
with a sufficiently large fixed $A$. Otherwise call it sparse.

**Sparse type.** The sum of its weights including side choices, allowing any $q_i$ in its interval, is at most
$$
                             N_i^{-\sigma}\exp(o(h)) .             \tag{10}
$$
Indeed multiply the weights by $q_i^\sigma$ and take the Euler product over all possible primes of that type below $2N_i$, allowing two orientations. Its log is at most
$$
            O_{C,\kappa}(1)\sum_{R\le2N_i} J_i(R)R^{-a_i-\gamma+\sigma}.
$$
The sum runs over dyadic $R$. Dividing by $h$ gives terms dominated by $A R^{-\gamma+\sigma}/\log R$ by failure of (9). They are summable, and for every fixed $R$ the bound $J_i(R)\le 2R$ makes the normalized term tend to zero. This proves (10) uniformly.

**Dense type.** The number of distinct rotations in the entire subdivision is $O(R^{a_i})$ for each $R$ witnessing (9). To see this, let $J=J_i(R)$ and $T$ be the number of rotations. Each rotation is a unit at all but at most $h/\log R$ primes of the block, so it gives at least $J/2$ entries in a table of residues using the chosen side at each prime. In each column there are at most $K_0=C(2R)^{a_i}$ possible residues by §3. By Cauchy–Schwarz the number of ordered coincidences between distinct rows, summed over columns, is at least
$$
                         \frac{T^2J}{4 K_0}-TJ .
$$
For two different rotations $u,u'$ with denominator norms $q,q'$, a coincidence implies $p$ divides the norm of the nonzero algebraic integer $qq'(u-u')$, of norm at most $4(2N)^4$. Thus there are at most $6h/\log R$ coincidences per ordered pair of rows. Taking $A$ large compared with $C$ in (9) gives $T\ll K_0$. The argument uses compatibility with the whole list, including primes larger than any particular changed prime in this type.

**Combining the types.** If all types are sparse, multiply (10) over the types, use (8), and allow six units. Since
$$
                   \prod_i N_i\ \gg\ N^{1-\sigma/16},
$$
the contribution is $\ll N^{-\sigma/2}$ for large $N$. If some type is dense, take the **first** dense type $i$ in order of increasing exponent. For each choice of the earlier sparse parts and exceptional part there are still at most $O(R^{a_i})\ll N_i^{a_i}$ rotations by the dense estimate. For any one rotation the remaining weight is bounded by
$$
              (2C)^{\omega(\prod_{j\ge i}q_j)}\prod_{j\ge i}N_j^{-a_j-\gamma}
                \ll \prod_{j\ge i}N_j^{-a_i-\gamma/2}.             \tag{11}
$$
Here we separate the finitely many small primes as in §4. Multiplication by $N_i^{a_i}$ leaves at most a constant times $\prod_{j\ge i}N_j^{-\sigma}$. Apply (10) to the earlier types and (8) to the exceptional choices. This again gives $\ll N^{-\sigma/2}$ for large $N$. The polynomial number of subdivisions is harmless in the dyadic sum, and bounded $N$ costs a constant by the ideal count. This proves the required summability.

## 6. Conclusion and remaining restriction

Write $W=M^4\sum_{a,b}\Omega_{a,b}$ over the dense ordered class pairs. By §2 the number of arms retained is $\gg W$ and $W\gg n^2\sqrt{\min(\ell,L)/L}$. By §§4–5 the number of ordered comparisons including the diagonal is $O(W)$. Cauchy–Schwarz gives $\gg W$ nonempty groups, and their bounded multiplicity per pin and radius gives (3).

Here is an example with large projection imbalance. For even $j$, take $Q$ a product of $2j$ distinct split primes in the Gaussian case. In each local pair allow $(0,0),(0,1),(1,0)$, and require **exactly $j$** of the $2j$ pairs to be nonzero. Each row and column has size at most two, so (1) holds. The Chinese remainder theorem gives
$$
               |S|=\binom{2j}{j}2^j\asymp 8^j/\sqrt{j}.
$$
The density in the product of the individual projections tends to zero exponentially. Forgetting the last half gives an image of size $3^j$. At least $F=\binom{j}{j/2}2^{j/2}$ fibers have size $F$, by using exactly $j/2$ nonzero symbols in the first half. Thus the second-moment ratio in [the correlated estimate](pin-scales/correlated.md) is at least
$$
            3^j F^3/|S|^2 \gg (3/\sqrt{8})^j/\sqrt{j}.
$$
The same example has potential changes at every prime since the two nonzero symbols can exchange the occupied side around $(0,0)$. One may choose $m$ arbitrarily large subject to the modulus condition.

The argument needs the free box of lifts above $Q$ and local control such as §1 or §7. An arbitrary correlated restriction can have both row and column sizes of order $p$ at a split prime. In that regime the local weight in (7) need not offset the size of the larger-sieve residue set, so this proof does not give (3) for general correlated masks or arbitrary planar point sets.

## 7. An averaged alternative for squarefree factors

One can let the first local condition fail at many primes. At $p\Vert Q$ split and $w\in S_p$, let $U_s(w)$ be the number of points agreeing with $w$ on coordinate $t$, and $V_s(w)$ the number agreeing on coordinate $s$, where $t$ denotes the other side. Use independent uniform $a,b\in S$ and write $w,w'$ for their local images. It suffices that
$$
 \sum_{p\Vert Q,\ p\ {\rm split}}p^{-1+\kappa}
 \mathbb E_{a,b}\sum_s V_s(w)\,
     1_{\{U_s(w)V_s(w)>Cp^{1-\kappa},\ w_t=w'_t,\ w_s\ne w'_s\}}
                       \le B_*                                      \tag{12}
$$
for a fixed $B_*$, keeping §1 for higher split powers. The implied constant may also depend on $B_*$. For example, (12) holds when each single-coordinate atom has probability $O(1/p)$ and all row and column sizes are $O(p^{1-2\kappa})$, by summing $O(p^{-1-\kappa})$. The product in (1) may then be much larger than $p$.

Indeed in §2 keep only the dense class pairs for which the sum inside the expectation in (12), including its prime weights, is at most a sufficiently large constant $B'$ depending on $B_*,\delta$. By Markov at least a fixed positive proportion of all pairs are still present. There is no penalty from variation of $\Omega_{a,b}$ because (4) is a uniform lower bound and the comparison estimate is on each retained pair separately.

For these input classes designate the listed prime-side choices where (1) fails as an extra type. For an ordinary change there the contracted coordinate is exactly $w_s$ modulo $p$, so the fraction for $1\le d\le r$ in §3 is at most $V_s(w)p^{-d}$. In particular $V_s(w)\le B'p^{1-\kappa}$, enough for the large-ratio argument of §4 after increasing its constant. For moderate ratios use weights $2V_s(w)p^{-r}$. Their Euler product after multiplication by the $\sigma$-power of this denominator part is $O_{B'}(1)$, since
$$
 \sum_{\text{extra entries }(p,s)}
            \frac{2V_s(w)}{p^{1-\sigma}-1}\ll B'.
$$
Thus (10) holds for this extra type with a constant instead of the exponential error. Treat it as a sparse type preceding all the others, and use the remaining types exactly as in §5. The first dense type, if present, uses only primes obeying (1) or the higher-power hypotheses. This proves (3) under the averaged criterion.

[Finite checks](check_low_patterns.py) · [Output](low-patterns-results.txt)
