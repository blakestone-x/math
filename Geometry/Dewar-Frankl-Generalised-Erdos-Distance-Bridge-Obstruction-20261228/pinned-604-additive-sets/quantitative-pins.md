# A square-root logarithm in the exponent for arbitrary planar pins

**28 December 2026 · AI-assisted proposed proof for adversarial review**

[Plane guide](README.md) · [Source dependency](https://github.com/openai/math/tree/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections) · [Checks](check_quantitative_pins.py) · [Output](quantitative-pins-results.txt)

## 1. Unrestricted estimate

Let $P$ be any $n$ distinct points in the Euclidean plane, $n\ge2$. For $x\ne y$ write
$$
      k_P(x,y)=|\{z\in P:|z-x|=|y-x|\}|,\qquad L=\log(2n).
$$
Count $y$ itself and draw $(x,y)$ uniformly from the ordered distinct pairs.
We propose that for absolute constants $C,c>0$,
$$
                \boxed{\Pr\{\log k_P(x,y)\ge a\}\le e^{-ca}
                                  \quad(a\ge C\sqrt L).}                  \tag{1}
$$
Consequently for some absolute $c'>0$,
$$
                  \sum_{x\ne y} k_P(x,y)^{c'}\le n^2\exp(O(\sqrt L)).
$$
Indeed integrate the tail with $c'=c/2$. Conversely Markov gives (1) with adjusted constants from any such moment bound. The average logarithm of the fiber size is $O(\sqrt L)$.

For every fixed $0<\epsilon<1$, outside at most $\epsilon n$ pins,
$$
                  D_x(P)\ge n\exp(-C_\epsilon\sqrt L)                      \tag{2}
$$
for the number of positive pinned distances. Indeed take $a=C'_\epsilon\sqrt L$ in (1) giving tail probability below $\epsilon/2$. Except at those pins, at least half the targets are in smaller fibers, and division by the threshold proves (2) after adjusting the constant. For **any** set of at least $\epsilon n(n-1)$ ordered pairs the number of distinct records $(x,|x-y|)$ is at least $n^2\exp(-C''_\epsilon\sqrt L)$ by the same argument.

There are no density, field, height, separation or general position assumptions. This still falls short of the $n/\sqrt L$ maximum sought in [Erdős 604](https://www.erdosproblems.com/604).

### Source and proof plan

The main input is OpenAI, [*The weak pinned planar distance theorem*](https://github.com/openai/math/tree/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026), denoted by WP. Its Theorem 1.1 controls the tail at $n^s$ for each fixed $s>0$. We use the arguments **inside** WP, specifically the following files at that revision.

* [Extremal graph][ext] gives the transfer to real algebraic coordinates. We replace the graph extraction and subset comparison.
* [Hierarchies][hier] and [small cells][small] give the arithmetic identity and a bound for overlaps where little of the fiber is in the cell. We extend this control to unbounded weight ratios by randomly thinning a cell while keeping a selected set of targets. We then integrate over the logarithm of the fiber fraction.
* [Variance][var], [unbounded scale][unb] and [bounded scale][bnd] supply the variance and final geometric arguments. We spell out the changes allowing weighted pairs, cutoffs that are no longer fixed powers of $n$, and nonuniform incoming laws. The argument below includes the estimates needed to check this passage.

The idea is to maximize the average of a continuous weight on log fiber size. Restricting from $m$ sites to $s$ sites raises this weight by a multiple of $\log(m/s)$ before paying for the fiber lost in the restriction. The logarithm of that loss has bounded integral in units of the WP overlap scale. Thus one can exploit a gain even when it is very small relative to the weight. There is no need for the restricted graph to have vanishing edge density.

## 2. The extremal weight

Suppose (1) fails for every choice of the constants. Take $C=\ell,c=1/\ell$ with $\ell\to\infty$. We obtain sets and thresholds along a sequence with
$$
  \eta=\Pr\{\log k_P(x,y)\ge a\}>0,\quad a\le\log n,\quad
       a/\sqrt L\to\infty,\qquad \log(1/\eta)=o(a).
$$
Take $\sigma=\sqrt{(1+\log(1/\eta))/a}$. Then $\sigma=o(1)$ and $\sigma a/(1+\log(1/\eta))\to\infty$. Put $b=a/(4L)$. For **all** sizes $2\le m\le n$ use
$$
      w_m(k)=\left(\exp\!\big(\sigma(\min\{\log k,a\}-a/4-b\log m)\big)-1\right)_+ .
$$
Choose a planar set $Q$ of size $m\le n$ maximizing
$$
           d=\frac1{m(m-1)}\sum_{x\ne y\in Q}w_m(k_Q(x,y)).
$$
There are only finitely many possibilities for the counts. The original set gives $d\ge\eta(e^{\sigma a/2}-1)\to\infty$. Use $d\ge1$ henceforth. Every positive weight requires $k>e^{a/4}$, so $m>e^{a/4}$.

Replace the maximizing sites by real algebraic ones preserving the distance pattern as in [WP][ext], by transfer of the finite system of distance equalities and disequalities over $\mathbb Q$. No numerical logarithms enter the transfer.

Use $\alpha$ uniform on $Q$, $\pi$ uniform on the $m(m-1)$ ordered distinct pairs and
$$
                 q(x,y)=\frac{\pi(x,y)}d w_m(k_Q(x,y)).
$$
The source and target marginals are $q_X,q_Y$. Disintegrate $q$ over full fibers $e$ determined by pin $x_e$ and positive distance. Write $F_e$ for the fiber of targets, $k_e=|F_e|$ and $\mu_e$ uniform on $F_e$. Thus $\mathbb E_e$ uses weights $k_e w_m(k_e)/(d m(m-1))$. In the other order of sampling, take $y$ under $q_Y$ and then $x$ according to the conditional incoming law $\rho_y$, defined arbitrarily on null targets.

### Marginals

For $\xi=2\sigma=o(1)$ we have
$$
            \zeta=q_X+q_Y-2(1-\xi)\alpha\ \ge0,\qquad
                              \|\zeta\|_1=2\xi .                          \tag{3}
$$
At a vertex $v$ with $q_Y(v)\ge2/m$ this is immediate. Otherwise remove $v$. At each remaining pin $x$ only its fiber containing $v$ shrinks. For $k=k_Q(x,v)\ge2$ the $k-1$ other edges of that fiber lose total weight at most
$$
         \sigma(1+w_m(k))(k-1)\log\frac{k}{k-1}\le\sigma(1+w_m(k))
$$
by bounding the derivative in log size. For $k=1$ there are no other edges. Moving from $w_m$ to $w_{m-1}$ can only increase weights. The average of $w_m(k_Q(x,v))$ over $x\ne v$ is $dm q_Y(v)\le2d$. Thus by maximality

$$
       d m(m-1)(1-q_X(v)-q_Y(v))-3\sigma d(m-1)
                        \le d(m-1)(m-2),
$$
proving (3). We need the excess measure $\zeta$ since $q/\pi$ need not stay bounded.

### Two consequences of maximality

For $C\subseteq Q$ of size $s\ge2$, put $p_C(x,y)=|F_e\cap C|/k_e$ on the fiber of $(x,y)$, using full fibers even on zero-weight pairs. For a pair law $\nu$ write
$$
      J_\nu(C)=\mathbb E_\nu\left[\mathbf1_{\{x,y\in C\}}\log(1/p_C(x,y))\right],
$$
taking the integrand to be zero off $C^2$. This is finite and zero on cells of size below two. Abbreviate $p=p_C(x,y)$ and $w=w_m(k)$ with $k=k_Q(x,y)$. On pairs in $C^2$ the restricted fiber size is $kp$. When $w>0$,
$$
       1+w_s(kp)\ge (1+w)\exp\!\left(\sigma(b\log(m/s)-\log(1/p))\right)
$$
since the cap at $a$ can only decrease the log size lost. Using $e^t\ge1+t$ and weakening $1+w$ to $w$ in the gain gives
$$
        (1+\sigma b\log(m/s))w
                 \le w_s(kp)+\sigma(1+w)\log(1/p).
$$
This also holds for $w=0$. Sum over $C^2$ and use maximality on $C$ to obtain
$$
      (1+\sigma b\log(m/s))q(C^2)
              \le\pi(C^2)+\sigma\big(J_q(C)+J_\pi(C)/d\big).             \tag{4}
$$
For $p\ge u>0$ the exponential comparison itself gives $w\le u^{-\sigma}(1+w_s(kp))$. Thus

$$
              q\{x,y\in C,\ p_C(x,y)\ge u\}
                        \le 2u^{-\sigma}\pi(C^2).                         \tag{4a}
$$
In particular (4a) involves a cost determined by the retained fraction, however large $q/\pi$ may be.

## 3. Arithmetic overlap and the integrated loss

We recall the precise setup from [WP][hier]. In a number field containing the coordinates and $\mathrm i$ use $Z_1(u,v)=u+\mathrm i v,\ Z_2(u,v)=u-\mathrm i v$. At every place, the raw depths
$$
                    i_j(x,y)=-\log|Z_j(x)-Z_j(y)|_v
$$

sum to the same value $h_e$ throughout each fiber with source $x$. For each coordinate there are nested partitions $\Pi_j(u)$ of $Q$ indexed by real levels $u$, with sharing at level $u$ exactly when $d_j(x,y)\ge u$. At finite places $d_j=i_j$ off the diagonal. At complex places use WP's random nested square grids with uniform direction and uniform logarithmic phase. Then $\Delta_j=d_j-i_j$ has a common mean and uniform exponential tail for distinct pairs. The diagonal sharing depth is infinite.

Write $\langle\cdot\rangle$ for grid expectation summed over places with the normalized product-formula weights, with total archimedean weight one. In each partition replace the cell of size greater than $m/2$, if present, by its complement, retaining multiplicities. Let $\mathcal I$ denote $\langle\cdot\rangle$ applied to the sum over both coordinates, integral over all levels and sum over all transformed cell occurrences $C$. Put
$$
             W_2=\mathcal I(\pi(C^2)),\qquad
             A=\mathcal I(\alpha(C)\mathbf1_{\{\text{complement occurrence}\}}),
             \qquad W=W_2+A .
$$
Let $S_j(x)$ be the time outside the giant cell while it exists in coordinate $j$, and $L_j(x,y)$ the integrated number of transformed occurrences containing both $x,y$ at that coordinate, $x\ne y$. Write $S^*(x)=\langle S_1(x)+S_2(x)\rangle$. Then $\mathbb E_\alpha S^*=A$. The WP depth and additive identities give, for $M_j$ the supremum of levels at which a giant exists,
$$
 \begin{aligned}
         d_j(x,y)&=M_j+L_j(x,y)-S_j(x)-S_j(y),\\
         \langle L_1(x,y)+L_2(x,y)\rangle&=b_*+S^*(x)+S^*(y)
                                  \qquad(x\ne y) .                         \tag{5}
 \end{aligned}
$$

Here $b_*$ is independent of the pair by the product formula and the common grid error mean. The integrated quantities are finite as in WP. In particular $W_2=b_*+2A$, and from (3) and nonnegativity of $S^*$,
$$
\mathcal I(q(C^2))=W_2-2\xi A+\sum_x S^*(x)\zeta(x)
                                    \ge W_2-2\xi A .                     \tag{6}
$$

### Logarithmic losses even under the weighted law

We claim that for $\nu=\pi$ or $q$, writing $I_\nu=\mathcal I(\nu(C^2))$,
$$
                      \mathcal I(J_\nu(C))\ll I_\nu+W+1 .                  \tag{7}
$$
The constant is absolute for all sufficiently small $\sigma$. For $\pi$ this follows from integrating the small-fiber lemma of [WP][small]. We give a proof for both laws. They have the following properties.

1. The target is uniform within a given fiber. The mass on pairs inside $C$ with $p_C\ge u$ is at most $2u^{-\sigma}\pi(C^2)$ by (4a) or trivially.
2. For the target marginal, $\sum_y\nu_Y(y)S^*(y)\le I_\nu+2A$. This follows directly from (5) since $I_\nu=W_2-2A+\sum_x(\nu_X(x)+\nu_Y(x))S^*(x)$.

Use an integer $l\ge1$ and count pairs in $C^2$ with
$$
              u=e^{-l-1}\le p_C(x,y)<e^{-l}.
$$
We show that their integrated mass is $O(e^{-c_1 l}(I_\nu+W+1))$ with $c_1>0$ absolute. The part $p_C\ge e^{-1}$ costs at most $I_\nu$ in the log integral. The exponential bound suffices by summing with weights $l+1$.

It suffices to treat $l$ above a large absolute constant. Put
$$
       \lambda=e^{-l/4},\qquad \beta=e^{-l/32},\qquad \theta=e^{-l/8}.
$$

For occurrences with $\alpha(C)\ge\lambda$ and $|C|\ge2$, their mass of counted pairs is at most $e^{-l}$ by uniformity in the fiber. Since $\pi(C^2)\ge\alpha(C)^2/2$, this costs $O(e^{-l/2}W_2)$.

#### A random restriction keeping the exceptional targets

For $\alpha(C)<\lambda$, define for $y\in C$
$$
      H_y(C)=\{x\in C\setminus\{y\}: p_C(x,y)\ge u\}.
$$
These sets increase with $C$ for a fixed $y$, a property needed in the next step. Write $\rho_y^\nu$ for the source law conditioned on $y$ under $\nu$. Let $Y_C$ consist of the $y\in C$ with both $\nu_Y(y)\ge\beta/m$ and $\rho_y^\nu(H_y(C))>\beta$. Then
$$
           \frac{|Y_C|}{m}\beta^2\le 2u^{-\sigma}\pi(C^2),
                           \qquad |Y_C|\le\theta |C|
$$
for $l$ sufficiently large and $\sigma\le1/100$, since $2u^{-\sigma}\lambda/\beta^2\le\theta$.

Take $C'$ containing $Y_C$, and include each other member of $C$ independently with probability $\theta$. For a pair with $y\in Y_C$ and $x\in H_y(C)$ we retain $x$ with probability at least $\theta$. Conditional on this, the retained fiber count within $C'$ has mean at least $\theta k_e p_C$ and at least one, and variance at most its mean by independence. Thus with conditional probability at least $1/8$ the count is at least half this mean by the second moment inequality. In particular the pair then has $p_{C'}\ge\theta u/2$. Applying property 1 in $C'$ and averaging,
$$
 \frac{\theta}{8}\nu\{y\in Y_C,x\in H_y(C)\}
                   \le 2(\theta u/2)^{-\sigma}\mathbb E \pi((C')^2).
$$

Since distinct inclusion indicators are independent and $\mathbb E|C'|\le2\theta |C|$, the final expectation is at most $8\theta^2\pi(C^2)$. Thus the exceptional-target contribution is at most
$$
             O(\theta(\theta u/2)^{-\sigma})\pi(C^2)
                               \ll e^{-l/10}\pi(C^2).                    \tag{8}
$$
This estimate is uniform over the cells. Integrate it at the original levels, before changing variables below.

#### Transferring the other edges between the two coordinates

For the remaining counted pairs, either $\nu_Y(y)<\beta/m$ or $\rho_y^\nu(H_y(C))\le\beta$. On giant-complement occurrences this costs at most $\beta(A+\sum_y\nu_Y(y) S^*(y))$, by conditioning on $y$ and integrating over its time outside the giant.

For an actual nongiant cell use the complementary-level argument of [WP][small]. Fix both hierarchies and a fiber $e$ with source $x$. In coordinate $j$ let $U$ be the source cell at level $v_0$. Require $\alpha(U)<\lambda$ and $u\le\mu_e(U)< e^{-l}$. In coordinate $3-j$ use the source cells
$$
       V_- \text{ at } h_e-v_0-H_v,\qquad
       V_+ \text{ at } h_e-v_0+H_v ,
$$
where $H_v=l$ at complex places and zero at finite ones. Put $D^-=\mu_e(Q\setminus(U\cup V_-))$ and $D^+=\mu_e(U\cap V_+)$. Their sum integrates over $v_0$ to the fiber mean of
$$
             (|d_j(x,z)+d_{3-j}(x,z)-h_e|-H_v)_+ ,
$$
by counting the level intervals giving either error for a target $z$. The average over places and grids is $O(e^{-c_2 l})$ by the exponential grid tails with an absolute $c_2>0$. The bound is uniform in the fiber.

* If $V_-$ is nongiant, then $\mu_e(U)\le 2e^{-l}(\mu_e(V_-)+D^-)$ since the parenthesis is at least $1-\mu_e(U)$. In the main term drop all restrictions except that $V_-$ is nongiant and change to its level. This costs $O(e^{-l} I_\nu)$ since its fiber average counts pairs inside actual nongiant cells.
* If $V_-$ is giant but $V_+$ is not, the levels straddle the end of the giant containing $x$. This costs at most $2le^{-l}$ per coordinate after averaging since the interval has length at most $2H_v$.
* If $V_+$ is giant, targets also in $V_+$ cost at most the integrated $D^+$. For the others change to level $v'=h_e-v_0+H_v$. For fixed $v'$ and $y$ outside the giant, edges at light targets with $\nu_Y(y)<\beta/m$ have total mass at most $\beta/m$ for this $y$. Otherwise their possible sources belong to the union of sets $H_y(U)$ with $\rho_y^\nu(H_y(U))\le\beta$. Indeed the original cell $U$ contains $y$, and $p_U(x,y)\ge u$. Although $v_0$ can vary with the source, the candidate cells containing $y$ form a nested family, as do their $H_y(U)$. Thus the union has conditional source mass at most $\beta$. At this new level each pair has a single original level because the pair fixes the fiber. The total cost over both coordinates is at most $\beta(A+\sum_y\nu_Y(y)S^*(y))$.

All these costs have exponential decay in $l$ in the stated units. By property 2 and (8) this proves (7).

### Small-cell gain

Set $r_0=e^{-a/32}$ and call a transformed cell small if $\alpha(C)\le r_0$. Write $U_*=\mathcal I(\mathbf1_{\rm small}\,q(C^2))$. Integrate (4) over all occurrences of size at least two. From (7),

$$
                I_q+\frac{\sigma a^2}{128L} U_*
                      \le W_2+O(\sigma)(I_q+W+1).
$$
Since $\sigma\to0$ we first have $I_q\ll W+1$. Then comparing with (6),
$$
      U_*\ll (L/a^2)(W+1)=o(W+1),\qquad
      \sum_x\zeta(x)S^*(x)\ll\sigma(W+1)=o(W+1).
$$
Integrating (4) on nonsmall occurrences alone bounds $I_q-U_*$ by the corresponding uniform overlap plus $O(\sigma)(W+1)$. By (6) this yields
$$
   W_{2,\rm sm}:=\mathcal I(\mathbf1_{\rm small}\,\pi(C^2))
                      \le U_*+O(\sigma)(W+1)=o(W+1).                      \tag{9}
$$
The factor $L/a^2$ here is the reason for the square-root threshold in (1).

A further consequence needed below is
$$
      \mathcal I\big(\mathbf1_{\{|C|\ge2\}}\alpha(C)\zeta(C)\big)
                                               =o(W+1).                  \tag{9a}
$$
Indeed $\alpha(C)\le2(s-1)/(m-1)$ for $s\ge2$. For fixed $x$, averaging the overlap in (5) over uniform $y\ne x$ gives
$W_2+(m-2)(S^*(x)-A)/(m-1)\le W_2+S^*(x)$.
Integrating this bound against $\zeta$, using (3) and the preceding estimate, proves (9a).

## 4. Uniform measures on fibers and incoming layers

Use the [WP variance argument][var] with
$$
           K=e^{a/16},\qquad K r_0=e^{a/32}\to\infty,\qquad
                             e^{\sigma a}K/(d(m-1)r_0^2)\to0 .
$$
The last limit uses $m>e^{a/4}$ and $\sigma=o(1)$ and $d\ge1$. Independently of the places and grids fix a family of uniform laws $\nu$ on subsets of sizes $k\ge K$. Use nonnegative weights of total at most one and write $\mathbb E_{\mathcal F}$ for the weighted sum. Assume $\mathbb E_{\mathcal F}\nu\le2\alpha+\zeta$. Put $p=\nu(C)$ and $t=\alpha(C)$. Then

$$
        \mathcal I\left(\mathbb E_{\mathcal F}
          [\mathbf1_{\{t>r_0\}}(p-t)^2+
             \mathbf1_{\{t\le r_0,\ p\ge 2/k\}}p^2]\right)=o(W+1).        \tag{10}
$$

Indeed take the distinct-pair law within the subset, subtract twice the WP mixed law and add $\pi$. The mixed law starts from $\nu$ and takes a different uniform point of the subset with probability $k/m$, otherwise a uniform point outside, so the second marginal is $\alpha$. The signed law has mass and sum of marginals zero, hence its integrated overlap is zero by (5). Its value on $C^2$ is
$$
              (p-t)^2+(2k/m-1)\frac{p(1-p)}{k-1}
                              -\frac{t(1-t)}{m-1}.
$$

For $t>r_0$ the averaged negative terms are $O((t+\zeta(C))/K)$. Their integral is
$$
      \ll (K r_0)^{-1}
        \left( W_2+\mathcal I(\mathbf1_{\{|C|\ge2\}}t\zeta(C))\right)
      =o(W+1)
$$
by (9a), since $t^2\le2\pi(C^2)$ here. For $2\le |C|\le m r_0$ the subset distinct-pair term is at least $p^2/2$ when $p\ge2/k$. The mixed term is bounded by $tp$ and thus averages to at most $2t^2+t\zeta(C)$ before its factor two. Use (9) and (9a). Smaller sets have zero distinct-pair terms and zero left side. This last point avoids integrating any individual finite-population error over an infinite singleton tail.

Discard zero-weight fibers. The remaining fiber laws $\mu_e$ qualify since $k_e>e^{a/4}$ and their mean is $q_Y\le2\alpha+\zeta$. Incoming laws need not be uniform. For each $y$ and $u\in(0,e^{\sigma a})$ use
$$
     B_{y,u}=\{x\ne y:w_m(k_Q(x,y))\ge u\}.
$$
Give their uniform laws the weights
$$
                       \frac{|B_{y,u}|\,du}{d m(m-1)}.                    \tag{11}
$$
Empty sets have zero weight. These are finite mixtures after combining equal sets. The total weight at $y$ is $q_Y(y)$ and the contribution to the average measure is $q_Y(y)\rho_y$. The full mean is $q_X\le2\alpha+\zeta$.

Apply (10) on layers of size at least $K$. The smaller layers have total weight at most $e^{\sigma a}K/(d(m-1))$ and on nonsmall cells their squared discrepancies are bounded by one. We have $\mathcal I(\mathbf1_{\{t>r_0\}})\le2W_2/r_0^2$ since $mr_0\to\infty$. Therefore by Jensen at each $y$, including all layers,
$$
           \mathcal I(\mathbf1_{\{t>r_0\}}\mathbb E_{q_Y}
                                 (\rho_y(C)-t)^2)=o(W+1).                \tag{12}
$$
Only the nonsmall term is needed for the actual incoming laws.

## 5. Excluding an unbounded overlap scale

We give the argument using the [unbounded case of WP][unb] to specify where the nonuniformity matters. Pass to a subsequence with $W\to\infty$ if one exists. All estimates here are in this limit. We know
$$
           \mathcal I(q(C^2))=W_2+o(W),\qquad
                          \sum_y q_Y(y) S^*(y)\le2A+o(W)
$$
by (3), (6) and §3.

### The relative size of the two scales

First $W_2\gg W$. Sample $Y,Y'$ independently from the same random fiber. Write $S=S_1+S_2$. Applying (5) to the two source-target pairs and subtracting cancels the sum of the raw depths. The first absolute moment of the grid errors gives
$$
           \langle\mathbb E|S(Y)-S(Y')|\rangle
                          \le 2\mathcal I(q(C^2))+O(1)=O(W_2)+o(W).
$$
Averaging (5) over all partners of a fixed site shows $S^*(y)\ge A-2W_2$, since the overlap is nonnegative. Thus the averaged expectation of $\min(S(Y),S(Y'))$ is at least $A-O(W_2)-o(W)$.

For the upper bound, the minimum of two sums of two nonnegative terms is bounded by the sum of the four pairwise minima. Integrate each minimum by its tail. The event $S_j(Y)>u$ for $u>0$ puts $Y$ outside the giant in coordinate $j$ at level $M_j-u$ by nesting, up to threshold ties. Conditional independence and $2rs\le r^2+s^2$ bound the result by
$$
          2\mathcal I\left(\mathbf1_{\{\text{complement occurrence}\}}
                                   \mathbb E_e\mu_e(C)^2\right).
$$
On nonsmall cells use $\mu_e(C)^2\le 2(\mu_e(C)-t)^2+2t^2$. On small cells use (10) when $\mu_e(C)\ge 2/k_e$. The remaining cost is $O((2A+o(W))/K)$ since the integral of $q_Y(C)$ over the complement occurrences equals $\sum_y q_Y(y)S^*(y)$. Hence $A\ll W_2+o(W)$ as claimed.

### Finding cells of mass bounded below

By (7) we have $\mathcal I(J_q(C))\ll W$ in this case. Thus pairs in cells with $p_C(x,y)<\beta$ cost $O(W/\log(1/\beta))$ in integrated overlap for $0<\beta<1/4$. In occurrences with $t=\alpha(C)\le\beta/2$ the remaining fibers contributing to overlap have $p=\mu_e(C)\ge\beta$. Their contribution is at most $o_\beta(W)$ by (10), since $p\le p^2/\beta$, $p-t\ge p/2$ and $p\ge2/k_e$ eventually. Take $\beta$ sufficiently small, then $\delta=\beta/2$. As $I_q\gg W$, $q(C^2)\le1$ and $\pi(C^2)\ge t^2/2$ for $|C|\ge2$, this gives

$$
         \mathcal I(\mathbf1_{\{t>\delta\}})\gg W,\qquad
         \mathcal I(\mathbf1_{\{t\ge\delta/4\}})\ll_\delta W .               \tag{13}
$$

### The tree contradiction

Use the WP cuts. Fix a Lipschitz function $w$ supported in $[\delta/2,1-\delta/2]$, symmetric about $1/2$, between zero and one, equal to one on $[\delta,1-\delta]$. This $w$ is unrelated to $w_m$. In each original partition use each cell $C$ as a cut of weight $w(\nu(C))$ integrated over levels. The distance $D_j^\nu$ sums the weights of cuts separating two points. An extra point $\infty$ lies outside every cell. Take $\nu=\alpha$ or $\mu_e$. For $\alpha$ write $D_j$ for the distance, $\ell_j$ for the total weight. By symmetry and (13),
$$
                     \langle\ell_1+\ell_2\rangle\asymp_\delta W .
$$
For fibers, changing $\nu$ from $\mu_e$ to $\alpha$ costs $o(W)$ in averaged sum of absolute weight changes. Indeed on $t\ge\delta/4$ use Lipschitz continuity, (10), (13) and Cauchy–Schwarz. On $t<\delta/4$ a nonzero change requires $\mu_e(C)\ge\delta/2$, so (10) applies there too. The estimates use transformed occurrences by symmetry, and bound the change of any distance independently of the chosen endpoints.

For each edge in a positive fiber, WP gives
$$
     \left\langle\mathbb E_q
        |D_j^{\mu_e}(x,y)-D_{3-j}^{\mu_e}(\infty,y)|\right\rangle
                                                   =O_\delta(1).           \tag{14}
$$
Indeed the first distance is the integral over thresholds of $w$ applied to the tail probability of $d_j(y,z)-d_j(x,z)$ under $z\sim\mu_e$. Above zero the tail tests a cell of $y$, below zero its complement tests a cell of $x$ by nesting.

The second uses the tail of $d_{3-j}(y,z)$. Write $t_e$ for the algebraic squared distance of the fiber, evaluated at the chosen place. For $z\ne y$ in the fiber, subtracting the two fractional linear images $Z_{3-j}(x)+t_e/(Z_j(z)-Z_j(x))$ at $z,y$ gives
$$
             i_{3-j}(y,z)=i_j(y,z)-i_j(x,z)+h_e-i_j(x,y).
$$
The constant shift does not affect the integral. At $z=y$ both variables are infinite and their threshold indicators agree. Elsewhere integrate the difference of indicators in absolute value and use the three grid first moments to obtain (14).

After changing the distances to $D_j$ the averaged error is $o(W)$. Each $D_j$ is a path distance on the inclusion tree of the original cells, with an edge above each proper cell of length its total cut weight. Transport cost to $\alpha$ in this distance is the integral of $w(t)|\nu(C)-t|$ on original cells, equivalently on transformed occurrences by symmetry. This follows by matching mass up the tree and passing only the surplus or deficit through each edge. Thus (10), (12), (13) and Cauchy–Schwarz give averaged costs $o(W)$ both for $q_Y=\mathbb E_e\mu_e$ and for $\rho_y$ averaged over $y\sim q_Y$.

Given $y$, sample two independent incoming sources. Their $D_j$-distances to $y$ differ by $o(W)$ in averaged absolute value by (14) after the replacement, since both compare to the same root distance. Couple the sources independently to $\alpha$ given $y$, then couple $y$ itself to $\alpha$ independently of the new sources. The triangle inequality costs at most twice each of the preceding transport bounds. Consequently for independent $X,X',Y\sim\alpha$,
$$
          \left\langle\mathbb E |D_j(X,Y)-D_j(X',Y)|\right\rangle=o(W).
$$

This contradicts the WP tree fluctuation bound. Each positive edge has mass at least $\delta/2$ on both sides, so for every $Y$ the chance of distance at least $\delta\ell_j/4$ from $X$ is at least $\delta/4$. For $\ell_j>0$ partition a closed traversal of length $2\ell_j$ into $O(1/\delta)$ intervals of length at most $\delta\ell_j/8$ and assign each vertex to one of its visits. Thus $X',Y$ have distance at most $\delta\ell_j/8$ with probability $\gg\delta$ by the sum of squared masses. By conditional independence the expected absolute difference is $\gg_\delta\ell_j$. Summing and averaging contradicts (13).

## 6. Excluding a bounded overlap scale

We finish with the [bounded case of WP][bnd]. Here the variance errors are $o(1)$ and the marginals have a vanishing excess over $2\alpha$. We explain how to obtain the required independence without assuming a bounded ratio $q/\pi$.

At complex places sum the two local contributions to $W$ and, separately, to the discrepancies in (10) for fibers and (12) for incoming laws, in both cases averaging grids. Since the complex place weights sum to one, by Markov there is a place with bounded local scale and discrepancies tending to zero. At this embedding normalize each coordinate $Z_j$ by a positive dilation and a translation to $U_j$. By (5) and the grid errors the mean absolute deviation of $i_j$ from its $\pi$-mean is bounded, since its grid-averaged deviation from $M_j$ is bounded. Dilation by $\exp(\mathbb E_\pi i_j)$ therefore gives
$$
                     \mathbb E_\pi |\log |U_j(x)-U_j(y)||=O(1).
$$
Translate to put half the mass in a fixed-radius disk about zero, possible by averaging over centers. Thus the tails outside radius $R$ are $O(1/\log R)$ for large $R$. Every disk of small radius $s$ has squared mass $O(1/m+1/\log(1/s))$ by counting pairs in it.

After taking a subsequence on the Riemann sphere, the laws $(U_j)_*\alpha$ converge weakly to nonatomic probability measures $\beta_j$ giving full mass to the finite plane.

For either family $\nu=\mu_e$ or $\nu=\rho_y$, each fixed continuous test function on the sphere has mean absolute test discrepancy tending to zero between $(U_j)_*\nu$ and $\beta_j$. To check this, apply the same normalizations to the grids. For fixed $R,\lambda>0$ use a level interval of length one with grid sides comparable to $\lambda$. Only a bounded number of squares meet the radius-$R$ disk. On each use the transformed occurrence, which gives the same absolute discrepancy even for a giant. On nonsmall occurrences use Cauchy–Schwarz and the local discrepancies tending to zero. On small ones the mean absolute discrepancy is bounded by $3r_0+\|\zeta\|_1=o(1)$ by (3). The total mean mass of squares outside the disk is at most twice the empirical tail plus $\|\zeta\|_1$. Approximate the function on the remaining squares by constants, then take $R$ large and $\lambda$ small. This proves the claim. It also gives convergence in mean for a metric of weak convergence, using a countable dense family of continuous tests with summable weights.

Under $q$ take a joint subsequential limit of
$$
     (U_1(x),U_2(x),U_1(y),U_2(y),(U_1)_*\mu_e,(U_2)_*\mu_e).
$$
Write it as $(A_1,A_2,B_1,B_2,\beta_1,\beta_2)$, using the test convergence for the last two entries. Since $q_Y$ is the mean fiber law, $B_j$ has law $\beta_j$. Each $A_j$ has law $\beta_j$ independently of the **whole target pair** $(B_1,B_2)$. Indeed for a product of a test at $U_j(x)$ and a test on both coordinates at $y$, condition on $y$ and use the incoming test convergence. This applies to both $j$, so each $A_j\ne B_j$ almost surely by nonatomicity.

The fiber product identity gives almost surely
$$
       \beta_2=\Phi_*\beta_1,\qquad
       \Phi(z)=A_2+(B_2-A_2)\frac{B_1-A_1}{z-A_1}.                        \tag{15}
$$
It holds for the prelimit fiber projections by evaluating the product at $y$. On the open set of finite parameters with distinct same-coordinate pairs, the map is jointly continuous on the sphere including its pole. The pushforward equality is relatively closed there by compactness of the sphere. Thus (15) passes to the limit on this full-measure open set.

For completeness, here is a short version of the final obstruction. The relation (15) has a full-measure set of realizations with $B_1$ in the support of $\beta_1$. Its projection onto $(A_1,B_1,B_2)$ has full measure for the product of $\beta_1$ and the target law. One can use a countable union of compact subsets of full measure before projecting, by inner regularity. Fix a typical target pair by Fubini. Take admissible $A_1\ne B_1$ tending to $B_1$ and for each a corresponding $A_2$. Pass to a subsequence with $A_2$ converging on the sphere, possibly to infinity. For each fixed $z\ne B_1$ the fraction in (15) tends to zero, so $\Phi(z)$ converges to that same limit, even when $A_2$ escapes to infinity. Since $\beta_1$ has no atoms, dominated convergence on continuous spherical tests makes $\beta_2$ a point mass. This contradiction excludes bounded $W$ as well, proving (1).

## 7. Checks and limitations

[The diagnostic](check_quantitative_pins.py) and [output](quantitative-pins-results.txt) check the weighted deletion and subset inequalities, random thinning with selected targets, nesting of the $H_y$ sets, layer decomposition, overlap and variance accounting, and the limiting map calculation on finite examples. These do not prove the uniform statement or the WP inputs. This is a written extension of WP with no claim of formal verification. Two further AI-assisted proof checks against WP found no gap in the weighted argument. In particular they checked that the power saved in (8) is at least $1/8-(9/8)/100>1/10$, that the union at a changed level uses nested source sets even when the original level depends on the pair, and that convergence of incoming tests in §6 gives independence from both target coordinates. These are internal reviews. The related [graph estimates](quantitative-graphs.md) use (1) as a proposed input.

Even for a fixed positive fraction of arms, (9) loses $L/a^2$ from the small-cell comparison. In this argument the comparison only uses $\log(m/|C|)\ge a/32$ on the small cells, while $\log(m/|C|)$ could be as large as order $L$. Can the product formula or the fiber equation force a larger typical logarithmic shrinkage on the part of the small-cell overlap not covered by variance? [Rotation heights](light-rotations.md) bounds the cost directly when the rotations have low height. Its §6 gives a counterexample to optimizing separately over pins and targets even at a subpower population imbalance. The bound in (2) leaves a large gap to the sharp estimate.

[ext]: https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/extremal.tex
[hier]: https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/hierarchies.tex
[small]: https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/smallcells.tex
[var]: https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/variance.tex
[unb]: https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/unbounded.tex
[bnd]: https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/bounded.tex
