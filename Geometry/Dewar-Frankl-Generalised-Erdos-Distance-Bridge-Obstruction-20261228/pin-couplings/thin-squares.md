# Sharp pin sums at inverse logarithmic density

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [All powers](all-powers.md) · [Sparse rectangles](../pin-fibers/sparse-pins.md) · [Checks](check_thin_squares.py) · [Output](thin-squares-results.txt)

## 1. Statements

Write $D_x(P)$ for the number of distinct positive distances from $x$ to points of $P$, and $[m]=\{0,\ldots,m-1\}$. For arbitrary real-linearly independent plane vectors $v,w$ and integers $m_1,m_2\ge1$ take
$$
 P\subset v[m_1]+w[m_2],\quad N=m_1m_2,\quad n=|P|\ge2,\quad
               n/N\ge(\log(2N))^{-A}
$$
with **any fixed $A>0$**. We propose
$$
                  \boxed{\displaystyle
            \sum_{x\in P}D_x(P)\gg_A \frac{n^2}{\sqrt{\log(2n)}} .}          \tag{1}
$$
In particular this includes arbitrary subsets of a square grid at that density. There is no condition on energy, residue supports, angles or aspect ratio. The power $1/2$ is sharp already on full squares by the sum of two squares bound. We do not assert sharpness of the range of densities.

### A version with many pieces

Fix also $0<\beta<1/2$ and $C\ge1$. Suppose after a similarity
$$
 P\subset\bigcup_j \big(a_j+b_j[m_{j1}]+c_j[m_{j2}]\big),\qquad
 N=\sum_j m_{j1}m_{j2},\qquad \min_{j,i}m_{ji}\ge N^\beta .
$$
Use the same size and density conditions, and assume $b_j,c_j$ independent over $\mathbb R$. Suppose all coefficients belong to one imaginary quadratic field $K$ of absolute discriminant $\Delta\le N^C$. For each prime ideal $\mathfrak p$ over a split rational prime require
$$
 \min(v_{\mathfrak p}(b_j),v_{\mathfrak p}(c_j))=l_{\mathfrak p}
              \quad\text{independent of }j,\qquad
                  v_{\mathfrak p}(a_j)\ge l_{\mathfrak p}.
$$
Use integer-normalized orders in the full ring of integers and $v_{\mathfrak p}(0)=+\infty$. A common translation before these conditions is allowed. For every $0\ne d\in P-P$ require
$$
        \prod_{p\ {\rm split}}
             p^{\sum_{\mathfrak p\mid p}(v_{\mathfrak p}(d)-l_{\mathfrak p})}
                                \le N^C .                                  \tag{2}
$$
Then we propose (1) with constants also depending on $\beta,C$. For example one can take Gaussian integer origins and steps of polynomial size when the two steps of each piece are primitive together at every split prime ideal. The steps can have large common inert factors. Overlaps are allowed, with $N$ as defined above.

To deduce the first assertion, use the initial reductions of [Rank two](../pinned-604-additive-sets/rank-two.md) (RT). If a length has more than four displacements, normalize to steps $1,z$. Then $K=\mathbb Q(z)$ is imaginary quadratic with $\Delta\ll N^8$, and (2) is bounded by the norm $\ll N^{10}$ of $(d)(\mathcal O_K+z\mathcal O_K)^{-1}$. Otherwise the count is linear per pin. If $\min_i m_i\le N^{1/3}$ use the short-rectangle count in RT. At a pin there are $O(N^{2/3+o(1)})=o(n)$ comparisons with different absolute short indices and at most $4n$ others, giving a linear bound by Cauchy–Schwarz. This leaves the second assertion with $\beta=1/3$.

### Dependencies and idea

We use the following internal arguments and their cited inputs as proof candidates.

* [Sparse pins](../pin-fibers/sparse-pins.md) (SP), §§2–3, [the sieve](../pinned-604-additive-sets/sieve.md) and RT provide the moment, Fourier and reciprocal-prime bounds. The two separate input projections are as in [Step heights §5](../pinned-604-additive-sets/step-heights.md). RT gives the uniform prime estimate following Price §23.
* [All powers](all-powers.md) (AP), [Moving cosets](prime-square.md) (MC), [Three labels](three-labels.md) (TL) and [Cell scores](cell-scores.md) give the label estimates. We use the estimates **inside** those proofs. The fixed-density hypotheses of their main theorems would be insufficient.
* [Translated squares](../pinned-604-additive-sets/translated-squares.md) (TS), [Affine translates](../pinned-604-additive-sets/affine-translates.md) (AT) and [Quadratic rotations](../pinned-604-additive-sets/quadratic-rotations.md) (QR) give the modifications for weighted labels and varying fields.

