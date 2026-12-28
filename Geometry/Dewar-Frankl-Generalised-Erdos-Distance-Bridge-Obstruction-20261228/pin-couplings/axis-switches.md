# Switching between a point and two perpendicular split lines

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Endpoint weights](endpoint-weights.md) · [Checks](check_axis_switches.py) · [Output](axis-switches-results.txt)

## 1. Result

Use the Gaussian square $[0,m)^2$, an integer $1\le Q\le m^{1-\epsilon}$ and a nonempty mask $S\subset\mathbb Z[i]/Q$ of residue labels. Keep any fraction at least $\delta$ of the permitted sites to form $P$, of size $n\ge2$. Fix $0<\epsilon<1$ and $0<\delta\le 1$. Reveal a uniform label in $S$ by giving first its joint residue $a$ on the nonsplit part of $Q$ (including 2), called the selector. Then reveal the split prime powers in any one fixed order.

At each $p^k\Vert Q$ with $p\equiv1\bmod4$, use the two split coordinates modulo $p^k$. Choose a common origin at this prime, the same for all histories. Suppose the next conditional law at every feasible history is either

* the point at the origin, or
* supported on one of the two coordinate lines through it, with maximum atom at most $C p^{1/100-k}$, where $C\ge1$ is fixed.

In a first version require the point or line designation to be determined by $a$ at each prime. The direction of a line, its support and the probabilities may depend on the entire earlier history. There is no restriction on the joint law of $a$. Then the number $D_x(P)$ of distinct positive distances from a pin satisfies
$$
                \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,C}
                               n^2/\sqrt{\log(2n)}.                         \tag{1}
$$

**For uniform full lines and points the selector requirement is automatic.** Conditional on $a$, each leaf has probability the reciprocal of the same fiber size. This probability is also obtained by multiplying $p^{-k}$ over precisely the line steps on that path. Unique factorization determines those steps from the fiber size. Thus (1) includes all switches among these three uniform laws about common origins, with adaptive directions at arbitrary powers.