The [sparse iteration](../pin-fibers/sparse-iteration.md), [middle sieve](../pin-scales/sparse-middle.md), [leading digits](leading-digits.md) and [block entropy](../pin-depth/block-entropy.md) give growing gains under additional tests in considerably sparser regimes. The present argument needs none of those tests. The small-prime labels will be sampled from the actual set. We choose the depth of these labels by entropy so that the **next** block of digits can be bounded by the uniform law at fixed cost. A separate argument is needed between the label range and the range where a lower sieve works on thin classes.

## 2. Estimates on pairs of coefficient boxes

Assign each site to just one of its pieces and put
$$
       L=\log(2N),\quad W=\log L,\quad \delta=n/N,\quad
       B=L^{2/5},\qquad Z=L^{A+3},\qquad X=N^\theta .
$$
Take $N$ sufficiently large. Choose $\theta>0$ sufficiently small in terms of $\beta$. All test primes and order records below are split. At each prime $p$ choose an order of its two sides. Divide by a fixed local generator of order $l_{\mathfrak p}$ on each side, identifying the resulting integral coordinates with $\mathbb Z_p$. Write $\pi_{ph}$ for these maps, $h=1,2$, and
$$
             j_{ph}(d)=v_p(\pi_{ph}(d)).
$$
The maps on sites and on their differences use the same local generators. The two orders on a positive arm $d=y-x$ are nonnegative and have sum determined by the squared length. Each map on sites in a fixed piece is affine on the coefficient indices with a unit in at least one variable. The same holds in a residue class of indices modulo an integer coprime to $p$, on writing the class in new integer indices.

We use two boxes of indices, in possibly different pieces, each side at least $N^{\beta/2}$. They may also be boxes obtained by taking the residue classes just described. Let $E,F$ be subsets of the two boxes with densities at least $\delta/8$. All averages over $E,F$ are for independent uniform points. Use the following two facts.

**Low orders.** For $S=L^{O_A(1)}$ the expected sum of
$$
               (\log p)\,1_{\{j_{ph}(y-x)\ge i\}},
                     \qquad 1\le i\le \lceil\log S/\log p\rceil,             \tag{3}
$$
over any selection of $p\le S$ and the two sides is $O_A(W)$, provided the corresponding maps are primitive in both boxes. The constant may depend on the fixed exponent for $S$. Indeed for a single box this is SP (3) with its log inverse density parameter bounded above by $AW+\log 8$. In its proof one can use $T=(A+1)W+\log 8$ throughout, since the restriction factor is at most $e^T$ and all products of moduli used there are $\exp(O_A(W^2))=N^{o(1)}$. Translations of the maps have no effect. For the two boxes the agreement probability is a scalar product of the two residue distributions. Bound by the mean of their squared norms and apply the single-box estimate separately. No independence between the two projections at a prime is required.

**Sieve transfer.** Test $j_{p1}(y-x)=0$ at $D<p\le X$ with $D\ge Z$ and let
$$
               \Omega_f=\prod_{D<p\le X}(1-1/p).
$$
For all primes used assume both boxes have the stated primitive projections. Take the upper and lower sieve polynomials of SP §3, denoted here by $U_f,L_f$, with frequency denominators at most $N^{\beta/100}$ by choosing $\theta$ small. Their independent-residue means lie between $0.9\Omega_f$ and $2\Omega_f$, and each nonconstant coefficient is $O(\Omega_f/D)$. Let $G$ be a nonnegative sum of indicators $1_{\{j_{ph}(y-x)\ge i\}}$ with any nonnegative weights, at any primes $p\le D$ and powers $p^i\le N^{\beta/100}$ independently of the cutoff in (3), or simply the constant one. Let $g_0$ be its independent-residue mean. Then for either polynomial $U$ with mean $\bar U$,
$$
        \mathbb E_{E,F} U G
          =\bar U\,\mathbb E_{E,F}G+O(\Omega_f g_0/(\delta D)).             \tag{4}
$$
Indeed in the product $(U-\bar U)G$, the two prime supports are disjoint. In the two input frequency blocks each projection of the joint frequency set is injective, with possible sign change. At a test prime this follows from the unit coefficient in each block. For $G$ with both sides present apply the argument separately for each side, so at an auxiliary prime a local frequency has just one direction, including when several powers occur. The coefficients are bounded by $O(\Omega_f g_0/D)$ by unique prime decomposition and nonnegativity of $G$. For frequencies of denominator at most $N^{\beta/50}$ the RT Gram estimate on each box gives a sum of squared **normalized** Fourier averages at most $O(1/\delta)$, since the box side lengths are at least $N^{\beta/2}$. Cauchy–Schwarz proves (4). This argument allows different affine constants and different unit coordinates in the two blocks.

Thus the passing fraction is between fixed positive multiples of $\Omega_f$, uniformly in these boxes. The factor $1/\delta$ is affordable because $D\ge Z$. In particular this gives an upper bound on the actual subsets, without replacing them by full boxes at a cost depending on $N$.

## 3. Large discriminant

First dispose of $\Delta\ge L^{C_1}$ for sufficiently large fixed $C_1=C_1(A,\beta,C)$. Trim pieces carrying fewer than $\delta/8$ of their sites, at total loss at most $n/8$. Work with every pair of remaining pieces in §2. Put $D=\Delta^\tau$, with $\tau>0$ sufficiently small, $C\tau<\theta/2$, and then choose $C_1\tau\ge 2(A+3)$. The RT uniform split-prime estimate gives $\Omega_f\gg_\tau \sqrt{\log D/L}$.

Here are details of the SP §3 argument for these pairs. At $p\le D$ put $h_p=\lceil\log D/\log p\rceil$. Discard arms reaching $h_p$ on either side. Before sieving this costs
$$
              O\left(\delta^{-1}\sum_{p\le D}p^{-h_p}\right)
                        \ll \delta^{-1}D^{-1/2}
$$
as a fraction of $E\times F$, by holding one site fixed and varying a unit coordinate in the other box. All powers are at most $D^2$, and we take $\theta<\beta/100$. To ensure negligible loss **relative to $\Omega_f$**, use (4) on the sum of these indicators, of mean $O(D^{-1/2})$.

For the small-prime log norm take the sum of the terms displayed in (3) through $h_p$ at each $p\le D$. Its expectation before sieving is $O_A(W+\log D)$. The terms $p^i\le Z$ follow from (3). The terms $p^i>Z$ have independent mean $O(\log D)$ and all nonconstant coefficients on each side $O((\log D)/Z)$, by the geometric sum over powers giving a specified frequency. Apply the same two-block Gram bound as in (4) directly to that sum. Thus (4) on the entire truncated log norm gives an upper bound $O_A(\Omega_f\log D)$ for its mean on passing arms, counting failures as zero. These implicit upper constants are independent of $\tau$. Require this log norm to be at most $C_2\log D$ for sufficiently large fixed $C_2$, preserving $\gg\Omega_f n^2$ passing arms. Take $\tau$ small enough that $C_2\tau<1/3$.

Delete zero arms at cost at most $n$. Group by pin and positive length and record the two orders above $X$. There are $O_{\theta,C}(1)$ choices per length by (2), since the total of those orders is bounded and $1+h\le2^h$. Between any two such arms the rotation $u=d'/d$ has denominator ideal norm $q\le D^{C_2}$, since the tested allocations are fixed and the denominator orders at the remaining primes are bounded by those of $d$. By QR §2 a nonreal rotation requires $q\ge\sqrt\Delta/2$. Thus there are at most two arms per group for large $N$, proving (1) in this case.

## 4. A depth with controlled lift probabilities

Assume now $\Delta<L^{C_1}$. For $r\ge1$ put
$$
 Q_r=\prod_{p\le B}p^r,\qquad
       c_r(x)=(\pi_{ph}(x)\bmod p^r)_{p\le B,\ h=1,2}.
$$
Use only split primes in these products. The actual law $\nu_r$ is the joint law of the assigned piece and $c_r(x)$ for a uniform point of $P$. The reference law $\sigma_r$ chooses a piece with probability proportional to its volume, then uses independent uniform indices modulo $Q_r$ in that piece. In particular each coordinate projection is uniform in its marginal, even though the two sides at a prime may be correlated.