For a point pin the two opposite endpoint lines can allow a changed prime at cost one, as in [Endpoint weights §7](endpoint-weights.md#opposite-directions). We order arms by how often their pin has a line available. This forces other primes at which the pin has a line and the endpoint has a point or the opposite line. There the two endpoints together give a saving unless the rotation is close to one. Closeness through $\ell$ digits costs **both** split factors of $p^\ell$ in the numerator of the difference from one.

We use the [one-band sieve](../pinned-604-additive-sets/sieve.md), the free-digit tests of [Larger sieve §2](../low-patterns.md), the two-rotation deletion of [Congruence restrictions §6](../pin-scales/crt-pins.md) and the reweighting of [Endpoint weights §§3–4](endpoint-weights.md). The argument for (1) uses no conjectural pinned-distance input. Compare [Widths](widths.md), which permits arbitrary sets of symbols under a distinct condition on their cardinalities. Here the transition bounds concern lines at all powers, and the more general version below allows widths to depend on earlier split symbols.

### Adaptive point or line designations

Here is a more general criterion, allowing even the decision to use a line to depend on the preceding split symbols. Write $F_p(x)$ for the designation at the preceding history of label $x$, with three values point, first line and second line. For an interval of primes let $\mathcal P$ consist of the split divisors of $Q$ in that interval and put $d_p=k\log p$ at $p^k\Vert Q$. Write
$$
 \begin{aligned}
 L(x)&=\sum_{p\in\mathcal P:\ x\ {\rm line}}d_p,\\
 A(x,y)&=\sum_{p\in\mathcal P:\ x\ {\rm point},\,y\ {\rm line}}d_p,\\
 D(x,y)&=\sum_{p\in\mathcal P:\ x\ {\rm line},\,F_p(y)\ne F_p(x)}d_p .
 \end{aligned}
$$
Here “line” refers to the law, even when the actual symbol is zero. For selectors $a,b$ of $x,y$ let $\mathcal T(a,b)$ be the union of the prime lists in $A(x',y')$ over all labels with these same selectors. Set
$$
             G(a,b)=\sum_{p\in\mathcal T(a,b)}
                        \log\left(1+\frac{2}{p^{1/16}-1}\right).
$$
Suppose for every interval, with independent uniform $x,y$ in $S$,
$$
 \Pr\{L(x)\ge L(y),\ G(a,b)>K+D(x,y)/16\}\le\delta^2/1000                \tag{2}
$$
for some fixed $K$. Then (1) holds with constants also depending on $K$. On the indicated orientation $A(x,y)\le D(x,y)$ by comparing the line totals. If point or line status is determined by the selector, $G(a,b)\le O(1)+A(x,y)/16$ since each sufficiently large prime costs at most $(\log p)/16$. Thus this version includes the first. Section 6 gives a family with a single selector and a growing number of adaptive decisions.

## 2. Choosing the arms

Put $M=\lceil m/Q\rceil$, $X=M^\theta$ for sufficiently small fixed $\theta$ and take $H$ sufficiently large and fixed. A tested prime is split with $H<p\le X$. Use this interval in §1 and keep arms with
$$
                   L(x)\ge L(y),\qquad G(a,b)\le K+D(x,y)/16.
$$

When the laws at $x,y$ are opposite lines denote the two active coordinates of the realized symbols, relative to the common origin, by $s,t$. Count this prime in $E(x,y)$, with weight $d_p$, if $st=0\bmod p^k$. Only primes of $\mathcal P$ enter. Require
$$
                           E(x,y)\le D(x,y)/16+B                          \tag{3}
$$
for a large fixed $B$. Under two independent uniform labels the probability of failure is at most $e^{-B/2}$. In fact conditional on the two pasts the probability at opposite lines is at most $(k+1) C^2 p^{-k+2/100}$. Use the union over $0\le i\le k$ of $p^i\mid s,\ p^{k-i}\mid t$ and the atom bounds. The conditional mean of the exponential of half the increment of $E-D/16$ is at most
$$
               p^{-k/32}\big(1+(k+1) C^2 p^{-k/2+2/100}\big)\le 1
$$
there for $H$ sufficiently large. Elsewhere the exponential of the increment is at most one. Iterate, then apply Markov.

Work on classes containing at least $\delta M^2/4$ points of $P$. At large $m$ at least a $\delta/2$ fraction of the classes qualifies since each has between $(M-1)^2$ and $M^2$ available sites. At least half of the ordered dense class pairs satisfy the orientation. By (2), taking $B$ large leaves $\gg_\delta |S|^2$ pairs satisfying the restrictions.

At every tested prime put $k=v_p(Q)$, possibly zero. For an arm $y-x$, if either side has order at least $k$, require that side to have order exactly $k$, choosing the first if both qualify. Otherwise give the arm local weight $1-1/p$. A passed test has weight one, a failed test zero. Let $W(x,y)$ be the product and put
$$
             \Omega=\prod_{H<p\le X,\ p\ {\rm split}}(1-1/p)
                           \asymp_{\epsilon,\theta,H}1/\sqrt{\log(2n)} .
$$
For fixed input classes each genuine test excludes one affine congruence of density $1/p$ on the difference of the free coordinates after division by $p^k$. The one-band lower sieve gives $\gg_\delta\Omega M^4$ weight per retained pair, and the full-box upper sieve gives $O(\Omega M^4)$ for any class pair. The constant weights supply exactly the missing factors. The diagonal is negligible since $n\asymp_\delta |S|M^2$.

### Small primes and grouping

At each split $p\le H$, with $k=v_p(Q)$, keep only orders on both sides belonging to
$$
                        [0,J)\ \cup\ [k,k+J)
$$
for a sufficiently large fixed integer $J$. This loses arbitrarily little of the reserve. For $k\ge J$ the event of order in $[J,k)$ requires a line variable in this coordinate on at least one input, since fixed coordinates agree through $k$. Under independent labels it costs $\le C p^{1/100-J}$ by conditioning on the pasts and the other symbol. Apply the class-pair upper bound above. For orders at least $k+J$, the auxiliary sieve on free digits costs $O(p^{-J}\Omega M^4)$ per class pair, also when $k=0$. Sum over the finitely many primes and both sides.

Group the surviving positive arms by pin, length and orders at all split primes through $H$ and above $X$. There are boundedly many groups per pin and length. Indeed above $X$ the sum of the orders is at most $\log(2m^2)/\log X=O_{\epsilon,\theta}(1)$ and the squared length determines the primes and the two-side sum at each. The weight is still $\gg\Omega n^2$.

## 3. Changes of order

For a comparison of distinct positive-weight arms in a group write
$$
                  z=x+u(y-x),\qquad u=\alpha/\beta,\quad
                  |u|=1,\quad q=N\beta
$$
in reduced Gaussian terms. Changes can only be at $p\in\mathcal P$, since at a tested prime outside $Q$ the first order is zero. If an order changes by $r>0$ in absolute value then $p^r\Vert q$, by factorization. Moreover $r\le k$. Indeed when both orders are at least $k$ their sum is at least $2k$ and the first is fixed at $k$. Otherwise the sum is below $2k$ and both orders are at most $k$. The same alternative holds on both arms.

At a change the laws at $y,z$ must be **opposite lines**. If both are contained in one coordinate line through the origin, their differences from $x$ agree in the other coordinate modulo $p^k$. An order below $k$ there is fixed, and an order at least $k$ is fixed at $k$ in the case of sum below $2k$. The larger sum case was already settled. This reasoning includes a point law, which is contained in either line.

Use $a,b,c$ for the selectors of $x,y,z$, and $D=\max(D(x,y),D(x,z))$. Split $q=q_0q_1$ according as $x$ has a point or a line law. All prime factors of $q_0$ occur in the sum for $A(x,y)$ and also in that for $A(x,z)$. At a prime of $q_1$, one endpoint line agrees in direction with the pin line. Their displacement has one order at least $k$. The other endpoint law is opposite to the pin, and its displacement has the same sum of orders, at least $k$. This gives precisely the divisibility in (3) on the opposite arm. Consequently
$$
 \begin{aligned}
 \log q_0&\le\min(A(x,y),A(x,z))\le D,\\
 \sum_{p\mid q_1}d_p&\le E(x,y)+E(x,z)\le D/8+2B,\\
 \log q&\le 9D/8+2B.                                                     \tag{4}
 \end{aligned}
$$

At unchanged primes of $\mathcal P$ write $\ell_p$ for the valuation of $1-u$ on either side. The values coincide since the multipliers are reciprocal units. Thus $p^{2\ell_p}\mid N(\beta-\alpha)$ and
$$
               \sum_{p\ {\rm unchanged}}\ell_p\log p
                               \le \tfrac12\log(4q).
$$
Choose the arm attaining $D$. Of its primes counted in $D$, changed ones cost at most $D/16+B$ by (3). Hence the remaining sum over its unchanged such primes satisfies
$$
                \sum (k-\ell_p)_+\log p
                    \ \ge\  D-D/16-B-\tfrac12\log(4q)
                    \ \ge\ 3D/8-2B-\log 2.                                \tag{5}
$$

## 4. The comparison integral

All $q$ are at most $2m^2$, with $m^{o(1)}$ possible rotations by the list bound in [Congruence restrictions §6](../pin-scales/crt-pins.md), since all their prime factors divide $Q$. As there, in groups originally of size at least four remove any arm admitting a comparison with $q>M^{1/2}$. Such a comparison is nonreal and a second distinct nonreal rotation is available from that arm. The two-rotation bound there applies since $n\gg_\delta m^{2\epsilon}$, so the deletion costs $o(\Omega n^2)$ weight. Keep smaller groups untouched.

For each remaining rotation in an originally large group count with weight $W(x,y)W(x,z)$. In units of $\Omega n^2$, the upper sieve of [Equal branching §4](global-mask.md) costs a fixed constant times a probability on independent uniform labels of $x,y$ with uniform lifts modulo $Qq$. Impose integrality and membership of $z$ and retain all necessary label restrictions above. Indeed the boxes after fixing the lifts have side comparable to $m/(Qq)\gg M^{1/2}$. On unchanged levels keep just the first arm test. Its free-digit sieve or constant weight always supplies $1-1/p$ when tested. This is one application of the upper sieve, with sufficiently small $\theta$. On changed levels discard tests after retaining the necessary conditions of §3 on the symbols, including the divisibility event in (3), and pay $(1-1/p)^{-1}$ for each.

Write $\mu$ for the selector distribution. At fixed $u,a,b$ the output selector $c=a+u(b-a)$ is determined since $u$ is a unit at every nonsplit prime. For fixed $u,a$ this correspondence is injective in $b$. Discard infeasible selectors. Replace the selector probability by $\mu(a)\sqrt{\mu(b)\mu(c)}$ and correspondingly use $f(x)\sqrt{g(y)h(z)}$ for the three successive conditional laws. This is exact on every feasible triple by multiplication along each path, since the three complete label probabilities all equal $1/|S|$. As in [Endpoint weights §3](endpoint-weights.md), take densities on uniform integral lifts with Haar volume one and extend by zero outside the integral square. The powers of the three densities sum to two, so the extra digits retain their original uniform measures.

Write $I$ for the local integral on the graph in $x,y$ at fixed preceding histories, before any sieve normalization. At every prime $I\le1$ by Cauchy–Schwarz between $fg$ and $fh$, since $y\mapsto z$ at fixed $x$ has determinant of absolute value one across the two sides. This includes changes.

* At $p^r\Vert q_1$, substitute $z$ for $x$ with $y$ fixed. The inverse Jacobian is $p^{-r}$ since $1-u$ expands on one side by $p^r$ and is a unit on the other. The pin density is at most $C p^{k+1/100}$. Each endpoint density has support of volume at most $p^{-k}$, so its square root has integral at most $p^{-k/2}$. Hence $I\le C p^{-r+1/100}$.
* At an unchanged prime counted in (5), orient the indicated endpoint as $y$, interchanging endpoints and using $u^{-1}$ if needed. The integral is unchanged by this interchange. The pin law is a line and the endpoint law is a point or the opposite line. If the law at $z$ is contained in the line where the active pin coordinate vanishes, then $(1-u)$ times the active pin symbol must vanish modulo $p^k$ in that coordinate. This costs at most $C p^{1/100-(k-\ell_p)_+}$ under $fg$. Otherwise the output line is the pin line. For an opposite input line, its active symbol must vanish, costing $\le C p^{1/100-k}$ under $fg$. For a point input, at fixed $x$ the output symbol is prescribed, costing $\le C p^{1/100-k}$ under $fh$. All statements use coordinates relative to the common origin. In each case the other integral is at most one, so Cauchy–Schwarz gives
$$
                       I\le\big(C p^{1/100-(k-\ell_p)_+}\big)^{1/2}.
$$

Enlarge $H$ so that $C p^{1/100}/(1-1/p)\le p^{1/32}$ for $p>H$. By (5) the product of unchanged bounds is $\ll_B e^{-11D/64}$. Including changes and normalization, the product is at most
$$
             O_B(1)\,e^{-11D/64} q^{1/32}q_1^{-1}
                \ \ll_B\ e^{-D/16}q^{-1/16}q_1^{-1}.                       \tag{6}
$$
Here (4) suffices since $1/16+(9/8)(1/16+1/32)=43/256<11/64$.

For precision with adaptive directions, normalize each local integrand by its integral given the preceding histories to obtain a probability kernel. For zero mass or failed prefixes use any continuation with zero contribution. Applying the kernels successively leaves the product of local integrals inside the expectation over paths. Set the contribution to zero when necessary direction conditions of §3 fail. Impose the retained label events on the complete paths. Thus (6) holds there pointwise, even though $D$, $q_1$ and the maximizing arm can depend on later symbols.

## 5. Summing the costs

Use $\sqrt{\mu(b)\mu(c)}\le(\mu(b)+\mu(c))/2$. In the term with $\mu(b)$ fix $a,b$. In the term with $\mu(c)$ fix $a,c$ and recover $b$ from the rotation. In either case write $b'$ for the fixed endpoint selector. By the retention condition $e^{-D/16}\le e^{K-G(a,b')}$. By (4), primes of $q_0$ must occur in $\mathcal T(a,b')$, a list known before any split symbol. All primes of $q_1$ retain a full inverse power in (6). We can upper bound (6) by summing the resulting expression over every allowed factorization $q=q_0q_1$ before taking the expectation. There are at most $4\cdot2^{\omega(q)}$ rotations for each denominator norm. The sum of the bounds, without selector probabilities, is therefore at most a constant times
$$
 e^{K-G(a,b')}
 \prod_{p\in\mathcal T(a,b')}\left(1+\frac{2}{p^{1/16}-1}\right)
 \prod_p\left(1+\frac{2}{p^{17/16}-1}\right)\ll_K 1 .
$$
The first product cancels by definition and the final product converges. Summing the selector probabilities now costs one on each side.

This bounds the weighted off-diagonal comparisons in originally large groups by $O(\Omega n^2)$. The diagonal and originally small groups cost at most three times the arm weight since individual weights do not exceed one. Cauchy–Schwarz on the group weights gives $\gg\Omega n^2$ occupied groups, proving (1). The first version persists on every fixed positive fraction with a changed density constant, giving the almost-all-pins and tree consequences of [Graph assembly](../pin-scales/graphs.md). For the adaptive criterion use (2) at the new density.

## 6. Adaptive widths and the cost of covering them

Take $2d$ consecutive split primes $R\le p_1<\cdots<p_{2d}<2R$, discarding at most one from this interval, so $d\asymp R/\log R$ by the prime number theorem in the progression. Take one more split prime $2^{d/2}\le P_0<2\cdot 2^{d/2}$, available for large $R$ by the same theorem. Use the product of the **squares** of all these primes as $Q$, and $m=Q^2$. There is just one nonsplit selector. In descending order, encode a string $\sigma\in\{0,1\}^d$ injectively on the first line modulo $P_0^2$, with one symbol per string. In each pair $(p_{2i-1},p_{2i})$ use a full line at $p_{2i-1+\sigma_i}$ and the origin at the other prime. Choose the line direction by the next bit, using cyclic indexing. Allow every combination.

The number of completions of $\sigma$ is $\prod_i p_{2i-1+\sigma_i}^2$. The ratio of any two such sizes is at most
$$
                 \prod_i (p_{2i}/p_{2i-1})^2\le(p_{2d}/p_1)^2\le4 .
$$
The first law thus has maximum atom at most $4/2^d\le16/P_0^2$ and every later conditional law is a point or a uniform line. Every paired prime exhibits all three designations. The string distribution is within a factor four of uniform.

To check (2) let the interval contain $j$ paired primes. The additional prime $P_0$ never contributes to $G$. Thus $G\ll j R^{-1/16}$, uniformly. The interval contains at least $(j-2)/2$ complete pairs. For two independent uniform strings the number of differing bits there is binomial with success probability $1/2$. Each such difference contributes at least $2\log R$ to $D(x,y)$, regardless of orientation. For $j$ larger than a fixed threshold this gives $D(x,y)\gg j\log R$ except with probability $O(1/j)$ by Chebyshev, still valid for the true pair law by the factor sixteen comparison. Choose the threshold in terms of $\delta$. For bounded $j$ the constant $K$ handles $G$. This proves (2) for each fixed density, even though the designation is undetermined by the selector at all $2d$ paired primes.

### A sharp cover exponent

Fix this modulus and the descending order. Cover a fixed positive fraction of $S$ by admissible labels of masks $S'$ as in [Endpoint weights §§1–2](endpoint-weights.md), each with $|S'|=O(|S|)$ and uniform fixed parameters in that criterion. The required number is
$$
                                2^{d+o(d)}.                                \tag{7}
$$
For the upper bound use the $2^d$ individual string masks. Each has constant branching at each step, hence joint product one. The reciprocal sum over these primes is bounded uniformly.

For the lower bound let $B'$ consist of the admissible labels in $S\cap S'$ for one such mask. Every transition on $B'$ at a paired prime has weight at least $w=C_1^{-1}(2R)^{-1/400}$ by the path condition up to $2R$. Look only at the first prime $p_{2i-1}$ of each pair. A prefix leading to $B'$ already specifies the string. At such a prefix define $m_h$ to be the conditional $S'$ probability of the next symbols having a continuation in $B'$. Call the prefix light if $m_h<p^{-1/10}$.

Predict point at this prime if any nonlight prefix of point designation exists, using the designations of $S$. Otherwise predict line. With a point prediction every line prefix either is light or has fewer than $p$ next symbols leading to $B'$. Indeed a nonlight point prefix gives weighted joint atom at least $wp^{-1/10}$ and each of the opposite-projection products in Endpoint weights (1) at least $w^2p^{-1/10}$. At a nonlight line prefix with at least $p$ symbols, the weighted support in the varying projection and jointly is at least $wp$. Its fixed projected atom is at least $wp^{-1/10}$. Together these force
$$
                         J_p\ge w^2 p^{9/10},\qquad A_p\ge w^2 p^{2/5},
$$
contradicting the $C p^{1/100}$ bound for large $R$. With a line prediction every point prefix is light by definition.

Under $S$, conditional on the string, each indicated narrow line restriction has probability at most $1/p$ given the past, since the whole line has $p^2$ symbols. Thus the fraction in $B'$ with at least $t$ such restrictions is at most $2^d R^{-t}$ by summing over specified positions. Under $S'$ the fraction in $B'$ having at least $t$ light prefixes is at most $R^{-t/10}$. To see this, keep only prefixes admitting a continuation in $B'$ and multiply the surviving mass by $R^{1/10}$ on each light transition at a considered prime. Conditional expected mass never increases. Taking $t=\lceil d/\sqrt{\log R}\rceil$, the two bounds discard $e^{-\omega(d)}|S|$ labels per mask.

The remaining strings differ in at most $2t=o(d)$ positions from the string determined by the predictions. Their number is at most $\sum_{i\le2t}\binom di=2^{o(d)}$ by the elementary binomial bound. Each string has mass at most $4/2^d$ in $S$, which proves (7). This separation concerns the earlier sufficient condition at the same modulus and order, allowing the earlier masks to be chosen anew.

The same exponent (7) holds for the [initial-width criterion](widths.md) at this modulus, **even if each covering mask chooses its own order** of the split prime powers. Indeed there is no nonsplit part, so each such mask has equal branching, with uniform conditional probabilities. Predict point at $p_{2i-1}$ if the width there is below $p_{2i-1}$, otherwise predict line. In the former case a line in $S$ has at most a $1/p_{2i-1}$ fraction of admissible symbols under the covering restriction given its past, conditional on the string, in any order. In the latter case the zero symbol costs at most $1/p_{2i-1}$ under the covering law in that order. Summing over specified positions gives at most $2^d R^{-t}$ for $t$ or more errors of each kind under its respective measure. The same Hamming ball estimate applies. The individual string masks again give the upper bound.

## 7. Scope and checks

The common origin and the line concentration bound are used in (3) and in both local orientation arguments. Moving the centers independently can permit a change even when both endpoint laws have parallel directions. A next question is whether one can replace the common origin by a short list of centers per prime without losing (1). The approach also leaves arbitrary adaptive laws and unrestricted [Erdős 604](https://www.erdosproblems.com/604) open.

Run `python3 -I check_axis_switches.py` here and compare with the [saved output](axis-switches-results.txt). The script checks passing orders, the unchanged and changed integrals, adaptive strings, singular valuations and the exponent arithmetic. These are finite tests of a proof candidate, without formal verification or a novelty claim.