Start at $r_0=\lceil(10+2A)W\rceil$ and double $r$ successively up to $L^{2/5}$. Throughout, $\log Q_r=O(L^{4/5})$, hence $Q_r=N^{o(1)}$. Each index class has at most twice its reference population for large $N$. Summing over the classes giving a specified label yields
$$
          {\rm KL}(\nu_r\Vert\sigma_r)\le\log(2/\delta)\le AW+\log 2 .
$$
The reference laws project consistently. By the chain rule over $\gg W$ doublings there is a $k$ with $2k\le L^{2/5}$ for which
$$
 \mathbb E_{\nu_k}\,{\rm KL}\big(\nu_{2k}(\cdot\mid j,c_k)
                       \Vert\sigma_{2k}(\cdot\mid j,c_k)\big)\ll_A1.          \tag{5}
$$
Here $j$ denotes the piece. Write $Q=Q_k$, $c=c_k$, and take $\mu$ to be the actual law of $c$ **forgetting the piece**. The label estimates in the rest of the proof use this original law.

Discard sites where the conditional likelihood ratio in (5) exceeds a sufficiently large constant $C_3(A)$. This costs at most $n/16$, since the expectation under the numerator law of the negative part of a log likelihood ratio is at most $1/e$. Also divide the two indices in each piece into classes modulo $Q^2$. Discard classes with fewer than $\delta/8$ of their sites assigned to $P$, at cost at most $n/8$. The likelihood restriction is constant on such classes. Each retained class is an index box as in §2, with new steps multiplied by $Q^2$. Let $T_0$ consist of coarse labels $c$ retaining at least half their original mass. Thus $\mu(T_0)\ge 1-2(1/16+1/8)>1/2$. Keep only these labels.

For later upper bounds the retained joint law given an original piece and label is a **subprobability**, dominated on the fine labels by $C_3$ times the reference conditional law. Under that reference, independently at each prime, the extra $k$ digits on **either one specified side** are uniform, even given both coarse coordinates. Indeed adding $p^k$ times an index vector preserves the coarse symbol and acts transitively on these lifts on the specified side, by its unit coefficient. Use the Chinese remainder theorem to make these additions independently. The other side need not supply independent digits. The bound holds for every piece, so after averaging over pieces conditional on $c$, any such set of extra digits costs at most $C_3$ times its uniform probability. In particular there is just one factor $C_3$ per site, independent of the number of primes.

Delete zero arms and arms with either order at least $k$ at any $p\le B$. With one endpoint fixed and the other ranging over the original boxes, the fraction among all $n^2$ pairs is
$$
          O\left(\delta^{-1}\sum_{p\le B}p^{-k}+1/n\right)=o(L^{-3}) .        \tag{6}
$$
Unit coefficients and $p^k=N^{o(1)}$ justify the estimate even when the two pieces differ. We can perform this deletion last. Consequently all small-prime orders in comparisons below are visible on the coarse labels.

## 5. Middle primes and groups

Use (4) with $D=Z$ on each pair of retained index classes of §4. Leave the entire interval $B<p\le Z$ untested. Let
$$
                  G=\sum_{B<p\le Z}\sum_{h=1,2} 1_{\{j_{ph}(y-x)\ge1\}}.
$$
Its independent mean is $O_A(1)$ by the bounded ratio $\log Z/\log B$. Its actual mean before sieving is also $O_A(1)$, by (3) at $S=Z$ and $\log p\ge(2/5)W$. All these maps remain primitive since $p\nmid Q$. Thus (4) bounds its mean multiplied by the passing indicator by $O_A(\Omega_f)$. Require $G\le C_4(A)$ for sufficiently large fixed $C_4$, still keeping $\gg\Omega_f$ of every pair of classes. Also discard any arm reaching order $J=\lceil 10(A+2)\rceil$ at such a prime on either side. Holding one endpoint fixed as in (6), the unsieved fraction per pair of classes is
$$
              O\left(\delta^{-1}\sum_{p>B}p^{-J}\right)=o(L^{-3}).
$$
Here one uses only primes through $Z$ before extending the sum bound. This loss is negligible relative to $\Omega_f$, even by the reciprocal bound for all rational primes.

At each pin and positive length group by both orders at all $B<p\le Z$ and $p>X$. The former record has total order at most $JC_4$, the latter at most $C/\theta$. Since the sums at the primes are determined by the length, the number of records is bounded. In $(Z,X]$ the first order is zero by the free tests. After (6), for any two arms in a group we therefore have
$$
        z=x+u(y-x),\quad u\bar u=1,\qquad
        q=q(u)=\prod_{p\le B} p^{|j_{p1}(y-x)-j_{p1}(z-x)|}\mid Q .         \tag{7}
$$
In particular no large-denominator deletion is needed. The denominator here is as in QR, with no principality assumption.

## 6. Choosing the small-prime tests

We detail the application of the label arguments so that the density and field dependencies are explicit. Use AP §2 with $\mathcal P$ consisting of all split primes through $B$, exponent $k$, and complete labels of law $\mu$. Reveal the primes in decreasing order. Take $\lambda$ small, $a>0$ sufficiently small in terms of $\lambda$ with $aC_1<1/5$, then a sufficiently large fixed dyadic $H$ as in AT §§4–6. Use its threshold $T=\Delta^a$. All scores, cores, near and far histories refer to the conditional laws of $\mu$, without renormalizing on $T_0$ or after any subsequent deletion.

Select the largest dyadic $R\ge H$ as in MC §4 and AP §2. This asks for one ball in $R_*$ of radius $R^{0.04}$ such that in its intersection with $T_0$ at least $R^{0.8}$ primes in $[R,2R)$ have an exception. At each such prime either the mass of far histories is at least $\eta=R^{-0.04}$, or some residue on either side through any depth and its complement both have mass at least $\eta$ there. These are absolute masses under $\mu$.

We need a bound on $R$ without the denominator hypothesis of TS. For each prime the expected relative entropy of its joint symbol given the earlier symbols **and the piece**, relative to the reference for that piece, contributes to $\mathrm{KL}(\nu_k\Vert\sigma_k)$ by the chain rule. Each reference side is uniform on $\mathbb Z/p^k$. Thus by projection and convexity this contribution dominates the expected relative entropy of either marginal given just the earlier symbols relative to uniform. A far history has some marginal at counting $\ell^1$ distance greater than $p^{-1/10}$ from uniform. By Pinsker the contribution of a far exception is $\gg\eta R^{-1/5}$, summing the two marginal bounds and dividing by two. For a cut, the unconditional mass of a proper residue is at least $\eta$ against at most $1/p$ under uniformity. This gives $\gg\eta^2$ by the same argument. Hence
$$
                        R^{0.56}\ll_A W .
$$
In the interval case put $Y=\max(T,\exp(R^{0.19}))$. In the absence of a witnessing scale take the fixed case $Y=\max(T,H)$ and $\eta=1$. Thus $Y<B$ for large $N$, and $2R<Y$ in the interval case.

Test every split $Y<p\le B$ by MC §3 with the AP scores and cores. Use its test 1 when eligible, including its clipping weights, and otherwise use constant $1-1/p$. On all final arms this is precisely test 2 in the ineligible case, since both orders are below $k$. Use that constant also before the global deletion (6). Put
$$
 \mathcal K=\prod_{Y<p\le B}K_p,\quad
 K_p=\frac{\text{weight at }p}{1-1/p},\qquad
 \Omega=\Omega_f\prod_{Y<p\le B}(1-1/p)
                 \gg_a\sqrt{\log Y/L}.                                    \tag{8}
$$
The inequality follows from RT since $\log Y\ge a\log\Delta$ and omitting middle primes can only increase the product. Give each arm its product weight $w(x,y)$ including the free tests. All individual arm weights lie in $[0,1]$.

Before (6), on a pair of labels in $T_0$ the total arm weight after §5 is between positive absolute multiples of
$$
                    \Omega n^2\mu(c(x))\mu(c(y))\mathcal K .
$$
Indeed the small-prime weights are label functions, the retained label fractions are at least half and the free bounds hold uniformly per index-class pair. The same upper bound holds before the middle deletions, summing only on the retained index classes. The loss in (6) is negligible at scale $\eta^2\Omega n^2$.

Use the selection and pruning of AT §4, TS §4 and AP §2 against $\mathcal K\,d\mu^2$. MC (6) applies to this kernel and all its initial products, since its proof uses conditional laws only. The following recalls which selections we use.

* In the interval case choose a single kind accounting for at least half the exceptions and one witness per selected prime. In a cut success the pin misses and the endpoint hits the chosen residue. For a far success require **both** histories far. Require both labels inside the witnessing set. Each success rectangle has kernel mass at least $\eta^2/2$ by MC (6), for $H$ large. In the far case orient by $\mu(c(x))\le\mu(c(y))$, keeping ties. This loses at most half by symmetry. Retain arms of success fraction at least $a_0=c_0\eta^2$ for small fixed $c_0$. The sum of arm weights times their success fractions is $\gg\eta^2\Omega n^2$.
* In the fixed case use the MC §4 six-cycle reference and orientation MC (9), the first lists at **all** label primes and second lists and rare-agreement pruning above $H$ as in AP §2. The reference and orientation may be chosen on the label measure before transferring to site pairs. These restrictions leave total arm weight $\gg\Omega n^2$. We need no further marking at untested primes in $(H,T]$, as verified in §7.

All these selections are functions of the labels. Thus §5 and (6) preserve the stated orders of weight with constants independent of $N$.

## 7. The rotation integral and completion

Fix a rotation in (7), different from one. For the pair $x,y$ of inputs the possible output $z$ is unique. At each split prime $p\le B$ require local integrality and the correct label of $z$, in particular that its label belongs to the support of $\mu$. At a change $p^r\Vert q$ only the expanding coordinate needs any digits beyond the coarse labels, and $r\le k$. Indeed the multipliers $u,1-u$ both have order $-r$ on that side, and are integral on the other. Thus every condition just described is constant on pairs of the index classes modulo $Q^2$. The same holds for the arm selections of §6 and for the order data through $B$ after (6). Drop the other restrictions on the output site.

On each class pair use the upper free sieve (4) on $x,y$ only. Bound $w(x,z)$ by one, retaining any necessary label restrictions. Summing over the classes, then using (5) and the likelihood truncation in §4, bounds the comparison weight divided by $\Omega n^2$ by a constant times
$$
         \int \mathcal K(c_x,c_y)\,1_{\rm required}
                         \,d\mu(c_x)d\mu(c_y)\,d\mathcal H .                  \tag{9}
$$
Here $c_x=c(x)$ and similarly for the other points. The law $\mathcal H$ supplies independent uniform lifts on the expanding side at each change for each input. The required conditions may include any of those just described. The constant includes $C_3^2$, fixed before $\lambda,H$ are chosen. In particular there is **no** reciprocal-density factor from counting comparisons, no summation over possible output pieces and no dependence on $q$ from the lift bound. The reversed comparison using $x,z$ and $u^{-1}$ gives the corresponding bound with those inputs. This reversal is made on the actual site count before majorization.

This is the integral used in AT §5. A normalized kernel may be omitted at a change at cost at most $(1-1/p)^{-1}$. It matters that the coarse labels alone specify both orders at **every** change. In particular the order implications of TS §6 needed at the largest change and at first powers in AP §5 hold. Whenever test 1 is eligible above $Y$ it was imposed, and the upper order bound of test 2 holds on both sides even at untested primes. The local scores, comparisons, lists and bins in AP do not use a piece index. In (9) the two inputs have the original label laws and the required conditions are indicators, so no conditional transition probability has been altered by the trimming.

For clarity we give the remaining applications of the earlier estimates.

* With variation $V=R_*(c_x,c_y)+R_*(c_x,c_z)\le V_0$ the cost for one rotation is $O_A(e^{b V_0}C_6^{\omega(q)}/q)$ by AT (7), $b=1/(1-\lambda^2)$. The bound with one label fixed and the suffix bound of MC (7) apply inside (9). For largest change in $[U,2U)$ above $Y$, the AP §2 prefix estimate costs $O_A(U^{-0.006})$ at $V\le0.001\log(2U)$ after summing the rotations by QR (1). The estimate includes the cases of far and off-core labels and the predictable residue of MC (8). All larger label primes are unchanged. In the interval case this covers every such comparison, since $V\le8R^{0.04}$, and the sum is $o(\eta^2)$ as $H$ increases.
* In the interval case for changes through $Y$ use AT §5. If $Y=T>\exp(R^{0.19})$, QR (4) on all nonreal rotations gives $O_A(e^{16R^{0.04}}\Delta^{-1/16}(\log(2T))^{O(1)})=o(\eta^2)$. Otherwise QR (1) removes $\log q>R^{0.36}$ at cost $o(\eta^2)$ as in TS §7. For cut successes join arms sharing at least $a_0^2/2$ fraction of the witnesses. Each shared success gives a prime dividing $qN_{K/\mathbb Q}(1-u)\le4q$, impossible for $\gg R^{0.64}$ such primes at the remaining denominators. For far successes join all distinct arms. Order the endpoints by $\mu(c_y)\le\mu(c_z)$ at cost at most two. By the arm orientation,
$$
          \mu(c_x)\mu(c_y)\le
                  \big(\mu(c_x)\mu(c_y)\mu(c_z)\big)^{2/3}.
$$
This is exactly the symmetric replacement in TS §6 on the complete labels. Thus the far-history deficit of MC §5 applies at $\gg R^{0.72}$ successes apart from $O(1+\log q)$ singular or changed primes. The per-rotation bound $O_A(q^{O(1)})\exp(-c R^{0.52})$ sums to $o(\eta^2)$. In each interval alternative retain arms independently with probabilities $w$ and delete one per surviving joined edge, using all nonreal pairs as joined in the first alternative. As in MC §5 the remaining sum of success fractions is bounded per group and has expectation $\gg\eta^2\Omega n^2$. For cuts the independent-set bound follows by squaring the sum of the success indicators on a random witness, since all success fractions are at least $a_0$. For the other alternatives at most two arms remain. This gives (1) by (8) and $\eta^2\sqrt{\log Y}\ge R^{0.015}$.
* In the fixed case use AT §6. The remaining nonreal comparisons with changes through $\max(H,\Delta)$ and $V\le0.001\log\Delta$ cost $O(1)$ by QR (4). On untreated comparisons the pair total of TL satisfies $D_*\gg\lambda V\gg\lambda\log\Delta$ and $D_*\gg\lambda\log(2U)$ for largest changes above $Y$. Apply AP §§3–7 with QR §3 for the angular bound. In the first-power step of AP §5, on the expanding side let $l$ be the smaller order of the two arms. The larger order is strictly below $k$ by (6). Thus the agreement of the pin with the arm of larger order at depth $l+1$, and disagreement with the other, are visible on the labels even if $p$ is untested. This is all that is needed to charge that prime to a rare agreement or the other endpoint’s second list as in TL §5. Consequently there is no marked-prime error from AT §6. The two limiting-family arguments of AP are otherwise unchanged. Thus for some fixed parameters the graph of slow comparisons has bounded clique number. The decaying bins and bounded totals sum as in AT §6. With the diagonal and real rotations bounded by twice the total arm weight, the weighted nonedge argument of TL §7 gives
$$
                \sum_{\text{groups }g}
                   \left(\sum_{(x,y)\in g}w(x,y)\right)^2
                                  \ll \Omega n^2 .
$$
The reserve $\gg\Omega n^2$ and the bounded number of groups per pin and positive length give (1) by Cauchy–Schwarz.

## 8. Scope and checks

The assertion passes to any fixed positive fraction of $P$ by replacing $A$ by $A+1$ at large $N$. In particular all but any prescribed fixed fraction of pins see $\gg n/\sqrt{\log(2n)}$ distances into $P$, with a constant depending also on that fraction. The usual fixed-tree consequence follows as in [Graph assembly](../pin-scales/graphs.md).

In the square case the density enters at two separate places. A depth chosen as in (5) costs bounded relative entropy because the number of available doublings is comparable to $\log\log N$. The untested gap in §5 costs boundedly many orders because $\log Z/\log B$ stays bounded. Both estimates can deteriorate if $\log(N/n)$ is much larger than $\log\log N$. Can one exploit the structure of labels at successive depths to go beyond this range? For many pieces, different minima or shifts outside the specified local modules also require new arguments. The unrestricted [Erdős problem 604](https://www.erdosproblems.com/604) remains open in this work.

Run [the diagnostic](check_thin_squares.py) and compare with [its output](thin-squares-results.txt), as well as the [earlier checks](replay.py). The examples test conditional likelihoods, correlated lifts, projection coincidences and rotation recovery. They do not verify the asymptotic sieve, entropy argument or the upstream limiting estimates.
